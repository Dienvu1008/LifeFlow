// UX7 (ADR-0118): files and pictures on a task's page and in the event
// editor: added (kept first), shown (a picture as a thumbnail, a file as a
// row), opened, saved as a copy, removed; one from another device.
import 'dart:convert';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_world.dart';
import 'nav.dart';

// A 1x1 PNG.
final png = base64Decode('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==');

FakeWorld world({List<AttachmentRef> files = const []}) => FakeWorld(
      tasks: {
        'A': [
          TaskView(id: 't', title: 'Visa', status: 'todo', parentId: null, createdAt: DateTime(2026), files: files),
        ]
      },
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

Future<void> pumpApp(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
}

Future<void> openTask(WidgetTester tester) async {
  await tester.tap(find.text('Visa'));
  await tester.pumpAndSettle();
}

Future<void> menu(WidgetTester tester, String hash, String action) async {
  await tapKey(tester, 'file-menu-$hash');
  await tester.tap(find.byKey(Key('file-$action')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a picture is kept, shown as a thumbnail, opened, saved and removed', (tester) async {
    final w = world();
    w.pickFileResult = PickedFile(name: 'passport.png', mime: 'image/png', bytes: Uint8List.fromList(png));
    await pumpApp(tester, w);
    await openTask(tester);
    expect(find.text('Files'), findsOneWidget);
    expect(find.byKey(const Key('files-section')), findsOneWidget);
    await tapKey(tester, 'file-add');
    expect(w.calls.sublist(w.calls.length - 3), ['pickFile', 'file.add:passport.png', 'files:t:passport.png']);
    final f = w.tasks('A').single.files.single;
    expect(w.documents.files[f.hash], png, reason: 'kept in the encrypted files first');
    expect(find.byKey(ValueKey('file-picture-${f.hash}')), findsOneWidget);
    expect(find.textContaining('Files stay on the device'), findsOneWidget);

    await tester.tap(find.byKey(ValueKey('file-picture-${f.hash}')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('file-picture-view')), findsOneWidget);
    await tester.tap(find.byTooltip('Save a copy'));
    await tester.pumpAndSettle();
    expect(w.savedFiles['passport.png'], png);
    await tester.tapAt(const Offset(5, 5)); // closes the picture
    await tester.pumpAndSettle();

    await menu(tester, f.hash, 'remove');
    expect(w.calls.last, 'files:t:');
    expect(find.byKey(ValueKey('file-picture-${f.hash}')), findsNothing);
  });

  testWidgets('a PDF is a row that opens in the app; another file is saved as a copy', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openTask(tester);
    w.pickFileResult = PickedFile(name: 'form.pdf', mime: 'application/pdf', bytes: Uint8List.fromList(utf8.encode('%PDF')));
    await tapKey(tester, 'file-add');
    w.pickFileResult = PickedFile(name: 'notes.docx', mime: 'application/octet-stream', bytes: Uint8List.fromList(utf8.encode('docx file')));
    await tapKey(tester, 'file-add');
    expect(w.calls.last, 'files:t:form.pdf|notes.docx');
    final [pdf, docx] = w.tasks('A').single.files;
    expect(find.byKey(ValueKey('file-row-${pdf.hash}')), findsOneWidget);
    expect(find.text('form.pdf'), findsOneWidget);
    expect(find.text('4 B'), findsOneWidget);

    await tapKey(tester, 'file-menu-${docx.hash}');
    expect(find.byKey(const Key('file-open')), findsNothing, reason: 'only a PDF opens in the app');
    await tester.tap(find.byKey(const Key('file-save')));
    await tester.pumpAndSettle();
    expect(w.savedFiles['notes.docx'], utf8.encode('docx file'));

    await menu(tester, pdf.hash, 'open');
    expect(w.calls.where((c) => c.startsWith('pdf.open:')), isNotEmpty, reason: 'the PDF page opened');
  });

  testWidgets('the same file twice is said, not added again', (tester) async {
    final w = world();
    w.pickFileResult = PickedFile(name: 'a.txt', mime: 'text/plain', bytes: Uint8List.fromList(utf8.encode('abc')));
    await pumpApp(tester, w);
    await openTask(tester);
    await tapKey(tester, 'file-add');
    final before = w.calls.where((c) => c.startsWith('files:')).length;
    await tapKey(tester, 'file-add');
    expect(w.calls.where((c) => c.startsWith('files:')).length, before);
    expect(find.text('a.txt is already here.'), findsOneWidget);
  });

  testWidgets('too large, or not kept: said; nothing added', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await openTask(tester);
    w.pickTooLarge = true;
    await tapKey(tester, 'file-add');
    expect(find.text('This file is larger than 25.0 MB.'), findsOneWidget);
    expect(w.calls.where((c) => c.startsWith('files:')), isEmpty);
    w.pickTooLarge = false;
    w.pickFileResult = null; // cancelled
    await tapKey(tester, 'file-add');
    expect(w.calls.where((c) => c.startsWith('files:')), isEmpty);
  });

  testWidgets('files from another device: their names, "On another device", no save', (tester) async {
    final hash = 'sha256:${'a' * 64}', other = 'sha256:${'b' * 64}';
    final w = world(files: [
      AttachmentRef(hash: hash, name: 'board.jpg', size: 2048, mime: 'image/jpeg'),
      AttachmentRef(hash: other, name: 'slides.pdf', size: 4096, mime: 'application/pdf'),
    ]);
    await pumpApp(tester, w);
    await openTask(tester);
    expect(find.byKey(ValueKey('file-elsewhere-$hash')), findsOneWidget);
    expect(find.text('4 KB · on another device'), findsOneWidget);
    await tapKey(tester, 'file-menu-$other');
    expect(find.byKey(const Key('file-save')), findsNothing);
    expect(find.byKey(const Key('file-open')), findsNothing);
    expect(find.byKey(const Key('file-remove')), findsOneWidget, reason: 'it can still be removed');
  });

  testWidgets('the event editor keeps files with the event', (tester) async {
    final w = world();
    w.pickFileResult = PickedFile(name: 'slides.pdf', mime: 'application/pdf', bytes: Uint8List.fromList(utf8.encode('%PDF')));
    await pumpApp(tester, w);
    await goToTab(tester, 'Calendar');
    await newEventFromSlot(tester);
    // UX23: added from the sheet, its files on its full page.
    await tester.enterText(find.byKey(const Key('event-title')), 'Lecture');
    await tapKey(tester, 'add-full-page');
    await tapKey(tester, 'file-add');
    expect(w.calls.last, 'file.add:slides.pdf', reason: 'kept now, saved with the event');
    await tapKey(tester, 'event-save');
    final saved = w.calendar.events.values.single.input;
    expect(saved.files.map((f) => f.name), ['slides.pdf']);
  });
}
