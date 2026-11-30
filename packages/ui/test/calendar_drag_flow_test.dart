// P06d: dragging a block of the day or week grid to another time or day.
//   one time        an event or a task is rewritten with the same length; a
//                   deadline and a repeat stay
//   one of a repeat that time is moved (the others stay), with its new hours
//   extra time      the extra time, or one time of a repeating one
//   not draggable   done tasks, cancelled events
//   while dragging  an outline of where it lands; the grid scrolls near its edge
//   mouse / touch   at once with a mouse, after a long press on touch
//   night fold      a drop on the folded hours does nothing
import 'package:application/application.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'fake_world.dart';
import 'nav.dart';

final mon = testToday; // Monday 2026-11-09
final thu = mon.addDays(3);
final fri = mon.addDays(4);
TimeOfDayValue hm(int h, [int m = 0]) => TimeOfDayValue(h, m);
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, hm(h, m), testZone);

FakeWorld world({List<EventItem> events = const [], List<AgendaItem> tasks = const [], List<TaskView> taskViews = const []}) {
  final w = FakeWorld(tasks: {'A': taskViews}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: events, tasks: tasks, conflicts: const []);
  return w;
}

EventItem ev(String id, LocalDate d, int from, int to,
        {bool repeating = false, bool cancelled = false, String? extraId, String title = 'Dentist'}) =>
    EventItem(
      eventId: id,
      title: title,
      originalDate: d,
      start: at(d, from),
      end: at(d, to),
      isRepeating: repeating,
      isCancelled: cancelled,
      extraId: extraId,
    );

AgendaItem tk(String id, LocalDate d, int from, int to,
        {bool repeating = false, bool done = false, String? extraId, String title = 'Write'}) =>
    AgendaItem(
      taskId: id,
      title: title,
      originalDate: d,
      start: at(d, from),
      end: at(d, to),
      isRepeating: repeating,
      isDone: done,
      extraId: extraId,
    );

Future<void> pumpCalendar(WidgetTester tester, FakeWorld w, {double width = 1000, double height = 1000}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Calendar');
}

Future<void> mode(WidgetTester tester, String label) async {
  await tester.tap(find.descendant(of: find.byKey(const Key('calendar-mode')), matching: find.text(label)));
  await tester.pumpAndSettle();
}

Future<void> openDay(WidgetTester tester, LocalDate d) async {
  await tester.tap(find.byKey(ValueKey('month-cell-$d')));
  await tester.pumpAndSettle();
}

Finder chip(String key) => find.byKey(ValueKey('chip-$key'));

/// Drags a block by [by] (touch: a long press first); [to] moves the pointer
/// to another place instead. Returns after the drop.
Future<void> dragBlock(WidgetTester tester, Finder block, {Offset by = Offset.zero, Offset? to, bool touch = true}) async {
  await tester.ensureVisible(block);
  await tester.pumpAndSettle();
  final start = tester.getCenter(block);
  final g = await tester.startGesture(start);
  if (touch) await tester.pump(const Duration(milliseconds: 700));
  await g.moveBy(const Offset(0, 4)); // past the slop, then the move itself
  await tester.pump();
  await g.moveTo(to ?? start + by);
  await tester.pump();
  await g.up();
  await tester.pumpAndSettle();
}

