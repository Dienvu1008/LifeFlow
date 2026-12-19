// S5-4a (ADR-0157): a sketch's rows sync between one's own devices (the
// in-memory server; the files themselves come in S5-4b).
//   sent       the entry, its content and its revisions reach the other
//              device, sealed; there the drawing is "on another device" until
//              its file comes; a sketch made before the update goes too
//   conflict   both devices change one sketch: the newer drawing stays, the
//              other is a revision with reason `conflict` (on every device),
//              never trimmed; a review item with the sketch's title; "take the
//              other" makes it the drawing again, as a restore, everywhere
//   history    a trimmed or purged history reaches the other device
//   personal   a sketch never moves into a space; the assistant never reads it
//   untrusted  a pulled sketch row not as a command writes it is not taken
import 'dart:io';
import 'dart:typed_data';
import 'package:application/application.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:test/test.dart';
import 'profile_harness.dart' show MemoryKeys;

/// A clock the test moves (so which side is newer is known).
class _Clock implements Clock {
  _Clock(this.t);
  DateTime t;
  @override
  Instant now() => Instant(t);
}

class Device {
  Device(this.db, MemoryRemoteServer server, Directory dir, String name, this.clock, {bool fileSync = true})
      : gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db)),
        remote = MemoryRemoteGateway(server, accountId: 'acc') {
    files = DriftAttachmentService(db, folder: Directory('${dir.path}/$name.files'), keys: MemoryKeys()('k-$name'));
    docs = DriftDocumentService(db, gw);
    // S5-4b (ADR-0159): the files sync too, unless this device is told not to.
    sync = DriftSyncService(
        db: db,
        gateway: gw,
        remote: remote,
        keyring: WorkspaceKeyring(MemoryKeys().call),
        files: fileSync ? remote : null,
        fileStore: fileSync ? files : null,
        clock: () => syncTime ?? DateTime.now());
    sketches = DriftSketchService(db, gw, files: files, clock: clock, deviceId: name, fetchFile: fileSync ? sync.fetchFile : null);
  }
  final AppDatabase db;
  final DriftCommandGateway gw;
  final MemoryRemoteGateway remote;
  final _Clock clock;
  late final DriftAttachmentService files;
  late final DriftSketchService sketches;
  late final DriftDocumentService docs;
  late final DriftSyncService sync;

  /// S5-4d: the sync's time (null: now), moved to see the cleaning of files.
  DateTime? syncTime;

  Future<SketchRecord> sketch(String id) => (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingle();
  Future<List<SketchRevisionRow>> revisions(String id) => (db.select(db.sketchRevisions)..where((r) => r.sketchId.equals(id))).get();
}

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

final _when = DateTime.utc(2026, 12, 18, 9);

