// UX1 (ADR-0108): the app bars of the Calendar and the Timeline give their room
// to the date first.
//   fit        buttons take what the title leaves, in an order of priority; a
//              pair shows whole or not at all; what does not fit is in the menu
//   calendar   "Fri 04 Dec" on the left, then today, previous and next, the
//              Timeline, the assistant, the night and the zoom buttons; at any
//              width the title is whole and the buttons that are gone are in
//              the options menu
//   timeline   the month keeps its place when the calendar opens and closes;
//              Today and the arrows come after it
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/calendar_layout.dart' show CalendarMode;
import 'package:ui/src/screens/calendar_screen.dart' show calendarPositionProvider;
import 'package:ui/src/widgets/bar_actions.dart';
import 'calendar_grid_flow_test.dart' show mode, world;
import 'fake_world.dart';
import 'nav.dart';
import 'timeline_flow_test.dart' as tl;

BarAction a(String key) => BarAction(key: Key(key), label: key, icon: Icons.add, onPressed: () {});

Finder _bar(String key) => find.byKey(Key(key)).hitTestable();
bool shown(String key) => _bar(key).evaluate().isNotEmpty;

Future<void> pumpCalendar(WidgetTester tester, FakeWorld w, {double width = 1000, double height = 1000}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Calendar');
}

Future<void> resize(WidgetTester tester, double width, [double height = 900]) async {
  tester.view.physicalSize = Size(width, height);
  await tester.pumpAndSettle();
}

/// The labels of the options menu, opened and closed again.
Future<List<String>> menuLabels(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('screen-options')).hitTestable().first);
  await tester.pumpAndSettle();
  final labels = [
    for (final w in tester.widgetList<PopupMenuItem<int>>(find.byType(PopupMenuItem<int>)))
      for (final t in find.descendant(of: find.byWidget(w), matching: find.byType(Text)).evaluate()) (t.widget as Text).data!
  ];
  await tester.sendKeyEvent(LogicalKeyboardKey.escape);
  await tester.pumpAndSettle();
  return labels;
}

