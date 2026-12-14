// UX18 (ADR-0134): the Timeline as a time grid ("Lưới thời gian"). The app
// bar's switch between the list and the grid (kept on the device); about
// three days across and the whole day down at first; the month in the
// corner, pushed out by the next one; more days loaded either way; the
// all-day row under the dates; items, the span and the + as on the Calendar
// (a span of its own); skipping the days without items; pinch and Ctrl+wheel
// zoom the hours on their bar and the days in the grid.
import 'dart:async';

import 'package:application/application.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/providers.dart' show DeviceChoice;

import 'fake_world.dart';
import 'nav.dart';

final today = testToday; // Monday 2026-11-09
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), testZone);

EventItem ev(String id, LocalDate d, {int? from, int? to, String title = 'Dentist'}) => EventItem(
    eventId: id,
    title: title,
    originalDate: d,
    start: from == null ? SchedulePointInput.date(d) : at(d, from),
    end: to == null ? null : at(d, to),
    isRepeating: false);

FakeWorld world({List<EventItem> events = const [], TimelineLayout layout = TimelineLayout.grid}) {
  final w = FakeWorld(tasks: {'A': [task('c', 'Call the bank')]}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: events, tasks: const [], conflicts: const []);
  w.timelineLayoutValue = layout;
  return w;
}

