// S5-4b (ADR-0159): a file sealed for the server with the workspace key.
//   id      a keyed hash of the content hash: the same per workspace, not the
//           hash, different under another key
//   seal    fresh each time; opens only with this key, for this id, unchanged,
//           and when the bytes are the file it is named for
import 'dart:typed_data';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

void main() {
  final bytes = Uint8List.fromList(List.generate(5000, (i) => i % 251));
  final hash = attachmentHashOf(bytes);

  test('the id: keyed, stable, 64 hex characters, and not the hash', () async {
    final s = await RecordSealer.of(await newWorkspaceKey());
    final id = await s.fileId(hash);
    expect(id, matches(RegExp(r'^[0-9a-f]{64}$')));
    expect(id, isNot(hash.substring(7)));
    expect(await s.fileId(hash), id);
    expect(await s.fileId(attachmentHashOf([1])), isNot(id));
    final other = await RecordSealer.of(await newWorkspaceKey());
    expect(await other.fileId(hash), isNot(id), reason: 'another workspace, another id');
    expect(id, isNot(await s.serverId('sketch', hash)), reason: 'not a record id either');
  });

  test('sealed and opened; a fresh nonce each time', () async {
    final s = await RecordSealer.of(await newWorkspaceKey());
    final id = await s.fileId(hash);
    final a = await s.sealFile(id, bytes), b = await s.sealFile(id, bytes);
    expect(a, isNot(orderedEquals(b)));
    expect(a.first, 1, reason: 'the format byte');
    expect(a.length, bytes.length + 1 + 12 + 16);
    expect(await s.openFile(id, hash, a, attachmentHashOf), orderedEquals(bytes));
  });

  test('refused: another key, another id, a changed byte, not its hash, a newer format, garbage', () async {
    final s = await RecordSealer.of(await newWorkspaceKey());
    final id = await s.fileId(hash);
    final sealed = await s.sealFile(id, bytes);
    final other = await RecordSealer.of(await newWorkspaceKey());
    Future<void> broken(Future<Object?> Function() f, String why) =>
        expectLater(f(), throwsA(isA<SealBroken>()), reason: why);
    await broken(() => other.openFile(id, hash, sealed, attachmentHashOf), 'another key');
    final otherId = await s.fileId(attachmentHashOf([2]));
    await broken(() => s.openFile(otherId, hash, sealed, attachmentHashOf), 'another id');
    final changed = Uint8List.fromList(sealed)..[40] ^= 1;
    await broken(() => s.openFile(id, hash, changed, attachmentHashOf), 'a changed byte');
    await broken(() => s.openFile(id, attachmentHashOf([3]), sealed, attachmentHashOf), 'sealed rightly but not the file named');
    final newer = Uint8List.fromList(sealed)..[0] = 2;
    await broken(() => s.openFile(id, hash, newer, attachmentHashOf), 'a newer format');
    await broken(() => s.openFile(id, hash, Uint8List(0), attachmentHashOf), 'nothing');
    await broken(() => s.openFile(id, hash, Uint8List.fromList([1, 2, 3]), attachmentHashOf), 'too short');
  });
}
