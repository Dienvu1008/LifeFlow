// UX16 (ADR-0132): no repeat/moved/extra labels on the Timeline's items (the
// sheet still says them), the Timeline's calendar in a card, and the
// Documents' + as a speed dial with kinds to come.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'fake_world.dart';
import 'nav.dart';

FakeWorld world() {
  final w = FakeWorld(tasks: {
    'A': [task('t', 'Walk')]
  }, profiles: [
    profile('A', 'Guest')
  ], activeId: 'A');
  w.calendar.range = CalendarRange(events: const [], tasks: [
    AgendaItem(
        taskId: 't',
        title: 'Walk',
        originalDate: testToday,
        start: SchedulePointInput.at(testToday, TimeOfDayValue(7, 0), testZone),
        isRepeating: true,
        isMoved: true,
        isDone: false),
    AgendaItem(
        taskId: 't',
        title: 'Walk',
        originalDate: testToday.addDays(1),
        extraId: 'x1',
        start: SchedulePointInput.at(testToday.addDays(1), TimeOfDayValue(18, 0), testZone),
        isRepeating: false,
        isDone: false),
  ], conflicts: const []);
  return w;
}

Future<FakeWorld> pump(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  return w;
}

void main() {
  testWidgets('the Timeline\'s items: no Repeats, Moved or Another time; the sheet still says them', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Timeline');
    final row = find.byKey(ValueKey('agenda-t@$testToday'));
    expect(row, findsOneWidget);
    for (final mark in ['Repeats', 'Moved', 'Another time']) {
      expect(find.textContaining(mark), findsNothing, reason: mark);
    }
    await tester.tap(find.descendant(of: row, matching: find.text('Walk')));
    await tester.pumpAndSettle();
    final sheet = find.byKey(const Key('time-sheet'));
    expect(find.descendant(of: sheet, matching: find.textContaining('Repeats')), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.textContaining('Moved')), findsOneWidget);
  });

  testWidgets('the Timeline\'s month calendar is in a card', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Timeline');
    await tester.tap(find.byKey(const Key('timeline-month')));
    await tester.pumpAndSettle();
    final card = tester.widget(find.byKey(const Key('timeline-calendar')));
    expect(card, isA<Card>());
    expect(((card as Card).shape as RoundedRectangleBorder).borderRadius, BorderRadius.circular(12));
  });

  testWidgets('Documents: the + opens a speed dial; the kinds to come say so; the X closes it', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Documents');
    expect(find.byKey(const Key('fab-new-document')), findsNothing);
    await tester.tap(find.byKey(const Key('docs-fab')));
    await tester.pumpAndSettle();
    for (final k in ['fab-new-document', 'fab-add-pdf', 'fab-new-mindmap', 'fab-new-flowchart', 'fab-new-sketch', 'fab-new-flashcard']) {
      expect(find.byKey(Key(k)), findsOneWidget, reason: k);
    }
    expect(find.byType(BottomSheet), findsNothing, reason: 'buttons, not a sheet');
    // Nearest the +: a new document.
    expect(tester.getTopLeft(find.byKey(const Key('fab-new-document'))).dy,
        greaterThan(tester.getTopLeft(find.byKey(const Key('fab-new-mindmap'))).dy));
    // The X closes it.
    expect(find.byTooltip('Close the add menu'), findsOneWidget);
    await tester.tap(find.byKey(const Key('docs-fab')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('fab-new-sketch')), findsNothing);
  });

  testWidgets('Documents: a kind to come says so, and the dial closes', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Documents');
    await tester.tap(find.byKey(const Key('docs-fab')));
    await tester.pumpAndSettle();
    // S5-2: the sketch is made now; flashcards are still to come.
    await tester.tap(find.byKey(const Key('fab-new-flashcard')));
    await tester.pump();
    expect(find.text('New flashcards: coming in a later version.'), findsOneWidget);
    expect(find.byKey(const Key('fab-new-document')), findsNothing, reason: 'a choice closes the dial');
  });
}