Future<void> pumpGrid(WidgetTester tester, FakeWorld w, {Size size = const Size(1000, 900)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Timeline');
}

final grid = find.byKey(const Key('timeline-grid'));
Rect stripRect(WidgetTester tester) => tester.getRect(grid);
double columnWidth(WidgetTester tester) => tester.getSize(find.byKey(ValueKey('grid-$today'))).width;
Finder header(LocalDate d) => find.byKey(ValueKey('day-header-$d'));

/// Whether [d]'s date is (at least in part) in view.
bool inView(WidgetTester tester, LocalDate d) {
  if (header(d).evaluate().isEmpty) return false;
  final r = tester.getRect(header(d));
  final s = stripRect(tester);
  return r.right > s.left + 1 && r.left < s.right - 1;
}

ScrollPosition sideways(WidgetTester tester) =>
    tester.state<ScrollableState>(find.descendant(of: grid, matching: find.byType(Scrollable)).first).position;

ScrollPosition hours(WidgetTester tester) => tester
    .state<ScrollableState>(find.descendant(of: find.byKey(const Key('timeline-grid-hours')), matching: find.byType(Scrollable)).first)
    .position;

Future<void> scrollTo(WidgetTester tester, double x) async {
  sideways(tester).jumpTo(x);
  await tester.pumpAndSettle();
}

String corner(WidgetTester tester, String key) => [
      for (final t in tester.widgetList<Text>(find.descendant(of: find.byKey(Key(key)), matching: find.byType(Text)))) t.data,
    ].join(' ');

Offset slotAt(WidgetTester tester, LocalDate d, int minute) {
  final r = tester.getRect(find.byKey(ValueKey('grid-$d')));
  return Offset(r.left + 20, r.top + r.height * minute / (24 * 60) + 3);
}

Future<void> dragHandle(WidgetTester tester, String which, double dy) async {
  final g = await tester.startGesture(tester.getCenter(find.byKey(ValueKey('selection-$which'))));
  await g.moveBy(Offset(0, dy.sign * 20));
  await tester.pump();
  await g.moveBy(Offset(0, dy - dy.sign * 20));
  await tester.pump();
  await g.up();
  await tester.pumpAndSettle();
}

void main() {
  group('the switch', () {
    testWidgets('the app bar turns the list into the grid and back; the choice is kept on the device', (tester) async {
      final w = world(layout: TimelineLayout.list);
      await pumpGrid(tester, w);
      expect(grid, findsNothing);
      expect(find.byTooltip('Show as a time grid'), findsOneWidget);
      await tester.tap(find.byKey(const Key('timeline-layout')));
      await tester.pumpAndSettle();
      expect(grid, findsOneWidget);
      expect(w.calls, contains('settings.timelineLayout:grid'));
      expect(w.timelineLayoutValue, TimelineLayout.grid);
      await tester.tap(find.byTooltip('Show as a list'));
      await tester.pumpAndSettle();
      expect(grid, findsNothing);
      expect(w.timelineLayoutValue, TimelineLayout.list);
    });

    testWidgets('a grid chosen before is how the Timeline opens; skipping days is in its menu only', (tester) async {
      await pumpGrid(tester, world());
      expect(grid, findsOneWidget);
      await tester.tap(find.byKey(const Key('screen-options')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('timeline-skip-empty')), findsOneWidget);
    });

    testWidgets('the list\'s menu has no skipping of days', (tester) async {
      await pumpGrid(tester, world(layout: TimelineLayout.list));
      await tester.tap(find.byKey(const Key('screen-options')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('timeline-skip-empty')), findsNothing);
    });
  });

  group('the grid', () {
    testWidgets('three days across from today; the whole day down, 00:00 to 23:00 on the hour bar', (tester) async {
      await pumpGrid(tester, world());
      final s = stripRect(tester);
      expect(columnWidth(tester), moreOrLessEquals(s.width / 3, epsilon: 1));
      for (final d in [today, today.addDays(1), today.addDays(2)]) {
        expect(inView(tester, d), isTrue, reason: '$d');
      }
      expect(inView(tester, today.addDays(3)), isFalse);
      expect(inView(tester, today.addDays(-1)), isFalse);
      expect(hours(tester).maxScrollExtent, 0, reason: 'the day fits the height');
      final bar = find.byKey(const Key('hour-bar'));
      expect(find.descendant(of: bar, matching: find.text('00:00')), findsOneWidget);
      expect(find.descendant(of: bar, matching: find.text('23:00')), findsOneWidget);
      expect(tester.getSize(bar).height, moreOrLessEquals(tester.getSize(find.byKey(const Key('timeline-grid-hours'))).height, epsilon: 1));
      expect(find.byKey(const Key('now-line')), findsOneWidget);
      expect(find.byKey(const Key('all-day-row')), findsNothing, reason: 'no all-day items');
    });

    testWidgets('on a wide screen the grid takes the whole width, not the list\'s reading width', (tester) async {
      await pumpGrid(tester, world(), size: const Size(1600, 900));
      final s = stripRect(tester);
      expect(s.right, moreOrLessEquals(1600, epsilon: 1));
      expect(s.width, greaterThan(900));
    });

    testWidgets('a drag on the dates scrolls the days', (tester) async {
      await pumpGrid(tester, world());
      final cw = columnWidth(tester);
      final x = tester.getTopLeft(header(today.addDays(1))).dx;
      await tester.drag(find.byKey(const Key('timeline-grid-days')), Offset(-cw / 2, 0));
      await tester.pumpAndSettle();
      expect(tester.getTopLeft(header(today.addDays(1))).dx, moreOrLessEquals(x - cw / 2, epsilon: 2));
    });

    testWidgets('a span chosen goes when the days start again (skipping days)', (tester) async {
      await pumpGrid(tester, world());
      await tester.tapAt(slotAt(tester, today, 10 * 60));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      await tester.tap(find.byKey(const Key('screen-options')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip days without items'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsNothing);
      expect(find.byKey(const Key('slot-dial')), findsNothing);
    });

    testWidgets('the corner says the month; December pushes November out, then says Dec 2026', (tester) async {
      await pumpGrid(tester, world());
      expect(corner(tester, 'timeline-grid-month'), 'Nov 2026');
      final w = columnWidth(tester);
      // December 1st is 22 days on: its left edge 20 px from the hours.
      await scrollTo(tester, 22 * w - 20);
      expect(corner(tester, 'timeline-grid-month'), 'Nov 2026');
      expect(corner(tester, 'timeline-grid-month-next'), 'Dec 2026');
      final now = tester.getTopLeft(find.byKey(const Key('timeline-grid-month')));
      final next = tester.getTopLeft(find.byKey(const Key('timeline-grid-month-next')));
      expect(next.dx - now.dx, moreOrLessEquals(52, epsilon: 0.5), reason: 'side by side, both pushed along');
      expect(now.dx, lessThan(tester.getTopLeft(find.byKey(const Key('hour-bar'))).dx), reason: 'November is partly pushed out');
      await scrollTo(tester, 22 * w + 5);
      expect(corner(tester, 'timeline-grid-month'), 'Dec 2026');
      expect(find.byKey(const Key('timeline-grid-month-next')), findsNothing);
      expect(find.text('December 2026'), findsOneWidget, reason: 'the app bar follows');
    });

    testWidgets('scrolled away, Today shows in the app bar and brings today back to the left', (tester) async {
      await pumpGrid(tester, world());
      expect(find.byKey(const Key('timeline-today')), findsNothing);
      // The Timeline built again (its month calendar opened and closed): the
      // grid still says today is in view.
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('timeline-today')), findsNothing);
      await scrollTo(tester, 10 * columnWidth(tester));
      expect(inView(tester, today), isFalse);
      await tester.tap(find.byKey(const Key('timeline-today')));
      await tester.pumpAndSettle();
      expect(inView(tester, today), isTrue);
      expect(tester.getRect(header(today)).left, moreOrLessEquals(stripRect(tester).left, epsilon: 1));
    });

    testWidgets('days before today too, and more are loaded near either end', (tester) async {
      final w = world();
      await pumpGrid(tester, w);
      final cw = columnWidth(tester);
      await scrollTo(tester, -5 * cw);
      expect(inView(tester, today.addDays(-5)), isTrue);
      String window(int i) => '${today.addDays(21 * i)}..${today.addDays(21 * i + 20)}';
      expect(w.calendar.ranges, isNot(contains(window(-2))));
      await scrollTo(tester, -20 * cw);
      expect(w.calendar.ranges, contains(window(-2)));
      expect(inView(tester, today.addDays(-20)), isTrue);
      await scrollTo(tester, 40 * cw);
      expect(w.calendar.ranges, contains(window(2)));
      expect(inView(tester, today.addDays(40)), isTrue);
    });

    testWidgets('all-day items in their row under the dates, scrolling with them', (tester) async {
      await pumpGrid(tester, world(events: [ev('a', today.addDays(1), title: 'Holiday')]));
      final row = find.byKey(const Key('all-day-row'));
      expect(row, findsOneWidget);
      final chip = find.byKey(ValueKey('chip-event:a@${today.addDays(1)}'));
      expect(find.descendant(of: row, matching: chip), findsOneWidget);
      expect(tester.getTopLeft(row).dy, greaterThanOrEqualTo(tester.getBottomLeft(header(today)).dy - 1));
      final x = tester.getTopLeft(chip).dx;
      final cw = columnWidth(tester);
      await scrollTo(tester, cw);
      expect(tester.getTopLeft(chip).dx, moreOrLessEquals(x - cw, epsilon: 1));
      expect(tester.getTopLeft(header(today.addDays(1))).dx, moreOrLessEquals(stripRect(tester).left, epsilon: 1),
          reason: 'the dates follow the grid');
    });

    testWidgets('on a phone: three days across the width, nothing overflows', (tester) async {
      await pumpGrid(tester, world(events: [ev('a', today, title: 'Holiday'), ev('e', today, from: 9, to: 10)]),
          size: const Size(400, 800));
      expect(tester.takeException(), isNull);
      expect(stripRect(tester).width, moreOrLessEquals(400 - 52, epsilon: 1));
      expect(columnWidth(tester), moreOrLessEquals((400 - 52) / 3, epsilon: 1));
      expect(find.byKey(ValueKey('chip-event:e@$today')), findsOneWidget);
      // The test font makes the month too wide for the switch beside it: it
      // is then in the menu (UX1), and still works from there.
      if (find.byKey(const Key('timeline-layout')).evaluate().isEmpty) {
        await tester.tap(find.byKey(const Key('screen-options')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Show as a list'));
        await tester.pumpAndSettle();
        expect(grid, findsNothing);
      }
    });

    testWidgets('a date opens that day in the Calendar', (tester) async {
      await pumpGrid(tester, world());
      await tester.tap(header(today.addDays(1)));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('calendar-title')), findsOneWidget);
      expect(find.byKey(ValueKey('grid-${today.addDays(1)}')), findsOneWidget);
      expect(find.byKey(ValueKey('grid-$today')), findsNothing, reason: 'the day view');
    });
  });

  group('items and spans as on the Calendar', () {
    testWidgets('a tap on an empty slot: its frame and the +; a new task takes the span; the Calendar has none', (tester) async {
      final w = world();
      await pumpGrid(tester, w);
      expect(find.byKey(const Key('slot-dial')), findsNothing);
      await tester.tapAt(slotAt(tester, today.addDays(1), 10 * 60));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      expect(tester.widget<Text>(find.byKey(const Key('selection-time'))).data, '10:00–11:00');
      await tester.tap(find.byKey(const Key('slot-task')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('add-title')), 'Call');
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pumpAndSettle();
      final d = today.addDays(1);
      expect(w.calls.last, 'setSchedule:new0:start=${at(d, 10)};end=${at(d, 11)};due=-;repeat=-');
      expect(find.byKey(const Key('selection-frame')), findsNothing);

      await tester.tapAt(slotAt(tester, d, 15 * 60));
      await tester.pumpAndSettle();
      await goToTab(tester, 'Calendar');
      expect(find.byKey(const Key('selection-frame')), findsNothing, reason: 'the Timeline\'s span is its own');
      expect(find.byKey(const Key('slot-dial')), findsNothing);
    });

    testWidgets('an event: its sheet beside the grid and its frame; its bottom dot makes it end later', (tester) async {
      final w = world(events: [ev('e1', today, from: 14, to: 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1',
          isCancelled: false,
          input: EventInput(title: 'Dentist', start: at(today, 14), end: at(today, 15), location: 'Clinic'));
      await pumpGrid(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1@$today')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('time-sheet')), findsOneWidget);
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      expect(find.byType(ModalBarrier).hitTestable(), findsNothing, reason: 'not a modal sheet');
      final hour = tester.getSize(find.byKey(ValueKey('grid-$today'))).height / 24;
      await dragHandle(tester, 'bottom', hour);
      expect(w.calls.last, 'event.update:e1:Dentist|${at(today, 14)}|${at(today, 16)}|Clinic|-|-');
    });

    testWidgets('a long press drags an event to another day', (tester) async {
      final w = world(events: [ev('e1', today, from: 14, to: 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1', isCancelled: false, input: EventInput(title: 'Dentist', start: at(today, 14), end: at(today, 15)));
      await pumpGrid(tester, w);
      final chip = find.byKey(ValueKey('chip-event:e1@$today'));
      final g = await tester.startGesture(tester.getTopLeft(chip) + const Offset(10, 5));
      await tester.pump(const Duration(milliseconds: 600));
      await g.moveBy(Offset(columnWidth(tester), 0));
      await tester.pump();
      await g.up();
      await tester.pumpAndSettle();
      final d = today.addDays(1);
      expect(w.calls.last, 'event.update:e1:Dentist|${at(d, 14)}|${at(d, 15)}|-|-|-');
    });

    testWidgets('a block held near the right edge scrolls the days on', (tester) async {
      await pumpGrid(tester, world(events: [ev('e1', today, from: 14, to: 15)]));
      final chip = find.byKey(ValueKey('chip-event:e1@$today'));
      final from = tester.getTopLeft(chip) + const Offset(10, 5);
      final g = await tester.startGesture(from);
      await tester.pump(const Duration(milliseconds: 600));
      await g.moveTo(Offset(stripRect(tester).right - 8, from.dy));
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(sideways(tester).pixels, greaterThan(50));
      await g.up();
      await tester.pumpAndSettle();
    });
  });

  group('skipping days', () {
    testWidgets('only days with items, today and the day started from; kept on the device; then every day again', (tester) async {
      final w = world(events: [ev('a', today.addDays(3), from: 9, to: 10), ev('b', today.addDays(11), from: 9, to: 10)]);
      await pumpGrid(tester, w);
      await tester.tap(find.byKey(const Key('screen-options')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip days without items'));
      await tester.pumpAndSettle();
      expect(w.calls, contains('settings.timelineSkipEmpty:true'));
      for (final d in [today, today.addDays(3), today.addDays(11)]) {
        expect(inView(tester, d), isTrue, reason: '$d');
      }
      expect(header(today.addDays(1)), findsNothing);
      await tester.tap(find.byKey(const Key('screen-options')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Show every day'));
      await tester.pumpAndSettle();
      expect(inView(tester, today.addDays(1)), isTrue);
      expect(w.timelineSkipsEmpty, isFalse);
    });
  });

  group('the device setting', () {
    test('a choice made before the stored one is read is not undone by it', () async {
      final stored = Completer<TimelineLayout>();
      final written = <TimelineLayout>[];
      final c = DeviceChoice<TimelineLayout>(TimelineLayout.list, () => stored.future, (v) async => written.add(v));
      expect(c.state, TimelineLayout.list);
      await c.set(TimelineLayout.grid);
      stored.complete(TimelineLayout.list);
      await Future<void>.delayed(Duration.zero);
      expect(c.state, TimelineLayout.grid);
      expect(written, [TimelineLayout.grid]);
      c.dispose();
    });

    test('the stored one is taken when nothing was chosen', () async {
      final c = DeviceChoice<bool>(false, () async => true, null);
      await Future<void>.delayed(Duration.zero);
      expect(c.state, isTrue);
      c.dispose();
    });
  });

  group('zoom', () {
    testWidgets('a pinch on the hour bar makes the hours taller (then they scroll); in the grid, wider days', (tester) async {
      await pumpGrid(tester, world());
      final bar = find.byKey(const Key('hour-bar'));
      final fit = tester.getSize(bar).height;
      final x = tester.getCenter(bar).dx;
      var a = await tester.startGesture(Offset(x, 300));
      var b = await tester.startGesture(Offset(x, 400));
      await tester.pump();
      for (var i = 0; i < 10; i++) {
        await a.moveBy(const Offset(0, -10));
        await b.moveBy(const Offset(0, 10));
        await tester.pump();
      }
      await a.up();
      await b.up();
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, moreOrLessEquals(fit * 3, epsilon: fit * 0.1));
      expect(hours(tester).maxScrollExtent, greaterThan(0));
      expect(columnWidth(tester), moreOrLessEquals(stripRect(tester).width / 3, epsilon: 1), reason: 'the days as they were');
      // Scrolled down, the hours stay where they are while earlier days load.
      hours(tester).jumpTo(150);
      await tester.pumpAndSettle();
      await scrollTo(tester, -20 * columnWidth(tester));
      expect(hours(tester).pixels, 150);
      await scrollTo(tester, 0);

      final s = stripRect(tester);
      a = await tester.startGesture(Offset(s.left + 250, 300));
      b = await tester.startGesture(Offset(s.left + 350, 300));
      await tester.pump();
      for (var i = 0; i < 15; i++) {
        await a.moveBy(const Offset(-10, 0));
        await b.moveBy(const Offset(10, 0));
        await tester.pump();
      }
      await a.up();
      await b.up();
      await tester.pumpAndSettle();
      expect(columnWidth(tester), moreOrLessEquals(s.width, epsilon: 1), reason: 'one day across, never less');
      expect(inView(tester, today), isTrue, reason: 'the first day stays');
    });

    testWidgets('a pinch never makes the day shorter than the height', (tester) async {
      await pumpGrid(tester, world());
      final bar = find.byKey(const Key('hour-bar'));
      final fit = tester.getSize(bar).height;
      final x = tester.getCenter(bar).dx;
      final a = await tester.startGesture(Offset(x, 200));
      final b = await tester.startGesture(Offset(x, 500));
      await tester.pump();
      for (var i = 0; i < 10; i++) {
        await a.moveBy(const Offset(0, 10));
        await b.moveBy(const Offset(0, -10));
        await tester.pump();
      }
      await a.up();
      await b.up();
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, moreOrLessEquals(fit, epsilon: 1));
    });

    testWidgets('nor taller than the Calendar\'s tallest hour', (tester) async {
      await pumpGrid(tester, world());
      final bar = find.byKey(const Key('hour-bar'));
      final x = tester.getCenter(bar).dx;
      final a = await tester.startGesture(Offset(x, 340));
      final b = await tester.startGesture(Offset(x, 360));
      await tester.pump();
      for (var i = 0; i < 20; i++) {
        await a.moveBy(const Offset(0, -10));
        await b.moveBy(const Offset(0, 10));
        await tester.pump();
      }
      await a.up();
      await b.up();
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, moreOrLessEquals(24 * 160, epsilon: 1));
    });

    testWidgets('Ctrl+wheel: over the hours zooms them, over the days changes how many there are', (tester) async {
      await pumpGrid(tester, world());
      final bar = find.byKey(const Key('hour-bar'));
      final fit = tester.getSize(bar).height;
      final mouse = TestPointer(1, PointerDeviceKind.mouse);
      await simulateKeyDownEvent(LogicalKeyboardKey.controlLeft);
      await tester.sendEventToBinding(mouse.hover(tester.getCenter(bar)));
      await tester.sendEventToBinding(mouse.scroll(const Offset(0, -100)));
      await tester.pumpAndSettle();
      expect(tester.getSize(bar).height, moreOrLessEquals(fit * 1.15, epsilon: 1));
      // Days two on, the hours now taller (they could scroll): the wheel
      // down over the days makes more of them across, the first one kept.
      final before = columnWidth(tester);
      await scrollTo(tester, 2 * before);
      await tester.sendEventToBinding(mouse.hover(stripRect(tester).center));
      await tester.sendEventToBinding(mouse.scroll(const Offset(0, 100)));
      await tester.pumpAndSettle();
      await simulateKeyUpEvent(LogicalKeyboardKey.controlLeft);
      expect(hours(tester).pixels, 0, reason: 'the hours did not scroll');
      final after = tester.getSize(find.byKey(ValueKey('grid-${today.addDays(2)}'))).width;
      expect(after, moreOrLessEquals(before / 1.15, epsilon: 1));
      expect(tester.getTopLeft(header(today.addDays(2))).dx, moreOrLessEquals(stripRect(tester).left, epsilon: 1));
    });
  });
}
