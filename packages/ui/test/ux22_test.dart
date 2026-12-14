// UX22 (ADR-0138): small fixes from the owner's list of 2026-12-12.
//   1  the Overview's + says "New task", as New list and New event
//   7  a day or week view opens with the hours it shows fitting the height,
//      down to the bottom (behind the view switcher); zooming out stops
//      there; it fits again each time the view is newly shown
// (2, a tap on a [[link]], is in link_preview_test; 3, the picker as a
// sheet, in calendar_grid_flow_test.)
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';

import 'fake_world.dart';
import 'nav.dart';

final thu = testToday.addDays(3);

/// The last hour of [d], 23:00 to midnight.
EventItem lastHour(LocalDate d) => EventItem(
    eventId: 'late',
    title: 'Late',
    originalDate: d,
    start: SchedulePointInput.at(d, TimeOfDayValue(23, 0), testZone),
    end: SchedulePointInput.at(d.addDays(1), TimeOfDayValue(0, 0), testZone),
    isRepeating: false);

FakeWorld world({List<EventItem> events = const []}) {
  final w = FakeWorld(tasks: {'A': [task('t', 'Write')]}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: events, tasks: const [], conflicts: const []);
  w.calendarOpeningHourHeight = null; // as the app: fitting the height
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w, {Size size = const Size(1000, 900)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Future<void> mode(WidgetTester tester, String label) async {
  await tester.tap(find.descendant(of: find.byKey(const Key('calendar-mode')), matching: find.text(label)));
  await tester.pumpAndSettle();
}

ScrollPosition hours(WidgetTester tester) =>
    tester.state<ScrollableState>(find.descendant(of: find.byKey(const Key('calendar-grid')), matching: find.byType(Scrollable)).first).position;

Rect gridRect(WidgetTester tester) => tester.getRect(find.byKey(const Key('calendar-grid')));

double columnHeight(WidgetTester tester, LocalDate d) => tester.getSize(find.byKey(ValueKey('grid-$d'))).height;

void main() {
  testWidgets('1: the Overview\'s + offers New task, beside New list and New event', (tester) async {
    await pump(tester, world());
    await tester.tap(find.byKey(const Key('add-menu')));
    await tester.pumpAndSettle();
    expect(find.text('New task'), findsOneWidget);
    expect(find.text('Add task'), findsNothing);
    expect(find.text('New list'), findsOneWidget);
    expect(find.text('New event'), findsOneWidget);
  });

  group('7: day and week open fitting the height', () {
    for (final (label, size) in [('Week', const Size(1000, 900)), ('Day', const Size(400, 800))]) {
      testWidgets('$label: the hours shown fill the grid down to the bottom; nothing to scroll (${size.width.round()} wide)',
          (tester) async {
        await pump(tester, world(events: [lastHour(testToday)]), size: size);
        await goToTab(tester, 'Calendar');
        await mode(tester, label);
        expect(hours(tester).maxScrollExtent, 0);
        expect(columnHeight(tester, testToday), moreOrLessEquals(gridRect(tester).height, epsilon: 1));
        expect(gridRect(tester).bottom, greaterThan(size.height - 120), reason: 'to the bottom, behind the view switcher');
        // The last hour ends at the grid's bottom: every hour shown, none cut.
        final late = tester.getRect(find.byKey(ValueKey('chip-event:late@$testToday')));
        expect(late.bottom, moreOrLessEquals(gridRect(tester).bottom, epsilon: 2));
      });
    }

    testWidgets('zoomed in, the hours scroll; zooming out stops at the fit; another view and back fits again', (tester) async {
      await pump(tester, world());
      await goToTab(tester, 'Calendar');
      await mode(tester, 'Week');
      final fit = columnHeight(tester, thu);
      await tester.tap(find.byKey(const Key('zoom-in')));
      await tester.pumpAndSettle();
      expect(columnHeight(tester, thu), greaterThan(fit * 1.2));
      expect(hours(tester).maxScrollExtent, greaterThan(0));
      for (var i = 0; i < 4; i++) {
        await tester.tap(find.byKey(const Key('zoom-out')));
        await tester.pumpAndSettle();
      }
      expect(columnHeight(tester, thu), moreOrLessEquals(fit, epsilon: 1), reason: 'never below the fit');
      expect(hours(tester).maxScrollExtent, 0);

      await tester.tap(find.byKey(const Key('zoom-in')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('zoom-in')));
      await tester.pumpAndSettle();
      await mode(tester, 'Month');
      await mode(tester, 'Week');
      expect(columnHeight(tester, thu), moreOrLessEquals(fit, epsilon: 1), reason: 'newly shown: fitting again');
    });

    testWidgets('with the night hours shown, the whole day fits', (tester) async {
      await pump(tester, world());
      await goToTab(tester, 'Calendar');
      await mode(tester, 'Week');
      await tester.tap(find.byKey(const Key('night-toggle')));
      await tester.pumpAndSettle();
      expect(hours(tester).maxScrollExtent, 0);
      expect(find.byKey(const Key('night-fold')), findsNothing);
      expect(columnHeight(tester, thu), moreOrLessEquals(gridRect(tester).height, epsilon: 1));
    });
  });
}
