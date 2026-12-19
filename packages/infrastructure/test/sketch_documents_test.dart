// S5-2 (ADR-0150): sketches, their content and their catalog entry.
//   create     an entry (a document of kind sketch, no drawing in its body) with
//              its content row, its first revision and its file, in one command;
//              in a folder, under a document; a title is needed
//   save       a new revision with the new file; nothing changed, a file that
//              is not a sketch of this id, one with images: refused
//   history    every save is a revision; a restore makes an old one current
//   local      nothing of a sketch is ever sent: its rows are Restricted, so
//              the outbox rows are marked local; it takes no links, pins or move
//              into a space
//   lifecycle  trash keeps the content and the files; restore brings it back;
//              delete for good blanks the content and frees the files
//   files      the sweep keeps what a sketch (or one of its revisions) names
//              and takes what nobody names; an export carries them
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show BlockType, DataClassification, DocBlock, DocumentBody, DocumentKind, TextRun, cloudSyncAllowed;
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:test/test.dart';

import 'profile_harness.dart';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r, [String? why]) {
  expect(r, isA<CommandFailure>(), reason: '$r');
  if (why != null) expect((r as CommandFailure).reason, contains(why));
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory base;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftAttachmentService files;
  late DriftSketchService sketches;
  late DriftDocumentService docs;
  late DriftDocumentQueries q;
  var now = DateTime.now();

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_sketch_');
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    now = DateTime.now();
    files = DriftAttachmentService(db, folder: Directory('${base.path}/p1.files'), keys: MemoryKeys()('k'), now: () => now);
    sketches = DriftSketchService(db, gw, files: files, deviceId: 'windows');
    docs = DriftDocumentService(db, gw);
    q = DriftDocumentQueries(db);
  });
  tearDown(() async {
    await db.close();
    base.deleteSync(recursive: true);
  });

  final when = DateTime.utc(2026, 12, 16, 9);

  /// A sketch file of [id] with [shapes] rectangles (a different drawing for each count).
  Uint8List skch(String id, {int shapes = 0}) {
    final ids = [for (var i = 0; i < shapes; i++) 's$i'];
    final scene = se.Scene(
      layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: ids)],
      elements: {for (final e in ids) e: se.ShapeElement(id: e, kind: se.ShapeKind.rectangle, width: 5, height: 5)},
    );
    final d = se.SketchDocument(id: id, title: 'x', createdAt: when, updatedAt: when, scene: scene);
    return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
  }

  test('a new sketch: an entry without a drawing, its content, its first revision and its file, in one command', () async {
    final r = await sketches.create(' Floor plan ');
    final id = ok(r);
    final entry = (await q.document(id))!;
    expect((entry.title, entry.body.kind), ('Floor plan', DocumentKind.sketch));
    expect(entry.body.encode(), DocumentBody.sketch(entry.body.blocks.single.id).encode(), reason: 'no drawing in the body');
    final row = await (db.select(db.sketchDocuments)).getSingle();
    expect((row.id, row.version, row.assets), (id, 1, '[]'));
    expect(row.skch, startsWith('sha256:'));
    final revs = await sketches.revisions(id);
    expect([for (final v in revs) (v.sketchVersion, v.reason, v.deviceId)], [(1, SketchRevisionReason.save, 'windows')]);
    final content = (await sketches.sketch(id))!;
    expect((content.title, content.version, content.file, content.isTrashed), ('Floor plan', 1, AttachmentAvailability.here, false));
    final doc = se.decodeDocumentBinary(content.bytes!);
    expect(doc.id, id, reason: 'the editor gets the host id');
    expect(doc.scene.elements, isEmpty);
    expect((await q.watchTree().first).single.kind, DocumentKind.sketch);
  });

  test('in a folder, under a document; a title is needed', () async {
    final f = ok(await docs.createFolder('Work'));
    ok(await sketches.create('In folder', folderId: f));
    final parent = ok(await docs.create('Notes'));
    final under = ok(await sketches.create('Under', parentId: parent));
    final tree = {for (final n in await q.watchTree().first) n.title: (n.folderId, n.parentId)};
    expect(tree['In folder'], (f, null));
    expect(tree['Under'], (null, parent));
    expect((await sketches.sketch(under))!.title, 'Under');
    refused(await sketches.create('  '));
    expect(await db.select(db.sketchDocuments).get(), hasLength(2), reason: 'a refused title made nothing');
  });

  test('a save is a new revision with the new file; the entry is not touched', () async {
    final id = ok(await sketches.create('Plan'));
    final entryBefore = (await q.document(id))!;
    final bytes = skch(id, shapes: 2);
    ok(await sketches.save(id, bytes));
    final c = (await sketches.sketch(id))!;
    expect(c.version, 2);
    expect(c.bytes, orderedEquals(bytes));
    ok(await sketches.save(id, skch(id, shapes: 3), reason: SketchSaveReason.autosave));
    final revs = await sketches.revisions(id);
    expect([for (final v in revs) (v.sketchVersion, v.reason)],
        [(3, SketchRevisionReason.autosave), (2, SketchRevisionReason.save), (1, SketchRevisionReason.save)], reason: 'newest first');
    final entryAfter = (await q.document(id))!;
    expect((entryAfter.version, entryAfter.body.encode()), (entryBefore.version, entryBefore.body.encode()));
  });

  test('changes(): fires for a create, a save and a restore, which do not touch the entry; not for a refused save', () async {
    var n = 0;
    final sub = sketches.changes().listen((_) => n++);
    addTearDown(sub.cancel);
    Future<int> fired(Future<Object?> Function() act) async {
      final before = n;
      await act();
      await Future<void>.delayed(const Duration(milliseconds: 50));
      return n - before;
    }

    late String id;
    expect(await fired(() async => id = ok(await sketches.create('Plan'))), greaterThan(0), reason: 'create');
    final entryVersion = (await q.document(id))!.version;
    expect(await fired(() => sketches.save(id, skch(id, shapes: 1))), greaterThan(0), reason: 'save');
    expect((await q.document(id))!.version, entryVersion, reason: 'the entry is not touched, so it cannot be the signal');
    final first = (await sketches.revisions(id)).last.id;
    expect(await fired(() => sketches.restoreRevision(id, first)), greaterThan(0), reason: 'restore');
    expect(await fired(() => sketches.save(id, Uint8List.fromList([1, 2, 3]))), 0, reason: 'refused: nothing written');
  });

  test('refused: nothing changed, another sketch\'s file, a file that is not a sketch, images, a missing or trashed sketch', () async {
    final id = ok(await sketches.create('Plan'));
    final other = ok(await sketches.create('Other'));
    final bytes = skch(id, shapes: 1);
    ok(await sketches.save(id, bytes));
    refused(await sketches.save(id, bytes), 'nothing changed');
    refused(await sketches.save(id, skch(other, shapes: 1)), 'another sketch');
    refused(await sketches.save(id, Uint8List.fromList([1, 2, 3])), 'cannot be read');
    refused(await sketches.save(id, Uint8List(0)));
    refused(await sketches.save('missing', bytes), 'not found');
    ok(await docs.trash(id));
    refused(await sketches.save(id, skch(id, shapes: 5)), 'trash');
    expect(await sketches.revisions(id), hasLength(2));
  });

  /// A PNG: a real header (its size) and nothing after it. Enough for the
  /// engine's own checks; [tag] makes the bytes (and so the hash) differ.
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

  /// A sketch file of [id] with one image element showing [image] (its bytes
  /// are not in the file, as the host saves it: `embedAssets: false`).
  Uint8List skchWithImage(String id, Uint8List image) {
    final a = se.importImage(image).asset!;
    final scene = se.Scene(
      layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: const ['i1'])],
      elements: {'i1': se.ImageElement(id: 'i1', asset: a.ref, width: 10, height: 10)},
    );
    final d = se.SketchDocument(id: id, title: 'x', createdAt: when, updatedAt: when, scene: scene, assets: se.AssetStore.empty.put(a));
    return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
  }

  String idOf(Uint8List image) => se.importImage(image).asset!.ref.id;

  test('the store and the Sketch packages name an image alike: the id is the store\'s own hash of the bytes', () {
    for (final b in [png(1, 1), png(40, 30), png(9, 9, 200)]) {
      expect(idOf(b), attachmentHashOf(b));
    }
  });

  test('a save with images: the bytes are kept once in the store, the revision names them, the file holds none (S5-3d)', () async {
    final id = ok(await sketches.create('Plan'));
    final p = png(40, 30);
    final aid = idOf(p);
    ok(await sketches.save(id, skchWithImage(id, p), assets: [aid], newAssets: {aid: p}));
    final row = await db.select(db.sketchDocuments).getSingle();
    expect(jsonDecode(row.assets), [{'hash': aid}]);
    final revs = await db.select(db.sketchRevisions).get();
    expect([for (final r in revs) r.assets].where((a) => a != '[]'), [row.assets], reason: 'the first revision has none, the second names it');
    expect((await files.open(aid)).bytes, orderedEquals(p), reason: 'in the store under the id the Sketch packages gave it');
    expect((await sketches.images([aid, 'sha256:${'0' * 64}', 'not a hash']))[aid], orderedEquals(p));
    expect((await sketches.images([aid, 'sha256:${'0' * 64}', 'not a hash'])).keys, [aid], reason: 'what is not here is left out');
    expect((await sketches.sketch(id))!.bytes!.length, lessThan(2000), reason: 'a file without image bytes');
    // The next save names it again without sending the bytes.
    ok(await sketches.save(id, skch(id, shapes: 1), assets: [aid], reason: SketchSaveReason.autosave));
    expect(jsonDecode((await db.select(db.sketchDocuments).getSingle()).assets), [{'hash': aid}]);
  });

  test('images refused: not an image, not what the id says, not listed, not in the store, too large, too wide, too many, named twice', () async {
    final id = ok(await sketches.create('Plan'));
    final p = png(40, 30);
    final aid = idOf(p);
    final bytes = skchWithImage(id, p);
    refused(await sketches.save(id, bytes, assets: [aid], newAssets: {aid: Uint8List.fromList([1, 2, 3, 4])}), 'cannot be kept');
    final other = idOf(png(5, 5));
    refused(await sketches.save(id, bytes, assets: [other], newAssets: {other: p}), 'not what its id says');
    refused(await sketches.save(id, bytes, assets: const [], newAssets: {aid: p}), 'does not list');
    refused(await sketches.save(id, bytes, assets: [aid]), 'not in the store');
    refused(await sketches.save(id, bytes, assets: ['md5:x']), 'sha256');
    refused(await sketches.save(id, bytes, assets: [aid, aid], newAssets: {aid: p}), 'once');
    final wide = png(8193, 10);
    refused(await sketches.save(id, bytes, assets: ['sha256:${'a' * 64}'], newAssets: {'sha256:${'a' * 64}': wide}), 'cannot be kept');
    final tooMany = [for (var i = 0; i < maxSketchImages + 1; i++) 'sha256:${i.toRadixString(16).padLeft(64, '0')}'];
    refused(await sketches.save(id, bytes, assets: tooMany), 'at most');
    expect(await sketches.revisions(id), hasLength(1), reason: 'nothing was saved');
    expect(await db.select(db.sketchDocuments).getSingle().then((r) => r.assets), '[]');
  });

  test('a drawing that shows an image the store has not: saved, the image stays a placeholder and is not named', () async {
    final id = ok(await sketches.create('Plan'));
    ok(await sketches.save(id, skchWithImage(id, png(20, 20))));
    expect((await db.select(db.sketchDocuments).getSingle()).assets, '[]');
    final d = se.decodeDocumentBinary((await sketches.sketch(id))!.bytes!);
    expect(d.assets.all.single.status, se.AssetStatus.missing);
    expect(se.referencedAssetIds(d.scene), hasLength(1), reason: 'the reference is kept');
  });

  test('an image is read back: decoded with the store as its source, it is whole', () async {
    final id = ok(await sketches.create('Plan'));
    final p = png(40, 30);
    final aid = idOf(p);
    ok(await sketches.save(id, skchWithImage(id, p), assets: [aid], newAssets: {aid: p}));
    final bytes = (await sketches.sketch(id))!.bytes!;
    final map = await sketches.images(se.decodeDocumentBinary(bytes).assets.all.map((a) => a.ref.id));
    final d = se.decodeDocumentBinary(bytes, assetSource: _MapSource(map));
    expect(d.assets[aid]!.status, se.AssetStatus.ok);
    expect(d.assets[aid]!.bytes, orderedEquals(p));
  });
  test('restoring a revision makes it current as a new revision; restoring what is current is refused', () async {
    final id = ok(await sketches.create('Plan'));
    final first = (await sketches.revisions(id)).single.id;
    ok(await sketches.save(id, skch(id, shapes: 2)));
    refused(await sketches.restoreRevision(id, 'missing'), 'revision not found');
    ok(await sketches.restoreRevision(id, first));
    final c = (await sketches.sketch(id))!;
    expect(se.decodeDocumentBinary(c.bytes!).scene.elements, isEmpty);
    final revs = await sketches.revisions(id);
    expect([for (final v in revs) v.reason], [SketchRevisionReason.restore, SketchRevisionReason.save, SketchRevisionReason.save]);
    expect(c.version, 3);
    refused(await sketches.restoreRevision(id, revs.first.id), 'already like this');
    expect(await sketches.revisionContent(first), isNotNull);
  });

  test('a direct command is not trusted: a file not in the store, a bad reference, images that are not in the store, a second revision id', () async {
    final id = ok(await sketches.create('Plan'));
    final ctx = (await ProfileStore(db).commandContext())!;
    final h = SketchCommandHandler(fileExists: (h) async => false);
    final cur = (await db.select(db.sketchDocuments).getSingle());
    Future<CommandResult> run(SketchCommandHandler handler, Map<String, Object?> p, {String op = 'x'}) => gw.execute(
        Command(
          operationId: 'op-$op-${p.hashCode}',
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'SaveSketch',
          payload: {'op': 'save', 'id': id, 'revisionId': 'rv-${p.hashCode}', ...p},
          expectedVersion: Version(cur.version),
          issuedAt: Instant(DateTime.utc(2026, 12, 16)),
        ),
        handler);
    final good = {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}};
    refused(await run(h, good), 'not in the store');
    final yes = SketchCommandHandler(fileExists: (_) async => true);
    refused(await run(yes, {'file': {'hash': 'md5:abc', 'size': 5}}), 'sha256');
    refused(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 0}}), 'bytes');
    refused(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'assets': 'x'}), 'a list');
    refused(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'assets': ['md5:x']}), 'sha256');
    refused(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'assets': ['sha256:${'e' * 64}', 'sha256:${'e' * 64}']}), 'once');
    final onlyFile = SketchCommandHandler(fileExists: (h) async => h == 'sha256:${'d' * 64}');
    final many = [for (var i = 0; i < maxSketchImages + 1; i++) 'sha256:${i.toRadixString(16).padLeft(64, '0')}'];
    refused(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'assets': many}), 'at most');
    refused(await run(onlyFile, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'assets': ['sha256:${'e' * 64}']}), 'image of the sketch is not in the store');
    refused(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'reason': 'conflict'}), 'save or an autosave');
    refused(await run(yes, {'op': 'delete', ...good}), 'unknown op');
    expect(await db.select(db.sketchRevisions).get(), hasLength(1), reason: 'nothing was written');
    ok(await run(yes, {'file': {'hash': 'sha256:${'d' * 64}', 'size': 5}, 'revisionId': 'once'}, op: 'good'));
    refused(await run(yes, {'file': {'hash': 'sha256:${'f' * 64}', 'size': 5}, 'revisionId': 'once'}, op: 'again'));
  });

  test('a fake create is refused: no file, a sketch from a handler that makes none, a document that is not a sketch', () async {
    final ctx = (await ProfileStore(db).commandContext())!;
    Future<CommandResult> create(DocumentCommandHandler h, Map<String, Object?> extra, String n) => gw.execute(
        Command(
          operationId: 'op-fake-$n',
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'CreateDocument',
          payload: {'op': 'create', 'id': 'f$n', 'title': 'Fake', 'revisionId': 'r$n', 'firstBlockId': 'b1', ...extra},
          issuedAt: Instant(DateTime.utc(2026, 12, 16)),
        ),
        h);
    final sketch = {'sketch': {'file': {'hash': 'sha256:${'a' * 64}', 'size': 3}, 'revisionId': 'sr'}};
    refused(await create(const DocumentCommandHandler(), sketch, '1'), 'makes no sketch');
    refused(await create(DocumentCommandHandler(sketchFileExists: (_) async => false), sketch, '2'), 'not in the store');
    final withImage = {'sketch': {'file': {'hash': 'sha256:${'a' * 64}', 'size': 3}, 'revisionId': 'sr', 'assets': ['sha256:${'b' * 64}']}};
    refused(await create(DocumentCommandHandler(sketchFileExists: (h) async => h == 'sha256:${'a' * 64}'), withImage, '2b'), 'image of the sketch is not in the store');
    expect(await db.select(db.documents).get(), isEmpty, reason: 'the entry was rolled back with the content');
    final ok1 = await create(DocumentCommandHandler(sketchFileExists: (_) async => true), sketch, '3');
    ok(ok1);
    // A save of the entry keeps its kind: it cannot become a text document, nor a text one a sketch.
    final text = ok(await docs.create('Text'));
    final skid = 'f3';
    refused(await docs.save(skid, title: 'Fake', body: DocumentBody([])), 'one block');
    refused(await docs.save(text, title: 'Text', body: DocumentBody.sketch('b1')), 'keeps its kind');
    refused(await docs.save(skid, title: 'Fake', body: DocumentBody.empty('b1')), 'keeps its kind');
    ok(await docs.rename(skid, 'Renamed'));
    expect((await q.document(skid))!.body.kind, DocumentKind.sketch);
  });

  test('personal: its rows sync (Confidential, ADR-0157) but never move into a space; links and pins as any document (S5-5a)', () async {
    final id = ok(await sketches.create('Plan'));
    ok(await sketches.save(id, skch(id, shapes: 1)));
    // The classes: the content and its revisions, as a document and its saved copies.
    for (final k in ['sketch', 'sketchRevision']) {
      expect(kindClasses[k], DataClassification.confidential, reason: k);
      expect(cloudSyncAllowed(dataClassOf(k, const {})), isTrue);
    }
    final entryRow = (await recordKindByName['document']!.readOne(db, id))!;
    expect(dataClassOf('document', entryRow), DataClassification.confidential, reason: 'the entry syncs with it');
    expect(isSketchRecord('document', entryRow), isTrue, reason: 'and stays personal');
    final entryRev = (await recordKindByName['documentRevision']!.readAll(db)).first;
    expect(isSketchRecord('documentRevision', entryRev), isTrue);
    final text = ok(await docs.create('Text'));
    final textRow = (await recordKindByName['document']!.readOne(db, text))!;
    expect(isSketchRecord('document', textRow), isFalse, reason: 'a text document is not a sketch');
    expect(sharedSpaceKinds, isNot(contains('sketch')));
    expect(sharedSpaceKinds, isNot(contains('sketchRevision')));
    // S5-5a (ADR-0162): since S5-4 a sketch syncs, so it takes links and pins.
    final task = ok(await DriftTaskService(db, gw).create('T'));
    ok(await docs.link(id, DocumentItemType.task, task));
    expect([for (final x in await q.linksOf(id)) (x.itemType, x.itemId)], [(DocumentItemType.task, task)]);
    ok(await docs.unlink(id, DocumentItemType.task, task));
    expect(await q.linksOf(id), isEmpty);
    final day = LocalDate(2026, 12, 21);
    SchedulePointInput at(int h) => SchedulePointInput.at(day, TimeOfDayValue(h, 0), 'UTC');
    ok(await docs.pin(id, at(9), at(10)));
    final pin = (await db.select(db.documentPins).get()).single;
    expect(pin.documentId, id);
    ok(await docs.movePin(id, pin.id, at(11), at(12)));
    ok(await docs.unpin(id, pin.id));
    // The entry is still a sketch, its drawing untouched.
    expect(isSketchRecord('document', (await recordKindByName['document']!.readOne(db, id))!), isTrue);
    expect((await sketches.sketch(id))!.bytes, isNotNull);
  });

  test('S5-5a: found by its title; offered after [[; a [[link]] to it shows its title and is a backlink', () async {
    final id = ok(await sketches.create('Floor plan'));
    expect([for (final h in (await DriftSearchQueries(db).search('Floor')).documents) h.id], [id]);
    expect([for (final n in await q.linkCandidates('Floor')) n.id], [id]);
    final text = ok(await docs.create('Notes'));
    ok(await docs.save(text,
        title: 'Notes', body: DocumentBody([DocBlock('b1', BlockType.paragraph, runs: [TextRun('See '), TextRun('Floor plan', doc: id)])])));
    expect((await q.linkTargets([id]))[id]!.title, 'Floor plan');
    expect([for (final b in await q.backlinks(id)) b.id], [text]);
    // The sketch's entry is still a sketch: its body is not text.
    expect((await q.document(id))!.body.kind, DocumentKind.sketch);
  });
  test('trash keeps the content and its files; restore brings it back; delete for good blanks it and frees the files', () async {
    final id = ok(await sketches.create('Plan'));
    ok(await sketches.save(id, skch(id, shapes: 1)));
    final named = await sketchFileHashes(db);
    expect(named, hasLength(2), reason: 'the first file and the saved one');
    ok(await docs.trash(id));
    expect((await sketches.sketch(id))!.isTrashed, isTrue);
    expect(await sketchFileHashes(db), named, reason: 'trashed: restorable, files kept');
    ok(await docs.restore(id));
    expect((await sketches.sketch(id))!.isTrashed, isFalse);
    // Deleted for good (the shelf's purge): the content and the revisions are blank.
    ok(await docs.trash(id));
    ok(await DriftShelfService(db, gw).purge(ShelfKind.document, id));
    expect(await sketches.sketch(id), isNull, reason: 'a purged sketch has no drawing');
    expect(await sketchFileHashes(db), isEmpty);
    final row = await db.select(db.sketchDocuments).getSingle();
    expect((row.skch, row.skchSize, row.deletedAt != null), ('', 0, true));
    for (final r in await db.select(db.sketchRevisions).get()) {
      expect((r.skch, r.deletedAt != null), ('', true));
    }
    expect(await sketches.revisions(id), isEmpty);
  });

  test('the sweep keeps every file a sketch or one of its revisions names, and takes the others', () async {
    final id = ok(await sketches.create('Plan'));
    final b2 = skch(id, shapes: 1);
    ok(await sketches.save(id, b2));
    ok(await sketches.save(id, skch(id, shapes: 2)));
    final orphan = await files.add(Uint8List.fromList([9, 9, 9, 9]), name: 'x.bin', mime: 'application/octet-stream');
    expect(orphan.ref, isNotNull);
    now = DateTime.now().add(const Duration(days: 3));
    expect(await files.sweep(), 1, reason: 'only the one nobody names');
    expect((await files.open(orphan.ref!.hash)).availability, AttachmentAvailability.elsewhere);
    for (final h in await sketchFileHashes(db)) {
      expect((await files.open(h)).availability, AttachmentAvailability.here, reason: h);
    }
    // The oldest revision's file is still there: it can be restored.
    final first = (await sketches.revisions(id)).last;
    expect(await sketches.revisionContent(first.id), isNotNull);
  });

  test('the sweep keeps an image while any revision names it, and frees it once the history that named it is trimmed (S5-3d)', () async {
    final trim = DriftSketchService(db, gw, files: files, retention: const SketchRetention(keepAutosaves: 1));
    final id = ok(await sketches.create('Plan'));
    final p = png(40, 30);
    final aid = idOf(p);
    ok(await sketches.save(id, skchWithImage(id, p), assets: [aid], newAssets: {aid: p}, reason: SketchSaveReason.autosave));
    ok(await sketches.save(id, skch(id, shapes: 1), reason: SketchSaveReason.autosave));
    ok(await sketches.save(id, skch(id, shapes: 2), reason: SketchSaveReason.autosave));
    now = DateTime.now().add(const Duration(days: 3));
    await files.sweep();
    expect((await files.open(aid)).availability, AttachmentAvailability.here, reason: 'the revision that showed it is still in the history');
    expect(await sketchFileHashes(db), contains(aid));
    ok(await trim.save(id, skch(id, shapes: 3), reason: SketchSaveReason.autosave));
    expect(await sketchFileHashes(db), isNot(contains(aid)), reason: 'its revision is pruned, nothing names it');
    now = DateTime.now().add(const Duration(days: 6));
    await files.sweep();
    expect((await files.open(aid)).availability, AttachmentAvailability.elsewhere);
  });

  test('a restored revision names the images it showed, and they are there', () async {
    final id = ok(await sketches.create('Plan'));
    final p = png(40, 30);
    final aid = idOf(p);
    ok(await sketches.save(id, skchWithImage(id, p), assets: [aid], newAssets: {aid: p}));
    final withImage = (await sketches.revisions(id)).first.id;
    ok(await sketches.save(id, skch(id, shapes: 1)));
    expect((await db.select(db.sketchDocuments).getSingle()).assets, '[]');
    ok(await sketches.restoreRevision(id, withImage));
    expect(jsonDecode((await db.select(db.sketchDocuments).getSingle()).assets), [{'hash': aid}]);
    expect((await sketches.images([aid]))[aid], orderedEquals(p));
  });
  test('an export carries a sketch\'s files; the file validates; a restored sketch is read back', () async {
    final id = ok(await sketches.create('Plan'));
    ok(await sketches.save(id, skch(id, shapes: 1)));
    final text = await ProfileExport.build(db);
    final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
    expect(parsed.records['sketch']!.single['id'], id);
    expect(parsed.records['sketchRevision']!, hasLength(2));
    expect(AppDatabase.currentSchemaVersion, 31);
    expect(AppDatabase.recordSchemaVersion, 29, reason: 'a sketch changes no synced record');
  });

  test('a file of schema 29 (no sketches) is read; a file whose sketches are not as a command writes them is refused', () async {
    final id = ok(await sketches.create('Plan'));
    final text = ok(await docs.create('Notes'));
    final good = await ProfileExport.build(db);
    Map<String, Object?> payload() => ((jsonDecode(good) as Map)['payload'] as Map).cast<String, Object?>();
    void rejects(void Function(Map<String, Object?> p) tamper, String why) {
      final p = payload();
      tamper(p);
      expect(() => ProfileExport.parse(ProfileExport.seal(p, schemaVersion: AppDatabase.currentSchemaVersion), currentSchemaVersion: AppDatabase.currentSchemaVersion),
          throwsA(isA<ExportRejected>()), reason: why);
    }

    List<Map> rows(Map<String, Object?> p, String k) => (p[k] as List).cast<Map>();
    rejects((p) => rows(p, 'sketchDocuments').single['id'] = text, 'the content of a document that is not a sketch');
    rejects((p) => p['sketchDocuments'] = [], 'a sketch entry with no content');
    rejects((p) => rows(p, 'sketchDocuments').single['skch'] = 'md5:abc', 'a file named wrongly');
    rejects((p) => rows(p, 'sketchDocuments').single['skchSize'] = 0, 'a file of no size');
    rejects((p) => rows(p, 'sketchDocuments').single['assets'] = '{', 'unreadable images');
    rejects((p) => rows(p, 'sketchDocuments').single['assets'] = '["md5:x"]', 'an image named wrongly');
    rejects((p) => rows(p, 'sketchRevisions').single['reason'] = 'conflict2', 'an unknown reason');
    rejects((p) => rows(p, 'sketchRevisions').single['sketchId'] = 'nobody', 'a revision of nothing');
    rejects((p) => rows(p, 'sketchRevisions').single['sketchVersion'] = 0, 'no version');
    rejects((p) => rows(p, 'sketchDocuments').single['skch'] = '', 'no file but not deleted');
    // Not tampered: it parses; and one of schema 29 has no sketch tables at all.
    expect(() => ProfileExport.parse(good, currentSchemaVersion: AppDatabase.currentSchemaVersion), returnsNormally);
    final old = payload()..remove('sketchDocuments')..remove('sketchRevisions');
    rows(old, 'documents').removeWhere((d) => d['id'] == id);
    rows(old, 'documentRevisions').removeWhere((r) => r['documentId'] == id);
    final env = (jsonDecode(ProfileExport.seal(old, schemaVersion: 29)) as Map).cast<String, Object?>();
    (env['counts'] as Map)
      ..remove('sketchDocuments')
      ..remove('sketchRevisions');
    final back = ProfileExport.parse(jsonEncode(env), currentSchemaVersion: AppDatabase.currentSchemaVersion);
    expect(back.records['sketch'], isEmpty);
    expect(back.records['sketchRevision'], isEmpty);
    expect(back.records['document']!.single['id'], text);
  });

  group('the history is trimmed (ADR-0152)', () {
    SketchRevisionRow rev(int v, String reason, DateTime at, {bool deleted = false}) => SketchRevisionRow(
        id: 'r$v', workspaceId: 'w', ownerId: 'o', version: 1, createdAt: at, updatedAt: at, deletedAt: deleted ? at : null,
        sketchId: 's', sketchVersion: v, skch: 'sha256:${'a' * 64}', skchSize: 5, assets: '[]', reason: reason);
    final today = DateTime.utc(2026, 12, 20);
    List<int> gone(List<SketchRevisionRow> rows, {int keep = 2, int days = 30}) =>
        [for (final r in SketchCommandHandler.prunable(rows, keep: keep, maxAge: Duration(days: days), now: today)) r.sketchVersion]..sort();

    test('the newest revision and every one that is not an autosave are never pruned', () {
      final old = today.subtract(const Duration(days: 90));
      expect(gone([rev(1, 'save', old), rev(2, 'restore', old), rev(3, 'conflict', old), rev(4, 'save', old)]), isEmpty);
      expect(gone([rev(1, 'autosave', old), rev(2, 'autosave', old)]), [1], reason: 'the newest stays, though old and an autosave');
      expect(gone([rev(1, 'autosave', old)]), isEmpty, reason: 'the only one is the newest');
      expect(gone([]), isEmpty);
    });

    test('S5-4a: a revision of the drawing shown now is never pruned, even when another is numbered higher', () {
      // After a sync the highest number can be a conflict copy of the drawing that gave way.
      final at = today.subtract(const Duration(days: 1));
      final shown = 'sha256:${'5' * 64}';
      final first = rev(1, 'autosave', at);
      final rows = [
        SketchRevisionRow(
            id: first.id, workspaceId: 'w', ownerId: 'o', version: 1, createdAt: at, updatedAt: at,
            sketchId: 's', sketchVersion: 1, skch: shown, skchSize: 5, assets: '[]', reason: 'autosave'),
        rev(2, 'autosave', at),
        rev(3, 'conflict', at),
      ];
      final kept = SketchCommandHandler.prunable(rows, keep: 1, maxAge: const Duration(days: 30), now: today, current: shown);
      expect(kept, isEmpty, reason: 'the newest is the conflict copy; the shown drawing and one autosave stay');
      final without = SketchCommandHandler.prunable(rows, keep: 1, maxAge: const Duration(days: 30), now: today);
      expect([for (final r in without) r.sketchVersion], [1], reason: 'without the current drawing, the oldest autosave would go');
    });
    test('of the autosaves the latest few are kept, and none older than the age', () {
      final day = today.subtract(const Duration(days: 1));
      final autos = [for (var v = 1; v <= 6; v++) rev(v, 'autosave', day.add(Duration(minutes: v)))];
      expect(gone(autos, keep: 2), [1, 2, 3], reason: '6 is the newest; of 1-5 the latest 2 (4, 5) stay');
      expect(gone(autos, keep: 5), isEmpty);
      final aged = [rev(1, 'autosave', today.subtract(const Duration(days: 31))), rev(2, 'autosave', day), rev(3, 'autosave', day)];
      expect(gone(aged, keep: 20), [1], reason: 'one is older than 30 days');
      expect(gone(aged, keep: 20, days: 40), isEmpty, reason: 'the age is a setting');
      expect(gone([rev(1, 'autosave', day, deleted: true), rev(2, 'autosave', day), rev(3, 'save', day)], keep: 20), isEmpty, reason: 'a deleted one is not counted');
    });

    test('saves trim it, after the new one is committed: the latest 20 autosaves stay, saves on purpose stay, the files are freed', () async {
      final id = ok(await sketches.create('Plan'));
      for (var i = 1; i <= 24; i++) {
        ok(await sketches.save(id, skch(id, shapes: i), reason: SketchSaveReason.autosave));
      }
      ok(await sketches.save(id, skch(id, shapes: 30)));
      final revs = await sketches.revisions(id);
      expect([for (final r in revs) r.reason].where((r) => r == SketchRevisionReason.autosave), hasLength(20));
      expect(revs.first.reason, SketchRevisionReason.save, reason: 'the save on purpose is the newest');
      expect(revs.where((r) => r.reason == SketchRevisionReason.save), hasLength(2), reason: 'the first drawing and the save');
      // The 4 oldest autosaves are gone for good: blank, deleted, their files named by nobody.
      final rows = await db.select(db.sketchRevisions).get();
      final blank = rows.where((r) => r.deletedAt != null);
      expect(blank, hasLength(4));
      for (final r in blank) {
        expect((r.skch, r.skchSize, r.assets), ('', 0, '[]'));
      }
      expect(await sketchFileHashes(db), hasLength(22), reason: 'the first, the 20 autosaves and the save');
      now = DateTime.now().add(const Duration(days: 3));
      expect(await files.sweep(), 4, reason: 'only the files of the pruned autosaves');
      expect(se.decodeDocumentBinary((await sketches.sketch(id))!.bytes!).scene.elements, hasLength(30));
      // Each pruned revision has its outbox row, kept local like the rest.
      final outbox = await (db.select(db.outbox)..where((o) => o.entityType.equals('sketchRevision'))..where((o) => o.operationType.equals('delete'))).get();
      expect(outbox, hasLength(4));
    });

    test('the retention is a value: another one trims differently; a fake clock ages the autosaves', () async {
      final at = _TestClock(Instant(DateTime.utc(2026, 11, 1)));
      final s = DriftSketchService(db, gw, files: files, clock: at, retention: const SketchRetention(keepAutosaves: 3, maxAge: Duration(days: 10)));
      final id = ok(await s.create('Plan'));
      for (var i = 1; i <= 3; i++) {
        at.t = Instant(DateTime.utc(2026, 11, 1, i));
        ok(await s.save(id, skch(id, shapes: i), reason: SketchSaveReason.autosave));
      }
      expect((await s.revisions(id)).where((r) => r.reason == SketchRevisionReason.autosave), hasLength(3));
      // 20 days later one more: the three older ones are past 10 days (not past the default 30); the newest stays.
      at.t = Instant(DateTime.utc(2026, 11, 21));
      ok(await s.save(id, skch(id, shapes: 4), reason: SketchSaveReason.autosave));
      final left = (await s.revisions(id)).where((r) => r.reason == SketchRevisionReason.autosave).toList();
      expect([for (final r in left) r.sketchVersion], [5], reason: 'only the new one: the others are past 10 days');
    });

    test('a direct prune is not trusted: a bad policy, nothing to prune, a sketch in the trash', () async {
      final id = ok(await sketches.create('Plan'));
      ok(await sketches.save(id, skch(id, shapes: 1), reason: SketchSaveReason.autosave));
      ok(await sketches.save(id, skch(id, shapes: 2), reason: SketchSaveReason.autosave));
      ok(await sketches.save(id, skch(id, shapes: 3), reason: SketchSaveReason.autosave));
      final ctx = (await ProfileStore(db).commandContext())!;
      final handler = SketchCommandHandler(fileExists: (_) async => true);
      Future<CommandResult> prune(Map<String, Object?> p) async {
        final cur = await db.select(db.sketchDocuments).getSingle();
        return gw.execute(
            Command(
              operationId: 'op-prune-${p.hashCode}',
              actor: ctx.actor,
              workspaceId: ctx.workspaceId,
              type: 'PruneSketchHistory',
              payload: {'op': 'prune', 'id': id, ...p},
              expectedVersion: Version(cur.version),
              issuedAt: Instant(DateTime.utc(2026, 12, 16)),
            ),
            handler);
      }

      refused(await prune({'keep': 0, 'maxAgeDays': 30}), 'at least one');
      refused(await prune({'keep': 5, 'maxAgeDays': 0}), 'at least one');
      refused(await prune({'keep': '5', 'maxAgeDays': 30}), 'at least one');
      refused(await prune({'keep': 5, 'maxAgeDays': 30}), 'nothing to prune');
      ok(await prune({'keep': 1, 'maxAgeDays': 30}));
      expect(await db.select(db.sketchRevisions).get().then((r) => r.where((x) => x.deletedAt != null)), hasLength(1));
      ok(await docs.trash(id));
      refused(await prune({'keep': 1, 'maxAgeDays': 30}), 'trash');
    });
    test('S5-4a: a direct prune keeps the revision of the drawing shown, though another is numbered higher', () async {
      final id = ok(await sketches.create('Plan'));
      ok(await sketches.save(id, skch(id, shapes: 1), reason: SketchSaveReason.autosave));
      ok(await sketches.save(id, skch(id, shapes: 2), reason: SketchSaveReason.autosave));
      ok(await sketches.save(id, skch(id, shapes: 3), reason: SketchSaveReason.autosave));
      // As after a sync: the sketch shows the drawing of revision 2, and a later one exists.
      final shown = (await db.select(db.sketchRevisions).get()).singleWhere((r) => r.sketchVersion == 2);
      await (db.update(db.sketchDocuments)..where((s) => s.id.equals(id)))
          .write(SketchDocumentsCompanion(skch: Value(shown.skch), skchSize: Value(shown.skchSize)));
      final ctx = (await ProfileStore(db).commandContext())!;
      final cur = await db.select(db.sketchDocuments).getSingle();
      await gw.execute(
          Command(
            operationId: 'op-prune-shown',
            actor: ctx.actor,
            workspaceId: ctx.workspaceId,
            type: 'PruneSketchHistory',
            payload: {'op': 'prune', 'id': id, 'keep': 1, 'maxAgeDays': 30},
            expectedVersion: Version(cur.version),
            issuedAt: Instant(DateTime.utc(2026, 12, 16)),
          ),
          SketchCommandHandler(fileExists: (_) async => true));
      final after = (await db.select(db.sketchRevisions).get()).singleWhere((r) => r.id == shown.id);
      expect((after.deletedAt, after.skch), (null, shown.skch), reason: 'the drawing shown keeps its revision');
    });
  });

  test('sketchRowsError: the rules, as a pure function', () {
    const ws = 'w';
    final entry = {'id': 's1', 'workspaceId': ws, 'body': DocumentBody.sketch('b').encode()};
    final h = 'sha256:${'a' * 64}';
    Map<String, dynamic> sk({String? skch, int size = 5, Object? deleted, String assets = '[]', String id = 's1', String w = ws}) =>
        {'id': id, 'workspaceId': w, 'skch': skch ?? h, 'skchSize': size, 'assets': assets, 'deletedAt': deleted};
    Map<String, dynamic> rev({String reason = 'save', Object? version = 1, String? skch}) =>
        {'id': 'r1', 'sketchId': 's1', 'workspaceId': ws, 'sketchVersion': version, 'skch': skch ?? h, 'skchSize': 5, 'assets': '[]', 'reason': reason, 'deletedAt': null};
    String? check(List<Map<String, dynamic>> sketches, List<Map<String, dynamic>> revisions, [List<Map<String, dynamic>>? docs]) =>
        sketchRowsError({'sketch': sketches, 'sketchRevision': revisions, 'document': docs ?? [entry]});
    expect(check([sk()], [rev()]), isNull);
    expect(check([], [], [{'id': 't', 'workspaceId': ws, 'body': DocumentBody.empty('b').encode()}]), isNull, reason: 'a store with no sketch');
    expect(check([sk(skch: '', size: 0, deleted: 5)], [rev(skch: '')]), 'a sketch revision has no file but is not deleted', reason: 'blank only when deleted');
    expect(check([sk(skch: '', size: 0, deleted: 5)], []), isNull, reason: 'deleted for good: blank');
    expect(check([sk(skch: '', size: 0)], []), contains('no file'));
    expect(check([sk()], [rev(reason: 'conflict')]), isNull, reason: 'a conflict copy comes with binary sync');
    expect(check([sk()], [rev(reason: 'restore')]), isNull);
    expect(check([sk()], [rev(reason: 'x')]), contains('reason'));
    expect(check([sk()], [rev(version: 'one')]), contains('version'));
    expect(check([sk(size: 25 * 1024 * 1024 + 1)], []), contains('file'));
    expect(check([sk(w: 'other')], []), contains('another workspace'));
    expect(check([sk(id: 'nope')], []), contains('not a sketch'));
    expect(check([sk(assets: '[{"hash":"sha256:${'b' * 64}"}]')], []), isNull, reason: 'images as objects');
    expect(check([sk(assets: '["x"]')], []), contains('image'));
    expect(check([sk(assets: '5')], []), contains('image'));
    expect(check([], []), 'a sketch has no content');
  });
}

/// A clock the test moves.
class _TestClock implements Clock {
  _TestClock(this.t);
  Instant t;
  @override
  Instant now() => t;
}
/// An image source over what the store gave (the host's, as a sketch reads it).
class _MapSource implements se.AssetSource {
  _MapSource(this.map);
  final Map<String, Uint8List> map;
  @override
  Uint8List? bytesFor(se.AssetRef ref, {String? hostKey}) => map[ref.id];
}
