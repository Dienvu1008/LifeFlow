// UX24 (ADR-0140): choosing an item's times on the time grid in its editor
// (the switch right of When), over what else is planned (faded); the first
// span its own time, the others other times (extra times); a repeating
// item's times in its colour, moved one at a time. And on its page, its
// times as a grid (first) or a list.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/screens/extra_time_editor.dart' show ExtraTimesSection;

import 'fake_world.dart';

final mon = testToday; // Monday 2026-11-09
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), testZone);

AgendaItem occ(String id, String title, LocalDate d, int from, int to, {bool repeating = false, String? extraId}) => AgendaItem(
    taskId: id, title: title, originalDate: d, start: at(d, from), end: at(d, to), isRepeating: repeating, isDone: false, extraId: extraId);

FakeWorld world({List<TaskView> tasks = const [], List<AgendaItem> agenda = const [], List<EventItem> events = const []}) {
  final w = FakeWorld(tasks: {'A': [...tasks]}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: events, tasks: agenda, conflicts: const []);
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  final f = find.byKey(Key(key));
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

Future<void> openSchedule(WidgetTester tester, String title) async {
  await tester.tap(find.byTooltip('Actions for $title'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Schedule…').last);
  await tester.pumpAndSettle();
}

/// The point of [minute] of [d]'s column on the item's grid.
Offset slotAt(WidgetTester tester, LocalDate d, int minute) {
  final r = tester.getRect(find.byKey(ValueKey('grid-$d')));
  return Offset(r.left + 20, r.top + r.height * minute / (24 * 60) + 3);
}

void main() {
  testWidgets('the switch right of When: the grid instead of Start and End; others planned show faded', (tester) async {
    final w = world(tasks: [task('t', 'Write')], agenda: [occ('o', 'Meeting', mon, 10, 11)]);
    w.tasks('A').add(task('o', 'Meeting'));
    await pump(tester, w);
    await openSchedule(tester, 'Write');
    expect(find.byKey(const Key('start-date')), findsOneWidget);
    final title = tester.getRect(find.text('When'));
    final toggle = tester.getRect(find.byKey(const Key('when-grid')));
    // The title fills the row up to the switch.
    expect(toggle.left, greaterThanOrEqualTo(title.right - 0.5), reason: 'on the right of When');
    expect(toggle.center.dy, inInclusiveRange(title.top - 12, title.bottom + 12), reason: 'on its row');
    expect(toggle.bottom, lessThanOrEqualTo(tester.getRect(find.byKey(const Key('start-date'))).top), reason: 'above Start');
    await tapKey(tester, 'when-grid');
    expect(find.byKey(const Key('span-picker')), findsOneWidget);
    expect(find.byKey(const Key('start-date')), findsNothing);
    expect(find.byKey(const Key('due-date')), findsOneWidget, reason: 'the deadline stays a field');
    expect(find.byKey(ValueKey('busy-task:o@$mon')), findsOneWidget, reason: 'another item, faded');
  });

  testWidgets('a tap on a free time: its own time; saved as its start and end', (tester) async {
    final w = world(tasks: [task('t', 'Write')]);
    await pump(tester, w);
    await openSchedule(tester, 'Write');
    await tapKey(tester, 'when-grid');
    await tester.tapAt(slotAt(tester, mon, 14 * 60));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('span-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('span-chip-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('span-bottom-0')), findsOneWidget, reason: 'the new one is chosen: its dots');
    await tapKey(tester, 'schedule-save');
    expect(w.calls.where((c) => c.startsWith('setSchedule')).single, 'setSchedule:t:start=${at(mon, 14)};end=${at(mon, 15)};due=-;repeat=-');
    expect(w.calls.where((c) => c.startsWith('extra.')), isEmpty);
  });

  testWidgets('its own time and its other times: one added, one removed, one moved by its dots', (tester) async {
    final w = world(
      tasks: [task('t', 'Write', schedule: TaskScheduleInput(start: at(mon, 9), end: at(mon, 10)))],
      agenda: [occ('t', 'Write', mon, 9, 10), occ('t', 'Write', mon, 13, 14, extraId: 'x1'), occ('t', 'Write', mon.addDays(1), 8, 9, extraId: 'x2')],
    );
    w.extraTimes.stored['task:t'] = [
      ExtraTimeView(id: 'x1', subject: ExtraTimeSubject.task, subjectId: 't', start: at(mon, 13), end: at(mon, 14)),
      ExtraTimeView(id: 'x2', subject: ExtraTimeSubject.task, subjectId: 't', start: at(mon.addDays(1), 8), end: at(mon.addDays(1), 9)),
    ];
    await pump(tester, w);
    await openSchedule(tester, 'Write');
    await tapKey(tester, 'when-grid');
    expect([for (var i = 0; i < 3; i++) find.byKey(ValueKey('span-chip-$i')).evaluate().length], [1, 1, 1]);
    expect(find.byKey(ValueKey('chip-task:t@$mon')), findsNothing, reason: 'its own time: a span, not a block too');
    expect(find.byKey(ValueKey('chip-task:t#x1@$mon')), findsNothing, reason: 'an other time: a span, not a block too');
    // A new one at 16:00.
    await tester.tapAt(slotAt(tester, mon, 16 * 60));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('span-chip-3')), findsOneWidget);
    // The second other time goes.
    final chip = find.byKey(const ValueKey('span-chip-2'));
    await tester.tap(find.descendant(of: chip, matching: find.byType(Icon)).last);
    await tester.pumpAndSettle();
    // The first other time ends an hour later.
    await tester.tap(find.byKey(const ValueKey('span-chip-1')));
    await tester.pumpAndSettle();
    final dot = find.byKey(const ValueKey('span-bottom-1'));
    final hour = tester.getSize(find.byKey(ValueKey('grid-$mon'))).height / 24;
    final g = await tester.startGesture(tester.getCenter(dot));
    await g.moveBy(const Offset(0, 20));
    await tester.pump();
    await g.moveBy(Offset(0, hour - 20));
    await tester.pump();
    await g.up();
    await tester.pumpAndSettle();
    await tapKey(tester, 'schedule-save');
    expect(w.calls.where((c) => c.startsWith('extra.')).toList(), [
      'extra.remove:x2',
      'extra.change:x1:start=${at(mon, 13)};end=${at(mon, 15)};due=-;repeat=-',
      'extra.add:task:t:start=${at(mon, 16)};end=${at(mon, 17)};due=-;repeat=-',
    ]);
  });

  testWidgets('back to the fields: Start and End are the grid\'s own time', (tester) async {
    final w = world(tasks: [task('t', 'Write')]);
    await pump(tester, w);
    await openSchedule(tester, 'Write');
    await tapKey(tester, 'when-grid');
    await tester.tapAt(slotAt(tester, mon, 11 * 60));
    await tester.pumpAndSettle();
    await tapKey(tester, 'when-grid');
    expect(tester.widget<Text>(find.byKey(const Key('start-value'))).data, contains('11:00'));
    expect(tester.widget<Text>(find.byKey(const Key('end-value'))).data, contains('12:00'));
  });

  testWidgets('in another time zone the grid waits for the zone to be this device\'s', (tester) async {
    final w = world(tasks: [
      task('t', 'Call', schedule: TaskScheduleInput(start: SchedulePointInput.at(mon, TimeOfDayValue(9, 0), 'Europe/Berlin'))),
    ]);
    await pump(tester, w);
    await openSchedule(tester, 'Call');
    final b = tester.widget<IconButton>(find.byKey(const Key('when-grid')));
    expect(b.onPressed, isNull);
    expect(b.tooltip, contains('this device'));
  });

  testWidgets('a repeating task: its other times in its colour; one moves alone (that time only)', (tester) async {
    final w = world(
      tasks: [task('r', 'Gym', schedule: TaskScheduleInput(start: at(mon, 7), end: at(mon, 8)))],
      agenda: [occ('r', 'Gym', mon, 7, 8, repeating: true), occ('r', 'Gym', mon.addDays(1), 7, 8, repeating: true)],
    );
    await pump(tester, w);
    await openSchedule(tester, 'Gym');
    await tapKey(tester, 'when-grid');
    expect(find.byKey(ValueKey('chip-task:r@$mon')), findsNothing, reason: 'its own time is the first span');
    final tue = find.byKey(ValueKey('chip-task:r@${mon.addDays(1)}'));
    expect(tue, findsOneWidget);
    final hour = tester.getSize(find.byKey(ValueKey('grid-$mon'))).height / 24;
    final g = await tester.startGesture(tester.getTopLeft(tue) + const Offset(10, 4));
    await tester.pump(const Duration(milliseconds: 600));
    await g.moveBy(Offset(0, hour * 2));
    await tester.pump();
    await g.up();
    await tester.pumpAndSettle();
    expect(w.calls.last, 'change:r@${mon.addDays(1)}:move>${mon.addDays(1)}@09:00');
  });

  testWidgets('an event\'s editor: the same switch; its own time saved with the event', (tester) async {
    final w = world(events: [EventItem(eventId: 'e', title: 'Class', originalDate: mon, start: at(mon, 9), end: at(mon, 10), isRepeating: false)]);
    w.calendar.events['e'] = EventDetails(id: 'e', isCancelled: false, input: EventInput(title: 'Class', start: at(mon, 9), end: at(mon, 10)));
    w.overview.events.add(const OverviewEventView(id: 'e', title: 'Class', orderKey: 'a'));
    await pump(tester, w);
    await tester.tap(find.byTooltip('Actions for Class'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit…').last);
    await tester.pumpAndSettle();
    await tapKey(tester, 'when-grid');
    expect(find.byKey(const ValueKey('span-chip-0')), findsOneWidget, reason: 'its own time');
    // Its own time ends an hour later, by its dots.
    await tester.tap(find.byKey(const ValueKey('span-chip-0')));
    await tester.pumpAndSettle();
    final hour = tester.getSize(find.byKey(ValueKey('grid-$mon'))).height / 24;
    final g = await tester.startGesture(tester.getCenter(find.byKey(const ValueKey('span-bottom-0'))));
    await g.moveBy(const Offset(0, 20));
    await tester.pump();
    await g.moveBy(Offset(0, hour - 20));
    await tester.pump();
    await g.up();
    await tester.pumpAndSettle();
    await tester.tapAt(slotAt(tester, mon, 15 * 60));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.byKey(const Key('item-times')), 200,
        scrollable: find.ancestor(of: find.byKey(const Key('span-picker')), matching: find.byType(Scrollable)).first);
    await tester.pumpAndSettle();
    expect(find.byType(ExtraTimesSection), findsNothing, reason: 'its other times are on the grid');
    await tapKey(tester, 'event-save');
    expect(w.calls.where((c) => c.startsWith('event.update')).single, 'event.update:e:Class|${at(mon, 9)}|${at(mon, 11)}|-|-|-');
    expect(w.calls.last, 'extra.add:event:e:start=${at(mon, 15)};end=${at(mon, 16)};due=-;repeat=-');
  });

  testWidgets('an event in another time zone: the grid waits too; on the fields its other times show', (tester) async {
    final berlin = SchedulePointInput.at(mon, TimeOfDayValue(9, 0), 'Europe/Berlin');
    final w = world(events: [EventItem(eventId: 'e', title: 'Class', originalDate: mon, start: berlin, isRepeating: false)]);
    w.calendar.events['e'] = EventDetails(id: 'e', isCancelled: false, input: EventInput(title: 'Class', start: berlin));
    w.overview.events.add(const OverviewEventView(id: 'e', title: 'Class', orderKey: 'a'));
    await pump(tester, w);
    await tester.tap(find.byTooltip('Actions for Class'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Edit…').last);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(find.byKey(const Key('when-grid'))).onPressed, isNull);
    expect(find.byType(ExtraTimesSection), findsOneWidget);
  });

  testWidgets('an other time not saved: said so; the editor stays', (tester) async {
    final w = world(tasks: [task('t', 'Write')]);
    w.extraTimes.failNext = const CommandFailure(CommandFailureKind.validationFailed, reason: 'no way');
    await pump(tester, w);
    await openSchedule(tester, 'Write');
    await tapKey(tester, 'when-grid');
    await tester.tapAt(slotAt(tester, mon, 14 * 60));
    await tester.pumpAndSettle();
    await tester.tapAt(slotAt(tester, mon, 17 * 60));
    await tester.pumpAndSettle();
    await tapKey(tester, 'schedule-save');
    expect(w.calls.where((c) => c.startsWith('extra.add')), hasLength(1));
    expect(find.byKey(const Key('schedule-save')), findsOneWidget, reason: 'still open');
    expect(find.textContaining('No way'), findsOneWidget);
  });

  group('its times on its page', () {
    testWidgets('a grid first, its times only; a list next to it; a tap opens that time', (tester) async {
      final w = world(
        tasks: [task('t', 'Write'), task('o', 'Other')],
        agenda: [occ('t', 'Write', mon, 9, 10), occ('o', 'Other', mon, 11, 12)],
      );
      await pump(tester, w);
      await tester.tap(find.text('Write'));
      await tester.pumpAndSettle();
      final section = find.byKey(const Key('item-times'));
      await tester.ensureVisible(section);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('item-grid')), findsOneWidget, reason: 'the grid first');
      expect(find.byKey(ValueKey('chip-task:t@$mon')), findsOneWidget);
      expect(find.byKey(ValueKey('chip-task:o@$mon')), findsNothing, reason: 'its times only');
      expect(find.byKey(ValueKey('busy-task:o@$mon')), findsNothing);
      await tester.tap(find.descendant(of: find.byKey(const Key('item-times-view')), matching: find.text('List')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('item-grid')), findsNothing);
      final row = find.byKey(ValueKey('item-time-task:t@$mon'));
      expect(row, findsOneWidget);
      expect(find.byKey(ValueKey('item-time-task:o@$mon')), findsNothing);
      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('task-time-page')), findsOneWidget);
    });

    testWidgets('nothing planned: said so in the list', (tester) async {
      final w = world(tasks: [task('t', 'Write')]);
      await pump(tester, w);
      await tester.tap(find.text('Write'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('item-times')));
      await tester.pumpAndSettle();
      await tester.tap(find.descendant(of: find.byKey(const Key('item-times-view')), matching: find.text('List')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('item-times-none')), findsOneWidget);
    });
  });
}
