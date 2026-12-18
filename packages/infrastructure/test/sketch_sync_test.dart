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
  Device(this.db, MemoryRemoteServer server, Directory dir, String name, this.clock)
      : gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db)),
        remote = MemoryRemoteGateway(server, accountId: 'acc') {
    files = DriftAttachmentService(db, folder: Directory('${dir.path}/$name.files'), keys: MemoryKeys()('k-$name'));
    sketches = DriftSketchService(db, gw, files: files, clock: clock, deviceId: name);
    docs = DriftDocumentService(db, gw);
    sync = DriftSyncService(db: db, gateway: gw, remote: remote, keyring: WorkspaceKeyring(MemoryKeys().call));
  }
  final AppDatabase db;
  final DriftCommandGateway gw;
  final MemoryRemoteGateway remote;
  final _Clock clock;
  late final DriftAttachmentService files;
  late final DriftSketchService sketches;
  late final DriftDocumentService docs;
  late final DriftSyncService sync;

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

  Future<Device> device(String name, _Clock clock) async {
    final db = AppDatabase(NativeDatabase(File('${dir.path}/$name.db')));
    open.add(db);
    await ProfileStore(db).ensureFirstProfile();
    return Device(db, server, dir, name, clock);
  }

  /// A and B sync one workspace (A started with a recovery key).
  Future<(Device, Device)> pair() async {
    final a = await device('a', _Clock(_when));
    final offer = await a.sync.offerRecoveryKey();
    final (p1, p2) = offer.check;
    expect((await a.sync.startWithRecoveryKey((offer.words[p1 - 1], offer.words[p2 - 1]))).problem, isNull);
    final b = await device('b', _Clock(_when));
    expect((await b.sync.join(JoinChoice.mergeThisDevice, recoveryKey: offer.words.join(' '))).problem, isNull);
    return (a, b);
  }

  /// [b] holds the files [a] has for sketch [id] (as S5-4b will bring them).
  Future<void> copyFiles(Device a, Device b, String id) async {
    for (final h in await sketchFileHashes(a.db)) {
      final c = await a.files.open(h);
      if (c.bytes != null) await b.files.add(c.bytes!, name: 'sketch.skch', mime: 'application/x-lifeflow-sketch');
    }
  }

  test('sent: the entry, the content and the revisions reach the other device; there the drawing is on another device', () async {
    final (a, b) = await pair();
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

  group('both devices change one sketch', () {
    /// Both have sketch [id] and its file; A saves 1 shape, then B (later) 2.
    Future<(Device, Device, String, String, String)> bothSave() async {
      final (a, b) = await pair();
      final id = ok(await a.sketches.create('Plan'));
      await a.sync.syncNow();
      await b.sync.syncNow();
      await copyFiles(a, b, id);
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
      await copyFiles(a, b, id);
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
}

extension on AiContextRequest {
  AiContextRequest copyWithNamed(List<RecordRef> named) => AiContextRequest(purpose: purpose, named: named, query: query);
}
