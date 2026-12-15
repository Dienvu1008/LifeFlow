// UX29 (ADR-0145): a mind map is a kind of document: its map in the body,
// read and written again by the mind map engine, its nodes' text taken from
// the map.
//   create   only its root, titled as it; in a folder, under a document
//   save     the map stored as the engine writes it; the text from the map,
//            never the caller's; nothing changed: no revision; a map that
//            cannot be read or breaks the rules refused; it stays a mind map
//   history  an earlier map comes back
//   file     an export keeps it; a file whose map is not as stored refused
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:mindmap_engine/mindmap_engine.dart';
import 'package:test/test.dart';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r) => expect(r, isA<CommandFailure>(), reason: '$r');

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftDocumentService docs;
  late DriftDocumentQueries q;
  late DriftCommandGateway gw;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    docs = DriftDocumentService(db, gw);
    q = DriftDocumentQueries(db);
  });
  tearDown(() => db.close());

  Future<MindMap> mapOf(String id) async => const MindMapCodec().decode((await q.document(id))!.body.mapData!);
  final cmd = MindMapCommands(ids: SequentialIdGenerator(prefix: 'n'));

  test('a new mind map: its root, titled as it; a mind map in the tree; in a folder and under a document', () async {
    final id = ok(await docs.createMindMap(' Ideas '));
    final d = (await q.document(id))!;
    expect((d.title, d.body.kind, d.body.plainText()), ('Ideas', DocumentKind.mindmap, 'Ideas'));
    expect((await mapOf(id)).root.text, 'Ideas');
    expect((await q.watchTree().first).single.kind, DocumentKind.mindmap);
    expect((await q.revisions(id)), hasLength(1));
    final f = ok(await docs.createFolder('Work'));
    final inFolder = ok(await docs.createMindMap('Plan', folderId: f));
    final under = ok(await docs.createMindMap('Sub', parentId: inFolder));
    final tree = {for (final n in await q.watchTree().first) n.title: n};
    expect((tree['Plan']!.folderId, tree['Sub']!.parentId), (f, inFolder));
    expect(under, isNotEmpty);
    refused(await docs.createMindMap('  '));
  });

  test('a save: the map as the engine writes it; its text from the map; nothing changed: nothing written', () async {
    final id = ok(await docs.createMindMap('Ideas'));
    final map = await mapOf(id);
    final next = applyEdit(map, cmd.addChild(map, map.rootId, text: 'Budget'));
    // The caller's text is not what is stored: the map's is.
    ok(await docs.save(id, title: 'Ideas', body: DocumentBody.mindMap('m', const MindMapCodec().encode(next, pretty: true), 'lies')));
    final d = (await q.document(id))!;
    expect(d.body.plainText(), 'Ideas\nBudget');
    expect(d.body.mapData, const MindMapCodec().encode(next), reason: 'the canonical text');
    expect(await q.revisions(id), hasLength(2));
    ok(await docs.save(id, title: 'Ideas', body: DocumentBody.mindMap('m', const MindMapCodec().encode(next), '')));
    expect(await q.revisions(id), hasLength(2), reason: 'nothing changed');
    refused(await docs.save(id, title: 'Ideas', body: DocumentBody.mindMap('m', '{"format":"other"}', '')));
    refused(await docs.save(id, title: 'Ideas', body: DocumentBody.mindMap('m', 'not json', '')));
    refused(await docs.save(id, title: 'Ideas', body: DocumentBody.empty('b1')), );
    expect((await q.document(id))!.body.kind, DocumentKind.mindmap, reason: 'it stays a mind map');
  });

  test('a command\'s body is not trusted: the handler writes the map as the engine does and takes its text from it', () async {
    final id = ok(await docs.createMindMap('Ideas'));
    final map = await mapOf(id);
    final next = applyEdit(map, cmd.setNotes(map, map.rootId, 'Why it matters'));
    final ctx = (await ProfileStore(db).commandContext())!;
    final version = (await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingle()).version;
    Command save(String body) => Command(
          operationId: 'op-$body'.hashCode.toString(),
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'SaveDocument',
          payload: {'op': 'save', 'id': id, 'revisionId': 'r-${body.hashCode}', 'title': 'Ideas', 'body': body},
          expectedVersion: Version(version),
          issuedAt: Instant(DateTime.utc(2026, 12, 14)),
        );
    ok(await gw.execute(save(DocumentBody.mindMap('m', const MindMapCodec().encode(next, pretty: true), 'lies').encode()),
        const DocumentCommandHandler()));
    final d = (await q.document(id))!;
    expect(d.body.mapData, const MindMapCodec().encode(next));
    expect(d.body.plainText(), 'Ideas\nWhy it matters', reason: 'notes are searched too');
    // A new document said to be a mind map must be one.
    final made = await gw.execute(
        Command(
          operationId: 'op-fake-map',
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'CreateDocument',
          payload: {
            'op': 'create', 'id': 'fake', 'title': 'Fake', 'revisionId': 'r-fake', 'firstBlockId': 'b1',
            'mindmap': DocumentBody.empty('b1').encode(),
          },
          issuedAt: Instant(DateTime.utc(2026, 12, 14)),
        ),
        const DocumentCommandHandler());
    refused(made);
  });

  test('history: an earlier map comes back', () async {
    final id = ok(await docs.createMindMap('Ideas'));
    final first = await mapOf(id);
    ok(await docs.save(id,
        title: 'Ideas', body: DocumentBody.mindMap('m', const MindMapCodec().encode(applyEdit(first, cmd.addChild(first, first.rootId, text: 'A'))), '')));
    final firstRevision = (await q.revisions(id)).last.id;
    ok(await docs.restoreRevision(id, firstRevision));
    expect((await mapOf(id)).nodeCount, 1);
    expect((await q.document(id))!.body.plainText(), 'Ideas');
  });

  test('a file: kept; a map not as stored refused', () async {
    final id = ok(await docs.createMindMap('Ideas'));
    final text = await ProfileExport.build(db);
    final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
    expect(DocumentBody.decode(parsed.records['document']!.single['body'] as String).kind, DocumentKind.mindmap);
    final bad = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
    final row = ((bad['documents'] as List).single as Map);
    final body = DocumentBody.decode(row['body'] as String);
    row['body'] = DocumentBody.mindMap(body.blocks.single.id, body.mapData!, 'not the map').encode();
    expect(() => ProfileExport.parse(ProfileExport.seal(bad, schemaVersion: AppDatabase.currentSchemaVersion),
        currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
    expect(id, isNotEmpty);
  });
}
