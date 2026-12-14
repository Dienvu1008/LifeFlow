// UX25 (ADR-0141): a document pinned to a time, to plan reading it. The
// grid's + on a chosen span pins a document there; on the Calendar's day and
// week grids (and the Timeline's) a pin is a block in its own colour with a
// pin mark: a tap shows its sheet (open the document, remove the pin), a
// drag moves it. In the Timeline's list it is a row: a tap opens the
// document; its X removes the pin.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/documents/document_page.dart' show DocumentPage;
import 'package:ui/src/timeline_model.dart' show mergeRanges;

import 'fake_world.dart';
import 'nav.dart';

final mon = testToday; // Monday 2026-11-09
final thu = mon.addDays(3);
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), testZone);

DocumentPinItem pinOf(String id, String doc, String title, LocalDate d, int from, int to) =>
    DocumentPinItem(pinId: id, documentId: doc, title: title, start: at(d, from), end: at(d, to));

FakeWorld world({List<DocumentPinItem> pins = const []}) {
  final w = FakeWorld(tasks: {'A': []}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: pins);
  return w;
}

Future<void> pumpApp(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Future<void> pumpDay(WidgetTester tester, FakeWorld w) async {
  await pumpApp(tester, w);
  await goToTab(tester, 'Calendar');
  await tester.tap(find.byKey(ValueKey('month-cell-$thu')));
  await tester.pumpAndSettle();
}

/// The hour grid starts at 06:00 at its top in these tests (48 px an hour).
Offset slotAt(WidgetTester tester, LocalDate d, int minute) =>
    tester.getTopLeft(find.byKey(ValueKey('grid-$d'))) + Offset(30, 28 + (minute - 360) * 48 / 60 + 4);

void main() {
  testWidgets('the grid\'s +: pin a document there, chosen from every document', (tester) async {
    final w = world();
    final paper = w.documents.put('Paper');
    w.documents.put('Chapter 3', parentId: paper);
    await pumpDay(tester, w);
    await tester.tapAt(slotAt(tester, thu, 14 * 60));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('slot-pin')));
    await tester.pumpAndSettle();
    expect(find.text('Pin which document?'), findsOneWidget);
    final chapter = w.documents.docs.values.firstWhere((d) => d.title == 'Chapter 3').id;
    expect(find.descendant(of: find.byKey(ValueKey('pick-doc-$chapter')), matching: find.text('Paper')), findsOneWidget,
        reason: 'its parents above it');
    await tester.tap(find.byKey(ValueKey('pick-doc-$chapter')));
    await tester.pumpAndSettle();
    expect(w.calls.where((c) => c.startsWith('doc.pin')).single, 'doc.pin:$chapter:${at(thu, 14)}-${at(thu, 15)}');
  });

  testWidgets('a pin on the day grid: a block with a pin mark; its sheet opens the document or removes the pin', (tester) async {
    final w = world();
    final d = w.documents.put('Paper');
    // Pinned in Berlin at 14:00: 20:00 on this device's clock.
    final berlin = DocumentPinItem(
        pinId: 'p1',
        documentId: d,
        title: 'Paper',
        start: SchedulePointInput.at(thu, TimeOfDayValue(14, 0), 'Europe/Berlin'),
        end: SchedulePointInput.at(thu, TimeOfDayValue(15, 0), 'Europe/Berlin'),
        deviceStart: at(thu, 20),
        deviceEnd: at(thu, 21));
    w.calendar.range = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: [berlin]);
    await pumpDay(tester, w);
    final block = find.byKey(const ValueKey('chip-pin:p1'));
    await tester.ensureVisible(block);
    await tester.pumpAndSettle();
    expect(find.descendant(of: block, matching: find.byKey(const Key('pin-mark'))), findsOneWidget);
    expect(tester.getTopLeft(block).dy, closeTo(slotAt(tester, thu, 20 * 60).dy - 4, 3), reason: 'at 20:00 on the grid');

    await tester.tap(block);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('pin-sheet')), findsOneWidget);
    expect(find.text('To read, 20:00–21:00'), findsOneWidget);
    await tester.tap(find.byKey(const Key('pin-remove')));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'doc.unpin:$d:p1');
    expect(find.byKey(const Key('pin-sheet')), findsNothing);
    await tester.tap(block);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('pin-open')));
    await tester.pumpAndSettle();
    expect(find.byType(DocumentPage), findsOneWidget);
  });

  testWidgets('a pin that cannot be removed: said so', (tester) async {
    final w = world();
    final d = w.documents.put('Paper');
    w.calendar.range = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: [pinOf('p1', d, 'Paper', thu, 10, 11)]);
    await pumpDay(tester, w);
    w.documents.failNext = const CommandFailure(CommandFailureKind.validationFailed, reason: 'no way');
    await tester.tap(find.byKey(const ValueKey('chip-pin:p1')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('pin-remove')));
    await tester.pumpAndSettle();
    expect(find.textContaining('No way'), findsOneWidget);
  });

  testWidgets('a pin dragged an hour later: the pin moves; its bottom edge: it ends later', (tester) async {
    final w = world();
    final d = w.documents.put('Paper');
    w.calendar.range = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: [pinOf('p1', d, 'Paper', thu, 10, 11)]);
    await pumpDay(tester, w);
    final block = find.byKey(const ValueKey('chip-pin:p1'));
    await tester.ensureVisible(block);
    await tester.pumpAndSettle();
    final start = tester.getCenter(block);
    final g = await tester.startGesture(start);
    await tester.pump(const Duration(milliseconds: 700));
    await g.moveBy(const Offset(0, 4));
    await tester.pump();
    await g.moveTo(start + const Offset(0, 48));
    await tester.pump();
    await g.up();
    await tester.pumpAndSettle();
    expect(w.calls.last, 'doc.movePin:$d:p1:${at(thu, 11)}-${at(thu, 12)}');
    // Chosen, its bottom dot half an hour lower.
    await tester.tap(block);
    await tester.pumpAndSettle();
    final dot = find.byKey(const ValueKey('selection-bottom'));
    final h = await tester.startGesture(tester.getCenter(dot));
    await h.moveBy(const Offset(0, 20));
    await tester.pump();
    await h.moveBy(const Offset(0, 4));
    await tester.pump();
    await h.up();
    await tester.pumpAndSettle();
    expect(w.calls.last, 'doc.movePin:$d:p1:${at(thu, 10)}-${at(thu, 11, 30)}');
  });

  test('the Timeline\'s grid: each pin once when its windows overlap', () {
    final p = pinOf('p1', 'd', 'Paper', mon, 9, 10);
    final one = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: [p]);
    expect([for (final x in mergeRanges([one, one]).pins) x.pinId], ['p1']);
  });

  testWidgets('the week grid shows it too', (tester) async {
    final w = world();
    final d = w.documents.put('Paper');
    w.calendar.range = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: [pinOf('p1', d, 'Paper', thu, 9, 10)]);
    await pumpApp(tester, w);
    await goToTab(tester, 'Calendar');
    await tester.tap(find.text('Week'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('chip-pin:p1')), findsOneWidget);
  });

  testWidgets('the Timeline\'s list: a row; a tap opens the document; its X removes the pin', (tester) async {
    final w = world();
    final d = w.documents.put('Paper');
    w.calendar.range = CalendarRange(events: const [], tasks: const [], conflicts: const [], pins: [pinOf('p1', d, 'Paper', mon, 20, 21)]);
    await pumpApp(tester, w);
    await goToTab(tester, 'Timeline');
    final row = find.byKey(const ValueKey('timeline-pin-p1'));
    expect(row, findsOneWidget);
    expect(find.descendant(of: row, matching: find.text('To read, 20:00–21:00')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('timeline-pin-remove-p1')));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'doc.unpin:$d:p1');
    await tester.tap(row);
    await tester.pumpAndSettle();
    expect(find.byType(DocumentPage), findsOneWidget);
  });
}
