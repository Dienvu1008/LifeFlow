// P06g (ADR-0102): the Documents destination as a grid of cards.
//   choice    List (the tree) or Grid, from the app bar; kept on the device
//   cards     title, the start of the text as it is formatted, the date; a
//             file when there is no text; a chip with the subdocuments
//   levels    one level at a time: the chip goes in, "up" and back go out
//   actions   the card's menu, the button under the level shown
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/document_page.dart';
import 'package:ui/src/documents/documents_grid.dart';
import 'package:ui/src/providers.dart';

import 'fake_spaces.dart';
import 'fake_world.dart';
import 'nav.dart';

FakeWorld world({DocumentsLayout layout = DocumentsLayout.list}) {
  final w = FakeWorld(tasks: {'A': []}, profiles: [profile('A', 'Dien')], activeId: 'A');
  w.documentsLayoutValue = layout;
  return w;
}

Future<void> pumpApp(WidgetTester tester, FakeWorld w,
    {FakeSpaces? spaces, Size size = const Size(1000, 1200), double textScale = 1, SyncService? sync}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w, spaces: spaces, sharing: spaces, spaceSync: spaces, sync: sync));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Documents');
}

Future<void> chooseLayout(WidgetTester tester, String key) async {
  await tester.tap(find.byKey(const Key('docs-layout')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)));
  await tester.pumpAndSettle();
}

DocumentBody text(String s, {BlockType type = BlockType.paragraph}) =>
    DocumentBody([DocBlock('b1', type, runs: [TextRun(s)])]);

