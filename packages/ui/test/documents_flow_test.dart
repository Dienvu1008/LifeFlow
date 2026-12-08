// P05a T8 (ADR-0073; p05-plan.md C4–C11, §4): documents in the UI, with fakes.
//   C10     Documents after Calendar: the tree, search at the top, "New
//           document", the trash
//   C7      the editor saves by itself: 10 s after typing, on leaving
//   §4      `[[` offers documents and links one; a link shows the current
//           title; backlinks with their sentence; tasks and goals linked
//   C5/C9   the history, newest first; a version restored as a new one
//   C3      a file attached is kept on the device; one from elsewhere says so
//   B4      a viewer edits nothing; a document in the trash or unreadable
//           is not edited over
import 'dart:async';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/document_page.dart';
import 'package:ui/src/documents/document_preview.dart' show showDocumentPreview;
import 'package:ui/src/documents/pdf_import.dart' show looksLikePdf, pdfTitleOf;
import 'package:ui/src/documents/quill_adapter.dart' show highlightHex, textColorHex;

import 'fake_documents.dart';
import 'fake_spaces.dart';
import 'fake_world.dart';
import 'nav.dart';

FakeWorld world({List<TaskView>? tasks}) => FakeWorld(
      tasks: {'A': tasks ?? [task('t1', 'Nấu phở bò')]},
      profiles: [profile('A', 'Dien')],
      activeId: 'A',
    );

Future<void> pumpApp(WidgetTester tester, FakeWorld w, {FakeSpaces? spaces, double width = 1000}) async {
  tester.view.physicalSize = Size(width, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w, spaces: spaces, sharing: spaces, spaceSync: spaces));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  final f = find.byKey(Key(key));
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

Future<void> openDocuments(WidgetTester tester) => goToTab(tester, 'Documents');

/// P06b W3: the save state, in the tooltip of the icon in the app bar.
String docStatus(WidgetTester tester) => tester.widget<IconButton>(find.byKey(const Key('doc-status'))).tooltip!;

/// P06b W3: an entry [key] of the document page's options menu.
Future<void> docMenu(WidgetTester tester, String key) async {
  await tapKey(tester, 'doc-page-menu');
  await tapKey(tester, key);
}

DocumentPageState pageState(WidgetTester tester) => tester.state<DocumentPageState>(find.byType(DocumentPage));

/// Types [text] at the end of the editor's text.
void typeAtEnd(WidgetTester tester, String text) {
  final c = pageState(tester).controller!;
  final at = c.document.length - 1;
  c.replaceText(at, 0, text, TextSelection.collapsed(offset: at + text.length));
}

List<String> saves(FakeWorld w) => [for (final c in w.calls) if (c.startsWith('doc.save:')) c];

