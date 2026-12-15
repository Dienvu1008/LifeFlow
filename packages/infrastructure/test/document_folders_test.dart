// UX28 (ADR-0144): one level of folders for documents, as the Overview's
// lists.
//   folder   made at the end, renamed, coloured, moved among the others
//   in it    a document made or moved in a folder; the order inside a folder
//            is its own; a subdocument goes with its top-level document
//            (never a folder of its own); an unknown or trashed folder refused
//   trash    a folder goes with its documents (and their subdocuments) and
//            comes back with the same ones; a document restored alone while
//            its folder is away comes back in none
//   shelf    archive and unarchive with its documents; listed with what went
//            with it; purge blanks them
//   space    a moved folder takes its documents; a document moved alone
//            leaves its folder behind
//   file     an export keeps them; a file of v28 reads with none; a bad
//            colour refused
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r) => expect(r, isA<CommandFailure>(), reason: '$r');

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftDocumentService docs;
  late DriftDocumentQueries q;
  late DriftShelfService shelf;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    docs = DriftDocumentService(db, gw);
    q = DriftDocumentQueries(db);
    shelf = DriftShelfService(db, gw);
  });
  tearDown(() => db.close());

  Future<List<String>> folders() async => [for (final f in await q.watchFolders().first) f.title];
  Future<Map<String, String?>> folderOf() async => {for (final n in await q.watchTree().first) n.title: n.folderId};
  Future<List<String>> titles() async => [for (final n in await q.watchTree().first) n.title];

  test('a folder: made at the end, renamed, coloured, moved; a bad title refused', () async {
    final a = ok(await docs.createFolder('Work'));
    final b = ok(await docs.createFolder('Study'));
    expect(await folders(), ['Work', 'Study']);
    ok(await docs.renameFolder(a, ' Job '));
    ok(await docs.setFolderColor(b, 3));
    expect((await q.watchFolders().first).last.colorIndex, 3);
    ok(await docs.moveFolder(b));
    expect(await folders(), ['Study', 'Job']);
    ok(await docs.moveFolder(b, afterId: a));
    expect(await folders(), ['Job', 'Study']);
    refused(await docs.createFolder('  '));
    refused(await docs.renameFolder(a, ''));
    refused(await docs.setFolderColor(a, 99));
  });

  test('documents in a folder: made and moved there, their own order; a subdocument goes with its top one', () async {
    final f = ok(await docs.createFolder('Work'));
    final a = ok(await docs.create('A', folderId: f));
    final b = ok(await docs.create('B'));
    final c = ok(await docs.create('C', folderId: f));
    expect(await folderOf(), {'A': f, 'C': f, 'B': null});
    ok(await docs.move(b, folderId: f, afterId: a));
    expect([for (final n in await q.watchTree().first) if (n.folderId == f) n.title], ['A', 'B', 'C']);
    // Under another document: no folder of its own.
    ok(await docs.move(c, parentId: a));
    final tree = await q.watchTree().first;
    expect(tree.firstWhere((n) => n.title == 'C').folderId, isNull);
    expect(tree.firstWhere((n) => n.title == 'C').parentId, a);
    final sub = ok(await docs.create('Sub', parentId: a, folderId: f));
    expect((await q.watchTree().first).firstWhere((n) => n.title == 'Sub').folderId, isNull);
    expect((await (db.select(db.documents)..where((d) => d.id.equals(sub))).getSingle()).folderId, isNull, reason: 'not stored either');
    // The place is among the folder's own: a document of another one is no place there.
    final loose = ok(await docs.create('Loose'));
    refused(await docs.move(b, folderId: f, afterId: loose));
    // Back to the top, in no folder.
    ok(await docs.move(c));
    expect((await folderOf())['C'], isNull);
    refused(await docs.move(b, folderId: 'nowhere'));
    refused(await docs.create('X', folderId: 'nowhere'));
    final gone = ok(await docs.createFolder('Gone'));
    ok(await docs.trashFolder(gone));
    refused(await docs.move(b, folderId: gone));
  });

  test('trash: a folder with its documents and their subdocuments; back with the same ones', () async {
    final f = ok(await docs.createFolder('Work'));
    final a = ok(await docs.create('A', folderId: f));
    ok(await docs.create('A1', parentId: a));
    final b = ok(await docs.create('B', folderId: f));
    ok(await docs.trash(b)); // on its own, before (the store keeps whole seconds)
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    ok(await docs.create('Loose'));
    ok(await docs.trashFolder(f));
    expect(await folders(), isEmpty);
    expect(await titles(), ['Loose']);
    final trashed = await shelf.trashed();
    expect([for (final e in trashed) (e.kind, e.title, e.contents)], containsAll([(ShelfKind.folder, 'Work', 2), (ShelfKind.document, 'B', 0)]));
    expect([for (final e in await shelf.contentsOf(ShelfKind.folder, f, trash: true)) (e.title, e.depth)], [('A', 1), ('A1', 2)]);
    ok(await docs.restoreFolder(f));
    expect((await folderOf()), {'A': f, 'A1': null, 'Loose': null});
    expect((await titles()).contains('B'), isFalse, reason: 'trashed on its own: still there');
    // B back while its folder is in the trash: in no folder.
    ok(await docs.trashFolder(f));
    ok(await docs.restore(b));
    expect((await folderOf())['B'], isNull);
    expect((await (db.select(db.documents)..where((d) => d.id.equals(b))).getSingle()).folderId, isNull, reason: 'stored so');
  });

  test('an archived folder takes nothing; a folder away (as a sync leaves it) shows its documents in none, at once', () async {
    final f = ok(await docs.createFolder('Work'));
    final a = ok(await docs.create('A', folderId: f));
    final g = ok(await docs.createFolder('Old'));
    ok(await shelf.archive(ShelfKind.folder, g));
    refused(await docs.move(a, folderId: g));
    final seen = <String?>[];
    final sub = q.watchTree().listen((t) => seen.add(t.single.folderId));
    await pumpEventQueue();
    // Only the folder's row changes, as a pulled tombstone would.
    await (db.update(db.documentFolders)..where((x) => x.id.equals(f))).write(DocumentFoldersCompanion(deletedAt: Value(DateTime.utc(2026))));
    await pumpEventQueue();
    await sub.cancel();
    expect(seen, [f, null]);
  });

  test('the shelf: archive and unarchive with its documents; restore and purge', () async {
    final f = ok(await docs.createFolder('Work'));
    final a = ok(await docs.create('A', folderId: f));
    ok(await shelf.archive(ShelfKind.folder, f));
    expect(await folders(), isEmpty);
    expect(await titles(), isEmpty);
    expect([for (final e in await shelf.archived()) (e.kind, e.contents)], [(ShelfKind.folder, 1)]);
    ok(await shelf.unarchive(ShelfKind.folder, f));
    expect(await folderOf(), {'A': f});
    // A document archived alone, then its folder: unarchived, it is in none.
    ok(await shelf.archive(ShelfKind.document, a));
    ok(await shelf.archive(ShelfKind.folder, f));
    ok(await shelf.unarchive(ShelfKind.document, a));
    expect(await folderOf(), {'A': null});
    expect((await (db.select(db.documents)..where((d) => d.id.equals(a))).getSingle()).folderId, isNull, reason: 'stored so');
    ok(await shelf.unarchive(ShelfKind.folder, f));
    final b = ok(await docs.create('B', folderId: f));
    ok(await docs.trashFolder(f));
    ok(await shelf.restore(ShelfKind.folder, f));
    expect((await folderOf())['B'], f);
    ok(await docs.trashFolder(f));
    ok(await shelf.purge(ShelfKind.folder, f));
    final row = await (db.select(db.documentFolders)).getSingle();
    expect((row.title, row.purgedAt != null), ('', true));
    final doc = await (db.select(db.documents)..where((d) => d.id.equals(b))).getSingle();
    expect((doc.title, doc.purgedAt != null), ('', true));
  });

  test('a move to a space: a folder takes its documents; a document alone leaves its folder', () async {
    final f = ok(await docs.createFolder('Work'));
    final a = ok(await docs.create('A', folderId: f));
    ok(await docs.create('A1', parentId: a));
    final set = await moveSetOf(db, 'documentFolder', f);
    expect([for (final (k, _) in set.records) k].where((k) => k == 'document' || k == 'documentFolder').toList(),
        ['documentFolder', 'document', 'document']);
    expect(set.blocker, isNull);
    expect(movableKinds, contains('documentFolder'));
  });

  test('a file: kept; a file of v28 reads with none; a bad colour refused; the record kind', () async {
    final f = ok(await docs.createFolder('Work'));
    ok(await docs.create('A', folderId: f));
    final text = await ProfileExport.build(db);
    final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
    expect(parsed.records['documentFolder']!.single['title'], 'Work');
    expect(parsed.records['document']!.single['folderId'], f);
    final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>()..remove('documentFolders');
    for (final r in (old['documents'] as List).cast<Map>()) {
      r.remove('folderId');
    }
    final env = (jsonDecode(ProfileExport.seal(old, schemaVersion: 28)) as Map).cast<String, Object?>();
    (env['counts'] as Map).remove('documentFolders');
    final back = ProfileExport.parse(jsonEncode(env), currentSchemaVersion: AppDatabase.currentSchemaVersion);
    expect(back.records['documentFolder'], isEmpty);
    expect(back.records['document']!.single['folderId'], isNull);
    final bad = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
    ((bad['documentFolders'] as List).single as Map)['colorIndex'] = 99;
    expect(() => ProfileExport.parse(ProfileExport.seal(bad, schemaVersion: AppDatabase.currentSchemaVersion),
        currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
    expect(sharedSpaceKinds, contains('documentFolder'));
    expect(kindClasses['documentFolder'], isNotNull);
  });
}
