// UX31 (ADR-0147): in the Documents grid a mind map's and a flowchart's
// card draws its map, not its text.
//   draw      each draws its map (its own painter: the nodes' text is
//             painted); fitted into the card, never enlarged; a text
//             document still shows its text
//   follow    a save shows the new map; the same map keeps its drawing
//   fallback  a map that cannot be read shows the text
//   phone     narrow cards draw without errors
import 'package:application/application.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;
import 'package:flowchart_flutter/flowchart_flutter.dart' show FlowchartScenePainter;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindmap_flutter/mindmap_flutter.dart' show MindMapCodec, MindMapController;
import 'package:ui/src/documents/data_thumbnails.dart';

import 'documents_grid_flow_test.dart' show pumpApp, text, world;
import 'fake_world.dart' show FakeWorld;

Finder inCard(String id, Finder f) => find.descendant(of: find.byKey(ValueKey('doc-card-$id')), matching: f);

FlowchartScenePainter flowPainter(WidgetTester tester, String id) =>
    tester.widget<CustomPaint>(inCard(id, find.byKey(const Key('doc-card-flowchart')))).painter! as FlowchartScenePainter;

MindMapThumbnailPainter mindPainter(WidgetTester tester, String id) =>
    tester.widget<CustomPaint>(inCard(id, find.byKey(const Key('doc-card-mindmap')))).painter! as MindMapThumbnailPainter;

Future<String> flowchart(FakeWorld w, String title) async => (await w.documents.createFlowchart(title) as CommandOk).entityId;
Future<String> mindMap(FakeWorld w, String title) async => (await w.documents.createMindMap(title) as CommandOk).entityId;

/// [id]'s stored flowchart with one more step.
DocumentBody withStep(FakeWorld w, String id, String text) {
  final d = (fe.decodeFlowchart(w.documents.docs[id]!.body.mapData!) as fe.Decoded).document;
  final next = fe.FlowchartDocument(id: d.id, title: d.title, createdAt: d.createdAt, nodes: [
    ...d.nodes.values,
    fe.FlowNode(id: 'p1', type: 'process', position: const fe.Point(0, 100), size: const fe.Size(120, 60), text: text),
  ], edges: [
    ...d.edges.values
  ]);
  return DocumentBody.flowchart('f', fe.encodeFlowchart(next), '');
}

