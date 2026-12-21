// S5-5b2 (ADR-0164): the long work on a file's bytes runs on another isolate.
//   threshold  below offUiBytes on the caller's isolate; from it, elsewhere
//   sealing    AES-GCM sealed and opened the same on both sides of the
//              threshold; another key, another aad, a changed byte or
//              garbage: null
//   store      a large file kept and read back; on disk only sealed bytes; a
//              wrong key or a changed byte: unreadable, never an error
//   sync       a large file sealed for the server and opened again; a changed
//              byte and the wrong file are refused
//   sketch     a large sketch saved (its check on another isolate); a large
//              file of another sketch refused with the reason
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:infrastructure/src/off_ui.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:test/test.dart';

import 'profile_harness.dart';

var _touched = 0;

Uint8List bytesOf(int n, [int seed = 1]) {
  final r = math.Random(seed);
  return Uint8List.fromList(List.generate(n, (_) => r.nextInt(256)));
}

/// A sketch file of [id] with [n] strokes of 40 samples (about 0.9 KB each).
Uint8List bigSketch(String id, int n) {
  final elements = <String, se.Element>{
    for (var i = 0; i < n; i++)
      's$i': se.InkStrokeElement(
          id: 's$i',
          ink: se.InkData.fromSamples([for (var k = 0; k < 40; k++) se.StrokeSample(k * 1.5, math.sin(k / 4 + i) * 10, k * 8000)]),
          frame: se.Frame((i % 50) * 60.0, (i ~/ 50) * 60.0)),
  };
  final now = DateTime.utc(2026, 12, 19);
  return se.encodeDocumentBinaryWithReport(
          se.SketchDocument(
              id: id,
              title: 'x',
              createdAt: now,
              updatedAt: now,
              scene: se.Scene(layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: elements.keys.toList())], elements: elements)),
          embedAssets: false)
      .$1;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  test('below the threshold the work runs here; from it, on another isolate', () async {
    _touched = 0;
    await offUi(offUiBytes - 1, () => _touched++);
    expect(_touched, 1, reason: 'here');
    expect(await offUi(offUiBytes, () => ++_touched), 1, reason: 'elsewhere: its own copy of the variable');
    expect(_touched, 1, reason: 'this isolate\'s variable did not change');
  });

  test('AES-GCM: the same sealing on both sides of the threshold; anything else does not open', () async {
    final key = bytesOf(32, 9), aad = [1, 2, 3];
    for (final n in [100, offUiBytes + 10]) {
      final clear = bytesOf(n);
      final sealed = await aesGcmSeal(key, clear, aad);
      expect(sealed.length, n + 12 + 16, reason: 'nonce, text, tag');
      expect(await aesGcmOpen(key, sealed, aad), orderedEquals(clear), reason: '$n bytes');
      expect(await aesGcmOpen(bytesOf(32, 8), sealed, aad), isNull, reason: 'another key');
      expect(await aesGcmOpen(key, sealed, [9]), isNull, reason: 'another aad');
      final changed = Uint8List.fromList(sealed)..[sealed.length ~/ 2] ^= 1;
      expect(await aesGcmOpen(key, changed, aad), isNull, reason: 'a changed byte');
    }
    expect(await aesGcmOpen(key, Uint8List.fromList([1, 2]), aad), isNull, reason: 'too short');
    expect(await sha256Of(bytesOf(offUiBytes + 1)), attachmentHashOf(bytesOf(offUiBytes + 1)), reason: 'the store\'s hash');
  });

  group('on real stores', () {
    late Directory base;
    late AppDatabase db;
    late MemoryKeys keys;
    setUp(() async {
      base = Directory.systemTemp.createTempSync('lifeflow_off_ui_');
      db = AppDatabase(NativeDatabase.memory());
      await ProfileStore(db).ensureFirstProfile();
      keys = MemoryKeys();
    });
    tearDown(() async {
      await db.close();
      base.deleteSync(recursive: true);
    });
    DriftAttachmentService store(MemoryKeys k) => DriftAttachmentService(db, folder: Directory('${base.path}/files'), keys: k('slot'));

    test('the file store: a large file kept and read back; sealed on disk; a wrong key or a changed byte is unreadable', () async {
      final big = bytesOf(offUiBytes * 2);
      final added = await store(keys).add(big, name: 'big.bin', mime: 'application/octet-stream');
      expect(added.ref!.hash, attachmentHashOf(big));
      final read = await store(keys).open(added.ref!.hash);
      expect(read.availability, AttachmentAvailability.here);
      expect(read.bytes, orderedEquals(big));
      final onDisk = Directory('${base.path}/files').listSync().whereType<File>().single;
      final raw = onDisk.readAsBytesSync();
      expect(raw.length, big.length + 1 + 12 + 16);
      expect(raw.sublist(1 + 12, 1 + 12 + 64), isNot(orderedEquals(big.sublist(0, 64))), reason: 'sealed');
      // Another key under the same slot name: the file is there but does not open.
      final other = MemoryKeys()..values['slot'] = base64Encode(List.filled(32, 7));
      expect((await store(other).open(added.ref!.hash)).availability, isNot(AttachmentAvailability.here));
      onDisk.writeAsBytesSync(Uint8List.fromList(raw)..[raw.length ~/ 2] ^= 1);
      expect((await store(keys).open(added.ref!.hash)).availability, AttachmentAvailability.unreadable);
    });

    test('sync: a large file sealed for the server and opened again; a changed byte or another file is refused', () async {
      final s = await RecordSealer.of(await newWorkspaceKey());
      final big = bytesOf(offUiBytes + 100);
      final hash = attachmentHashOf(big);
      final id = await s.fileId(hash);
      final sealed = await s.sealFile(id, big);
      expect(await s.openFile(id, hash, sealed, sha256Of), orderedEquals(big));
      expect(() => s.openFile(id, hash, Uint8List.fromList(sealed)..[100] ^= 1, sha256Of), throwsA(isA<SealBroken>()));
      expect(() => s.openFile(id, attachmentHashOf([1]), sealed, sha256Of), throwsA(isA<SealBroken>()), reason: 'not the file named');
    });

    test('a large sketch: saved, its check done on another isolate; a large file of another sketch is refused', () async {
      final gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
      final sketches = DriftSketchService(db, gw, files: store(keys));
      final id = ((await sketches.create('Plan')) as CommandOk).entityId;
      final file = bigSketch(id, 400);
      expect(file.length, greaterThan(offUiBytes), reason: 'the path under test');
      expect(await sketches.save(id, file), isA<CommandOk>());
      expect((await sketches.sketch(id))!.bytes, orderedEquals(file));
      final r = await sketches.save(id, bigSketch('another', 400));
      expect(r, isA<CommandFailure>());
      expect((r as CommandFailure).reason, contains('another sketch'));
      final broken = Uint8List.fromList(file)..[file.length ~/ 2] ^= 0xFF;
      expect(await sketches.save(id, broken), isA<CommandFailure>(), reason: 'a damaged file is refused');
    });
  });
}
