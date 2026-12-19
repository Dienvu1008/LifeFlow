// S5-2 (ADR-0150): sketches in Documents.
//   add       the +'s New sketch: asked its title, made (in the grid's folder),
//             opened in the sketch editor, which says "This device only"; a
//             folder's menu too; its own icon in the list and on the grid card
//   edit      a change is saved after a short pause as an autosave, and when
//             the page is left; nothing changed: nothing saved; rename saves
//             what is shown first
//   trash     a sketch in the trash is shown, and cannot be changed
//   opening   a file that is not on this device, a newer one's, a damaged one:
//             said, and nothing is written over it
//   words     the editor's words come from LifeFlow's 14 languages
import 'dart:async';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart' show ImagePlaceholderReason, ShapeFill, SketchCanvas, SketchEditorController, SketchLocalizations, SketchLocalizationsEn, SketchTool;
import 'package:ui/src/documents/document_page.dart' show openDocumentPage;
import 'package:ui/src/documents/sketch_localizations.dart';
import 'package:ui/src/documents/sketch_page.dart' show sketchIdleSave;
import 'package:ui/src/l10n/app_localizations.dart' show AppLocalizations;
import 'package:ui/src/providers.dart' show initialLanguageProvider;

import 'documents_flow_test.dart' show openDocuments, pumpApp, tapKey, world;
import 'documents_grid_flow_test.dart' as grid show pumpApp, world;
import 'fake_sketches.dart' show FakeSketches;
import 'fake_spaces.dart' show FakeSpaces;
import 'fake_sync.dart' show FakeSync;
import 'fake_world.dart' show FakeWorld, appWith;

Future<String> newSketch(WidgetTester tester, FakeWorld w, String title) async {
  await tester.tap(find.byKey(const Key('docs-fab')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('fab-new-sketch')));
  await tester.pumpAndSettle();
  await tester.enterText(find.byType(TextField).last, title);
  await tester.tap(find.text('Add'));
  await tester.pumpAndSettle();
  return w.documents.docs.values.firstWhere((d) => d.title == title).id;
}

SketchEditorController controller(WidgetTester tester) => tester.widget<SketchCanvas>(find.byKey(const Key('sketch-canvas'))).controller;

Iterable<String> saves(FakeWorld w, String id) => w.calls.where((x) => x.startsWith('sketch.save:$id'));

