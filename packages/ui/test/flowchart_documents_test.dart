// UX30 (ADR-0146): flowcharts in Documents.
//   add      the +'s New flowchart: asked its title, made, opened in the
//            flowchart editor (a Start step joined to an End step); a
//            folder's menu too
//   list     a flowchart's own icon
//   edit     a change is saved after a pause, as text is; leaving the page
//            saves what was not; undone before the pause, or nothing
//            changed: nothing saved
//   layout   narrow: the shapes and properties in sheets; wide: beside
//   menu     export as an image or as a flowchart file; rename
//   viewer   a viewer of a shared space only looks
import 'package:application/application.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;
import 'package:flowchart_flutter/flowchart_flutter.dart' show FlowchartCanvas, FlowchartController, FlowchartStrings;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/flowchart_page.dart' show flowchartStringsOf;
import 'package:ui/src/l10n/app_localizations.dart' show AppLocalizations;

import 'documents_flow_test.dart' show openDocuments, pumpApp, tapKey, world;
import 'fake_spaces.dart';
import 'fake_world.dart' show FakeWorld;

Future<String> newFlowchart(WidgetTester tester, FakeWorld w, String title) async {
  await tester.tap(find.byKey(const Key('docs-fab')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('fab-new-flowchart')));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).last, title);
  await tester.tap(find.text('Add'));
  await tester.pumpAndSettle();
  return w.documents.docs.values.firstWhere((d) => d.title == title).id;
}

FlowchartCanvas canvas(WidgetTester tester) => tester.widget<FlowchartCanvas>(find.byKey(const Key('flowchart-canvas')));
FlowchartController controller(WidgetTester tester) => canvas(tester).controller;

/// The flowchart stored for [id].
fe.FlowchartDocument stored(FakeWorld w, String id) => (fe.decodeFlowchart(w.documents.docs[id]!.body.mapData!) as fe.Decoded).document;

List<String> texts(fe.FlowchartDocument d) => [for (final n in d.nodes.values) n.text]..sort();

Iterable<String> saves(FakeWorld w, String id) => w.calls.where((x) => x.startsWith('doc.save:$id'));

