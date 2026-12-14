// UX20 (ADR-0136): where a linked document's preview shows, chosen in
// Settings → Documents and kept on this device: a sheet from the bottom (as
// before) or a popup in the middle, with the same text and choices.
import 'dart:async';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show SystemChannels;
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/document_page.dart';

import 'documents_flow_test.dart' show openDocuments, pageState, pumpApp, world;
import 'fake_world.dart';

/// A document linking to "Sách", its page open; the link tapped.
Future<(FakeWorld, String)> tapLink(WidgetTester tester, {LinkPreviewStyle style = LinkPreviewStyle.sheet}) async {
  final w = world();
  w.linkPreview = style;
  final other = w.documents.put('Sách', body: DocumentBody([DocBlock('s', BlockType.paragraph, runs: [TextRun('Chương một')])]));
  final id = w.documents.put('Nhật ký', body: DocumentBody([
    DocBlock('b1', BlockType.paragraph, runs: [TextRun('Xem '), TextRun('Sách', doc: other)]),
  ]));
  await pumpApp(tester, w);
  await openDocuments(tester);
  await tester.tap(find.byKey(ValueKey('doc-$id')));
  await tester.pumpAndSettle();
  unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
  await tester.pumpAndSettle();
  return (w, other);
}

void main() {
  testWidgets('by default the preview is a sheet from the bottom', (tester) async {
    await tapLink(tester);
    expect(find.byKey(const Key('doc-preview')), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    expect(find.byKey(const Key('doc-preview-popup')), findsNothing);
  });

  testWidgets('as a popup: the same title, text and choices in the middle; Open opens it, Keep reading stays', (tester) async {
    final (w, other) = await tapLink(tester, style: LinkPreviewStyle.popup);
    final popup = find.byKey(const Key('doc-preview-popup'));
    expect(popup, findsOneWidget);
    expect(find.byType(BottomSheet), findsNothing);
    expect(find.descendant(of: popup, matching: find.text('Sách')), findsOneWidget);
    expect(find.descendant(of: popup, matching: find.byKey(const Key('doc-preview-text'))), findsOneWidget);
    final r = tester.getRect(find.descendant(of: popup, matching: find.byType(Material)).first);
    final screen = tester.getSize(find.byType(MaterialApp));
    expect(r.center.dx, moreOrLessEquals(screen.width / 2, epsilon: 2), reason: 'in the middle');
    expect(r.width, lessThanOrEqualTo(560));
    await tester.tap(find.byKey(const Key('doc-preview-keep')));
    await tester.pumpAndSettle();
    expect(popup, findsNothing);
    expect(find.byType(DocumentPage), findsOneWidget, reason: 'reading on here');

    unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-preview-open')));
    await tester.pumpAndSettle();
    expect(find.byType(DocumentPage, skipOffstage: false), findsNWidgets(2), reason: 'the linked document opened');
    expect(w.calls.where((c) => c.startsWith('doc.save')), isEmpty);
  });

  testWidgets('Settings → Documents: the choice, kept on the device', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await tester.tap(find.text('Settings').first);
    await tester.pumpAndSettle();
    final choice = find.byKey(const Key('link-preview-style'));
    await tester.dragUntilVisible(choice, find.byType(ListView).last, const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(tester.widget<SegmentedButton<LinkPreviewStyle>>(choice).selected, {LinkPreviewStyle.sheet});
    await tester.tap(find.text('In a popup'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('settings.linkPreview:popup'));
    expect(w.linkPreview, LinkPreviewStyle.popup);
    expect(tester.widget<SegmentedButton<LinkPreviewStyle>>(choice).selected, {LinkPreviewStyle.popup});
  });

  // UX22: the owner tapped a link and only got a caret (and the keyboard on
  // Android): Quill opens links while editing only on Ctrl+click or a long
  // press. A plain tap on the link itself now shows the preview.
  {
    testWidgets('a plain tap on a [[link]] shows its preview, no caret left in the text', (tester) async {
      final w = world();
      final other = w.documents.put('Sách', body: DocumentBody([DocBlock('s', BlockType.paragraph, runs: [TextRun('Chương một')])]));
      final id = w.documents.put('Nhật ký', body: DocumentBody([
        DocBlock('b1', BlockType.paragraph, runs: [TextRun('Sách', doc: other)]),
      ]));
      await pumpApp(tester, w);
      await openDocuments(tester);
      await tester.tap(find.byKey(ValueKey('doc-$id')));
      await tester.pumpAndSettle();
      final line = find.descendant(
          of: find.byType(DocumentPage),
          matching: find.byWidgetPredicate((x) => x is RichText && x.text.toPlainText().contains('Sách')));
      final editor = tester.widget<q.QuillEditor>(find.byType(q.QuillEditor)).focusNode;
      editor.requestFocus(); // as when the person was typing
      await tester.pumpAndSettle();
      expect(editor.hasFocus, isTrue);
      await tester.tapAt(tester.getTopLeft(line.first) + const Offset(12, 8));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsOneWidget);
      expect(find.byKey(const Key('doc-preview-title')), findsOneWidget);
      expect(editor.hasFocus, isFalse, reason: 'no caret and no keyboard for the text');
      await tester.tap(find.byKey(const Key('doc-preview-keep')));
      await tester.pumpAndSettle();
      expect(editor.hasFocus, isFalse, reason: 'and not given back when the preview closes');
    }, variant: const TargetPlatformVariant({TargetPlatform.windows, TargetPlatform.android}));
  }

  testWidgets('a plain tap on a web link only puts the caret there (as before)', (tester) async {
    // A copy of the address would finish (and say so) if it were made.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async => null);
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    final w = world();
    final id = w.documents.put('Nhật ký', body: DocumentBody([
      DocBlock('b1', BlockType.paragraph, runs: [TextRun('Trang web', url: 'https://example.com/')]),
    ]));
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    final line = find.descendant(
        of: find.byType(DocumentPage),
        matching: find.byWidgetPredicate((x) => x is RichText && x.text.toPlainText().contains('Trang web')));
    await tester.tapAt(tester.getTopLeft(line.first) + const Offset(12, 8));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-preview')), findsNothing);
    expect(find.textContaining('Copied the address'), findsNothing);
    expect(tester.widget<q.QuillEditor>(find.byType(q.QuillEditor)).focusNode.hasFocus, isTrue, reason: 'the caret is put there');
  });

  testWidgets('a popup chosen before is how a link shows the next time', (tester) async {
    await tapLink(tester, style: LinkPreviewStyle.popup);
    expect(find.byKey(const Key('doc-preview-popup')), findsOneWidget);
  });
}