void main() {
  group('the choice', () {
    testWidgets('the list is the first view; the menu offers both and ticks the one shown', (tester) async {
      final w = world();
      w.documents.put('Du lịch');
      await pumpApp(tester, w);
      expect(find.byKey(const Key('doc-tree')), findsOneWidget);
      expect(find.byKey(const Key('doc-grid')), findsNothing);
      await tester.tap(find.byKey(const Key('docs-layout')));
      await tester.pumpAndSettle();
      expect(find.text('List'), findsOneWidget);
      expect(find.text('Grid'), findsOneWidget);
      final list = tester.widget<CheckedPopupMenuItem<DocumentsLayout>>(find.byKey(const Key('docs-layout-list')));
      final grid = tester.widget<CheckedPopupMenuItem<DocumentsLayout>>(find.byKey(const Key('docs-layout-grid')));
      expect((list.checked, grid.checked), (true, false));
    });

    testWidgets('Grid shows the cards and is kept; List brings the tree back', (tester) async {
      final w = world();
      final a = w.documents.put('Du lịch');
      w.documents.put('Huế', parentId: a);
      w.documents.put('Công thức');
      await pumpApp(tester, w);
      await chooseLayout(tester, 'docs-layout-grid');
      expect(find.byKey(const Key('doc-grid')), findsOneWidget);
      expect(find.byKey(const Key('doc-tree')), findsNothing);
      expect(w.calls, contains('settings.documentsLayout:grid'));
      expect(w.documentsLayoutValue, DocumentsLayout.grid);
      expect(find.byKey(ValueKey('doc-card-$a')), findsOneWidget);
      expect(find.text('Huế'), findsNothing, reason: 'a subdocument is on its own level');
      await chooseLayout(tester, 'docs-layout-list');
      expect(find.byKey(const Key('doc-tree')), findsOneWidget);
      expect(find.text('Huế'), findsOneWidget);
      expect(w.documentsLayoutValue, DocumentsLayout.list);
    });

    testWidgets('a grid chosen before is the first view the next time', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      w.documents.put('Du lịch');
      await pumpApp(tester, w);
      expect(find.byKey(const Key('doc-grid')), findsOneWidget);
      final grid = tester.widget<Icon>(find.descendant(of: find.byKey(const Key('docs-layout')), matching: find.byType(Icon)));
      expect(grid.icon, Icons.grid_view);
    });

    testWidgets('no documents: the same words in both views', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      await pumpApp(tester, w);
      expect(find.byKey(const Key('docs-empty')), findsOneWidget);
    });
  });

  group('the cards', () {
    testWidgets('title, the start of the text, the date; the text keeps its marks and colours', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final id = w.documents.put('Kế hoạch', body: DocumentBody([
        DocBlock('h', BlockType.heading1, runs: [TextRun('Tuần này')]),
        DocBlock('p', BlockType.paragraph, runs: [
          TextRun('Việc '),
          TextRun('quan trọng', marks: {TextMark.bold}, color: TextColor.red, highlight: Highlight.yellow),
        ]),
        DocBlock('t', BlockType.todo, checked: true, runs: [TextRun('Mua vé')]),
        DocBlock('b', BlockType.bullet, runs: [TextRun('Kem chống nắng')]),
      ]));
      await pumpApp(tester, w);
      final card = find.byKey(ValueKey('doc-card-$id'));
      expect(find.descendant(of: card, matching: find.text('Kế hoạch')), findsOneWidget);
      final text = tester.widget<Text>(find.descendant(of: card, matching: find.byKey(const Key('doc-card-text'))));
      expect(text.textSpan!.toPlainText(), 'Tuần này\nViệc quan trọng\n☑ Mua vé\n• Kem chống nắng\n');
      final spans = <TextSpan>[];
      text.textSpan!.visitChildren((s) {
        if (s is TextSpan && s.text != null) spans.add(s);
        return true;
      });
      final strong = spans.firstWhere((s) => s.text == 'quan trọng');
      expect(strong.style!.fontWeight, FontWeight.w700);
      expect(strong.style!.color, const Color(0xFFC62828), reason: 'red, the light theme''s shade');
      expect(strong.style!.backgroundColor, const Color(0xFFFFF59D), reason: 'yellow');
      expect(find.descendant(of: card, matching: find.textContaining('2026')), findsOneWidget, reason: 'the date');
    });

    testWidgets('a document of a file only shows the file; an empty one says so; one that cannot be read says that', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final pdf = w.documents.put('Hóa đơn', body: DocumentBody([
        DocBlock('f', BlockType.attachment,
            attachment: const AttachmentRef(hash: 'sha256:0000000000000000000000000000000000000000000000000000000000000000', name: 'hóa đơn.pdf', size: 3, mime: 'application/pdf')),
        DocBlock('e', BlockType.paragraph),
      ]));
      final empty = w.documents.put('Trống');
      final broken = w.documents.put('Hỏng');
      w.documents.docs[broken]!.unreadable = true;
      await pumpApp(tester, w);
      expect(find.descendant(of: find.byKey(ValueKey('doc-card-$pdf')), matching: find.byKey(const Key('doc-card-file'))), findsOneWidget);
      expect(find.descendant(of: find.byKey(ValueKey('doc-card-$pdf')), matching: find.text('hóa đơn.pdf')), findsOneWidget);
      expect(find.descendant(of: find.byKey(ValueKey('doc-card-$empty')), matching: find.text('This document is empty.')), findsOneWidget);
      expect(tester.widget<Text>(find.descendant(of: find.byKey(ValueKey('doc-card-$broken')), matching: find.byKey(const Key('doc-card-note')))).data, isNot('This document is empty.'));
      expect(find.descendant(of: find.byKey(ValueKey('doc-card-$broken')), matching: find.textContaining('cannot be shown')), findsOneWidget, reason: 'it says it cannot be shown');
    });

    testWidgets('a card follows a save: the new text shows without leaving the grid', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final id = w.documents.put('Nháp', body: text('Cũ'));
      await pumpApp(tester, w);
      String shown() => tester.widget<Text>(find.descendant(of: find.byKey(ValueKey('doc-card-$id')), matching: find.byKey(const Key('doc-card-text')))).textSpan!.toPlainText();
      expect(shown(), 'Cũ\n');
      await w.documents.save(id, title: 'Nháp', body: text('Mới hơn'));
      await tester.pumpAndSettle();
      expect(shown(), 'Mới hơn\n');
    });

    testWidgets('a long document is cut to a few lines', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final id = w.documents.put('Dài', body: DocumentBody([for (var i = 0; i < 20; i++) DocBlock('p$i', BlockType.paragraph, runs: [TextRun('Đoạn số $i dài dài dài')])]));
      await pumpApp(tester, w);
      final s = tester.widget<Text>(find.descendant(of: find.byKey(ValueKey('doc-card-$id')), matching: find.byKey(const Key('doc-card-text')))).textSpan!.toPlainText();
      expect(s, contains('Đoạn số 0'));
      expect(s, isNot(contains('Đoạn số 19')));
      expect(tester.takeException(), isNull);
    });

    testWidgets('a tap opens the document; back is the grid again', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final id = w.documents.put('Nhật ký', body: text('Hôm nay'));
      await pumpApp(tester, w);
      await tester.tap(find.byKey(ValueKey('doc-open-$id')));
      await tester.pumpAndSettle();
      expect(find.byType(DocumentPage), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-grid')), findsOneWidget);
    });

    testWidgets('a phone with a large font: two columns, nothing overflows', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Một tiêu đề khá là dài để xuống dòng nhiều lần trong thẻ', body: text('Nội dung ' * 40));
      w.documents.put('Con', parentId: a);
      w.documents.put('Hai');
      await pumpApp(tester, w, size: const Size(360, 700), textScale: 1.6);
      expect(tester.takeException(), isNull);
      expect(find.byKey(ValueKey('doc-card-$a')), findsOneWidget);
      final first = tester.getRect(find.byKey(ValueKey('doc-card-$a')));
      expect(first.width, lessThan(200));
    });
  });

  group('the levels', () {
    testWidgets('the chip counts the subdocuments and goes into them; "up" and the back button come out', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      final b = w.documents.put('Huế', parentId: a);
      w.documents.put('Hội An', parentId: a);
      final deep = w.documents.put('Chợ Đông Ba', parentId: b);
      w.documents.put('Công thức');
      await pumpApp(tester, w);
      expect(find.descendant(of: find.byKey(ValueKey('doc-card-sub-$a')), matching: find.text('2')), findsOneWidget);
      expect(find.byKey(ValueKey('doc-card-sub-${w.documents.docs.keys.last}')), findsNothing, reason: 'no chip without subdocuments');
      await tester.tap(find.byKey(ValueKey('doc-card-sub-$a')));
      await tester.pumpAndSettle();
      expect(find.text('Công thức'), findsNothing);
      expect(find.byKey(ValueKey('doc-card-$b')), findsOneWidget);
      expect(find.descendant(of: find.byKey(const Key('docs-grid-up')), matching: find.text('Du lịch')), findsOneWidget);

      await tester.tap(find.byKey(ValueKey('doc-card-sub-$b')));
      await tester.pumpAndSettle();
      expect(find.byKey(ValueKey('doc-card-$deep')), findsOneWidget);
      await tester.tap(find.byTooltip('Up one level'));
      await tester.pumpAndSettle();
      expect(find.byKey(ValueKey('doc-card-$b')), findsOneWidget, reason: 'one level up, not the top');
      expect(find.byKey(ValueKey('doc-card-$deep')), findsNothing);

      // The system back button goes up a level too, and only at the top leaves.
      final handled = await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(handled, isTrue);
      expect(find.text('Công thức'), findsOneWidget, reason: 'the top level');
      expect(find.byKey(const Key('docs-grid-up')), findsNothing);
      // At the top it is not taken: the app's own back (nothing to go back to here).
      expect(await tester.binding.handlePopRoute(), isFalse);
    });

    testWidgets('the back button goes up one level at a time, not to the top', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Một');
      final b = w.documents.put('Hai', parentId: a);
      final c = w.documents.put('Ba', parentId: b);
      w.documents.put('Bốn', parentId: c);
      w.documents.put('Ngoài');
      await pumpApp(tester, w);
      for (final id in [a, b, c]) {
        await tester.tap(find.byKey(ValueKey('doc-card-sub-$id')));
        await tester.pumpAndSettle();
      }
      expect(find.text('Bốn'), findsOneWidget);
      expect(await tester.binding.handlePopRoute(), isTrue);
      await tester.pumpAndSettle();
      expect(find.byKey(ValueKey('doc-card-$c')), findsOneWidget, reason: 'the level of Hai');
      expect(find.byKey(const Key('docs-grid-up')), findsOneWidget);
      expect(await tester.binding.handlePopRoute(), isTrue);
      await tester.pumpAndSettle();
      expect(find.byKey(ValueKey('doc-card-$b')), findsOneWidget, reason: 'the level of Một');
      expect(find.text('Ngoài'), findsNothing);
      expect(await tester.binding.handlePopRoute(), isTrue);
      await tester.pumpAndSettle();
      expect(find.text('Ngoài'), findsOneWidget, reason: 'the top');
    });
    testWidgets('the line of the level opens the document it belongs to', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      w.documents.put('Huế', parentId: a);
      await pumpApp(tester, w);
      await tester.tap(find.byKey(ValueKey('doc-card-sub-$a')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('docs-grid-up')));
      await tester.pumpAndSettle();
      expect(find.byType(DocumentPage), findsOneWidget);
    });

    testWidgets('the level goes when its document is trashed from there; an empty level says so', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      final b = w.documents.put('Huế', parentId: a);
      w.documents.put('Công thức');
      await pumpApp(tester, w);
      await tester.tap(find.byKey(ValueKey('doc-card-sub-$a')));
      await tester.pumpAndSettle();
      await w.documents.trash(b);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('docs-grid-empty')), findsOneWidget);
      expect(find.text('There are no subdocuments here.'), findsOneWidget);
      await w.documents.trash(a);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('docs-grid-up')), findsNothing, reason: 'its level is gone: the top');
      expect(find.text('Công thức'), findsOneWidget);
    });

    testWidgets('a document whose parent is trashed or archived shows at the top, as in the list', (tester) async {
      final tree = [
        const DocumentNodeView(id: 'a', title: 'A', orderKey: '1'),
        const DocumentNodeView(id: 'b', title: 'B', parentId: 'gone', orderKey: '2'),
        const DocumentNodeView(id: 'c', title: 'C', parentId: 'a', orderKey: '3'),
      ];
      expect([for (final n in documentsUnder(tree, null)) n.id], ['a', 'b']);
      expect([for (final n in documentsUnder(tree, 'a')) n.id], ['c']);
      expect(subdocumentCounts(tree), {'a': 1});
    });
  });

  group('what can be done from the grid', () {
    testWidgets('the card menu is the list\'s: a new subdocument from it, and the button adds under the level shown', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      await pumpApp(tester, w);
      await tester.tap(find.byKey(ValueKey('doc-menu-$a')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('New subdocument'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Đà Lạt');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.create:Đà Lạt:$a'));
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Inside its level the button adds under it; at the top, at the top.
      await tester.tap(find.byKey(ValueKey('doc-card-sub-$a')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('docs-fab')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('fab-new-document')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Nha Trang');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.create:Nha Trang:$a'));
    });

    testWidgets('back in the list the button adds at the top, not under the level the grid was in', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      w.documents.put('Huế', parentId: a);
      await pumpApp(tester, w);
      await tester.tap(find.byKey(ValueKey('doc-card-sub-$a')));
      await tester.pumpAndSettle();
      await chooseLayout(tester, 'docs-layout-list');
      await tester.tap(find.byKey(const Key('docs-fab')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('fab-new-document')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Ở trên cùng');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.create:Ở trên cùng:null'));
    });
    testWidgets('a PDF added inside a level goes under it', (tester) async {
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      w.documents.put('Huế', parentId: a);
      w.pickFileResult = PickedFile(name: 'vé.pdf', mime: 'application/pdf', bytes: Uint8List.fromList('%PDF-1.4'.codeUnits));
      await pumpApp(tester, w);
      await tester.tap(find.byKey(ValueKey('doc-card-sub-$a')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('docs-fab')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(w.calls, contains('doc.createPdf:vé:vé.pdf:$a'));
    });

    testWidgets('a viewer: cards, no menu on them and no button', (tester) async {
      final spaces = FakeSpaces(spaces: [
        const SpaceView(id: 'personal', shared: false, isShown: false),
        const SpaceView(id: 'fam', shared: true, isShown: true, name: 'Gia đình', role: SpaceRole.viewer),
      ]);
      final w = world(layout: DocumentsLayout.grid);
      final a = w.documents.put('Du lịch');
      await pumpApp(tester, w, spaces: spaces);
      expect(find.byKey(ValueKey('doc-card-$a')), findsOneWidget);
      expect(find.byKey(ValueKey('doc-menu-$a')), findsNothing);
      expect(find.byKey(const Key('docs-fab')), findsNothing);
    });
  });

  group('what a card shows (pure)', () {
    test('a few blocks and characters, files left out; the first file named', () {
      final body = DocumentBody([
        DocBlock('f', BlockType.attachment,
            attachment: const AttachmentRef(hash: 'sha256:0000000000000000000000000000000000000000000000000000000000000000', name: 'a.png', size: 1, mime: 'image/png')),
        for (var i = 0; i < 10; i++) DocBlock('p$i', BlockType.paragraph, runs: [TextRun('dòng $i')]),
      ]);
      final e = excerptOf(body, maxBlocks: 3);
      expect([for (final b in e.blocks) b.id], ['p0', 'p1', 'p2']);
      expect((e.cut, e.firstFile, e.files), (true, 'a.png', 1));
      final none = excerptOf(DocumentBody.empty('x'));
      expect(none.blocks, isEmpty);
      expect((none.cut, none.firstFile, none.files), (false, null, 0));
    });
  });

  group('the setting', () {
    test('a choice made before the stored one is read is not undone by it', () async {
      final stored = Completer<DocumentsLayout>();
      final settings = _SlowSettings(stored.future);
      final c = ProviderContainer(overrides: [settingsServiceProvider.overrideWithValue(settings)]);
      addTearDown(c.dispose);
      expect(c.read(documentsLayoutProvider), DocumentsLayout.list);
      await c.read(documentsLayoutProvider.notifier).set(DocumentsLayout.grid);
      stored.complete(DocumentsLayout.list); // what was stored from before arrives late
      await Future<void>.delayed(Duration.zero);
      expect(c.read(documentsLayoutProvider), DocumentsLayout.grid);
      expect(settings.written, [DocumentsLayout.grid]);
    });

    test('the stored one is the first view when nothing was chosen', () async {
      final settings = _SlowSettings(Future.value(DocumentsLayout.grid));
      final c = ProviderContainer(overrides: [settingsServiceProvider.overrideWithValue(settings)]);
      addTearDown(c.dispose);
      c.read(documentsLayoutProvider);
      await Future<void>.delayed(Duration.zero);
      expect(c.read(documentsLayoutProvider), DocumentsLayout.grid);
    });
  });
}

class _SlowSettings implements SettingsService {
  _SlowSettings(this._stored);
  final Future<DocumentsLayout> _stored;
  final written = <DocumentsLayout>[];
  @override
  Future<DocumentsLayout> documentsLayout() => _stored;
  @override
  Future<void> setDocumentsLayout(DocumentsLayout layout) async => written.add(layout);
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}