void main() {
  testWidgets('the +: a new sketch, asked its title, opened in the editor, on this device only; its own icon', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newSketch(tester, w, 'Floor plan');
    expect(w.calls, contains('sketch.create:Floor plan:null'));
    expect(find.byKey(const Key('sketch-canvas')), findsOneWidget);
    expect(find.byKey(const Key('sketch-toolbar')), findsOneWidget);
    expect(find.byKey(const Key('sketch-local-only')), findsOneWidget);
    expect(find.text('This device only'), findsOneWidget);
    expect(find.byTooltip('Undo (Ctrl+Z)'), findsWidgets, reason: 'the editor in LifeFlow\'s words');
    expect(controller(tester).documentInfo.id, id, reason: 'the host\'s id');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-icon-sketch-$id')), findsOneWidget);
    expect(tester.widget<Icon>(find.byKey(ValueKey('doc-icon-sketch-$id'))).icon, Icons.draw_outlined, reason: 'its own icon');
    expect(saves(w, id), isEmpty, reason: 'opened and left: nothing saved');
  });

  testWidgets('a change is saved after a short pause as an autosave; leaving saves what was not; unchanged: nothing', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newSketch(tester, w, 'Plan');
    final c = controller(tester);
    c.rename('Plan v2');
    await tester.pump();
    expect(saves(w, id), isEmpty, reason: 'not at once');
    await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(saves(w, id), ['sketch.save:$id:autosave']);
    expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'Plan v2');
    expect(c.isDirty, isFalse, reason: 'marked saved');
    // Another change, and the page left before the pause ends.
    c.rename('Plan v3');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(2));
    expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'Plan v3');
    // Opened again and left with no change: nothing saved.
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    expect(controller(tester).documentInfo.title, 'Plan v3');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(2));
  });

  testWidgets('the drawing takes input when it can be changed', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    await newSketch(tester, w, 'Plan');
    final ignore = tester.widget<IgnorePointer>(find.ancestor(of: find.byKey(const Key('sketch-canvas')), matching: find.byType(IgnorePointer)).first);
    expect(ignore.ignoring, isFalse);
  });

  testWidgets('the app pausing saves what is shown, at once', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newSketch(tester, w, 'Plan');
    controller(tester).rename('Before the call');
    await tester.pump();
    expect(saves(w, id), isEmpty);
    // The app going to the background starts with inactive, then hidden, then paused.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    expect(saves(w, id), ['sketch.save:$id:autosave']);
    expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'Before the call');
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });

  testWidgets('a rename of the entry saves what is shown first, and the drawing keeps its change', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newSketch(tester, w, 'Plan');
    controller(tester).rename('Drawing title');
    await tester.pump();
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-rename')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Renamed');
    await tester.tap(find.text('Rename').last);
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(1), reason: 'saved before the rename');
    expect(w.documents.docs[id]!.title, 'Renamed');
    expect(w.documents.docs[id]!.body.kind.name, 'sketch', reason: 'the entry stays a sketch');
  });

  testWidgets('a failed save is said and tried again at the next change; nothing is lost', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openDocuments(tester);
    final id = await newSketch(tester, w, 'Plan');
    final c = controller(tester);
    c.rename('One');
    w.sketches.failNext = const CommandFailure(CommandFailureKind.validationFailed, reason: 'storage full');
    await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(c.isDirty, isTrue, reason: 'still to be saved');
    expect(saves(w, id), isEmpty);
    c.rename('Two');
    await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
    await tester.pumpAndSettle();
    expect(saves(w, id), hasLength(1));
    expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'Two');
  });

  testWidgets('a sketch in the trash is shown and cannot be changed', (tester) async {
    final w = world();
    final id = w.sketches.put('Old plan');
    w.documents.docs[id]!.trashed = true;
    await pumpApp(tester, w);
    await openDocuments(tester);
    unawaited(openDocumentPage(tester.element(find.byType(Scaffold).first), id));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sketch-canvas')), findsOneWidget, reason: 'it is shown');
    expect(find.byKey(const Key('sketch-toolbar')), findsNothing);
    expect(find.byKey(const Key('doc-in-trash')), findsOneWidget);
    bool ignoring() => tester.widget<IgnorePointer>(find.ancestor(of: find.byKey(const Key('sketch-canvas')), matching: find.byType(IgnorePointer)).first).ignoring;
    expect(ignoring(), isTrue, reason: 'no pen, no finger');
    final c = controller(tester);
    c.rename('Changed in the trash');
    await tester.pump(sketchIdleSave + const Duration(seconds: 1));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w, id), isEmpty, reason: 'nothing is saved over a sketch in the trash');
  });
  testWidgets('a file not on this device, a newer one\'s and a damaged one are said, and nothing is written over them', (tester) async {
    final w = world();
    final lost = w.sketches.put('Lost');
    w.sketches.files.remove(lost);
    final damaged = w.sketches.put('Damaged', file: (id) => Uint8List.fromList([1, 2, 3, 4]));
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$damaged')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sketch-unreadable')), findsOneWidget);
    expect(find.textContaining('cannot be shown'), findsOneWidget);
    expect(find.byKey(const Key('sketch-canvas')), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('doc-$lost')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sketch-unreadable')), findsOneWidget, reason: 'no file: said, not opened');
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect([for (final c in w.calls) if (c.startsWith('sketch.save')) c], isEmpty);
  });

  group('the history of a sketch (ADR-0152)', () {
    Future<void> openHistory(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('History').last);
      await tester.pumpAndSettle();
    }

    testWidgets('its menu has History and links (S5-5a); the history lists what was saved, newest first, with why', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      final id = await newSketch(tester, w, 'Plan');
      controller(tester).rename('One');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-links')), findsOneWidget, reason: 'S5-5a: a sketch takes links');
      expect(find.text('Link to a task or goal…'), findsOneWidget);
      expect(find.text('History'), findsOneWidget);
      await tester.tapAt(const Offset(5, 600));
      await tester.pumpAndSettle();
      controller(tester).rename('Two');
      await tester.pump();
      await openHistory(tester);
      expect(find.byKey(const Key('sketch-history')), findsOneWidget);
      expect(saves(w, id), hasLength(2), reason: 'what was shown was saved before the history opened');
      expect(find.byKey(ValueKey('sketch-revision-$id-r3')), findsOneWidget);
      final rows = tester.widgetList<ListTile>(find.byType(ListTile)).toList();
      expect([for (final r in rows) (r.title as Text).data], ['Version 3', 'Version 2', 'Version 1']);
      expect(find.textContaining('Saved automatically'), findsOneWidget, reason: 'the pause saved one on its own');
      expect(find.textContaining('Saved ·'), findsNWidgets(2), reason: 'the first drawing and the one saved on leaving to the history');
    });

    testWidgets('a revision is shown as it was and cannot be changed; restoring it makes it the sketch again, as a new version', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      final id = await newSketch(tester, w, 'Plan');
      controller(tester).rename('Changed');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      await openHistory(tester);
      await tester.tap(find.byKey(ValueKey('sketch-revision-$id-r1')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sketch-revision-canvas')), findsOneWidget);
      expect(tester.widget<IgnorePointer>(find.ancestor(of: find.byKey(const Key('sketch-revision-canvas')), matching: find.byType(IgnorePointer)).first).ignoring, isTrue);
      expect(find.byKey(const Key('sketch-toolbar')), findsNothing);
      await tester.tap(find.byKey(const Key('sketch-revision-restore')));
      await tester.pumpAndSettle();
      expect(w.calls, contains('sketch.restoreRevision:$id:$id-r1'));
      expect(find.text('Restored as a new version.'), findsOneWidget);
      // Back on the sketch, which is what the revision was.
      expect(find.byKey(const Key('sketch-canvas')), findsOneWidget);
      expect(controller(tester).documentInfo.title, 'x', reason: 'the first drawing\'s own title');
      expect(controller(tester).isDirty, isFalse);
      expect(w.sketches.versions[id], 3);
      expect(saves(w, id), hasLength(1), reason: 'restoring is not a save');
    });

    testWidgets('a revision that cannot be read is said; a sketch in the trash can be looked at, not restored', (tester) async {
      final w = world();
      final id = w.sketches.put('Old');
      w.sketches.revisionFiles['$id-r1'] = Uint8List.fromList([1, 2, 3]);
      await pumpApp(tester, w);
      await openDocuments(tester);
      unawaited(openDocumentPage(tester.element(find.byType(Scaffold).first), id));
      await tester.pumpAndSettle();
      await openHistory(tester);
      await tester.tap(find.byKey(ValueKey('sketch-revision-$id-r1')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sketch-revision-unreadable')), findsOneWidget);
      expect(find.byKey(const Key('sketch-revision-restore')), findsNothing, reason: 'nothing to restore from');
      await tester.pageBack();
      await tester.pageBack();
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      w.sketches.revisionFiles['$id-r1'] = FakeSketches.emptySketch(id); // a readable one now
      w.documents.docs[id]!.trashed = true;
      unawaited(openDocumentPage(tester.element(find.byType(Scaffold).first), id));
      await tester.pumpAndSettle();
      await openHistory(tester);
      await tester.tap(find.byKey(ValueKey('sketch-revision-$id-r1')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('sketch-revision-restore')), findsNothing, reason: 'in the trash: looked at only');
    });
  });

  testWidgets('a folder\'s menu: New sketch, in it', (tester) async {
    final w = world();
    final f = w.documents.putFolder('Work');
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tapKey(tester, 'doc-folder-menu-$f');
    await tester.tap(find.text('New sketch').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Wireframe');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('sketch.create:Wireframe:null:in=$f'));
  });

  testWidgets('on the grid a sketch\'s card has its icon and says it is on this device only', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Floor plan');
    await grid.pumpApp(tester, w);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: find.byKey(const Key('doc-card-sketch'))), findsOneWidget);
    expect(find.descendant(of: card, matching: find.text('This device only')), findsOneWidget);
    expect(find.descendant(of: card, matching: find.byKey(const Key('doc-card-text'))), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('S5-4d: with sync on, neither the card nor the page says "This device only"; with it off, both do', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Floor plan');
    final sync = FakeSync(on: true)..lastResult = SyncOutcome.upToDate;
    addTearDown(sync.dispose);
    await grid.pumpApp(tester, w, sync: sync);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: find.byKey(const Key('doc-card-sketch'))), findsOneWidget);
    expect(find.text('This device only'), findsNothing);
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sketch-canvas')), findsOneWidget);
    expect(find.byKey(const Key('sketch-local-only')), findsNothing);
    sync
      ..on = false
      ..changed();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('sketch-local-only')), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets('S5-5a: a sketch is never offered "Move to a space…" (its list menu, its page); a text document is', (tester) async {
    final w = world();
    final sk = w.sketches.put('Floor plan');
    final doc = w.documents.put('Notes');
    final spaces = FakeSpaces(spaces: [
      const SpaceView(id: 'personal', shared: false, isShown: true),
      const SpaceView(id: 'fam', shared: true, isShown: false, name: 'Family', role: SpaceRole.editor),
    ]);
    await pumpApp(tester, w, spaces: spaces);
    await openDocuments(tester);
    await tapKey(tester, 'doc-menu-$doc');
    expect(find.text('Move to a space…'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tapKey(tester, 'doc-menu-$sk');
    expect(find.text('Move under…'), findsOneWidget, reason: 'its menu is open');
    expect(find.text('Move to a space…'), findsNothing);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('doc-$sk')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-page-menu')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-links')), findsOneWidget);
    expect(find.text('Move to a space…'), findsNothing);
    expect(tester.takeException(), isNull);
  });
  group('the editor\'s words in LifeFlow\'s languages', () {
    const en = SketchLocalizationsEn();
    SketchLocalizations of(String code) => lifeFlowSketchLocalizations(Locale(code));

    test('in English every word is the Sketch packages\' own', () {
      final a = of('en');
      for (final t in SketchTool.values) {
        expect(a.toolName(t), en.toolName(t), reason: '$t');
      }
      for (final k in se.ShapeKind.values) {
        expect(a.shapeKindName(k), en.shapeKindName(k), reason: '$k');
      }
      for (final f in ShapeFill.values) {
        expect(a.shapeFillName(f), en.shapeFillName(f));
      }
      for (final r in se.ConnectorRouting.values) {
        expect(a.routingName(r), en.routingName(r));
      }
      for (final h in se.ArrowHead.values) {
        expect(a.arrowHeadName(h), en.arrowHeadName(h));
      }
      for (final d in se.LineDash.values) {
        expect(a.lineDashName(d), en.lineDashName(d));
      }
      for (final x in se.TextAlignment.values) {
        expect(a.textAlignName(x), en.textAlignName(x));
      }
      for (final x in se.BrushType.values) {
        expect(a.brushTypeName(x), en.brushTypeName(x));
      }
      for (final x in se.ZOrder.values) {
        expect(a.zOrderName(x), en.zOrderName(x));
      }
      for (final x in se.AlignMode.values) {
        expect(a.alignModeName(x), en.alignModeName(x));
      }
      for (final x in se.RejectionCode.values) {
        expect(a.rejectedMessage(x, const {}), en.rejectedMessage(x, const {}), reason: '$x');
      }
      for (final n in [0, 1, 2, 12]) {
        expect(a.layerElementCount(n), en.layerElementCount(n));
        expect(a.connectorEndsDangling(n), en.connectorEndsDangling(n));
        expect(a.connectorValuesUnknown(n), en.connectorValuesUnknown(n));
      }
      expect(a.lossySaveMessage(missing: 1, damaged: 2), en.lossySaveMessage(missing: 1, damaged: 2));
      expect(a.lossySaveMessage(missing: 3, damaged: 0), en.lossySaveMessage(missing: 3, damaged: 0));
      expect(a.lossySaveMessage(missing: 0, damaged: 1), en.lossySaveMessage(missing: 0, damaged: 1));
      expect(a.importRefusedMessage(se.ImportRefusal.tooLarge, {'bytes': 30 * 1048576, 'limitBytes': 25 * 1048576}),
          en.importRefusedMessage(se.ImportRefusal.tooLarge, {'bytes': 30 * 1048576, 'limitBytes': 25 * 1048576}));
      expect(a.importRefusedMessage(se.ImportRefusal.tooManyPixels, {'width': 9000, 'height': 10, 'limitSide': 8192}),
          en.importRefusedMessage(se.ImportRefusal.tooManyPixels, {'width': 9000, 'height': 10, 'limitSide': 8192}));
      expect((a.colorSwatchLabel(0xFF1B1B1B, selected: true), a.colorSwatchLabel(0xFF1B1B1B, selected: false)),
          (en.colorSwatchLabel(0xFF1B1B1B, selected: true), en.colorSwatchLabel(0xFF1B1B1B, selected: false)));
      expect((a.brushWidthLabel(2.5), a.brushOpacityLabel(60), a.layerLocked('L'), a.layerHidden('L')),
          (en.brushWidthLabel(2.5), en.brushOpacityLabel(60), en.layerLocked('L'), en.layerHidden('L')));
      expect((a.undo, a.redo, a.cancel, a.untitledSketch, a.defaultLayerName(2), a.defaultFrameTitle(3), a.canvasLabel),
          (en.undo, en.redo, en.cancel, en.untitledSketch, en.defaultLayerName(2), en.defaultFrameTitle(3), en.canvasLabel));
    });

    test('in every language every word is there, with its values filled in', () {
      for (final locale in AppLocalizations.supportedLocales) {
        final a = of(locale.languageCode);
        final all = <String>[
          for (final t in SketchTool.values) a.toolName(t),
          for (final k in se.ShapeKind.values) a.shapeKindName(k),
          for (final f in ShapeFill.values) a.shapeFillName(f),
          for (final x in se.ConnectorRouting.values) a.routingName(x),
          for (final x in se.ArrowHead.values) a.arrowHeadName(x),
          for (final x in se.LineDash.values) a.lineDashName(x),
          for (final x in se.TextAlignment.values) a.textAlignName(x),
          for (final x in se.BrushType.values) a.brushTypeName(x),
          for (final x in se.ZOrder.values) a.zOrderName(x),
          for (final x in se.AlignMode.values) a.alignModeName(x),
          for (final x in se.RejectionCode.values) a.rejectedMessage(x, const {}),
          for (final x in se.ImportRefusal.values) a.importRefusedMessage(x, {'bytes': 3 << 20, 'limitBytes': 25 << 20, 'width': 9000, 'height': 10, 'limitSide': 8192}),
          for (final n in [0, 1, 2, 5, 12, 21]) ...[a.layerElementCount(n), a.connectorEndsDangling(n), a.connectorValuesUnknown(n)],
          a.lossySaveMessage(missing: 1, damaged: 2),
          a.lossySaveMessage(missing: 4, damaged: 0),
          a.lossySaveMessage(missing: 0, damaged: 1),
          a.shapeToolTooltip('X'), a.shapeFillTooltip('X'), a.polygonSidesTooltip(5), a.polygonSidesOption(5), a.routingTooltip('X'),
          a.arrowHeadTooltip(start: true, headName: 'X'), a.arrowHeadTooltip(start: false, headName: 'X'), a.lineDashTooltip('X'),
          a.fontSizeTooltip('16'), a.textAlignTooltip('X'), a.brushTooltip('X'), a.colorSwatchLabel(0xFF112233, selected: true),
          a.colorSwatchLabel(0xFF112233, selected: false), a.brushWidthLabel(2.5), a.brushOpacityLabel(60), a.layerLocked('L'), a.layerHidden('L'),
          a.imageUnavailable(missing: true), a.imageUnavailable(missing: false), a.imageNotExported('sha256:x'),
          a.defaultLayerName(2), a.defaultFrameTitle(3),
          a.modeWhiteboardTooltip, a.modeSketchTooltip, a.insertImage, a.framesMenu, a.frameSelection, a.addToSelectedFrame, a.removeFromFrame,
          a.deleteFrameWithContents, a.removeWaypoints, a.bold, a.stickyNoteColor, a.undo, a.redo, a.deleteSelection, a.duplicate, a.arrange,
          a.alignAndDistribute, a.distributeHorizontally, a.distributeVertically, a.fitToContent, a.zoom100, a.layers, a.layersTitle, a.addLayer,
          a.hideLayer, a.showLayer, a.lockLayer, a.unlockLayer, a.untitledSketch, a.lossySaveTitle, a.lossySaveConfirm, a.cancel,
          a.activeLayerMissing, a.selectOneFrame, a.elementLocked, a.canvasLabel, a.textEditorLabel,
          for (final r in ImagePlaceholderReasonValues.all) a.imagePlaceholder(r),
        ];
        for (final s in all) {
          expect(s.trim(), isNotEmpty, reason: locale.languageCode);
          expect(s, isNot(contains('{')), reason: '${locale.languageCode}: a value left unfilled in "$s"');
          expect(s, isNot(contains('}')), reason: '${locale.languageCode}: "$s"');
        }
      }
    });

    test('in Vietnamese the words are Vietnamese, and a language LifeFlow lacks gets English', () {
      final vi = of('vi');
      expect((vi.undo, vi.toolName(SketchTool.pen), vi.shapeKindName(se.ShapeKind.rectangle), vi.layerElementCount(0)),
          ('Hoàn tác', 'Bút', 'Hình chữ nhật', 'Chưa có đối tượng'));
      expect(vi.layerElementCount(3), '3 đối tượng');
      expect(of('de').undo, 'Rückgängig');
      expect(of('xx').undo, 'Undo', reason: 'English when LifeFlow has no such language');
      expect(of('ru').layerElementCount(2), '2 элемента');
      expect(of('ru').layerElementCount(5), '5 элементов');
      expect(of('ru').layerElementCount(21), '21 элемент');
    });

    testWidgets('the editor shows them: in the app\'s language, with no English left in the toolbar', (tester) async {
      final w = world();
      final id = w.sketches.put('Kế hoạch');
      w.appLanguageValue = 'vi';
      tester.view.physicalSize = const Size(1000, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      addTearDown(w.dispose);
      await tester.pumpWidget(appWith(w, extra: [initialLanguageProvider.overrideWithValue('vi')]));
      await tester.pumpAndSettle();
      unawaited(openDocumentPage(tester.element(find.byType(Scaffold).first), id));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Hoàn tác (Ctrl+Z)'), findsWidgets);
      expect(find.byTooltip('Undo (Ctrl+Z)'), findsNothing);
      expect(find.text('Chỉ trên thiết bị này'), findsOneWidget);
    });
  });
}
/// The reasons an image placeholder is drawn (the package's enum, listed).
class ImagePlaceholderReasonValues {
  static const all = ImagePlaceholderReason.values;
}
