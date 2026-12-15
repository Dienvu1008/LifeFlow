// UX30 (ADR-0146): a flowchart is a kind of document, as a mind map is
// (ADR-0145): its flowchart in the body, read and written again by the
// flowchart engine, its steps' text taken from it.
//   create   a Start step joined to an End step; in a folder
//   save     as the engine writes it; the text from the flowchart (steps,
//            notes, connector labels and conditions), never the caller's;
//            nothing changed: no revision; a flowchart that cannot be read
//            (or a newer engine's) refused; it stays one
//   command  a direct command is not trusted; a fake create refused
//   file     an export keeps it; one not as stored refused
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r) => expect(r, isA<CommandFailure>(), reason: '$r');

/// [doc] with one more step, joined from Start, labelled [label].
fe.FlowchartDocument withStep(fe.FlowchartDocument doc, String text, {String note = '', String? label, String? condition}) =>
    fe.FlowchartDocument(
      id: doc.id,
      title: doc.title,
      createdAt: doc.createdAt,
      nodes: [
        ...doc.nodes.values,
        fe.FlowNode(id: 'p1', type: 'process', position: const fe.Point(200, 100), size: const fe.Size(160, 70), text: text, note: note),
      ],
      edges: [...doc.edges.values, fe.FlowEdge(id: 'e2', sourceId: 'start', targetId: 'p1', label: label, condition: condition)],
    );

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftDocumentService docs;
  late DriftDocumentQueries q;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    docs = DriftDocumentService(db, gw);
    q = DriftDocumentQueries(db);
  });
  tearDown(() => db.close());

  Future<fe.FlowchartDocument> chartOf(String id) async =>
      (fe.decodeFlowchart((await q.document(id))!.body.mapData!) as fe.Decoded).document;

  test('a new flowchart: Start joined to End; a flowchart in the tree; in a folder; a title is needed', () async {
    final id = ok(await docs.createFlowchart(' Hiring '));
    final d = (await q.document(id))!;
    expect((d.title, d.body.kind, d.body.plainText()), ('Hiring', DocumentKind.flowchart, 'Start\nEnd'));
    final c = await chartOf(id);
    expect((c.title, c.nodes.length, c.edges.length), ('Hiring', 2, 1));
    expect((await q.watchTree().first).single.kind, DocumentKind.flowchart);
    final f = ok(await docs.createFolder('Work'));
    ok(await docs.createFlowchart('Onboarding', folderId: f));
    expect({for (final n in await q.watchTree().first) n.title: n.folderId}['Onboarding'], f);
    refused(await docs.createFlowchart(''));
  });

  test('a save: as the engine writes it; the text from the flowchart; nothing changed: nothing written; refusals', () async {
    final id = ok(await docs.createFlowchart('Hiring'));
    final next = withStep(await chartOf(id), 'Interview', note: 'Two people', label: 'yes', condition: 'score > 7');
    ok(await docs.save(id, title: 'Hiring', body: DocumentBody.flowchart('f', fe.encodeFlowchartPretty(next), 'lies')));
    final d = (await q.document(id))!;
    expect(d.body.mapData, fe.encodeFlowchart(next), reason: 'the canonical text');
    expect(d.body.plainText(), 'Start\nInterview\nTwo people\nEnd\nyes\nscore > 7',
        reason: 'steps from the top, then the labels and conditions');
    // Written by a newer engine: not read here, so never written over.
    final newer = (jsonDecode(fe.encodeFlowchart(next)) as Map<String, Object?>)..['formatVersion'] = 99;
    refused(await docs.save(id, title: 'Hiring', body: DocumentBody.flowchart('f', jsonEncode(newer), '')));
    expect(await q.revisions(id), hasLength(2));
    ok(await docs.save(id, title: 'Hiring', body: DocumentBody.flowchart('f', fe.encodeFlowchart(next), '')));
    expect(await q.revisions(id), hasLength(2), reason: 'nothing changed');
    refused(await docs.save(id, title: 'Hiring', body: DocumentBody.flowchart('f', 'not json', '')));
    refused(await docs.save(id, title: 'Hiring', body: DocumentBody.flowchart('f', '{"format":"other"}', '')));
    final m = DocumentBody.decode((await q.document(ok(await docs.createMindMap('Ideas'))))!.body.encode());
    refused(await docs.save(id, title: 'Hiring', body: m));
    expect((await q.document(id))!.body.kind, DocumentKind.flowchart, reason: 'it stays a flowchart');
  });

  test('a command is not trusted: the handler writes the flowchart as the engine does; a fake create refused', () async {
    final id = ok(await docs.createFlowchart('Hiring'));
    final next = withStep(await chartOf(id), 'Offer');
    final ctx = (await ProfileStore(db).commandContext())!;
    final version = (await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingle()).version;
    ok(await gw.execute(
        Command(
          operationId: 'op-save-fc',
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'SaveDocument',
          payload: {
            'op': 'save', 'id': id, 'revisionId': 'r-fc', 'title': 'Hiring',
            'body': DocumentBody.flowchart('f', fe.encodeFlowchartPretty(next), 'lies').encode(),
          },
          expectedVersion: Version(version),
          issuedAt: Instant(DateTime.utc(2026, 12, 14)),
        ),
        const DocumentCommandHandler()));
    final d = (await q.document(id))!;
    expect((d.body.mapData, d.body.plainText()), (fe.encodeFlowchart(next), 'Start\nOffer\nEnd'));
    refused(await gw.execute(
        Command(
          operationId: 'op-fake-fc',
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'CreateDocument',
          payload: {
            'op': 'create', 'id': 'fake', 'title': 'Fake', 'revisionId': 'r-fake', 'firstBlockId': 'b1',
            'flowchart': DocumentBody.empty('b1').encode(),
          },
          issuedAt: Instant(DateTime.utc(2026, 12, 14)),
        ),
        const DocumentCommandHandler()));
  });

  test('a file: kept; a flowchart not as stored refused', () async {
    ok(await docs.createFlowchart('Hiring'));
    final text = await ProfileExport.build(db);
    expect(DocumentBody.decode(ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion)
            .records['document']!
            .single['body'] as String)
        .kind, DocumentKind.flowchart);
    final bad = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
    final row = ((bad['documents'] as List).single as Map);
    final body = DocumentBody.decode(row['body'] as String);
    row['body'] = DocumentBody.flowchart(body.blocks.single.id, body.mapData!, 'not the flowchart').encode();
    expect(() => ProfileExport.parse(ProfileExport.seal(bad, schemaVersion: AppDatabase.currentSchemaVersion),
        currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
  });
}
