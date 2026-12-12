// UX21 (ADR-0137): collapsing part of a document (a Notion-style toggle).
// A toggle's arrow closes it and opens it; what it holds is hidden behind a
// quiet bar and is never lost from the saved document; which toggles are
// closed is kept on this device; undo brings the lines back; the toolbar
// makes chosen lines a toggle (and a toggle a line again); reading aloud
// opens them all.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_test/flutter_test.dart';

import 'documents_flow_test.dart' show openDocuments, pageState, pumpApp, tapKey, world;
import 'fake_world.dart';

DocBlock p(String id, String text, {int indent = 0, bool toggle = false}) =>
    DocBlock(id, BlockType.paragraph, runs: [TextRun(text)], indent: indent, toggle: toggle);

/// "Chuyến đi" holding two lines (one a toggle of its own holding one), then
/// a line after it.
DocumentBody trip() => DocumentBody([
      p('t', 'Chuyến đi', toggle: true),
      p('a', 'Vé máy bay', indent: 1),
      p('h', 'Khách sạn', indent: 1, toggle: true),
      p('h1', 'Phòng đôi', indent: 2),
      p('z', 'Sau đó'),
    ]);

Future<(FakeWorld, String)> openTrip(WidgetTester tester, {Set<String>? closed, DocumentBody? body}) async {
  final w = world();
  final id = w.documents.put('Kế hoạch', body: body ?? trip());
  if (closed != null) w.closedToggleIds[id] = closed;
  await pumpApp(tester, w);
  await openDocuments(tester);
  await tester.tap(find.byKey(ValueKey('doc-$id')));
  await tester.pumpAndSettle();
  return (w, id);
}

String shown(WidgetTester tester) => pageState(tester).controller!.document.toPlainText();