void main() {
  testWidgets('a mind map and a flowchart draw their maps; a text document shows its text', (tester) async {
    final w = world(layout: DocumentsLayout.grid);
    final m = await mindMap(w, 'Ideas');
    final f = await flowchart(w, 'Hiring');
    final t = w.documents.put('Notes', body: text('Hello'));
    await pumpApp(tester, w);
    expect(inCard(m, find.byKey(const Key('doc-card-mindmap'))), findsOneWidget);
    expect(inCard(f, find.byKey(const Key('doc-card-flowchart'))), findsOneWidget);
    for (final id in [m, f]) {
      expect(inCard(id, find.byKey(const Key('doc-card-text'))), findsNothing, reason: 'not its text');
    }
    expect(inCard(t, find.byKey(const Key('doc-card-text'))), findsOneWidget);
    expect(inCard(t, find.byKey(const Key('doc-card-flowchart'))), findsNothing);
    expect(tester.widget<MindMapThumbnail>(inCard(m, find.byType(MindMapThumbnail))).map.root.text, 'Ideas');
    // Each is drawn by its editor's painter: the nodes' text is painted.
    expect(tester.renderObject(inCard(m, find.byKey(const Key('doc-card-mindmap')))), paints..paragraph());
    expect(tester.renderObject(inCard(f, find.byKey(const Key('doc-card-flowchart')))), paints..paragraph());
    expect(tester.takeException(), isNull);
  });

  testWidgets('a flowchart is fitted into its card and centred, never enlarged', (tester) async {
    final w = world(layout: DocumentsLayout.grid);
    final f = await flowchart(w, 'Hiring');
    await pumpApp(tester, w);
    final p = flowPainter(tester, f);
    final c = p.controller;
    final box = tester.getSize(inCard(f, find.byKey(const Key('doc-card-flowchart'))));
    expect(c.viewportSize, box);
    final shown = c.view.toScreenRect(c.contentBounds()!);
    expect((Offset.zero & box).contains(shown.topLeft) && (Offset.zero & box).contains(shown.bottomRight), isTrue,
        reason: 'all of it in the card: $shown in $box');
    expect(shown.center.dx, moreOrLessEquals(box.width / 2, epsilon: 0.5));
    expect(shown.center.dy, moreOrLessEquals(box.height / 2, epsilon: 0.5));
    expect(c.view.scale, lessThan(1), reason: 'Start and End, 260 units tall, made smaller');

    // A lone small step is not enlarged.
    final d = (fe.decodeFlowchart(w.documents.docs[f]!.body.mapData!) as fe.Decoded).document;
    final one = fe.FlowchartDocument(id: d.id, title: d.title, createdAt: d.createdAt, nodes: [
      fe.FlowNode(id: 's', type: 'process', position: const fe.Point(0, 0), size: const fe.Size(40, 20), text: 'S'),
    ]);
    await w.documents.save(f, title: 'Hiring', body: DocumentBody.flowchart('f', fe.encodeFlowchart(one), ''));
    await tester.pumpAndSettle();
    expect(flowPainter(tester, f).controller.view.scale, 1);
  });

  testWidgets('a save shows the new map; the same map keeps its drawing', (tester) async {
    final w = world(layout: DocumentsLayout.grid);
    final f = await flowchart(w, 'Hiring');
    final m = await mindMap(w, 'Ideas');
    await pumpApp(tester, w);
    expect(flowPainter(tester, f).controller.document.nodes, hasLength(2));
    State mindState() => tester.state(inCard(m, find.byType(MindMapThumbnail)));
    final mindBefore = mindState();
    await w.documents.save(f, title: 'Hiring', body: withStep(w, f, 'Interview'));
    await tester.pumpAndSettle();
    expect(flowPainter(tester, f).controller.document.nodes, hasLength(3));
    expect(identical(mindState(), mindBefore), isTrue, reason: 'the mind map did not change: drawn as it was');
    // The mind map changes too.
    final c = MindMapController(map: const MindMapCodec().decode(w.documents.docs[m]!.body.mapData!));
    c.run((map, cmd) => cmd.addChild(map, map.rootId, text: 'Budget'));
    await w.documents.save(m, title: 'Ideas', body: DocumentBody.mindMap('m', const MindMapCodec().encode(c.map), ''));
    c.dispose();
    await tester.pumpAndSettle();
    expect(mindPainter(tester, m).controller.map.nodeCount, 2, reason: 'what is drawn, not only what is given');
  });

  testWidgets('a mind map is fitted into its card and centred', (tester) async {
    final w = world(layout: DocumentsLayout.grid);
    final m = await mindMap(w, 'Ideas');
    await pumpApp(tester, w);
    final b = mindPainter(tester, m).controller.layout.bounds;
    final box = tester.getSize(inCard(m, find.byKey(const Key('doc-card-mindmap'))));
    final s = [1.0, box.width / (b.width + 32), box.height / (b.height + 32)].reduce((a, x) => a < x ? a : x);
    expect(
        tester.renderObject(inCard(m, find.byKey(const Key('doc-card-mindmap')))),
        paints
          ..translate(x: (box.width - b.width * s) / 2, y: (box.height - b.height * s) / 2)
          ..scale(x: s)
          ..paragraph());
  });

  testWidgets('a map that cannot be read shows the text', (tester) async {
    final w = world(layout: DocumentsLayout.grid);
    final f = w.documents.put('Broken', body: DocumentBody.flowchart('f', 'not a flowchart', 'Start\nEnd'));
    final m = w.documents.put('Broken map', body: DocumentBody.mindMap('m', 'not a map', 'Ideas'));
    await pumpApp(tester, w);
    expect(inCard(f, find.byKey(const Key('doc-card-flowchart'))), findsNothing);
    expect(inCard(m, find.byKey(const Key('doc-card-mindmap'))), findsNothing);
    expect(tester.widget<Text>(inCard(f, find.byKey(const Key('doc-card-text')))).textSpan!.toPlainText(), 'Start\nEnd\n');
    expect(tester.widget<Text>(inCard(m, find.byKey(const Key('doc-card-text')))).textSpan!.toPlainText(), 'Ideas\n');
  });

  testWidgets('narrow cards on a phone draw without errors', (tester) async {
    final w = world(layout: DocumentsLayout.grid);
    await mindMap(w, 'Ideas');
    final f = await flowchart(w, 'Hiring');
    await pumpApp(tester, w, size: const Size(360, 800));
    expect(find.byKey(const Key('doc-card-mindmap')), findsOneWidget);
    expect(find.byKey(const Key('doc-card-flowchart')), findsOneWidget);
    final box = tester.getSize(inCard(f, find.byKey(const Key('doc-card-flowchart'))));
    expect(box.width, greaterThan(0));
    expect(tester.takeException(), isNull);
  });
}
