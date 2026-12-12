// UX12 (ADR-0128): a Timeline row is as tall as what it shows (it never
// runs over the next day's header), and its time is the device's, without a
// zone.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'fake_world.dart';
import 'nav.dart';

TaskView node(String id, String title, {String? parent, String key = 'a0'}) =>
    TaskView(id: id, title: title, status: 'todo', parentId: parent, createdAt: DateTime(2026), orderKey: key);

FakeWorld world() => FakeWorld(
      tasks: {
        'A': [
          node('c', 'Cleaning'),
          node('k', 'Kitchen', parent: 'c', key: 'a1'),
          node('b', 'Bathroom', parent: 'c', key: 'a2'),
        ]
      },
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

/// "Cleaning" at 09:00 in Berlin (15:00 on the device), on [day].
AgendaItem cleaning(LocalDate day) => AgendaItem(
      taskId: 'c',
      title: 'Cleaning',
      originalDate: day,
      start: SchedulePointInput.at(day, TimeOfDayValue(9, 0), 'Europe/Berlin'),
      deviceStart: SchedulePointInput.at(day, TimeOfDayValue(15, 0), testZone),
      isRepeating: true,
      isDone: false,
      subtaskIds: const ['k', 'b'],
    );

/// Its subtask "Kitchen" with a time of its own at 18:00 in Berlin (its
/// parent's title above its own), after it.
AgendaItem kitchen(LocalDate day) => AgendaItem(
      taskId: 'k',
      title: 'Kitchen',
      originalDate: day,
      start: SchedulePointInput.at(day, TimeOfDayValue(18, 0), 'Europe/Berlin'),
      deviceStart: SchedulePointInput.at(day.addDays(1), TimeOfDayValue(0, 0), testZone),
      isRepeating: true,
      isDone: false,
      // UX16: its lowest line (no "Repeats" on the Timeline any more).
      deadline: SchedulePointInput.date(day.addDays(3)),
    );

Future<void> pumpTimeline(WidgetTester tester, {double width = 360}) async {
  final w = world();
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  final days = [testToday, testToday.addDays(1), testToday.addDays(2)];
  w.calendar.range = CalendarRange(events: const [], tasks: [
    for (final d in days) ...[cleaning(d), kitchen(d)]
  ], conflicts: const []);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Timeline');
}

void main() {
  for (final width in [360.0, 1000.0]) {
    testWidgets('a row with a path, a repeat and subtasks stays above the next day (width $width)', (tester) async {
      await pumpTimeline(tester, width: width);
      for (final d in [testToday, testToday.addDays(1)]) {
        final row = find.byKey(ValueKey('agenda-c@$d'));
        final sub = find.byKey(ValueKey('agenda-k@$d'));
        final repeats = find.descendant(of: sub, matching: find.textContaining('Due'));
        expect(tester.getRect(repeats).bottom, lessThanOrEqualTo(tester.getRect(sub).bottom + 0.5), reason: 'the subtask inside its row on $d');
        expect(tester.getRect(sub).bottom, lessThanOrEqualTo(tester.getRect(find.byKey(ValueKey('day-${d.addDays(1)}'))).top + 0.5));
        final next = find.byKey(ValueKey('day-${d.addDays(1)}'));
        expect(row, findsOneWidget);
        expect(next, findsOneWidget);
        // What the row paints (its lowest line: the subtasks' count), not
        // only the box it was given.
        final lowest = find.descendant(of: row, matching: find.byKey(ValueKey('subtree-count-c@$d')));
        expect(tester.getRect(lowest).bottom, lessThanOrEqualTo(tester.getRect(row).bottom + 0.5), reason: 'inside its row on $d');
        expect(tester.getRect(row).bottom, lessThanOrEqualTo(tester.getRect(next).top + 0.5), reason: 'the row on $d');
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the time is the device\'s, without a zone', (tester) async {
    await pumpTimeline(tester);
    expect(find.text('15:00'), findsWidgets);
    expect(find.text('00:00'), findsWidgets);
    expect(find.textContaining('Europe/Berlin'), findsNothing);
    expect(find.textContaining('09:00'), findsNothing);
  });
}