/// A sketch file of [id] with [shapes] rectangles (a different drawing per count).
Uint8List skch(String id, int shapes) {
  final ids = [for (var i = 0; i < shapes; i++) 's$i'];
  final scene = se.Scene(
    layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: ids)],
    elements: {for (final e in ids) e: se.ShapeElement(id: e, kind: se.ShapeKind.rectangle, width: 5, height: 5)},
  );
  return se.encodeDocumentBinaryWithReport(se.SketchDocument(id: id, title: 'x', createdAt: _when, updatedAt: _when, scene: scene), embedAssets: false).$1;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory dir;
  late MemoryRemoteServer server;
  final open = <AppDatabase>[];
  setUp(() {
    dir = Directory.systemTemp.createTempSync('lifeflow_sketch_sync_');
    server = MemoryRemoteServer();
  });
  tearDown(() async {
    for (final db in open) {
      await db.close();
    }
    open.clear();
    dir.deleteSync(recursive: true);
  });

  Future<Device> device(String name, _Clock clock, {bool fileSync = true}) async {
    final db = AppDatabase(NativeDatabase(File('${dir.path}/$name.db')));
    open.add(db);
    await ProfileStore(db).ensureFirstProfile();
    return Device(db, server, dir, name, clock, fileSync: fileSync);
  }

  /// A and B sync one workspace (A started with a recovery key).
  Future<(Device, Device)> pair({bool fileSync = true}) async {
    final a = await device('a', _Clock(_when), fileSync: fileSync);
    final offer = await a.sync.offerRecoveryKey();
    final (p1, p2) = offer.check;
    expect((await a.sync.startWithRecoveryKey((offer.words[p1 - 1], offer.words[p2 - 1]))).problem, isNull);
    final b = await device('b', _Clock(_when), fileSync: fileSync);
    expect((await b.sync.join(JoinChoice.mergeThisDevice, recoveryKey: offer.words.join(' '))).problem, isNull);
    return (a, b);
  }

  test('sent: the entry, the content and the revisions reach the other device; without file sync the drawing is on another device', () async {
    final (a, b) = await pair(fileSync: false);
    final id = ok(await a.sketches.create('Floor plan'));
    ok(await a.sketches.save(id, skch(id, 2)));
    final r = await a.sync.syncNow();
    expect(r.withheld, 0, reason: 'nothing of a sketch is held back any more');
    expect((await a.sync.status()).pending, 0);
    await b.sync.syncNow();
    final entry = (await DriftDocumentQueries(b.db).document(id))!;
    expect((entry.title, entry.body.kind.name), ('Floor plan', 'sketch'));
    expect((await b.sketch(id)).skch, (await a.sketch(id)).skch);
    expect((await b.revisions(id)).map((x) => x.id).toSet(), (await a.revisions(id)).map((x) => x.id).toSet());
    final there = (await b.sketches.sketch(id))!;
    expect((there.version, there.file, there.bytes), ((await a.sketch(id)).version, AttachmentAvailability.elsewhere, null),
        reason: 'the file is not here yet');
    expect((await b.sketches.revisions(id)).map((v) => v.sketchVersion), [2, 1]);
  });

  test('a sketch made before the update (its rows kept local) goes at the next sync', () async {
    final (a, b) = await pair();
    final id = ok(await a.sketches.create('Old'));
    await a.db.customStatement("UPDATE outbox SET status = 'local' WHERE entity_type IN ('sketch', 'sketchRevision', 'document', 'documentRevision')");
    expect((await a.sync.status()).pending, 0, reason: 'as S5-3 left it');
    await a.sync.syncNow();
    await b.sync.syncNow();
    expect((await b.sketch(id)).skch, (await a.sketch(id)).skch);
    expect(await DriftDocumentQueries(b.db).document(id), isNotNull);
  });

  test('S5-5a: a sketch\'s links and pins reach the other device, and open the sketch there', () async {
    final (a, b) = await pair();
    final id = ok(await a.sketches.create('Plan'));
    final task = ok(await DriftTaskService(a.db, a.gw).create('Call the bank'));
    ok(await a.docs.link(id, DocumentItemType.task, task));
    final day = LocalDate(2026, 12, 21);
    ok(await a.docs.pin(id, SchedulePointInput.at(day, TimeOfDayValue(9, 0), 'UTC'), SchedulePointInput.at(day, TimeOfDayValue(10, 0), 'UTC')));
    await a.sync.syncNow();
    expect((await a.sync.status()).pending, 0);
    await b.sync.syncNow();
    expect([for (final x in await DriftDocumentQueries(b.db).linksOf(id)) x.itemId], [task]);
    expect([for (final p in await b.db.select(b.db.documentPins).get()) p.documentId], [id]);
    expect((await b.sketches.sketch(id))!.file, AttachmentAvailability.here, reason: 'the drawing came too');
    expect(isSketchRecord('document', (await recordKindByName['document']!.readOne(b.db, id))!), isTrue);
  });

  group('both devices change one sketch', () {
    /// Both have sketch [id] and its file; A saves 1 shape, then B (later) 2.
    Future<(Device, Device, String, String, String)> bothSave() async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      await b.sync.syncNow();
      expect((await b.sketches.sketch(id))!.file, AttachmentAvailability.here, reason: 'the drawing came with its record');
      a.clock.t = _when.add(const Duration(minutes: 1));
      ok(await a.sketches.save(id, skch(id, 1), reason: SketchSaveReason.autosave));
      b.clock.t = _when.add(const Duration(minutes: 2));
      ok(await b.sketches.save(id, skch(id, 2), reason: SketchSaveReason.autosave));
      final fromA = (await a.sketch(id)).skch, fromB = (await b.sketch(id)).skch;
      await a.sync.syncNow();
      await b.sync.syncNow(); // B merges
      await a.sync.syncNow(); // A takes the merge
      return (a, b, id, fromA, fromB);
    }

    test('the newer drawing stays, whole, on both; the other is a conflict revision on both', () async {
      final (a, b, id, fromA, fromB) = await bothSave();
      final shownB = await b.sketch(id), shownA = await a.sketch(id);
      expect(shownB.skch, fromB, reason: 'B saved later');
      expect((shownA.skch, shownA.skchSize, shownA.assets, shownA.version), (shownB.skch, shownB.skchSize, shownB.assets, shownB.version),
          reason: 'the same drawing on both, never mixed');
      for (final d in [a, b]) {
        final conflicts = [for (final r in await d.revisions(id)) if (r.reason == 'conflict') r];
        expect(conflicts.map((r) => r.skch), [fromA], reason: 'one conflict copy, of the drawing that gave way');
        final all = (await d.revisions(id)).map((r) => r.skch).toSet();
        expect(all, containsAll([fromA, fromB]), reason: 'both saves are revisions');
      }
      expect(await sketchFileHashes(a.db), contains(fromA), reason: 'its file stays while the copy names it');
      final item = (await b.sync.reviews()).single;
      expect((item.recordKind, item.recordId, item.field, item.reason, item.title, item.kept, item.other, item.canTakeOther),
          ('sketch', id, '*', SyncReviewKind.changedOnBoth, 'Plan', '', '', true));
    });

    test('the conflict copy is numbered as the drawing it gave way to; a damaged other value cannot be taken', () async {
      final (_, b, id, _, _) = await bothSave();
      final copy = (await b.revisions(id)).singleWhere((r) => r.reason == 'conflict');
      expect(copy.sketchVersion, (await b.sketch(id)).version);
      final item = (await b.sync.reviews()).single;
      await (b.db.update(b.db.syncReviews)..where((r) => r.id.equals(item.id)))
          .write(const SyncReviewsCompanion(other: Value('{"skch":"","skchSize":0,"assets":"[]"}')));
      final before = await b.sketch(id);
      expect((await b.sync.resolveReview(item.id, takeOther: true)).problem, isNotNull);
      expect((await b.sketch(id)).skch, before.skch, reason: 'nothing changed');
    });

    test('deleted for good on one device, changed on the other: no conflict copy names no file', () async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      await b.sync.syncNow();
      a.clock.t = _when.add(const Duration(minutes: 1));
      ok(await a.docs.trash(id));
      ok(await DriftShelfService(a.db, a.gw).purge(ShelfKind.document, id));
      b.clock.t = _when.add(const Duration(minutes: 2));
      ok(await b.sketches.save(id, skch(id, 3)));
      await a.sync.syncNow();
      await b.sync.syncNow();
      final rows = await b.revisions(id);
      expect(rows.where((r) => r.deletedAt == null && r.skch.isEmpty), isEmpty, reason: 'every live revision names a file');
      for (final k in ['sketch', 'sketchRevision']) {
        for (final row in await recordKindByName[k]!.readAll(b.db)) {
          expect(sketchRowError(k, row), isNull, reason: '$k ${row['id']} is as a command writes it');
        }
      }
    });

    test('a conflict copy is never trimmed, even as the oldest of many autosaves', () async {
      final (_, b, id, fromA, _) = await bothSave();
      final trim = DriftSketchService(b.db, b.gw, files: b.files, clock: b.clock, retention: const SketchRetention(keepAutosaves: 1));
      for (var i = 3; i < 8; i++) {
        b.clock.t = _when.add(Duration(minutes: 10 + i));
        ok(await trim.save(id, skch(id, i), reason: SketchSaveReason.autosave));
      }
      final live = [for (final r in await b.revisions(id)) if (r.deletedAt == null) r];
      expect(live.where((r) => r.reason == 'conflict').map((r) => r.skch), [fromA]);
      expect(live.where((r) => r.reason == 'autosave'), hasLength(2), reason: 'the newest, and one kept');
    });

    test('"take the other": the other drawing again, as a restore, on both devices; keeping closes it', () async {
      final (a, b, id, fromA, _) = await bothSave();
      final item = (await b.sync.reviews()).single;
      expect((await b.sync.resolveReview(item.id, takeOther: true)).problem, isNull);
      expect((await b.sketch(id)).skch, fromA);
      final restore = (await b.revisions(id)).where((r) => r.reason == 'restore').single;
      expect((restore.skch, restore.sketchVersion), (fromA, (await b.sketch(id)).version));
      await b.sync.syncNow();
      await a.sync.syncNow();
      expect((await a.sketch(id)).skch, fromA);
      expect((await a.revisions(id)).where((r) => r.reason == 'restore').map((r) => r.id), [restore.id]);
      expect(await b.sync.reviews(), isEmpty);
    });
  });

  test('history: a trimmed autosave and a sketch deleted for good reach the other device', () async {
    final (a, b) = await pair();
    final trim = DriftSketchService(a.db, a.gw, files: a.files, clock: a.clock, retention: const SketchRetention(keepAutosaves: 1));
    final id = ok(await trim.create('Plan'));
    for (var i = 1; i < 5; i++) {
      a.clock.t = _when.add(Duration(minutes: i));
      ok(await trim.save(id, skch(id, i), reason: SketchSaveReason.autosave));
    }
    await a.sync.syncNow();
    await b.sync.syncNow();
    int live(List<SketchRevisionRow> rs) => rs.where((r) => r.deletedAt == null).length;
    expect(live(await b.revisions(id)), live(await a.revisions(id)));
    expect((await b.revisions(id)).where((r) => r.deletedAt != null).every((r) => r.skch.isEmpty), isTrue, reason: 'a trimmed one names no file there either');
    // Deleted for good on A: blank on B too.
    ok(await a.docs.trash(id));
    ok(await DriftShelfService(a.db, a.gw).purge(ShelfKind.document, id));
    await a.sync.syncNow();
    await b.sync.syncNow();
    final gone = await b.sketch(id);
    expect((gone.skch, gone.deletedAt != null), ('', true));
    expect(await sketchFileHashes(b.db), isEmpty);
  });

  test('personal: a sketch never moves into a space; the assistant never reads it, named or found', () async {
    final (a, _) = await pair();
    final id = ok(await a.sketches.create('Secret plan'));
    for (final k in ['sketch', 'sketchRevision']) {
      expect(kindClasses[k], DataClassification.confidential, reason: k);
    }
    expect(isSketchRecord('document', (await recordKindByName['document']!.readOne(a.db, id))!), isTrue);
    final text = ok(await a.docs.create('Secret notes'));
    expect(isSketchRecord('document', (await recordKindByName['document']!.readOne(a.db, text))!), isFalse);
    expect((await moveSetOf(a.db, 'document', id)).blocker, 'a sketch stays personal');
    expect((await moveSetOf(a.db, 'document', text)).blocker, isNull, reason: 'a text document still moves');
    final ai = DriftAiContextBuilder(a.db);
    final named = await ai.build(const AiContextRequest(purpose: AiPurpose.askDocument).copyWithNamed([RecordRef('document', id), RecordRef('sketch', id)]));
    expect(named.items, isEmpty);
    final found = await ai.build(const AiContextRequest(purpose: AiPurpose.chat, query: 'secret'));
    expect(found.items.map((i) => i.ref.id), isNot(contains(id)));
    expect(found.items.map((i) => i.ref.id), contains(text), reason: 'the search works; only the sketch is left out');
  });

  test('untrusted: a pulled sketch row that names its file wrongly is not taken; it is a review item', () async {
    final (a, b) = await pair();
    final id = ok(await a.sketches.create('Plan'));
    await a.db.customStatement("UPDATE sketch_documents SET skch = 'md5:abc', version = version + 1 WHERE id = ?", [id]);
    await a.db.into(a.db.outbox).insert(OutboxCompanion.insert(
        operationId: 'forged',
        entityId: id,
        entityType: 'sketch',
        workspaceId: (await a.sketch(id)).workspaceId,
        actorId: 'x',
        operationType: 'update',
        payload: '{}',
        createdAt: DateTime.now()));
    await a.sync.syncNow();
    await b.sync.syncNow();
    expect(await b.db.select(b.db.sketchDocuments).get(), isEmpty, reason: 'not stored');
    expect((await b.sync.reviews()).where((r) => r.reason == SyncReviewKind.unreadable), isNotEmpty);
  });

  test('untrusted: a pulled revision of no sketch is a review item, and the sync goes on', () async {
    final (a, b) = await pair();
    final id = ok(await a.sketches.create('Plan'));
    final rev = (await a.revisions(id)).single;
    // Its sketch id dropped, as a damaged or forged copy would have it.
    final sealer = await RecordSealer.of((await a.sync.keyring.keyOf(rev.workspaceId))!);
    final sid = await sealer.serverId('sketchRevision', rev.id);
    final row = rev.toJson()..remove('sketchId');
    await a.remote.push(rev.workspaceId, 'a', [
      RecordPush(
          id: sid,
          base: null,
          version: 1,
          deleted: false,
          sealed: await sealer.seal(sid, 1, {'kind': 'sketchRevision', 'id': rev.id, 'schemaVersion': AppDatabase.recordSchemaVersion, 'row': row}),
          operationId: 'forged-rev'),
    ], keyId: sealer.keyId);
    final r = await b.sync.syncNow();
    expect(r.outcome, isNot(SyncOutcome.failed));
    expect(await b.db.select(b.db.sketchRevisions).get(), isEmpty);
    expect((await b.sync.reviews()).where((x) => x.reason == SyncReviewKind.unreadable), isNotEmpty);
  });
  // S5-4b (ADR-0159): the files, sealed, files first.
  group('files', () {
    /// A PNG that is only its header (the engine's checks need no more).
    Uint8List png(int w, int h, [int tag = 0]) {
      final b = ByteData(33);
      for (final (i, v) in [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A].indexed) {
        b.setUint8(i, v);
      }
      b.setUint32(8, 13);
      for (final (i, v) in 'IHDR'.codeUnits.indexed) {
        b.setUint8(12 + i, v);
      }
      b.setUint32(16, w);
      b.setUint32(20, h);
      b.setUint8(24, 8);
      b.setUint8(32, tag);
      return b.buffer.asUint8List();
    }

    /// A drawing of [id] showing [image] (its bytes not in the file).
    Uint8List withImage(String id, Uint8List image) {
      final a = se.importImage(image).asset!;
      final scene = se.Scene(
        layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: const ['i1'])],
        elements: {'i1': se.ImageElement(id: 'i1', asset: a.ref, width: 10, height: 10)},
      );
      final d = se.SketchDocument(id: id, title: 'x', createdAt: _when, updatedAt: _when, scene: scene, assets: se.AssetStore.empty.put(a));
      return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
    }

    String idOf(Uint8List image) => se.importImage(image).asset!.ref.id;

    test('the drawing shown and its image come with the records; an older revision when it is opened', () async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      final p = png(40, 30);
      ok(await a.sketches.save(id, withImage(id, p), assets: [idOf(p)], newAssets: {idOf(p): p}));
      final first = (await a.revisions(id)).singleWhere((r) => r.sketchVersion == 1);
      final r = await a.sync.syncNow();
      expect(r.filesUp, 3, reason: 'the first drawing, the second, the image');
      final pulled = await b.sync.syncNow();
      expect(pulled.filesDown, 2, reason: 'the drawing shown and its image; not the older revision');
      final there = (await b.sketches.sketch(id))!;
      expect(there.file, AttachmentAvailability.here);
      expect(there.bytes, orderedEquals((await a.sketches.sketch(id))!.bytes!));
      expect((await b.sketches.images([idOf(p)]))[idOf(p)], orderedEquals(p));
      expect((await b.files.availability(first.skch)), AttachmentAvailability.elsewhere, reason: 'an older revision waits');
      expect(await b.sketches.revisionContent(first.id), isNotNull, reason: 'taken when it is opened');
      expect((await b.files.availability(first.skch)), AttachmentAvailability.here);
    });

    test('a file not taken at the sync is taken when the sketch opens; an image of an older drawing when it is shown', () async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      final p = png(40, 30);
      ok(await a.sketches.save(id, withImage(id, p), assets: [idOf(p)], newAssets: {idOf(p): p}));
      a.clock.t = _when.add(const Duration(minutes: 1));
      ok(await a.sketches.save(id, skch(id, 2)));
      await a.sync.syncNow();
      // The files cannot be reached while B syncs: the records come, the files not.
      server.filesUnavailable = true;
      final r = await b.sync.syncNow();
      expect((r.outcome, r.filesDown), (SyncOutcome.upToDate, 0));
      expect(r.filesMissing, greaterThan(0), reason: 'said in the report');
      expect(await b.sketches.revisionContent((await b.revisions(id)).first.id), isNull, reason: 'out of reach: nothing, no error');
      server.filesUnavailable = false;
      expect((await b.sketches.sketch(id))!.file, AttachmentAvailability.here, reason: 'taken when it opens');
      expect(await b.files.availability(idOf(p)), AttachmentAvailability.elsewhere, reason: 'the drawing shown has no image');
      expect((await b.sketches.images([idOf(p)]))[idOf(p)], orderedEquals(p), reason: 'the older drawing\'s image, when shown');
      expect((await b.sync.syncNow()).filesDown, 0, reason: 'what is here is not taken again');
    });

    test('S5-4c: "Delete my data from the server" takes the files too, before the workspace', () async {
      final (a, _) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      expect(server.fileDump(ws), isNotEmpty);
      expect((await a.sync.deleteServerData()).problem, isNull);
      expect(server.fileDump(ws), isEmpty);
    });

    test('upload: a file not on this device is passed over, and the ones after it still go', () async {
      final (a, _) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      final ws = (await a.sketch(id)).workspaceId;
      final sealer = await RecordSealer.of((await a.sync.keyring.keyOf(ws))!);
      final up = SketchFileSync(remote: a.remote, store: a.files, sealer: sealer, workspaceId: ws);
      final here = (await a.sketch(id)).skch;
      await up.upload(['sha256:${'0' * 64}', here]);
      expect(server.fileDump(ws).keys, contains(await sealer.fileId(here)));
      expect(up.counts.up, 1);
    });

    test('the server holds only sealed bytes, under ids that are not the content hashes', () async {
      final (a, _) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      ok(await a.sketches.save(id, skch(id, 3)));
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      final stored = server.fileDump(ws);
      expect(stored, hasLength(2));
      final hashes = await sketchFileHashes(a.db);
      for (final h in hashes) {
        expect(stored.keys, isNot(contains(h.substring(7))), reason: 'the id is keyed, not the hash');
        final clear = (await a.files.open(h)).bytes!;
        for (final sealed in stored.values) {
          expect(_contains(sealed, clear.sublist(0, 16)), isFalse, reason: 'no plain bytes on the server');
        }
      }
    });

    test('files first: when the files cannot be put, the sketch waits and everything else goes; the next sync sends it', () async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      final task = ok(await DriftTaskService(a.db, a.gw).create('Call the bank'));
      server.filesUnavailable = true;
      final r = await a.sync.syncNow();
      expect(r.outcome, SyncOutcome.offline);
      expect(r.detail, startsWith('files'));
      expect((await a.sync.status()).pending, greaterThan(0), reason: 'the sketch is still to send');
      await b.sync.syncNow();
      expect(await b.db.select(b.db.sketchDocuments).get(), isEmpty, reason: 'no sketch record without its file');
      expect(await recordKindByName['task']!.readOne(b.db, task), isNotNull, reason: 'a task never waits for a drawing');
      server.filesUnavailable = false;
      await a.sync.syncNow();
      await b.sync.syncNow();
      expect((await b.sketches.sketch(id))!.file, AttachmentAvailability.here);
    });

    test('an image shown by many saves and sketches is sent once', () async {
      final (a, _) = await pair();
      final p = png(40, 30);
      final one = ok(await a.sketches.create('One'));
      ok(await a.sketches.save(one, withImage(one, p), assets: [idOf(p)], newAssets: {idOf(p): p}));
      expect((await a.sync.syncNow()).filesUp, 3);
      a.clock.t = _when.add(const Duration(minutes: 1));
      ok(await a.sketches.save(one, withImage(one, p), assets: [idOf(p)], reason: SketchSaveReason.autosave).then((r) async =>
          r is CommandFailure ? await a.sketches.save(one, skch(one, 1), assets: const []) : r));
      final two = ok(await a.sketches.create('Two'));
      ok(await a.sketches.save(two, withImage(two, p), assets: [idOf(p)], newAssets: {idOf(p): p}));
      final r = await a.sync.syncNow();
      expect(r.filesUp, 3, reason: 'two new drawings of Two and one of One; the image is there already');
    });

    test('a file damaged on the server is not kept; the sketch waits for it and the sync goes on', () async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      for (final fid in server.fileDump(ws).keys) {
        server.tamperFile(ws, fid);
      }
      final r = await b.sync.syncNow();
      expect(r.outcome, SyncOutcome.upToDate);
      expect(r.filesMissing, 1);
      expect((await b.sketches.sketch(id))!.file, AttachmentAvailability.elsewhere);
    });

    test('a file the server has not (a sketch sent before files synced): elsewhere, and the sync goes on', () async {
      final (a, b) = await pair(fileSync: false);
      final id = ok(await a.sketches.create('Old'));
      await a.sync.syncNow();
      final withFiles = DriftSyncService(
          db: b.db, gateway: b.gw, remote: b.remote, keyring: b.sync.keyring, files: b.remote, fileStore: b.files);
      final r = await withFiles.syncNow();
      expect((r.outcome, r.filesMissing), (SyncOutcome.upToDate, 1));
      expect(await b.db.select(b.db.sketchDocuments).get(), hasLength(1), reason: 'the record is there');
      expect((await b.files.availability((await b.sketch(id)).skch)), AttachmentAvailability.elsewhere);
    });
  });

  // S5-4d (ADR-0161): what the server says of files, the room they take, and
  // the files no record names any more.
  group('room and cleaning', () {
    int bytesOf(Map<String, Uint8List> files) => files.values.fold(0, (n, b) => n + b.length);
    // After the syncs of pair() (on the real clock), so the first look is due.
    // In whole seconds, as the store keeps times (so 30 days is exactly that).
    final t0 = DateTime.fromMillisecondsSinceEpoch((DateTime.now().millisecondsSinceEpoch ~/ 1000 + 2 * 86400) * 1000, isUtc: true);
    Future<List<SyncFileOrphanRow>> orphans(Device d) => d.db.select(d.db.syncFileOrphans).get();

    test('no room on the server: said; the sketch waits here, the rest goes; said until a sync puts it', () async {
      final (a, b) = await pair();
      final task = ok(await DriftTaskService(a.db, a.gw).create('Call the bank'));
      final id = ok(await a.sketches.create('Plan'));
      server.fileQuotaBytes = 0;
      Future<DateTime?> checkedAt() async => (await a.db.select(a.db.syncState).getSingle()).filesCheckedAt;
      final checked = await checkedAt();
      a.syncTime = t0; // a day after the last look: one would be due
      final r = await a.sync.syncNow();
      expect(r.outcome, SyncOutcome.failed);
      expect(r.filesProblem, SyncFilesProblem.noRoom);
      final s = await a.sync.status();
      expect(s.filesProblem, SyncFilesProblem.noRoom);
      expect(s.pending, greaterThan(0), reason: 'the sketch is still to send');
      expect(await checkedAt(), checked, reason: 'nothing is counted or cleaned while a sketch waits');
      expect((await a.sketches.sketch(id))!.file, AttachmentAvailability.here, reason: 'kept on this device');
      await b.sync.syncNow();
      expect(await recordKindByName['task']!.readOne(b.db, task), isNotNull, reason: 'a task never waits for a drawing');
      expect(await b.db.select(b.db.sketchDocuments).get(), isEmpty);
      // A sync that does not reach the files says nothing new of them.
      server.unavailable = true;
      expect((await a.sync.syncNow()).outcome, SyncOutcome.offline);
      expect((await a.sync.status()).filesProblem, SyncFilesProblem.noRoom, reason: 'still said');
      server.unavailable = false;
      server.fileQuotaBytes = null;
      final again = await a.sync.syncNow();
      expect(again.outcome, SyncOutcome.upToDate);
      expect(again.filesProblem, isNull);
      expect((await a.sync.status()).filesProblem, isNull, reason: 'no longer said');
      await b.sync.syncNow();
      expect((await b.sketches.sketch(id))!.file, AttachmentAvailability.here);
    });

    test('files out of reach, or refused: each said as such', () async {
      final (a, _) = await pair();
      ok(await a.sketches.create('Plan'));
      server.filesUnavailable = true;
      expect((await a.sync.syncNow()).filesProblem, SyncFilesProblem.unreachable);
      expect((await a.sync.status()).filesProblem, SyncFilesProblem.unreachable);
      server.filesUnavailable = false;
      server.filesRefused = true;
      expect((await a.sync.syncNow()).filesProblem, SyncFilesProblem.failed);
      expect((await a.sync.status()).filesProblem, SyncFilesProblem.failed);
    });

    test('the room the files take is counted after a full sync; not where files do not sync', () async {
      final (a, _) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      ok(await a.sketches.save(id, skch(id, 3)));
      expect((await a.sync.status()).filesBytes, 0, reason: 'counted when sync started');
      a.syncTime = t0;
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      expect((await a.sync.status()).filesBytes, bytesOf(server.fileDump(ws)));
      expect(bytesOf(server.fileDump(ws)), greaterThan(0));
      final plain = DriftSyncService(db: a.db, gateway: a.gw, remote: a.remote, keyring: a.sync.keyring);
      expect((await plain.status()).filesBytes, isNull);
    });

    test('a file no record names: noted, kept for the grace (a late push may name it), then removed', () async {
      final (a, _) = await pair();
      a.syncTime = t0;
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      final before = server.fileDump(ws).keys.toSet();
      expect(before, hasLength(1));
      expect(await orphans(a), isEmpty, reason: 'named');
      ok(await a.docs.trash(id));
      ok(await DriftShelfService(a.db, a.gw).purge(ShelfKind.document, id));
      a.syncTime = t0.add(const Duration(days: 1));
      await a.sync.syncNow();
      expect(server.fileDump(ws).keys.toSet(), before, reason: 'kept for now');
      expect((await orphans(a)).map((o) => o.fileId).toSet(), before);
      a.syncTime = t0.add(const Duration(days: 30));
      await a.sync.syncNow();
      expect(server.fileDump(ws).keys.toSet(), before, reason: 'noted 29 days ago');
      a.syncTime = t0.add(const Duration(days: 31));
      await a.sync.syncNow();
      expect(server.fileDump(ws), isEmpty);
      expect(await orphans(a), isEmpty);
      expect((await a.sync.status()).filesBytes, 0);
    });

    test('looked at once a day', () async {
      final (a, _) = await pair();
      a.syncTime = t0;
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      ok(await a.docs.trash(id));
      ok(await DriftShelfService(a.db, a.gw).purge(ShelfKind.document, id));
      a.syncTime = t0.add(const Duration(hours: 23));
      await a.sync.syncNow();
      expect(await orphans(a), isEmpty, reason: 'looked at less than a day ago');
      a.syncTime = t0.add(const Duration(days: 1));
      await a.sync.syncNow();
      expect(await orphans(a), hasLength(1));
    });

    test('a clock set back: the looking goes on, and an orphan noted "in the future" is noted again now', () async {
      final (a, _) = await pair();
      a.syncTime = t0;
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      ok(await a.docs.trash(id));
      ok(await DriftShelfService(a.db, a.gw).purge(ShelfKind.document, id));
      final later = t0.add(const Duration(days: 400));
      await (a.db.update(a.db.syncState)..where((s) => s.workspaceId.equals(ws))).write(SyncStateCompanion(filesCheckedAt: Value(later)));
      await a.db.into(a.db.syncFileOrphans).insert(
          SyncFileOrphansCompanion.insert(workspaceId: ws, fileId: server.fileDump(ws).keys.single, firstSeen: later));
      a.syncTime = t0.add(const Duration(hours: 1));
      await a.sync.syncNow();
      expect(t0.add(const Duration(hours: 1)).difference((await orphans(a)).single.firstSeen).inSeconds, 0, reason: 'noted again now');
      expect(server.fileDump(ws), hasLength(1), reason: 'kept for the grace from now');
    });

    test('a noted file named again, or no longer on the server, is not an orphan any more', () async {
      final (a, _) = await pair();
      a.syncTime = t0;
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      final ws = (await a.sketch(id)).workspaceId;
      final named = server.fileDump(ws).keys.single;
      final long = t0.subtract(const Duration(days: 60));
      for (final f in [named, 'f' * 64]) {
        await a.db.into(a.db.syncFileOrphans).insert(SyncFileOrphansCompanion.insert(workspaceId: ws, fileId: f, firstSeen: long));
      }
      a.syncTime = t0.add(const Duration(days: 1));
      await a.sync.syncNow();
      expect(server.fileDump(ws).keys, [named], reason: 'a file a record names is never removed');
      expect(await orphans(a), isEmpty);
    });
  });
}

extension on AiContextRequest {
  AiContextRequest copyWithNamed(List<RecordRef> named) => AiContextRequest(purpose: purpose, named: named, query: query);
}

/// Whether [needle] is somewhere in [hay].
bool _contains(List<int> hay, List<int> needle) {
  outer:
  for (var i = 0; i + needle.length <= hay.length; i++) {
    for (var j = 0; j < needle.length; j++) {
      if (hay[i + j] != needle[j]) continue outer;
    }
    return true;
  }
  return false;
}