void main() {
  group('one time, no repeat', () {
    testWidgets('an event two hours later: the same length, the same day', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15), location: 'Clinic'));
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 96));
      expect(w.calls.last, 'event.update:e1:Dentist|${at(thu, 16)}|${at(thu, 17)}|Clinic|-|-');
    });

    testWidgets('to another day in the week view, and the quarter hour is kept', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      await pumpCalendar(tester, w);
      await mode(tester, 'Week');
      final block = chip('event:e1@$thu');
      final dx = tester.getCenter(find.byKey(ValueKey('grid-$fri'))).dx - tester.getCenter(find.byKey(ValueKey('grid-$thu'))).dx;
      await dragBlock(tester, block, by: Offset(dx, -12)); // a quarter of an hour up
      expect(w.calls.last, 'event.update:e1:Dentist|${at(fri, 13, 45)}|${at(fri, 14, 45)}|-|-|-');
    });

    testWidgets('a task keeps its deadline and the zone of its times; only the times move', (tester) async {
      final w = world(
        tasks: [tk('t', thu, 9, 10)],
        taskViews: [
          task('t', 'Write',
              schedule: TaskScheduleInput(start: at(thu, 9), end: at(thu, 10), deadline: SchedulePointInput.date(fri)))
        ],
      );
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('task:t@$thu'), by: const Offset(0, 48));
      expect(w.calls.last, 'setSchedule:t:start=${at(thu, 10)};end=${at(thu, 11)};due=$fri;repeat=-');
    });

    testWidgets('over midnight: an end after midnight is on the next day', (tester) async {
      final w = world(events: [ev('e1', thu, 21, 22)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 21), end: at(thu, 22)));
      w.planning = const PlanningSettings(hiddenFrom: 0, hiddenTo: 0); // no fold
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await tester.drag(find.byKey(const Key('calendar-grid')), const Offset(0, -3000));
      await tester.pumpAndSettle();
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 96)); // 23:00-24:00
      expect(w.calls.last, 'event.update:e1:Dentist|${at(thu, 23)}|${at(fri, 0)}|-|-|-');
    });
  });

  group('where it lands', () {
    EventDetails details() => EventDetails(
        id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));

    testWidgets('to the nearest quarter hour: 10 minutes is rounded to 15, 5 to none', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = details();
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 8)); // 10 minutes
      expect(w.calls.last, 'event.update:e1:Dentist|${at(thu, 14, 15)}|${at(thu, 15, 15)}|-|-|-');
      w.calls.clear();
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 3)); // 3 minutes: where it was
      expect(w.calls.where((c) => c.startsWith('event.update')), isEmpty);
    });

    testWidgets('the outline goes when the pointer leaves the grid', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = details();
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      final start = tester.getCenter(chip('event:e1@$thu'));
      final g = await tester.startGesture(start);
      await tester.pump(const Duration(milliseconds: 700));
      await g.moveBy(const Offset(0, 4));
      await tester.pump();
      await g.moveTo(start + const Offset(0, 96));
      await tester.pump();
      expect(find.byKey(const Key('drop-preview')), findsOneWidget);
      await g.moveTo(const Offset(500, 20)); // over the app bar
      await tester.pump();
      expect(find.byKey(const Key('drop-preview')), findsNothing);
      await g.up();
      await tester.pumpAndSettle();
      expect(w.calls.where((c) => c.startsWith('event.update')), isEmpty, reason: 'dropped outside: nothing');
    });

    testWidgets('a block whose top is above the first hour is not dropped on the folded night', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = details();
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await tester.drag(find.byKey(const Key('calendar-grid')), const Offset(0, 3000)); // to the top
      await tester.pumpAndSettle();
      final before = w.calls.length;
      final top = tester.getRect(find.byKey(const Key('calendar-grid'))).top;
      final start = tester.getCenter(chip('event:e1@$thu'));
      final g = await tester.startGesture(start);
      await tester.pump(const Duration(milliseconds: 700));
      await g.moveBy(const Offset(0, -4));
      await tester.pump();
      // The pointer a few pixels under the top; the block's own top is above the grid.
      await g.moveTo(Offset(start.dx, top + 5));
      await tester.pump();
      await g.up();
      await tester.pumpAndSettle();
      expect(w.calls.length, before);
    });
  });
  group('one time of a repeat, and extra times', () {
    testWidgets('a repeating event: only that time moves, with its new hours', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15, repeating: true)]);
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 96));
      expect(w.calls.last, 'event.change:e1@$thu:move>$thu@16:00');
      expect(w.calls.any((c) => c.startsWith('event.update')), isFalse, reason: 'the series is not rewritten');
    });

    testWidgets('a repeating task: only that time moves', (tester) async {
      final w = world(tasks: [tk('r', thu, 9, 10, repeating: true)], taskViews: [task('r', 'Write')]);
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('task:r@$thu'), by: const Offset(0, 48));
      expect(w.calls.last, 'change:r@$thu:move>$thu@10:00');
      expect(w.calls.any((c) => c.startsWith('setSchedule')), isFalse);
    });

    testWidgets('an extra time of a task that does not repeat: the extra time moves', (tester) async {
      final w = world(tasks: [tk('t', thu, 9, 10, extraId: 'x1')], taskViews: [task('t', 'Write')]);
      w.extraTimes.stored['task:t'] = [
        ExtraTimeView(id: 'x1', subject: ExtraTimeSubject.task, subjectId: 't', start: at(thu, 9), end: at(thu, 10))
      ];
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('task:t#x1@$thu'), by: const Offset(0, 48));
      expect(w.calls.last, 'extra.change:x1:start=${at(thu, 10)};end=${at(thu, 11)};due=-;repeat=-');
    });

    testWidgets('one time of a repeating extra time, of a task and of an event', (tester) async {
      final w = world(
        tasks: [tk('t', thu, 9, 10, repeating: true, extraId: 'x1')],
        events: [ev('e1', fri, 14, 15, repeating: true, extraId: 'x2')],
        taskViews: [task('t', 'Write')],
      );
      await pumpCalendar(tester, w);
      await mode(tester, 'Week');
      await dragBlock(tester, chip('task:t#x1@$thu'), by: const Offset(0, 48));
      expect(w.calls.last, 'extra.change:x1@$thu:move>$thu@10:00');
      await dragBlock(tester, chip('event:e1#x2@$fri'), by: const Offset(0, -48));
      expect(w.calls.last, 'extra.change:x2@$fri:move>$fri@13:00');
    });

    testWidgets('an extra time of an event that does not repeat', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15, extraId: 'x2')]);
      w.extraTimes.stored['event:e1'] = [
        ExtraTimeView(id: 'x2', subject: ExtraTimeSubject.event, subjectId: 'e1', start: at(thu, 14), end: at(thu, 15))
      ];
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('event:e1#x2@$thu'), by: const Offset(0, 96));
      expect(w.calls.last, 'extra.change:x2:start=${at(thu, 16)};end=${at(thu, 17)};due=-;repeat=-');
    });
  });

  group('what cannot be dragged, and what is refused', () {
    testWidgets('a done task and a cancelled event stay where they are', (tester) async {
      final w = world(
        tasks: [tk('t', thu, 9, 10, done: true)],
        events: [ev('e1', thu, 14, 15, cancelled: true)],
        taskViews: [task('t', 'Write', status: 'done', schedule: TaskScheduleInput(start: at(thu, 9), end: at(thu, 10)))],
      );
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: true, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      final before = w.calls.length;
      await dragBlock(tester, chip('task:t@$thu'), by: const Offset(0, 96));
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 96));
      expect(w.calls.length, before);
      expect(find.byKey(const Key('block-drag-feedback')), findsNothing);
    });

    testWidgets('a time of a repeating task that has no start is not dragged', (tester) async {
      final noStart = AgendaItem(
          taskId: 'r', title: 'Write', originalDate: thu, end: at(thu, 10), isRepeating: true, isDone: false);
      final w = world(tasks: [noStart], taskViews: [task('r', 'Write')]);
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      final before = w.calls.length;
      await dragBlock(tester, chip('task:r@$thu'), by: const Offset(0, 96));
      expect(w.calls.length, before);
      expect(tester.takeException(), isNull);
    });
    testWidgets('dropped on the folded night hours: nothing changes', (tester) async {
      final w = world(events: [ev('e1', thu, 15, 16)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 15), end: at(thu, 16)));
      w.planning = const PlanningSettings(hiddenFrom: 12 * 60, hiddenTo: 13 * 60); // 12:00-13:00 folded
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      final fold = tester.getRect(find.byKey(const Key('night-fold')));
      final block = chip('event:e1@$thu');
      final grab = tester.getCenter(block).dy - tester.getTopLeft(block).dy;
      final before = w.calls.length;
      await dragBlock(tester, block, to: Offset(tester.getCenter(block).dx, fold.center.dy + grab));
      expect(w.calls.length, before);
    });

    testWidgets('a refusal is shown and nothing else is done', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      w.calendar.failNext = const CommandFailure(CommandFailureKind.validationFailed, reason: 'no way');
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 96));
      expect(find.textContaining('No way'), findsOneWidget);
    });

    testWidgets('dropped where it came from: no command', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      final before = w.calls.length;
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 4));
      expect(w.calls.length, before);
    });
  });

  group('while dragging', () {
    testWidgets('an outline shows where it lands, with the time; it goes when dropped', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      final block = chip('event:e1@$thu');
      final start = tester.getCenter(block);
      final g = await tester.startGesture(start);
      await tester.pump(const Duration(milliseconds: 700));
      await g.moveBy(const Offset(0, 4));
      await tester.pump();
      await g.moveTo(start + const Offset(0, 96));
      await tester.pump();
      expect(find.byKey(const Key('drop-preview')), findsOneWidget);
      expect(find.descendant(of: find.byKey(const Key('drop-preview')), matching: find.text('16:00')), findsOneWidget);
      expect(find.byKey(const Key('block-drag-feedback')), findsOneWidget);
      await g.up();
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('drop-preview')), findsNothing);
      expect(find.byKey(const Key('block-drag-feedback')), findsNothing);
    });

    testWidgets('near the bottom edge the grid scrolls by itself', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      await pumpCalendar(tester, w, height: 700);
      await openDay(tester, thu);
      final scrollable = find.descendant(of: find.byKey(const Key('calendar-grid')), matching: find.byType(Scrollable));
      double offset() => tester.state<ScrollableState>(scrollable).position.pixels;
      final start = tester.getCenter(chip('event:e1@$thu'));
      final before = offset();
      final g = await tester.startGesture(start);
      await tester.pump(const Duration(milliseconds: 700));
      await g.moveBy(const Offset(0, 4));
      await tester.pump();
      final bottom = tester.getRect(find.byKey(const Key('calendar-grid'))).bottom;
      await g.moveTo(Offset(start.dx, bottom - 8));
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      final after = offset();
      expect(after, greaterThan(before + 50), reason: 'it scrolled down');
      await g.moveTo(Offset(start.dx, tester.getRect(find.byKey(const Key('calendar-grid'))).top + 8));
      for (var i = 0; i < 40; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(offset(), lessThan(after), reason: 'and back up near the top edge');
      await g.up();
      await tester.pumpAndSettle();
    });

    testWidgets('after it ends the grid does not scroll any more', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      await pumpCalendar(tester, w, height: 700);
      await openDay(tester, thu);
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 48));
      final scrollable = find.descendant(of: find.byKey(const Key('calendar-grid')), matching: find.byType(Scrollable));
      final at0 = tester.state<ScrollableState>(scrollable).position.pixels;
      await tester.pump(const Duration(seconds: 1));
      expect(tester.state<ScrollableState>(scrollable).position.pixels, at0);
      expect(tester.hasRunningAnimations, isFalse);
    });
  });

  group('mouse and touch', () {
    testWidgets('with a mouse it drags at once, no long press', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      try {
        final w = world(events: [ev('e1', thu, 14, 15)]);
        w.calendar.events['e1'] = EventDetails(
            id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
        await pumpCalendar(tester, w);
        await openDay(tester, thu);
        await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, 96), touch: false);
        expect(w.calls.last, 'event.update:e1:Dentist|${at(thu, 16)}|${at(thu, 17)}|-|-|-');
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('on touch a quick drag scrolls the grid instead of moving the block', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(thu, 14), end: at(thu, 15)));
      await pumpCalendar(tester, w, height: 700);
      await openDay(tester, thu);
      final before = w.calls.length;
      await dragBlock(tester, chip('event:e1@$thu'), by: const Offset(0, -120), touch: false);
      expect(w.calls.length, before);
    });

    testWidgets('a tap on a block still opens it', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      await pumpCalendar(tester, w);
      await openDay(tester, thu);
      await tester.tap(chip('event:e1@$thu'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Actions for Dentist'), findsWidgets);
    });
  });
}
