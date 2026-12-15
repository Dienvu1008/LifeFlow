// UX29 (ADR-0145): mind maps in Documents.
//   add      the +'s New mind map: asked its title, made (in the grid's
//            folder), opened in the mind map editor; a folder's menu too
//   list     a mind map's own icon
//   edit     a change is saved after a pause, as text is; leaving the page
//            saves what was not; nothing changed: nothing saved
//   menu     export as an image, PDF, SVG, OPML or Markdown; rename
//   viewer   a viewer of a shared space only looks
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mindmap_flutter/mindmap_flutter.dart' show MindMapCodec, MindMapEditor;

import 'documents_flow_test.dart' show openDocuments, pumpApp, tapKey, world;
import 'fake_spaces.dart';
import 'fake_world.dart' show FakeWorld;

Future<String> newMindMap(WidgetTester tester, FakeWorld w, String title) async {
  await tester.tap(find.byKey(const Key('docs-fab')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('fab-new-mindmap')));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).last, title);
  await tester.tap(find.text('Add'));
  await tester.pumpAndSettle();
  return w.documents.docs.values.firstWhere((d) => d.title == title).id;
}

MindMapEditor editor(WidgetTester tester) => tester.widget<MindMapEditor>(find.byKey(const Key('mindmap-editor')));

void main() {
  testWidgets('the +: a new mind map, asked its title, opened in the editor; it shows with its own icon', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newMindMap(tester, w, 'Ideas');
    expect(w.calls, contains('doc.createMindMap:Ideas:null'));
    expect(find.byKey(const Key('mindmap-editor')), findsOneWidget);
    expect(editor(tester).controller.map.root.text, 'Ideas');
    expect(editor(tester).controller.readOnly, isFalse);
    expect(find.byTooltip('Fit to screen'), findsWidgets, reason: 'the editor in LifeFlow\'s words');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-icon-mindmap-$id')), findsOneWidget);
  });

  testWidgets('a change is saved after a pause; leaving saves what was not; nothing changed: nothing saved', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newMindMap(tester, w, 'Ideas');
    final c = editor(tester).controller;
    c.run((m, cmd) => cmd.addChild(m, m.rootId, text: 'Budget'));
    await tester.pump();
    expect(w.calls.where((x) => x.startsWith('doc.save:$id')), isEmpty, reason: 'not at once');
    await tester.pump(documentIdleSave + const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(w.calls.where((x) => x.startsWith('doc.save:$id')), hasLength(1));
    final stored = const MindMapCodec().decode(w.documents.docs[id]!.body.mapData!);
    expect([for (final n in stored.preorder()) n.text], ['Ideas', 'Budget']);
    expect(w.documents.docs[id]!.body.kind, DocumentKind.mindmap);
    // Another change, and the page left before the pause ends.
    c.run((m, cmd) => cmd.addChild(m, m.rootId, text: 'Travel'));
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(w.calls.where((x) => x.startsWith('doc.save:$id')), hasLength(2));
    expect(const MindMapCodec().decode(w.documents.docs[id]!.body.mapData!).nodeCount, 3);
    // Opened again and left without a change: nothing saved.
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    expect(editor(tester).controller.map.nodeCount, 3);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(w.calls.where((x) => x.startsWith('doc.save:$id')), hasLength(2));
  });

  testWidgets('the page\'s menu: export as an image and as an outline; rename keeps the map', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newMindMap(tester, w, 'Ideas');
    editor(tester).controller.run((m, cmd) => cmd.addChild(m, m.rootId, text: 'Budget'));
    await tester.pump();
    Future<void> menu(String key) async {
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key(key)));
      await tester.pumpAndSettle();
    }

    await menu('mm-export-opml');
    expect(w.calls.last, startsWith('save:Ideas.opml'));
    await menu('mm-export-svg');
    expect(w.calls.last, 'saveBytes:Ideas.svg');
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    for (final f in ['png', 'pdf', 'markdown']) {
      expect(find.byKey(Key('mm-export-$f')), findsOneWidget, reason: f);
    }
    await tester.tapAt(const Offset(5, 600));
    await tester.pumpAndSettle();
    await menu('doc-rename');
    await tester.enterText(find.byType(TextField).last, 'Plans');
    await tester.tap(find.text('Rename').last);
    await tester.pumpAndSettle();
    final d = w.documents.docs[id]!;
    expect(d.title, 'Plans');
    expect(const MindMapCodec().decode(d.body.mapData!).nodeCount, 2, reason: 'the change before the rename was saved');
  });

  testWidgets('History saves what is shown first', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newMindMap(tester, w, 'Ideas');
    editor(tester).controller.run((m, cmd) => cmd.addChild(m, m.rootId, text: 'Budget'));
    await tester.pump();
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('History').last);
    await tester.pumpAndSettle();
    expect(w.calls.where((x) => x.startsWith('doc.save:$id')), hasLength(1), reason: 'saved before the history opened');
    expect(find.text('History'), findsWidgets);
  });

  testWidgets('a folder\'s menu: New mind map, in it', (tester) async {
    final w = world();
    final f = w.documents.putFolder('Work');
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tapKey(tester, 'doc-folder-menu-$f');
    await tester.tap(find.text('New mind map').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Plan');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.createMindMap:Plan:null:in=$f'));
  });

  testWidgets('a viewer of a shared space only looks', (tester) async {
    final w = world();
    final s = FakeSpaces(spaces: [
      const SpaceView(id: 'personal', shared: false, isShown: false),
      SpaceView(id: family.id, shared: true, isShown: true, name: family.name, role: SpaceRole.viewer, members: family.members),
    ]);
    final id = (await w.documents.createMindMap('Shared') as CommandOk).entityId;
    await pumpApp(tester, w, spaces: s);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    expect(editor(tester).controller.readOnly, isTrue);
    expect(find.byKey(const Key('doc-rename')), findsNothing);
  });
}