void main() {
  testWidgets('C10: Documents after Calendar; New document opens it; typing saves after 10 s (C7)', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    final rail = find.byType(NavigationRail);
    final labels = [for (final t in tester.widgetList<Text>(find.descendant(of: rail, matching: find.byType(Text)))) t.data];
    expect(labels.indexOf('Documents'), labels.indexOf('Calendar') + 1);
    await openDocuments(tester);
    expect(find.byKey(const Key('docs-empty')), findsOneWidget);

    await tester.tap(find.byKey(const Key('docs-fab')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('fab-new-document')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Ghi chú họp');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.create:Ghi chú họp:null'));
    expect(find.byType(DocumentPage), findsOneWidget);
    expect(docStatus(tester), 'Saved');

    typeAtEnd(tester, 'Thứ Hai lúc 9 giờ');
    await tester.pump();
    expect(docStatus(tester), 'Not saved yet');
    expect(saves(w), isEmpty, reason: 'not before 10 s without typing');
    await tester.pump(const Duration(seconds: 9));
    expect(saves(w), isEmpty);
    typeAtEnd(tester, '.');
    await tester.pump(const Duration(seconds: 9));
    expect(saves(w), isEmpty, reason: 'typing again starts the 10 s again');
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(saves(w), ['doc.save:d0:Ghi chú họp:Thứ Hai lúc 9 giờ.']);
    expect(docStatus(tester), 'Saved');

    // Nothing changed: leaving writes nothing more.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w), hasLength(1));
    expect(find.byKey(const ValueKey('doc-d0')), findsOneWidget);
  });

  testWidgets('C7: leaving the page saves it, the title too', (tester) async {
    final w = world();
    final id = w.documents.put('Nhật ký');
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    await tapKey(tester, 'doc-title-edit');
    await tester.enterText(find.byKey(const Key('doc-title')), 'Nhật ký tháng 11');
    typeAtEnd(tester, 'Trời mưa');
    await tester.pump();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w), ['doc.save:$id:Nhật ký tháng 11:Trời mưa']);
    expect(find.text('Nhật ký tháng 11'), findsOneWidget, reason: 'the tree shows the new title');
  });

  testWidgets('C7: the page closed without "back" (the app replaced, a profile switch) still saves', (tester) async {
    final w = world();
    final id = w.documents.put('Nháp');
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    typeAtEnd(tester, 'chưa lưu');
    await tester.pump();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(saves(w), ['doc.save:$id:Nháp:chưa lưu']);
  });

  testWidgets('C7: the app going to the background saves; opening a linked document saves first', (tester) async {
    final w = world();
    final other = w.documents.put('Sách');
    final id = w.documents.put('Nhật ký', body: DocumentBody([
      DocBlock('b1', BlockType.paragraph, runs: [TextRun('Xem '), TextRun('Sách', doc: other)]),
    ]));
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    typeAtEnd(tester, ' hôm nay');
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(saves(w), ['doc.save:$id:Nhật ký:Xem Sách hôm nay']);

    typeAtEnd(tester, '!');
    await tester.pump();
    final state = pageState(tester);
    // Completes when the opened page is closed; not awaited here.
    unawaited(state.openLinkForTest('lifeflow-doc:$other'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-preview')), findsOneWidget, reason: 'a preview first (P06e)');
    expect(saves(w), hasLength(1), reason: 'nothing is saved or left before the choice');
    await tester.tap(find.byKey(const Key('doc-preview-open')));
    await tester.pumpAndSettle();
    expect(saves(w), hasLength(2), reason: 'switching documents saves this one');
    expect(find.byType(DocumentPage, skipOffstage: false), findsNWidgets(2));
  });

  group('P06f: Add a PDF from the button', () {
    Uint8List pdf([int extra = 0]) => Uint8List.fromList([...'%PDF-1.7\n%âãÏÓ\n'.codeUnits.map((c) => c & 0x7f), ...List.filled(extra, 0)]);

    Future<void> menu(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('docs-fab')));
      await tester.pumpAndSettle();
    }

    testWidgets('the button offers a document and a PDF', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      await menu(tester);
      expect(find.text('New document'), findsOneWidget);
      expect(find.text('Add a PDF'), findsOneWidget);
      expect(w.calls.where((c) => c.startsWith('doc.')), isEmpty, reason: 'nothing is made by opening the menu');
    });

    testWidgets('a PDF: the file is kept, a document is made with its name, the file and a line under it, and opened', (tester) async {
      final w = world();
      final bytes = pdf(100);
      w.pickFileResult = PickedFile(name: 'Hóa đơn điện.PDF', mime: 'application/octet-stream', bytes: bytes);
      await pumpApp(tester, w);
      await openDocuments(tester);
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(w.calls.where((c) => c == 'pickFile' || c.startsWith('file.') || c.startsWith('doc.')).toList(), [
        'pickFile',
        'file.add:Hóa đơn điện.PDF',
        'doc.create:Hóa đơn điện:null',
        startsWith('doc.save:d0:Hóa đơn điện:Hóa đơn điện.PDF'),
      ]);
      final body = w.documents.docs['d0']!.body;
      expect([for (final b in body.blocks) b.type], [BlockType.attachment, BlockType.paragraph]);
      expect(body.blocks.first.attachment!.mime, 'application/pdf', reason: 'by what the file is, not what the picker said');
      expect(body.blocks.first.attachment!.size, bytes.length);
      expect(find.byType(DocumentPage), findsOneWidget, reason: 'opened');
      expect(find.byKey(const Key('doc-gone')), findsNothing);
      expect(docStatus(tester), 'Saved');
    });

    testWidgets('a file that is not a PDF, however it is named, makes nothing', (tester) async {
      final w = world();
      w.pickFileResult = PickedFile(name: 'ghi chú.pdf', mime: 'application/pdf', bytes: Uint8List.fromList('chữ thường'.codeUnits));
      await pumpApp(tester, w);
      await openDocuments(tester);
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(find.text('ghi chú.pdf is not a PDF file.'), findsOneWidget);
      expect(w.calls.where((c) => c.startsWith('file.') || c.startsWith('doc.')), isEmpty);
      expect(find.byType(DocumentPage), findsNothing);
    });

    testWidgets('cancelled, or too large to pick: nothing is made', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(w.calls.where((c) => c.startsWith('file.') || c.startsWith('doc.')), isEmpty);
      w.pickTooLarge = true;
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(find.textContaining('larger than'), findsOneWidget);
      expect(w.calls.where((c) => c.startsWith('file.') || c.startsWith('doc.')), isEmpty);
    });

    testWidgets('a file the store will not keep: no document is made', (tester) async {
      final w = world();
      w.pickFileResult = PickedFile(name: 'lớn.pdf', mime: 'application/pdf', bytes: pdf(maxAttachmentBytes));
      await pumpApp(tester, w);
      await openDocuments(tester);
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(find.textContaining('larger than'), findsOneWidget);
      expect(w.calls.where((c) => c.startsWith('doc.')), isEmpty);
    });

    testWidgets('a refused create says why; a refused save still opens the document and says the PDF is not in it', (tester) async {
      final w = world();
      w.pickFileResult = PickedFile(name: 'a.pdf', mime: 'application/pdf', bytes: pdf());
      await pumpApp(tester, w);
      await openDocuments(tester);
      w.documents.failNext = const CommandFailure(CommandFailureKind.validationFailed, reason: 'no room');
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(find.textContaining('No room'), findsOneWidget);
      expect(find.byType(DocumentPage), findsNothing);
      await tester.pump(const Duration(seconds: 8)); // the message goes
      await tester.pumpAndSettle();

      w.documents.failSaveNext = const CommandFailure(CommandFailureKind.validationFailed, reason: 'full');
      await menu(tester);
      await tester.tap(find.byKey(const Key('fab-add-pdf')));
      await tester.pumpAndSettle();
      expect(find.byType(DocumentPage), findsOneWidget);
      expect(find.textContaining('could not be put in it'), findsOneWidget);
    });

    test('the title is the file name without .pdf, trimmed and kept within the limit', () {
      expect(pdfTitleOf('Hóa đơn.pdf'), 'Hóa đơn');
      expect(pdfTitleOf('  Báo cáo .PDF '), 'Báo cáo');
      expect(pdfTitleOf('a.b.pdf'), 'a.b');
      expect(pdfTitleOf('.pdf'), 'PDF');
      expect(pdfTitleOf('   '), 'PDF');
      expect(pdfTitleOf('x' * 300).length, maxDocumentTitleLength);
      expect(pdfTitleOf('notpdf'), 'notpdf');
    });

    test('a PDF starts with %PDF- within the first kilobyte', () {
      List<int> at(int n) => [...List.filled(n, 0x20), ...'%PDF-1.4'.codeUnits];
      expect(looksLikePdf('%PDF-1.4'.codeUnits), isTrue);
      expect(looksLikePdf(at(1000)), isTrue);
      expect(looksLikePdf(at(1020)), isFalse, reason: 'the header must end within the first kilobyte');
      expect(looksLikePdf(const [0x25, 0x50, 0x44, 0x46]), isFalse, reason: 'cut short');
      expect(looksLikePdf('%PDX-1.4'.codeUnits), isFalse);
      expect(looksLikePdf(const []), isFalse);
    });
  });
  group('P06e: the preview of a linked document', () {
    Future<(String, String)> twoDocs(FakeWorld w, {DocumentBody? target, String targetTitle = 'Sách hay'}) async {
      final other = w.documents.put(targetTitle, body: target ?? FakeDocuments.text('Một cuốn sách về nấu ăn.'));
      final id = w.documents.put('Nhật ký', body: DocumentBody([
        DocBlock('b1', BlockType.paragraph, runs: [TextRun('Xem '), TextRun(targetTitle, doc: other), TextRun(' nhé')]),
      ]));
      return (id, other);
    }

    Future<void> openDoc(WidgetTester tester, String id) async {
      await openDocuments(tester);
      await tester.tap(find.byKey(ValueKey('doc-$id')));
      await tester.pumpAndSettle();
    }

    testWidgets('a tap on the link shows the title and the start of the text, and the two choices', (tester) async {
      final w = world();
      final (id, other) = await twoDocs(w);
      await pumpApp(tester, w);
      await openDoc(tester, id);
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsOneWidget);
      expect(tester.widget<Text>(find.byKey(const Key('doc-preview-title'))).data, 'Sách hay');
      expect(find.descendant(of: find.byKey(const Key('doc-preview-text')), matching: find.textContaining('Một cuốn sách về nấu ăn.', findRichText: true)), findsOneWidget);
      expect(find.byKey(const Key('doc-preview-more')), findsNothing, reason: 'it is all there');
      expect(find.text('Keep reading'), findsOneWidget);
      expect(find.text('Open'), findsOneWidget);
      expect(find.byType(DocumentPage), findsOneWidget, reason: 'still on this document');
    });

    testWidgets('"Keep reading" leaves it all as it was: the same page, the typing kept, nothing saved', (tester) async {
      final w = world();
      final (id, other) = await twoDocs(w);
      await pumpApp(tester, w);
      await openDoc(tester, id);
      typeAtEnd(tester, '!!');
      await tester.pump();
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('doc-preview-keep')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsNothing);
      expect(find.byType(DocumentPage), findsOneWidget);
      expect(saves(w), isEmpty);
      expect(pageState(tester).controller!.document.toPlainText(), startsWith('Xem Sách hay nhé!!'));
    });

    testWidgets('tapping outside the sheet is the same as "Keep reading"', (tester) async {
      final w = world();
      final (id, other) = await twoDocs(w);
      await pumpApp(tester, w);
      await openDoc(tester, id);
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      await tester.tapAt(const Offset(500, 40));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsNothing);
      expect(find.byType(DocumentPage), findsOneWidget);
    });

    testWidgets('"Open" saves this document and opens the other one', (tester) async {
      final w = world();
      final (id, other) = await twoDocs(w);
      await pumpApp(tester, w);
      await openDoc(tester, id);
      typeAtEnd(tester, '!');
      await tester.pump();
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('doc-preview-open')));
      await tester.pumpAndSettle();
      expect(saves(w), ['doc.save:$id:Nhật ký:Xem Sách hay nhé!']);
      expect(find.byType(DocumentPage, skipOffstage: false), findsNWidgets(2));
      expect(find.byKey(const Key('doc-preview')), findsNothing);
    });

    testWidgets('a long document shows its start and says it goes on; its files are not shown', (tester) async {
      final w = world();
      final long = DocumentBody([
        DocBlock('t', BlockType.heading1, runs: [TextRun('Mở đầu')]),
        DocBlock('f', BlockType.attachment,
            attachment: const AttachmentRef(hash: 'sha256:0000000000000000000000000000000000000000000000000000000000000000', name: 'bìa.png', size: 1, mime: 'image/png')),
        for (var i = 0; i < 30; i++) DocBlock('p$i', BlockType.paragraph, runs: [TextRun('Đoạn số $i. ' * 8)]),
      ]);
      final (id, other) = await twoDocs(w, target: long);
      await pumpApp(tester, w);
      await openDoc(tester, id);
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview-more')), findsOneWidget);
      expect(find.textContaining('Mở đầu', findRichText: true), findsOneWidget);
      expect(find.textContaining('Đoạn số 0.', findRichText: true), findsOneWidget);
      expect(find.textContaining('Đoạn số 29', findRichText: true), findsNothing);
      expect(find.textContaining('bìa.png', findRichText: true), findsNothing);
      expect(tester.takeException(), isNull);
    });

    testWidgets('an empty document says so; a body this app cannot read says that', (tester) async {
      final w = world();
      final (id, other) = await twoDocs(w, target: DocumentBody([DocBlock('b', BlockType.paragraph)]));
      await pumpApp(tester, w);
      await openDoc(tester, id);
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(find.byKey(const Key('doc-preview-note'))).data, 'This document is empty.');
      await tester.tap(find.byKey(const Key('doc-preview-keep')));
      await tester.pumpAndSettle();
      w.documents.docs[other]!.unreadable = true;
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview-note')), findsOneWidget);
      expect(find.text('This document is empty.'), findsNothing);
    });

    testWidgets('the preview is read-only; a note replaces the text; a link in it is not followed', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      final body = DocumentBody([
        DocBlock('b', BlockType.paragraph, runs: [TextRun('Xem '), TextRun('trang web', url: 'https://example.org'), TextRun(' và '), TextRun('tài liệu', doc: 'x')]),
      ]);
      final ctx = tester.element(find.byType(Scaffold).first);
      unawaited(showDocumentPreview(ctx, title: 'Có link', body: body));
      await tester.pumpAndSettle();
      final editor = tester.widget<q.QuillEditor>(find.byKey(const Key('doc-preview-text')));
      expect(editor.controller.readOnly, isTrue);
      await tester.tap(find.textContaining('trang web', findRichText: true));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsOneWidget, reason: 'nothing happened to the sheet or the page');
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const Key('doc-preview-keep')));
      await tester.pumpAndSettle();

      unawaited(showDocumentPreview(ctx, title: 'Không đọc được', body: body, note: 'Cannot be read here.'));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(find.byKey(const Key('doc-preview-note'))).data, 'Cannot be read here.');
      expect(find.byKey(const Key('doc-preview-text')), findsNothing, reason: 'the note instead of the text');
    });
    testWidgets('a link to a document in the trash, or gone, shows no preview but says why', (tester) async {
      final w = world();
      final (id, other) = await twoDocs(w);
      await pumpApp(tester, w);
      await openDoc(tester, id);
      w.documents.docs[other]!.trashed = true;
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsNothing);
      expect(find.textContaining('trash'), findsWidgets);
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:nowhere'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsNothing);
    });

    testWidgets('a link in a document that is only viewed gives the preview too', (tester) async {
      final spaces = FakeSpaces(spaces: [
        const SpaceView(id: 'personal', shared: false, isShown: false),
        const SpaceView(id: 'fam', shared: true, isShown: true, name: 'Gia đình', role: SpaceRole.viewer),
      ]);
      final w = world();
      final (id, other) = await twoDocs(w);
      await pumpApp(tester, w, spaces: spaces);
      await openDoc(tester, id);
      unawaited(pageState(tester).openLinkForTest('lifeflow-doc:$other'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('doc-preview')), findsOneWidget);
    });
  });

  group('P06e: text colour and highlight', () {
    Future<(FakeWorld, String)> openWithText(WidgetTester tester, String text) async {
      final w = world();
      final id = w.documents.put('Nháp', body: FakeDocuments.text(text));
      await pumpApp(tester, w);
      await openDocuments(tester);
      await tester.tap(find.byKey(ValueKey('doc-$id')));
      await tester.pumpAndSettle();
      return (w, id);
    }

    void select(WidgetTester tester, int from, int to) =>
        pageState(tester).controller!.updateSelection(TextSelection(baseOffset: from, extentOffset: to), q.ChangeSource.local);

    Future<void> pick(WidgetTester tester, String tool, String colour) async {
      await tester.tap(find.byKey(Key(tool)));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(ValueKey('doc-colour-$colour')));
      await tester.pumpAndSettle();
    }

    testWidgets('the selected words take a colour and a highlight; they are saved by name', (tester) async {
      final (w, id) = await openWithText(tester, 'Việc rất quan trọng hôm nay');
      select(tester, 9, 19); // "quan trọng"
      await pick(tester, 'doc-tool-color', 'red');
      await pick(tester, 'doc-tool-highlight', 'yellow');
      await tester.pump(documentIdleSave);
      await tester.pumpAndSettle();
      final runs = w.documents.docs[id]!.body.blocks.first.runs;
      expect([for (final r in runs) (r.text, r.color, r.highlight)], [
        ('Việc rất ', null, null),
        ('quan trọng', TextColor.red, Highlight.yellow),
        (' hôm nay', null, null),
      ]);
      expect(w.documents.docs[id]!.body.encode(), startsWith('{"v":2,'));
    });

    testWidgets('the menu names every colour (not colour alone), and "No colour" takes it away', (tester) async {
      final (w, id) = await openWithText(tester, 'abc def');
      select(tester, 0, 3);
      await tester.tap(find.byKey(const Key('doc-tool-color')));
      await tester.pumpAndSettle();
      for (final n in ['Red', 'Orange', 'Green', 'Blue', 'Purple', 'Grey', 'No colour']) {
        expect(find.text(n), findsOneWidget, reason: n);
      }
      await tester.tap(find.byKey(const ValueKey('doc-colour-blue')));
      await tester.pumpAndSettle();
      await pick(tester, 'doc-tool-highlight', 'pink');
      await tester.tap(find.byKey(const Key('doc-tool-color')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('No colour'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('doc-tool-highlight')));
      await tester.pumpAndSettle();
      expect(find.text('Pink'), findsOneWidget);
      expect(find.text('No highlight'), findsOneWidget);
      await tester.tap(find.text('No highlight'));
      await tester.pumpAndSettle();
      await tester.pump(documentIdleSave);
      await tester.pumpAndSettle();
      expect(w.documents.docs[id]!.body.encode(), startsWith('{"v":1,'), reason: 'with no colour left it is version 1 again');
    });

    testWidgets('on the dark theme the editor gets the dark shades; what is stored is the same name', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final (w, id) = await openWithText(tester, 'abc def');
      select(tester, 0, 3);
      await pick(tester, 'doc-tool-color', 'red');
      await pick(tester, 'doc-tool-highlight', 'pink');
      final first = pageState(tester).controller!.document.toDelta().toList().first;
      expect(first.attributes!['color'], textColorHex(TextColor.red, dark: true));
      expect(first.attributes!['background'], highlightHex(Highlight.pink, dark: true));
      await tester.pump(documentIdleSave);
      await tester.pumpAndSettle();
      expect(w.documents.docs[id]!.body.blocks.first.runs.first.color, TextColor.red);
    });

    testWidgets('a document saved on the light theme opens with the dark shades on the dark theme', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final w = world();
      final id = w.documents.put('Màu', body: DocumentBody([
        DocBlock('b', BlockType.paragraph, runs: [TextRun('xanh', color: TextColor.green), TextRun(' nền', highlight: Highlight.blue)])
      ]));
      await pumpApp(tester, w);
      await openDocuments(tester);
      await tester.tap(find.byKey(ValueKey('doc-$id')));
      await tester.pumpAndSettle();
      final ops = pageState(tester).controller!.document.toDelta().toList();
      expect(ops.first.attributes!['color'], textColorHex(TextColor.green, dark: true));
      expect(ops[1].attributes!['background'], highlightHex(Highlight.blue, dark: true));
    });
    testWidgets('a document with colours opens with them, and a viewer sees them but has no menu', (tester) async {
      final w = world();
      final body = DocumentBody([
        DocBlock('b', BlockType.paragraph, runs: [TextRun('xanh', color: TextColor.green), TextRun(' nền', highlight: Highlight.blue)])
      ]);
      final id = w.documents.put('Màu', body: body);
      final spaces = FakeSpaces(spaces: [
        const SpaceView(id: 'personal', shared: false, isShown: false),
        const SpaceView(id: 'fam', shared: true, isShown: true, name: 'Gia đình', role: SpaceRole.viewer),
      ]);
      await pumpApp(tester, w, spaces: spaces);
      await openDocuments(tester);
      await tester.tap(find.byKey(ValueKey('doc-$id')));
      await tester.pumpAndSettle();
      final ops = pageState(tester).controller!.document.toDelta().toList();
      expect(ops.first.attributes!['color'], textColorHex(TextColor.green, dark: false));
      expect(ops[1].attributes!['background'], highlightHex(Highlight.blue, dark: false));
      expect(find.byKey(const Key('doc-tool-color')), findsNothing);
    });
  });
  testWidgets('the tree: subdocuments indented and folded; new subdocument, move under, trash and restore', (tester) async {
    final w = world();
    final a = w.documents.put('Du lịch');
    final b = w.documents.put('Huế', parentId: a);
    w.documents.put('Hội An', parentId: a);
    final c = w.documents.put('Công thức');
    await pumpApp(tester, w);
    await openDocuments(tester);
    double left(String id) => tester.getTopLeft(find.descendant(of: find.byKey(ValueKey('doc-$id')), matching: find.text(w.documents.docs[id]!.title))).dx;
    expect(left(b), greaterThan(left(a)));
    await tapKey(tester, 'doc-toggle-$a');
    expect(find.text('Huế'), findsNothing, reason: 'folded');
    await tapKey(tester, 'doc-toggle-$a');
    expect(find.text('Huế'), findsOneWidget);

    await tapKey(tester, 'doc-menu-$c');
    await tester.tap(find.text('Move under…'));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-move-to-$c')), findsNothing, reason: 'never under itself');
    await tapKey(tester, 'doc-move-to-$b');
    expect(w.calls, contains('doc.move:$c:$b'));

    await tapKey(tester, 'doc-menu-$a');
    await tester.tap(find.text('New subdocument'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Đà Nẵng');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.create:Đà Nẵng:$a'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tapKey(tester, 'doc-menu-$a');
    await tester.tap(find.text('Move to trash'));
    await tester.pumpAndSettle();
    expect(find.textContaining('and its subdocuments are in the trash'), findsOneWidget);
    expect(find.text('Du lịch'), findsNothing);
    expect(find.text('Huế'), findsNothing);
    await tapKey(tester, 'doc-open-trash');
    expect(find.byKey(ValueKey('doc-trashed-$a')), findsOneWidget);
    expect(find.byKey(ValueKey('doc-trashed-$b')), findsNothing, reason: 'it went with its parent');
    await tapKey(tester, 'doc-restore-$a');
    expect(w.calls, contains('doc.restore:$a'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Huế'), findsOneWidget);
  });

  testWidgets('one search (C4, C12): documents with their passage, tasks; a hit opens', (tester) async {
    final w = world();
    final d = w.documents.put('Công thức', body: FakeDocuments.text('Phở bò: nấu nước dùng 6 giờ'));
    await pumpApp(tester, w);
    await openDocuments(tester);
    // P06b W2: the field left the Documents app bar; the menu opens it.
    expect(find.byKey(const Key('search-field')), findsNothing);
    await openSearchFromMenu(tester);
    await searchFor(tester, 'phở');
    expect(find.byKey(ValueKey('doc-hit-$d')), findsOneWidget);
    expect(find.byKey(const ValueKey('task-hit-t1')), findsOneWidget);
    expect(find.text('Tasks'), findsOneWidget);
    await searchFor(tester, 'không có');
    expect(find.byKey(const Key('doc-no-results')), findsOneWidget);
    await searchFor(tester, 'nước');
    await tester.tap(find.byKey(ValueKey('doc-hit-$d')));
    await tester.pumpAndSettle();
    expect(find.byType(DocumentPage), findsOneWidget);
    // Back from the hit: the search with its results is still there.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-hit-$d')), findsOneWidget);
    await tapKey(tester, 'search-clear');
    expect(find.byKey(const Key('search-empty')), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-tree')), findsOneWidget);
  });

  testWidgets('§4: [[ offers documents and links one; a link shows the current title; backlinks with the sentence',
      (tester) async {
    final w = world();
    final plan = w.documents.put('Kế hoạch');
    final from = w.documents.put('Nhật ký', body: DocumentBody([
      DocBlock('b1', BlockType.paragraph, runs: [TextRun('Đọc '), TextRun('Kế hoạch cũ', doc: plan), TextRun(' trước.')]),
    ]));
    final notes = w.documents.put('Ghi chú');
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$from')));
    await tester.pumpAndSettle();
    final c = pageState(tester).controller!;
    expect(c.document.toPlainText(), contains('Đọc Kế hoạch trước.'), reason: 'the current title, not the stored text');

    typeAtEnd(tester, ' [[');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-link-picker')), findsOneWidget);
    expect(find.byKey(ValueKey('doc-link-pick-$from')), findsNothing, reason: 'never itself');
    await tester.enterText(find.byKey(const Key('doc-link-search')), 'ghi');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('doc-link-pick-$notes')));
    await tester.pumpAndSettle();
    expect(c.document.toPlainText(), contains('trước. Ghi chú'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    final runs = w.documents.docs[from]!.body.blocks.first.runs;
    expect([for (final r in runs) (r.text, r.doc)], [('Đọc ', null), ('Kế hoạch', plan), (' trước. ', null), ('Ghi chú', notes)]);

    // "Create …" from the picker makes the document and links it.
    await tester.tap(find.byKey(ValueKey('doc-$from')));
    await tester.pumpAndSettle();
    final again = pageState(tester).controller!;
    again.updateSelection(TextSelection.collapsed(offset: again.document.length - 1), q.ChangeSource.local);
    typeAtEnd(tester, ' ');
    await tapKey(tester, 'doc-tool-link');
    await tester.enterText(find.byKey(const Key('doc-link-search')), 'Sách hay');
    await tester.pumpAndSettle();
    await tapKey(tester, 'doc-link-create');
    expect(w.calls, contains('doc.create:Sách hay:null'));
    expect(pageState(tester).controller!.document.toPlainText(), contains('Sách hay'));
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('doc-$plan')));
    await tester.pumpAndSettle();
    await docMenu(tester, 'doc-links');
    expect(find.byKey(ValueKey('backlink-$from')), findsOneWidget);
    expect(find.text('Đọc Kế hoạch trước.'), findsOneWidget, reason: 'the sentence around the link');
  });

  testWidgets('linked tasks and goals: link from the menu, shown with their state, opened, unlinked', (tester) async {
    final w = world();
    final d = w.documents.put('Kế hoạch');
    w.documents.itemTitles['t1'] = 'Nấu phở bò';
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$d')));
    await tester.pumpAndSettle();
    await tapKey(tester, 'doc-page-menu');
    await tester.tap(find.text('Link to a task or goal…'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('doc-item-search')), 'phở');
    await tester.pumpAndSettle();
    await tapKey(tester, 'doc-item-task-t1');
    expect(w.calls, contains('doc.link:$d:task:t1'));
    await docMenu(tester, 'doc-links');
    expect(find.byKey(const ValueKey('linked-task-t1')), findsOneWidget);
    expect(find.text('Nấu phở bò'), findsOneWidget);
    await tapKey(tester, 'unlink-task-t1');
    expect(w.calls, contains('doc.unlink:$d:task:t1'));
  });

  testWidgets('C5/C9: the history newest first; a version opens and is restored as a new one', (tester) async {
    final w = world();
    final d = w.documents.put('Thơ');
    await w.documents.save(d, title: 'Thơ', body: FakeDocuments.text('Câu một'));
    await w.documents.save(d, title: 'Thơ', body: FakeDocuments.text('Câu hai'));
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$d')));
    await tester.pumpAndSettle();
    await tapKey(tester, 'doc-page-menu');
    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    final versions = [for (final t in tester.widgetList<Text>(find.textContaining('Version '))) t.data];
    expect(versions, ['Version 3', 'Version 2', 'Version 1']);
    await tapKey(tester, 'revision-$d-r2');
    expect(find.textContaining('Câu một', findRichText: true), findsOneWidget);
    await tapKey(tester, 'revision-restore');
    expect(w.calls, contains('doc.restoreRevision:$d:$d-r2'));
    expect(pageState(tester).controller!.document.toPlainText(), contains('Câu một'), reason: 'opened again');
  });

  testWidgets('C3: a file attached is kept and shown; a file from elsewhere says so; a copy can be saved', (tester) async {
    final w = world();
    final elsewhere = AttachmentRef(hash: 'sha256:${'b' * 64}', name: 'biên bản.pdf', size: 2048, mime: 'application/pdf');
    final d = w.documents.put('Họp', body: DocumentBody([
      DocBlock('a', BlockType.paragraph, runs: [TextRun('Xem tệp')]),
      DocBlock('f', BlockType.attachment, attachment: elsewhere),
    ]));
    w.pickFileResult = PickedFile(name: 'ghi chú.txt', mime: 'text/plain', bytes: Uint8List.fromList([1, 2, 3]));
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tester.tap(find.byKey(ValueKey('doc-$d')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-file-elsewhere-${elsewhere.hash}')), findsOneWidget);
    expect(find.text('On another device · biên bản.pdf · 2 KB'), findsOneWidget);

    pageState(tester).controller!.updateSelection(const TextSelection.collapsed(offset: 7), q.ChangeSource.local);
    await tapKey(tester, 'doc-tool-attach');
    expect(w.calls, containsAllInOrder(['pickFile', 'file.add:ghi chú.txt']));
    expect(find.text('ghi chú.txt · 3 B'), findsOneWidget);
    final hash = w.documents.files.keys.single;
    await tapKey(tester, 'doc-file-save-$hash');
    expect(w.savedFiles['ghi chú.txt'], [1, 2, 3]);
    await tester.pageBack();
    await tester.pumpAndSettle();
    final saved = w.documents.docs[d]!.body;
    expect([for (final b in saved.blocks) b.attachment?.name].whereType<String>(), containsAll(['biên bản.pdf', 'ghi chú.txt']));
  });

  testWidgets('B4: a viewer reads only: no new document, no toolbar, "View only"', (tester) async {
    final w = world();
    final d = w.documents.put('Quy tắc nhà', body: FakeDocuments.text('Rửa bát sau bữa tối'));
    final s = FakeSpaces(spaces: [const SpaceView(id: 'personal', shared: false, isShown: false), SpaceView(
        id: family.id, shared: true, isShown: true, name: family.name, role: SpaceRole.viewer, members: family.members)]);
    await pumpApp(tester, w, spaces: s);
    await openDocuments(tester);
    expect(find.byKey(const Key('docs-fab')), findsNothing);
    expect(find.byKey(ValueKey('doc-menu-$d')), findsNothing);
    await tester.tap(find.byKey(ValueKey('doc-$d')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-toolbar')), findsNothing);
    expect(docStatus(tester), 'View only');
    expect(find.byKey(const Key('doc-title-edit')), findsNothing, reason: 'the title cannot be opened for editing');
    expect(pageState(tester).controller!.readOnly, isTrue);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(saves(w), isEmpty);
  });

  testWidgets('in the trash: read only with Restore; unreadable: said, never edited over; gone: said', (tester) async {
    final w = world();
    final t = w.documents.put('Cũ', body: FakeDocuments.text('Ngày xưa'));
    w.documents.docs[t]!.trashed = true;
    final u = w.documents.put('Mới hơn');
    w.documents.docs[u]!.unreadable = true;
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tapKey(tester, 'doc-open-trash');
    await tester.tap(find.byKey(ValueKey('doc-trashed-$t')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-in-trash')), findsOneWidget);
    expect(pageState(tester).controller!.readOnly, isTrue);
    await tapKey(tester, 'doc-restore');
    expect(w.calls, contains('doc.restore:$t'));
    expect(find.byKey(const Key('doc-in-trash')), findsNothing);
    expect(pageState(tester).controller!.readOnly, isFalse);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(ValueKey('doc-$u')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-unreadable')), findsOneWidget);
    expect(pageState(tester).controller, isNull);
    expect(find.byKey(const Key('doc-toolbar')), findsNothing);
  });

  testWidgets('a task\'s page lists its documents; one opens', (tester) async {
    final w = world();
    final d = w.documents.put('Công thức phở');
    await w.documents.link(d, DocumentItemType.task, 't1');
    await pumpApp(tester, w);
    await openTaskPageFor(tester, 'Nấu phở bò');
    // UX7: the documents are under the files, further down the page.
    await tester.scrollUntilVisible(find.byKey(ValueKey('item-doc-$d')), 200,
        scrollable: find.descendant(of: find.byKey(const Key('task-page')), matching: find.byType(Scrollable)).first);
    expect(find.byKey(ValueKey('item-doc-$d')), findsOneWidget);
    await tapKey(tester, 'item-doc-$d');
    expect(find.byType(DocumentPage), findsOneWidget);
  });
}

/// Opens a task's page from the Overview.
Future<void> openTaskPageFor(WidgetTester tester, String title) async {
  await goToTab(tester, 'Overview');
  await tester.tap(find.text(title));
  await tester.pumpAndSettle();
}