void main() {
  testWidgets('the +: a new flowchart, asked its title, opened in the editor; it shows with its own icon', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    expect(w.calls, contains('doc.createFlowchart:Hiring:null'));
    expect(texts(controller(tester).document), ['End', 'Start']);
    expect(canvas(tester).readOnly, isFalse);
    expect(find.byTooltip('Fit to screen'), findsWidgets, reason: 'the editor in LifeFlow\'s words');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-icon-flowchart-$id')), findsOneWidget);
    expect(saves(w, id), isEmpty, reason: 'opened and left: nothing saved');
  });

  testWidgets('a change is saved after a pause; leaving saves what was not; opened again: nothing saved', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    final c = controller(tester);
    c.addNode('process', at: const Offset(0, 100), text: 'Interview');
    await tester.pump();
    c.setTool(c.tool); // a notification that changes nothing
    await tester.pump(documentIdleSave ~/ 2);
    expect(saves(w, id), isEmpty, reason: 'not at once');
    await tester.pump(documentIdleSave);
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(1));
    expect(texts(stored(w, id)), ['End', 'Interview', 'Start']);
    expect(w.documents.docs[id]!.body.kind, DocumentKind.flowchart);
    // A pan is not a change.
    c.panBy(const Offset(40, 0));
    await tester.pump(documentIdleSave + const Duration(seconds: 1));
    expect(saves(w, id), hasLength(1));
    // Another change, and the page left before the pause ends.
    c.addNode('decision', at: const Offset(0, 300), text: 'Offer?');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(2));
    expect(texts(stored(w, id)), ['End', 'Interview', 'Offer?', 'Start']);
    // Opened again and left without a change: nothing saved.
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    expect(controller(tester).document.nodes, hasLength(4));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(2));
  });

  testWidgets('a change undone before the pause ends: nothing saved', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    controller(tester).addNode('process', at: const Offset(0, 100), text: 'Interview');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('tb-undo')));
    await tester.pump(documentIdleSave + const Duration(seconds: 1));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), isEmpty);
  });

  testWidgets('narrow: the shapes and the properties open in sheets; the search bar opens', (tester) async {
    final w = world();
    await pumpApp(tester, w, width: 390);
    await openDocuments(tester);
    await newFlowchart(tester, w, 'Hiring');
    expect(find.byKey(const Key('fc-palette')), findsNothing);
    await tester.tap(find.byKey(const Key('fc-sheet-shapes')));
    await tester.pumpAndSettle();
    expect(find.text('Decision'), findsWidgets, reason: 'the shapes, in LifeFlow\'s words');
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('fc-sheet-properties')));
    await tester.pumpAndSettle();
    expect(find.text('Nothing selected'), findsOneWidget);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('fc-search')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fc-search-bar')), findsOneWidget);
    await tester.tap(find.byKey(const Key('fc-check')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fc-diagnostics')), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
  });

  testWidgets('wide: the shapes and the properties beside the canvas, the toolbar above', (tester) async {
    final w = world();
    await pumpApp(tester, w, width: 1400);
    await openDocuments(tester);
    await newFlowchart(tester, w, 'Hiring');
    expect(find.byKey(const Key('fc-palette')), findsOneWidget);
    expect(find.byKey(const Key('fc-properties')), findsOneWidget);
    expect(find.byKey(const ValueKey('tb-duplicate')), findsOneWidget, reason: 'the whole toolbar');
    expect(find.byKey(const Key('fc-sheet-shapes')), findsNothing);
  });

  testWidgets('the page\'s menu: export as a flowchart file and as an image; rename keeps the change', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    controller(tester).addNode('process', at: const Offset(0, 100), text: 'Interview');
    await tester.pump();
    Future<void> menu(String key) async {
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key(key)));
      await tester.pumpAndSettle();
    }

    await menu('fc-export-json');
    expect(w.calls.last, startsWith('save:Hiring.flowchart.json'));
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fc-export-png')), findsOneWidget);
    await tester.tapAt(const Offset(5, 590));
    await tester.pumpAndSettle();
    await menu('doc-rename');
    await tester.enterText(find.byType(TextField).last, 'Hiring 2026');
    await tester.tap(find.text('Rename').last);
    await tester.pumpAndSettle();
    expect(w.documents.docs[id]!.title, 'Hiring 2026');
    expect(texts(stored(w, id)), ['End', 'Interview', 'Start'], reason: 'the change before the rename was saved');
  });

  testWidgets('History saves what is shown first', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    controller(tester).addNode('process', at: const Offset(0, 100), text: 'Interview');
    await tester.pump();
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('History').last);
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(1), reason: 'saved before the history opened');
  });

  testWidgets('a revision restored is shown in the editor, and not saved again', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    final c = controller(tester);
    c.addNode('process', at: const Offset(0, 100), text: 'Interview');
    await tester.pump(documentIdleSave + const Duration(seconds: 1));
    c.addNode('process', at: const Offset(0, 300), text: 'Offer');
    await tester.pump(documentIdleSave + const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(2));
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('History').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('revision-$id-r2')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('revision-restore')));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.restoreRevision:$id:$id-r2'));
    expect(identical(controller(tester), c), isTrue, reason: 'the same editor');
    expect(texts(c.document), ['End', 'Interview', 'Start']);
    await tester.pump(documentIdleSave + const Duration(seconds: 1));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(2), reason: 'what was restored is what is stored');
  });

  testWidgets('a subprocess step: Create subprocess makes a flowchart under this one, links it, opens it; Back returns', (tester) async {
    final w = world();
    await pumpApp(tester, w, width: 1400);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    final c = controller(tester);
    final step = c.addNode('subprocess', at: const Offset(0, 100), text: 'Interview')!;
    c.selectNodes([step]);
    await tester.pump();
    final create = find.widgetWithText(OutlinedButton, 'Create subprocess');
    expect(create, findsOneWidget, reason: 'the properties panel offers it');
    expect(tester.widget<ButtonStyleButton>(create).onPressed, isNotNull, reason: 'not disabled');
    await tester.tap(create);
    await tester.pumpAndSettle();
    final child = w.documents.docs.values.singleWhere((d) => d.title == 'Interview');
    expect(child.parentId, id, reason: 'a subdocument of this flowchart');
    expect(child.body.kind, DocumentKind.flowchart);
    expect(w.calls, contains('doc.createFlowchart:Interview:$id'));
    expect(texts(stored(w, id)), contains('Interview'));
    expect(stored(w, id).nodes[step]!.subflowId, child.id, reason: 'saved with its link');
    expect(texts(controller(tester).document), ['End', 'Start'], reason: 'the subprocess page is open');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(identical(controller(tester), c), isTrue, reason: 'the parent, as it was');
    expect(c.document.nodes[step]!.subflowId, child.id);
    // Now the step opens the one it has.
    c.requestOpenSubflow(step);
    await tester.pumpAndSettle();
    expect(w.documents.docs.values.where((d) => d.title == 'Interview'), hasLength(1), reason: 'none made again');
    expect(texts(controller(tester).document), ['End', 'Start']);
    expect(saves(w, id), hasLength(1));
  });

  testWidgets('a subprocess without a title takes the type\'s name; one that is gone says so; a viewer only opens', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newFlowchart(tester, w, 'Hiring');
    final c = controller(tester);
    final blank = c.addNode('subprocess', at: const Offset(0, 100))!;
    c.requestOpenSubflow(blank);
    await tester.pumpAndSettle();
    expect(w.documents.docs.values.where((d) => d.parentId == id).single.title, 'Subprocess');
    await tester.pageBack();
    await tester.pumpAndSettle();
    final child = stored(w, id).nodes[blank]!.subflowId!;
    // Its flowchart is in the trash: it says so and stays.
    w.documents.docs[child]!.trashed = true;
    c.requestOpenSubflow(blank);
    await tester.pumpAndSettle();
    expect(find.text('This link points to a document that is not here.'), findsOneWidget);
    expect(find.byKey(const Key('flowchart-canvas')), findsOneWidget);
    expect(w.documents.docs.values.where((d) => d.parentId == id), hasLength(1), reason: 'none made again');
  });

  testWidgets('a viewer opens a subprocess that exists and makes none', (tester) async {
    final w = world();
    final s = FakeSpaces(spaces: [
      const SpaceView(id: 'personal', shared: false, isShown: false),
      SpaceView(id: family.id, shared: true, isShown: true, name: family.name, role: SpaceRole.viewer, members: family.members),
    ]);
    final child = (await w.documents.createFlowchart('Part') as CommandOk).entityId;
    final parent = (await w.documents.createFlowchart('Whole') as CommandOk).entityId;
    final d = stored(w, parent);
    final linked = fe.FlowchartDocument(id: d.id, title: d.title, createdAt: d.createdAt, nodes: [
      fe.FlowNode(id: 'a', type: 'subprocess', position: const fe.Point(0, 0), size: const fe.Size(120, 60), text: 'Part', subflowId: child),
      fe.FlowNode(id: 'b', type: 'subprocess', position: const fe.Point(0, 100), size: const fe.Size(120, 60), text: 'None'),
    ]);
    w.documents.docs[parent]!.body = DocumentBody.flowchart('f', fe.encodeFlowchart(linked), 'Part\nNone');
    await pumpApp(tester, w, spaces: s);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$parent')));
    await tester.pumpAndSettle();
    controller(tester).requestOpenSubflow('b');
    await tester.pumpAndSettle();
    expect(w.calls.where((x) => x.startsWith('doc.createFlowchart:None')), isEmpty, reason: 'a viewer makes none');
    controller(tester).requestOpenSubflow('a');
    await tester.pumpAndSettle();
    expect(canvas(tester).readOnly, isTrue);
    expect(find.byKey(const Key('flowchart-canvas')), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(w.documents.docs[parent]!.title, 'Whole');
  });

  testWidgets('a folder\'s menu: New flowchart, in it', (tester) async {
    final w = world();
    final f = w.documents.putFolder('Work');
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tapKey(tester, 'doc-folder-menu-$f');
    await tester.tap(find.text('New flowchart').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Plan');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.createFlowchart:Plan:null:in=$f'));
  });

  testWidgets('the editor\'s words come from LifeFlow\'s languages', (tester) async {
    late FlowchartStrings s;
    await tester.pumpWidget(Localizations(
      locale: const Locale('vi'),
      delegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate],
      child: Builder(builder: (context) {
        s = flowchartStringsOf(context);
        return const SizedBox();
      }),
    ));
    const en = FlowchartStrings();
    expect((s.fitToScreen, s.undo, s.diagnostics, s.search), ('Vừa màn hình', 'Hoàn tác', 'Kiểm tra lưu đồ', 'Tìm kiếm'));
    for (final (vi, def) in [(s.nodeTypes, en.nodeTypes), (s.profiles, en.profiles), (s.layoutDirections, en.layoutDirections)]) {
      expect(vi.keys.toSet(), def.keys.toSet(), reason: 'every name the editor asks for');
      for (final k in def.keys) {
        expect(vi[k], isNot(def[k]), reason: k);
      }
    }
  });

  testWidgets('a viewer of a shared space only looks', (tester) async {
    final w = world();
    final s = FakeSpaces(spaces: [
      const SpaceView(id: 'personal', shared: false, isShown: false),
      SpaceView(id: family.id, shared: true, isShown: true, name: family.name, role: SpaceRole.viewer, members: family.members),
    ]);
    final id = (await w.documents.createFlowchart('Shared') as CommandOk).entityId;
    await pumpApp(tester, w, spaces: s);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    expect(canvas(tester).readOnly, isTrue);
    expect(find.byKey(const ValueKey('tb-undo')), findsNothing);
    expect(find.byKey(const Key('fc-sheet-shapes')), findsNothing);
    expect(find.byKey(const Key('fc-check')), findsNothing);
    expect(find.byKey(const Key('fc-search')), findsOneWidget, reason: 'a viewer may search');
    expect(find.byKey(const Key('doc-rename')), findsNothing);
  });
}
