// UX19 (ADR-0135): a PDF as a document of its own. It opens on its pages,
// with the document's title and menu (a new title, its links, history,
// place, archive and trash); it is marked as a PDF in the tree and can have
// subdocuments; a link to it previews the file. A document that holds a PDF
// (made before) stays a text document with the file in it.
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/document_preview.dart' show DocumentPreviewSheet;
import 'package:ui/src/documents/pdf_page.dart';
import 'package:ui/src/l10n/app_localizations.dart';

import 'documents_flow_test.dart' show openDocuments, pumpApp, tapKey, world;
import 'fake_world.dart';

final pdfBytes = Uint8List.fromList('%PDF-1.7 fake'.codeUnits);
final pdfFile = AttachmentRef(hash: 'sha256:${'c' * 64}', name: 'Hợp đồng.pdf', size: pdfBytes.length, mime: 'application/pdf');

/// A PDF document of [pdfFile] (on this device unless [here] is false).
(FakeWorld, String) pdfWorld({bool here = true}) {
  final w = world();
  if (here) w.documents.files[pdfFile.hash] = pdfBytes;
  final d = w.documents.put('Hợp đồng thuê nhà', body: DocumentBody.pdf('f', pdfFile));
  return (w, d);
}

Future<void> openDoc(WidgetTester tester, String id) async {
  await tester.tap(find.byKey(ValueKey('doc-$id')));
  await tester.pumpAndSettle();
}

String appTitle(WidgetTester tester) => tester
    .widgetList<Text>(find.descendant(of: find.byKey(const Key('doc-app-title')), matching: find.byType(Text)))
    .first
    .data!;

void main() {
  testWidgets('it opens on its pages, with the document\'s title and menu; no text editor', (tester) async {
    final (w, d) = pdfWorld();
    await pumpApp(tester, w);
    await openDocuments(tester);
    await openDoc(tester, d);
    expect(find.byType(PdfPage), findsOneWidget);
    expect(find.byType(q.QuillEditor), findsNothing);
    expect(w.pdf.shown.single, same(pdfBytes));
    expect(tester.widget<Text>(find.byKey(const Key('pdf-page-of'))).data, 'Page 1 of 3');
    expect(appTitle(tester), 'Hợp đồng thuê nhà', reason: 'the document\'s title, not the file\'s name');
    expect(find.byKey(const Key('pdf-find')), findsOneWidget, reason: 'the viewer\'s own buttons');
    await tapKey(tester, 'doc-page-menu');
    for (final k in ['doc-rename', 'doc-links', 'doc-move-under', 'doc-trash']) {
      expect(find.byKey(Key(k)), findsOneWidget, reason: k);
    }
    expect(find.byKey(const Key('doc-read-aloud')), findsNothing, reason: 'the viewer reads it aloud');
    await tester.tapAt(const Offset(5, 5)); // the menu goes
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(PdfPage), findsNothing);
    expect(w.calls.where((c) => c.startsWith('doc.save')), isEmpty, reason: 'leaving a PDF saves nothing');
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('a new title from its menu; it stays a PDF', (tester) async {
    final (w, d) = pdfWorld();
    await pumpApp(tester, w);
    await openDocuments(tester);
    await openDoc(tester, d);
    await tapKey(tester, 'doc-page-menu');
    await tapKey(tester, 'doc-rename');
    await tester.enterText(find.byType(TextField).last, 'Hợp đồng 2027');
    await tester.tap(find.widgetWithText(FilledButton, 'Rename'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.save:$d:Hợp đồng 2027:Hợp đồng.pdf'));
    expect(w.documents.docs[d]!.body.kind, DocumentKind.pdf);
    expect(appTitle(tester), 'Hợp đồng 2027');
    expect(find.byType(PdfPage), findsOneWidget);
  });

  testWidgets('its file on another device: said so, its menu still there', (tester) async {
    final (w, d) = pdfWorld(here: false);
    await pumpApp(tester, w);
    await openDocuments(tester);
    await openDoc(tester, d);
    expect(find.byKey(const Key('pdf-not-here')), findsOneWidget);
    expect(find.byKey(const Key('doc-page-menu')), findsOneWidget);
  });

  testWidgets('in the trash: a banner with Restore over its pages, no new title', (tester) async {
    final (w, d) = pdfWorld();
    w.documents.docs[d]!.trashed = true;
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tapKey(tester, 'doc-open-trash');
    await tester.tap(find.byKey(ValueKey('doc-trashed-$d')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-in-trash')), findsOneWidget);
    expect(find.byType(PdfPage), findsOneWidget);
    await tapKey(tester, 'doc-page-menu');
    expect(find.byKey(const Key('doc-rename')), findsNothing);
  });

  testWidgets('the tree: marked as a PDF; it takes a subdocument and keeps its mark beside the fold', (tester) async {
    final (w, d) = pdfWorld();
    final t = w.documents.put('Ghi chú');
    await pumpApp(tester, w);
    await openDocuments(tester);
    Finder icon(String id, IconData i) => find.descendant(of: find.byKey(ValueKey('doc-$id')), matching: find.byIcon(i));
    expect(icon(d, Icons.picture_as_pdf_outlined), findsOneWidget);
    expect(icon(t, Icons.picture_as_pdf_outlined), findsNothing);
    expect(icon(t, Icons.description_outlined), findsOneWidget);

    await tapKey(tester, 'doc-menu-$d');
    await tester.tap(find.text('New subdocument'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Điều khoản cần hỏi');
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();
    expect(w.calls, contains('doc.create:Điều khoản cần hỏi:$d'));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('doc-toggle-$d')), findsOneWidget);
    expect(find.byKey(ValueKey('doc-pdf-mark-$d')), findsOneWidget);
  });

  testWidgets('a document that holds a PDF (made before) is still a text document with the file in it', (tester) async {
    final w = world();
    w.documents.files[pdfFile.hash] = pdfBytes;
    final d = w.documents.put('Cũ', body: DocumentBody([
      DocBlock('f', BlockType.attachment, attachment: pdfFile),
      DocBlock('p', BlockType.paragraph),
    ]));
    await pumpApp(tester, w);
    await openDocuments(tester);
    expect(find.descendant(of: find.byKey(ValueKey('doc-$d')), matching: find.byIcon(Icons.description_outlined)), findsOneWidget);
    await openDoc(tester, d);
    expect(find.byType(q.QuillEditor), findsOneWidget);
    expect(find.byType(PdfPage), findsNothing);
    expect(find.byKey(ValueKey('doc-file-open-${pdfFile.hash}')), findsOneWidget);
  });

  testWidgets('a link\'s preview of a PDF document shows its file', (tester) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: DocumentPreviewSheet(title: 'Hợp đồng', body: DocumentBody.pdf('f', pdfFile))),
    ));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-preview-pdf')), findsOneWidget);
    expect(find.textContaining('Hợp đồng.pdf'), findsOneWidget);
    expect(find.text('This document is empty.'), findsNothing);
  });
}
