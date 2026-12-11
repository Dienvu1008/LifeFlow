// UX15 (ADR-0131): the dots of the Calendar's month (narrow) and year views
// are each item's own colour: a task's (a subtask: its level-1 task's), an
// event's, else its calendar's.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/screens/calendar_grid_view.dart' show DayDots, distinctColours;
import 'package:ui/src/theme/lifeflow_theme.dart';
import 'fake_world.dart';
import 'nav.dart';

final tue = testToday.addDays(1);

AgendaItem at(String id, String title, LocalDate d) => AgendaItem(
    taskId: id,
    title: title,
    originalDate: d,
    start: SchedulePointInput.at(d, TimeOfDayValue(9, 0), testZone),
    isRepeating: false,
    isDone: false);

EventItem event(String id, String title, LocalDate d) => EventItem(
    eventId: id,
    title: title,
    originalDate: d,
    start: SchedulePointInput.at(d, TimeOfDayValue(11, 0), testZone),
    end: SchedulePointInput.at(d, TimeOfDayValue(12, 0), testZone),
    isRepeating: false);

FakeWorld world({int items = 3}) {
  final w = FakeWorld(
    tasks: {
      'A': [
        task('r', 'Run', color: 0),
        task('rs', 'Stretch', parent: 'r'),
        task('b', 'Bank', color: 6),
      ]
    },
    profiles: [profile('A', 'Guest')],
    activeId: 'A',
  );
  w.overview.events.add(const OverviewEventView(id: 'e', title: 'Dentist', colorIndex: 9, orderKey: ''));
  w.calendar.range = CalendarRange(
    events: [event('e', 'Dentist', tue)],
    tasks: [at('r', 'Run', tue), at('rs', 'Stretch', tue), if (items > 3) at('b', 'Bank', tue)],
    conflicts: const [],
  );
  return w;
}

Future<void> pumpCalendar(WidgetTester tester, FakeWorld w, {double width = 400}) async {
  tester.view.physicalSize = Size(width, 900);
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

List<Color> dotsOf(WidgetTester tester, Finder dots) => [
      for (final c in tester.widgetList<Container>(find.descendant(of: dots, matching: find.byType(Container))))
        if (c.decoration case BoxDecoration(:final Color color, shape: BoxShape.circle)) color,
    ];

void main() {
  test('each colour once, in order', () {
    const red = Color(0xFFFF0000), blue = Color(0xFF0000FF);
    expect(distinctColours(const [red, red, blue, red]), const [red, blue]);
  });

  testWidgets('the month (a phone): one dot per item in its own colour; a subtask in its task\'s', (tester) async {
    await pumpCalendar(tester, world());
    await mode(tester, 'Month');
    final ctx = tester.element(find.byKey(ValueKey('month-cell-$tue')));
    final dots = find.byKey(ValueKey('month-dots-$tue'));
    expect(dots, findsOneWidget);
    expect(dotsOf(tester, dots).toSet(), {itemColorOf(ctx, 0), itemColorOf(ctx, 9)});
    expect(dotsOf(tester, dots), hasLength(3), reason: 'Run, Stretch (Run\'s colour) and the Dentist');
    expect(dotsOf(tester, dots), isNot(contains(Theme.of(ctx).colorScheme.primary)));
  });

  testWidgets('the month: more than three items, three dots and a +', (tester) async {
    await pumpCalendar(tester, world(items: 4));
    await mode(tester, 'Month');
    final dots = find.byKey(ValueKey('month-dots-$tue'));
    expect(dotsOf(tester, dots), hasLength(3));
    expect(find.descendant(of: dots, matching: find.byIcon(Icons.add)), findsOneWidget);
  });

  testWidgets('the year: a day\'s dots in its items\' colours, each once', (tester) async {
    await pumpCalendar(tester, world(items: 4), width: 1000);
    await mode(tester, 'Year');
    final ctx = tester.element(find.byKey(ValueKey('year-day-$tue')));
    final dots = find.byKey(ValueKey('year-dots-$tue'));
    await tester.ensureVisible(dots);
    // Run and Stretch share Run's colour: three colours, once each.
    expect(dotsOf(tester, dots), hasLength(3));
    expect(dotsOf(tester, dots).toSet(), {itemColorOf(ctx, 0), itemColorOf(ctx, 6), itemColorOf(ctx, 9)});
    expect(find.byKey(ValueKey('year-dots-${tue.addDays(1)}')), findsNothing, reason: 'a day without items');
  });

  testWidgets('dots: at most the given number, then a +', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Center(child: DayDots(colours: [Colors.red, Colors.blue, Colors.green, Colors.black], max: 2)),
    ));
    expect(dotsOf(tester, find.byType(DayDots)), [Colors.red, Colors.blue]);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