Future<void> leave(WidgetTester tester) async {
  await tester.pageBack();
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a toggle\'s arrow hides what it holds behind a bar, and shows it again; nothing is saved by it', (tester) async {
    final (w, id) = await openTrip(tester);
    expect(find.byKey(const Key('doc-toggle-open')), findsNWidgets(2), reason: 'both toggles, open');
    expect(shown(tester), contains('Phòng đôi'));
    await tester.tap(find.byKey(const Key('doc-toggle-open')).first);
    await tester.pumpAndSettle();
    expect(shown(tester), isNot(contains('Vé máy bay')));
    expect(shown(tester), isNot(contains('Phòng đôi')));
    expect(shown(tester), contains('Sau đó'), reason: 'the line after it stays');
    expect(find.byKey(const Key('doc-fold')), findsOneWidget);
    expect(find.text('3 more lines'), findsOneWidget);
    expect(find.byKey(const Key('doc-toggle-closed')), findsOneWidget);
    expect(w.calls.last, 'settings.closedToggles:$id:t');

    await tester.tap(find.byKey(const Key('doc-toggle-closed')));
    await tester.pumpAndSettle();
    expect(shown(tester), contains('Vé máy bay'));
    expect(shown(tester), contains('Phòng đôi'));
    expect(find.byKey(const Key('doc-fold')), findsNothing);
    expect(w.calls.last, 'settings.closedToggles:$id:');
    await leave(tester);
    expect(w.calls.where((c) => c.startsWith('doc.save')), isEmpty, reason: 'opening and closing changes nothing saved');
  });

  testWidgets('closed toggles open closed the next time (on this device); the bar opens one', (tester) async {
    final (_, _) = await openTrip(tester, closed: {'h'});
    expect(shown(tester), contains('Khách sạn'));
    expect(shown(tester), isNot(contains('Phòng đôi')));
    expect(find.text('1 more line'), findsOneWidget);
    await tester.tap(find.byKey(const Key('doc-fold')));
    await tester.pumpAndSettle();
    expect(shown(tester), contains('Phòng đôi'));
  });

  testWidgets('a toggle closed inside a closed one stays closed when the outer opens', (tester) async {
    final (w, id) = await openTrip(tester, closed: {'h'});
    await tester.tap(find.byKey(const Key('doc-toggle-open'))); // the outer one
    await tester.pumpAndSettle();
    expect(w.closedToggleIds[id], {'t', 'h'});
    await tester.tap(find.byKey(const Key('doc-toggle-closed')));
    await tester.pumpAndSettle();
    expect(shown(tester), contains('Khách sạn'));
    expect(shown(tester), isNot(contains('Phòng đôi')), reason: 'the inner one still closed');
  });

  testWidgets('typing with a toggle closed saves the whole document, what it holds included', (tester) async {
    final (w, id) = await openTrip(tester, closed: {'t'});
    final c = pageState(tester).controller!;
    final at = c.document.length - 1;
    c.replaceText(at, 0, '!', TextSelection.collapsed(offset: at + 1));
    await tester.pump();
    await leave(tester);
    final body = w.documents.docs[id]!.body;
    expect([for (final b in body.blocks) (b.id, b.text, b.indent, b.toggle)], [
      ('t', 'Chuyến đi', 0, true),
      ('a', 'Vé máy bay', 1, false),
      ('h', 'Khách sạn', 1, true),
      ('h1', 'Phòng đôi', 2, false),
      ('z', 'Sau đó!', 0, false),
    ]);
  });

  testWidgets('undo after closing brings the lines back', (tester) async {
    final (w, id) = await openTrip(tester);
    await tester.tap(find.byKey(const Key('doc-toggle-open')).first);
    await tester.pumpAndSettle();
    pageState(tester).controller!.undo();
    await tester.pumpAndSettle();
    expect(shown(tester), contains('Vé máy bay'));
    await leave(tester);
    expect(w.closedToggleIds[id], isEmpty, reason: 'what is shown is what is kept');
    expect(w.documents.docs[id]!.body.blocks, hasLength(5));
  });

  testWidgets('after an undo, the page closed without "back" keeps what is shown', (tester) async {
    final (w, id) = await openTrip(tester);
    await tester.tap(find.byKey(const Key('doc-toggle-open')).first);
    await tester.pumpAndSettle();
    expect(w.closedToggleIds[id], {'t'});
    pageState(tester).controller!.undo();
    await tester.pump();
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    expect(w.closedToggleIds[id], isEmpty);
  });

  testWidgets('after an undo, the app going to the background keeps what is shown', (tester) async {
    final (w, id) = await openTrip(tester);
    await tester.tap(find.byKey(const Key('doc-toggle-open')).first);
    await tester.pumpAndSettle();
    pageState(tester).controller!.undo();
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(w.closedToggleIds[id], isEmpty);
    expect(find.byKey(const Key('doc-toggle-open')), findsNWidgets(2), reason: 'still on the page');
  });

  testWidgets('the toolbar: the chosen lines become a toggle holding the others; again, a line again', (tester) async {
    final (w, id) = await openTrip(
        tester,
        body: DocumentBody([
          p('x', 'Việc cần làm'),
          p('y', 'Mua sữa'),
          p('v', 'Gọi điện'),
          p('z', 'Cuối'),
        ]));
    final c = pageState(tester).controller!;
    final end = 'Việc cần làm\nMua sữa\nGọi'.length;
    c.updateSelection(TextSelection(baseOffset: 2, extentOffset: end), q.ChangeSource.local);
    await tester.pump();
    await tapKey(tester, 'doc-tool-toggle');
    expect(find.byKey(const Key('doc-toggle-open')), findsOneWidget);
    await leave(tester);
    var body = w.documents.docs[id]!.body;
    expect([for (final b in body.blocks) (b.text, b.indent, b.toggle)], [
      ('Việc cần làm', 0, true),
      ('Mua sữa', 1, false),
      ('Gọi điện', 1, false),
      ('Cuối', 0, false),
    ]);

    await tester.tap(find.byKey(ValueKey('doc-$id')));
    await tester.pumpAndSettle();
    final c2 = pageState(tester).controller!;
    c2.updateSelection(const TextSelection.collapsed(offset: 1), q.ChangeSource.local);
    await tester.pump();
    await tapKey(tester, 'doc-tool-toggle');
    expect(find.byKey(const Key('doc-toggle-open')), findsNothing);
    await leave(tester);
    body = w.documents.docs[id]!.body;
    expect([for (final b in body.blocks) (b.text, b.indent, b.toggle)], [
      ('Việc cần làm', 0, false),
      ('Mua sữa', 0, false),
      ('Gọi điện', 0, false),
      ('Cuối', 0, false),
    ]);
  });

  testWidgets('reading aloud opens every toggle first (what is read is shown)', (tester) async {
    await openTrip(tester, closed: {'t', 'h'});
    expect(shown(tester), isNot(contains('Vé máy bay')));
    await tapKey(tester, 'doc-page-menu');
    await tapKey(tester, 'doc-read-aloud');
    expect(shown(tester), contains('Vé máy bay'));
    expect(shown(tester), contains('Phòng đôi'));
    expect(find.byKey(const Key('doc-fold')), findsNothing);
  });

  testWidgets('a viewer can open and close toggles too (only this device keeps it)', (tester) async {
    final w = world();
    final id = w.documents.put('Kế hoạch', body: trip());
    w.documents.docs[id]!.trashed = true; // in the trash: view only
    await pumpApp(tester, w);
    await openDocuments(tester);
    await tapKey(tester, 'doc-open-trash');
    await tester.tap(find.byKey(ValueKey('doc-trashed-$id')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-toggle-open')).first);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-fold')), findsOneWidget);
    expect(w.closedToggleIds[id], {'t'});
  });
}