void main() {
  group('fitGroups', () {
    final today = BarGroup([a('today')], priority: 1);
    final pair = BarGroup([a('prev'), a('next')], priority: 2);
    final timeline = BarGroup([a('timeline')], priority: 3);
    final zoom = BarGroup([a('out'), a('in')], priority: 6);
    final night = BarGroup([a('night')], priority: 5);
    final all = [today, pair, zoom, night, timeline]; // the order on the bar

    test('everything shows when there is room for everything', () {
      expect(fitGroups(48.0 * 7, all), [true, true, true, true, true]);
      expect(fitGroups(1000, all), [true, true, true, true, true]);
    });

    test('the groups are taken by priority, each whole; the order on the bar is the list\'s', () {
      // room for 3 buttons: today (1) and the pair (2) -> three
      expect(fitGroups(48.0 * 3, all), [true, true, false, false, false]);
      // room for 4: the Timeline (3) comes next
      expect(fitGroups(48.0 * 4, all), [true, true, false, false, true]);
      expect(fitGroups(48.0 * 5, all), [true, true, false, true, true]);
      expect(fitGroups(48.0 * 6, all), [true, true, false, true, true], reason: 'the zoom pair needs two');
    });

    test('a pair never shows as one button: one slot is not enough for it', () {
      expect(fitGroups(48.0 * 2 - 1, all), [true, false, false, false, false]);
      expect(fitGroups(48.0 * 2, all), [true, false, false, false, false], reason: 'today, then no room for the pair');
    });

    test('a button never goes into the menu while a less important one stays on the bar', () {
      // room for 2: today fits, the pair (priority 2) does not, and the Timeline (3), which would, is not taken
      expect(fitGroups(48.0 * 2, all)[4], isFalse);
      expect(fitGroups(48.0 * 2, [today, BarGroup([a('a'), a('b'), a('c')], priority: 2), timeline]), [true, false, false]);
    });

    test('no room: nothing, and nothing is an answer for no groups', () {
      expect(fitGroups(0, all), [false, false, false, false, false]);
      expect(fitGroups(-50, all), [false, false, false, false, false]);
      expect(fitGroups(500, const []), isEmpty);
    });
  });

  group('the Calendar bar', () {
    testWidgets('the date first, then today, previous and next, and the rest', (tester) async {
      final w = world();
      await pumpCalendar(tester, w, width: 1400);
      await mode(tester, 'Day');
      final title = find.byKey(const Key('calendar-title'));
      expect(tester.widget<Text>(title).data, 'Mon 09 Nov');
      final xs = [
        for (final k in ['calendar-title', 'calendar-go-today', 'calendar-prev', 'calendar-next', 'calendar-today-tasks', 'night-toggle', 'zoom-out', 'zoom-in', 'screen-options'])
          tester.getTopLeft(find.byKey(Key(k)).hitTestable().first).dx
      ];
      // title, today, prev, next, Timeline, then the grid's own, then the menu (visual order of the groups)
      expect(xs.first, lessThan(xs[1]));
      expect(xs[1], lessThan(xs[2]));
      expect(xs[2], lessThan(xs[3]));
      expect(xs[3], lessThan(xs[4]));
      expect(xs.last, greaterThan(xs[7]));
    });

    testWidgets('at every width the date is whole, a pair is whole, and what is gone is in the menu', (tester) async {
      final w = world();
      await pumpCalendar(tester, w, width: 1000);
      await mode(tester, 'Day');
      const labels = {
        'calendar-go-today': 'Go to today',
        'calendar-prev': 'Previous',
        'calendar-next': 'Next',
        'calendar-today-tasks': 'Open the Timeline',
        'night-toggle': 'Show the night hours',
        'zoom-out': 'Zoom out',
        'zoom-in': 'Zoom in',
      };
      // the order of priority: today, the pair, the Timeline, the night, the zoom pair
      const order = [
        ['calendar-go-today'],
        ['calendar-prev', 'calendar-next'],
        ['calendar-today-tasks'],
        ['night-toggle'],
        ['zoom-out', 'zoom-in'],
      ];
      for (final width in [1400.0, 1100.0, 900.0, 760.0, 640.0, 560.0, 480.0, 420.0, 380.0, 340.0, 300.0]) {
        await resize(tester, width);
        expect(tester.takeException(), isNull, reason: '$width');
        final title = find.byKey(const Key('calendar-title'));
        expect(tester.widget<Text>(title).data, 'Mon 09 Nov');
        expect(tester.renderObject<RenderParagraph>(title).didExceedMaxLines, isFalse, reason: 'the date is whole at $width');
        expect(shown('calendar-prev'), shown('calendar-next'), reason: 'a pair is whole at $width');
        expect(shown('zoom-out'), shown('zoom-in'), reason: 'the zoom pair is whole at $width');
        // a button gone means every less important one is gone too
        var gone = false;
        for (final g in order) {
          final s = g.every(shown);
          if (gone) expect(s, isFalse, reason: '${g.first} shows although a more important button is gone, at $width');
          if (!s) gone = true;
        }
        // what is not on the bar is in the menu, and what is on the bar is not
        final inMenu = await menuLabels(tester);
        for (final e in labels.entries) {
          expect(inMenu.contains(e.value), !shown(e.key), reason: '${e.value} at $width');
        }
        expect(inMenu, containsAll(['Search', 'Language', 'Manage calendars']), reason: 'the menu keeps its own entries at $width');
      }
    });

    testWidgets('a narrow bar keeps the date and the menu, and nothing else', (tester) async {
      final w = world();
      await pumpCalendar(tester, w, width: 300);
      await mode(tester, 'Day');
      expect(tester.takeException(), isNull);
      expect(shown('calendar-go-today'), isFalse);
      expect(shown('calendar-prev'), isFalse);
      expect(shown('screen-options'), isTrue);
      final inMenu = await menuLabels(tester);
      expect(inMenu, containsAll(['Go to today', 'Previous', 'Next']));
      // and the entries work from the menu
      await tester.tap(find.byKey(const Key('screen-options')).hitTestable().first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(tester.widget<Text>(find.byKey(const Key('calendar-title'))).data, 'Tue 10 Nov');
    });

    testWidgets('a wide window keeps every button on the bar', (tester) async {
      final w = world();
      await pumpCalendar(tester, w, width: 1400);
      await mode(tester, 'Day');
      for (final k in ['calendar-go-today', 'calendar-prev', 'calendar-next', 'calendar-today-tasks', 'night-toggle', 'zoom-out', 'zoom-in']) {
        expect(shown(k), isTrue, reason: k);
      }
      expect(await menuLabels(tester), isNot(contains('Previous')));
    });

    testWidgets('the date of the view shown: day, week, month, year; the year only when it is another', (tester) async {
      final w = world();
      await pumpCalendar(tester, w, width: 1400);
      String title() => tester.widget<Text>(find.byKey(const Key('calendar-title'))).data!;
      await mode(tester, 'Day');
      expect(title(), 'Mon 09 Nov');
      await mode(tester, 'Week');
      expect(title(), '09 – 15 Nov');
      await mode(tester, 'Month');
      expect(title(), 'November');
      final container = ProviderScope.containerOf(tester.element(find.byKey(const Key('calendar-title'))));
      container.read(calendarPositionProvider.notifier).state = (mode: CalendarMode.day, anchor: LocalDate(2027, 1, 3));
      await tester.pumpAndSettle();
      expect(title(), 'Sun 03 Jan 2027');
      container.read(calendarPositionProvider.notifier).state = (mode: CalendarMode.month, anchor: LocalDate(2027, 2, 10));
      await tester.pumpAndSettle();
      expect(title(), 'February 2027');
      container.read(calendarPositionProvider.notifier).state = (mode: CalendarMode.week, anchor: LocalDate(2026, 12, 30));
      await tester.pumpAndSettle();
      expect(title(), '28 Dec 2026 – 03 Jan 2027');
      container.read(calendarPositionProvider.notifier).state = (mode: CalendarMode.year, anchor: LocalDate(2026, 6, 1));
      await tester.pumpAndSettle();
      expect(title(), '2026');
    });

    testWidgets('a phone with large text keeps the date whole and loses no button silently', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.6;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      final w = world();
      await pumpCalendar(tester, w, width: 360, height: 800);
      await mode(tester, 'Day');
      expect(tester.takeException(), isNull);
      final title = find.byKey(const Key('calendar-title'));
      expect(tester.renderObject<RenderParagraph>(title).didExceedMaxLines, isFalse);
      expect(shown('calendar-prev'), shown('calendar-next'));
      final inMenu = await menuLabels(tester);
      for (final (key, label) in [('calendar-go-today', 'Go to today'), ('calendar-prev', 'Previous'), ('calendar-next', 'Next')]) {
        expect(shown(key) || inMenu.contains(label), isTrue, reason: label);
      }
    });
  });

  group('the Timeline bar', () {
    Future<void> pump(WidgetTester tester, double width) async {
      final w = tl.world();
      tester.view.physicalSize = Size(width, 900);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      addTearDown(w.dispose);
      await tester.pumpWidget(appWith(w));
      await tester.pumpAndSettle();
      await goToTab(tester, 'Timeline');
    }

    late WidgetTester tester0;
    double x(String key) => tester0.getTopLeft(find.byKey(Key(key)).hitTestable().first).dx;

    testWidgets('the month keeps its place when the calendar opens and closes; Today and the arrows come after it', (tester) async {
      tester0 = tester;
      await pump(tester, 1400);
      final month = x('timeline-month');
      expect(shown('timeline-prev'), isFalse);
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      expect(x('timeline-month'), month, reason: 'opening does not move the title');
      expect(shown('timeline-prev') && shown('timeline-next'), isTrue);
      expect(shown('timeline-today'), isFalse, reason: 'the page has today');
      // a page on: Today shows, after the title and before the arrows
      await tester.tap(find.byKey(const Key('timeline-next')));
      await tester.pumpAndSettle();
      expect(x('timeline-month'), month, reason: 'a page on does not move it either');
      expect(shown('timeline-today'), isTrue);
      final order = [x('timeline-month'), x('timeline-today'), x('timeline-prev'), x('timeline-next'), x('screen-options')];
      expect(order, orderedEquals([...order]..sort()));
      expect(order.toSet(), hasLength(5));
      // and back to today: Today goes, the arrows and the title stay where they were
      final prevAt = x('timeline-prev');
      await tester.tap(find.byKey(const Key('timeline-today')));
      await tester.pumpAndSettle();
      expect(shown('timeline-today'), isFalse);
      expect(x('timeline-prev'), prevAt, reason: 'the arrows do not slide when Today goes');
      expect(x('timeline-month'), month);
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      expect(x('timeline-month'), month, reason: 'closing does not move it');
      expect(shown('timeline-prev'), isFalse);
    });

    testWidgets('a narrow bar gives the room to the month; the arrows are a pair, or in the menu', (tester) async {
      tester0 = tester;
      await pump(tester, 340);
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(shown('timeline-prev'), shown('timeline-next'));
      final inMenu = await menuLabels(tester);
      for (final (key, label) in [('timeline-prev', 'Previous'), ('timeline-next', 'Next')]) {
        expect(inMenu.contains(label), !shown(key), reason: label);
      }
      for (final width in [500.0, 420.0, 380.0, 320.0, 280.0]) {
        await resize(tester, width);
        expect(tester.takeException(), isNull, reason: '$width');
        expect(shown('timeline-prev'), shown('timeline-next'), reason: 'a pair at $width');
        expect(shown('screen-options'), isTrue, reason: '$width');
        final labels = await menuLabels(tester);
        expect(labels.contains('Previous'), !shown('timeline-prev'), reason: 'Previous at $width');
      }
    });

    testWidgets('Go to today is more important than the arrows: it never goes to the menu while they stay', (tester) async {
      tester0 = tester;
      await pump(tester, 1400);
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('timeline-next'))); // a page without today: Today shows
      await tester.pumpAndSettle();
      var sawTodayAlone = false;
      for (var width = 520.0; width >= 240; width -= 10) {
        await resize(tester, width);
        expect(tester.takeException(), isNull, reason: '$width');
        if (shown('timeline-prev')) expect(shown('timeline-today'), isTrue, reason: 'the arrows without Today at $width');
        if (shown('timeline-today') && !shown('timeline-prev')) sawTodayAlone = true;
      }
      expect(sawTodayAlone, isTrue, reason: 'some width has room for Today only');
    });
    testWidgets('from the menu the arrows still turn the calendar', (tester) async {
      tester0 = tester;
      await pump(tester, 260);
      await tester.tap(find.byKey(const Key('timeline-month')));
      await tester.pumpAndSettle();
      expect(shown('timeline-prev'), isFalse);
      expect(find.text('Nov 2026'), findsOneWidget);
      await tester.tap(find.byKey(const Key('screen-options')).hitTestable().first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Dec 2026'), findsOneWidget);
    });
  });
}
