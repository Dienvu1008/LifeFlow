// UX14 (ADR-0130): Saturday's and Sunday's colours (each its own, or one
// for both) in the Calendar, the Timeline's calendar and its day headers;
// the Timeline's day headers' colour; a colour picker written here.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderParagraph;
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/l10n/app_localizations.dart';
import 'package:ui/src/schedule_text.dart' show weekdayShort;
import 'package:ui/src/widgets/colour_picker.dart';
import 'fake_world.dart';
import 'nav.dart';

const red = 0xFFD32F2F;
const blue = 0xFF1976D2;
const green = 0xFF388E3C;

FakeWorld world({DayColours colours = const DayColours()}) {
  final w = FakeWorld(tasks: {'A': []}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.look = AppearanceSettings(dayColours: colours);
  return w;
}

Future<FakeWorld> pump(WidgetTester tester, FakeWorld w, {double width = 1000}) async {
  tester.view.physicalSize = Size(width, 1400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  return w;
}

Color? colourOf(WidgetTester tester, Finder text) => tester.renderObject<RenderParagraph>(text).text.style?.color;

/// The Saturday and the Sunday after the tests' today (a Monday).
final saturday = testToday.addDays(5);
final sunday = testToday.addDays(6);
final tuesday = testToday.addDays(1);

void main() {
  test('hex codes', () {
    expect(hexOf(const Color(red)), '#D32F2F');
    expect(colourOfHex('#d32f2f'), const Color(red));
    expect(colourOfHex('D32F2F'), const Color(red));
    expect(colourOfHex('#f00'), const Color(0xFFFF0000));
    expect(colourOfHex('#12345'), isNull);
    expect(colourOfHex('zzzzzz'), isNull);
  });

  group('the colour picker', () {
    Future<({Color? colour})?> run(WidgetTester tester, Future<void> Function() act, {Color? initial, List<Color> extra = const []}) async {
      ({Color? colour})? result;
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async => result = await showColourPicker(context, title: 'Saturday', initial: initial, extra: extra),
            child: const Text('open'),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await act();
      await tester.pumpAndSettle();
      return result;
    }

    testWidgets('a ready colour, then Use', (tester) async {
      final r = await run(tester, () async {
        await tester.tap(find.byKey(ValueKey('colour-ready-${hexOf(const Color(blue))}')));
        await tester.pump();
        expect(tester.widget<TextField>(find.byKey(const Key('colour-hex'))).controller!.text, '#1976D2');
        await tester.tap(find.byKey(const Key('colour-use')));
      });
      expect(r?.colour?.toARGB32(), blue);
    });

    testWidgets('a hex code typed; the sample takes it', (tester) async {
      final r = await run(tester, () async {
        await tester.enterText(find.byKey(const Key('colour-hex')), '#388E3C');
        await tester.pump();
        expect(colourOf(tester, find.byKey(const Key('colour-sample')))?.toARGB32(), green);
        await tester.tap(find.byKey(const Key('colour-use')));
      });
      expect(r?.colour?.toARGB32(), green);
    });

    testWidgets('the square and the hue bar', (tester) async {
      final r = await run(tester, () async {
        final pad = tester.getRect(find.byKey(const Key('colour-pad')));
        await tester.tapAt(pad.topLeft + const Offset(0.5, 0.5)); // no saturation, full brightness: white
        await tester.pump();
        final white = colourOfHex(tester.widget<TextField>(find.byKey(const Key('colour-hex'))).controller!.text)!;
        expect(HSVColor.fromColor(white).saturation, lessThan(0.01));
        expect(HSVColor.fromColor(white).value, greaterThan(0.99));
        await tester.tapAt(pad.topRight + const Offset(-1, 1)); // full saturation
        final hue = tester.getRect(find.byKey(const Key('colour-hue')));
        await tester.pump();
        await tester.tapAt(Offset(hue.left + hue.width / 3, hue.center.dy)); // 120°: green
        await tester.pump();
        await tester.tap(find.byKey(const Key('colour-use')));
      }, initial: const Color(red));
      final c = HSVColor.fromColor(r!.colour!);
      expect(c.hue, closeTo(120, 3));
      expect(c.saturation, greaterThan(0.97));
      expect(c.value, greaterThan(0.97));
    });

    testWidgets('no colour, and cancel', (tester) async {
      final none = await run(tester, () => tester.tap(find.byKey(const Key('colour-none'))));
      expect(none, isNotNull);
      expect(none!.colour, isNull);
      final cancelled = await run(tester, () => tester.tap(find.text('Cancel')));
      expect(cancelled, isNull);
    });

    testWidgets('the other day\'s colour is offered first', (tester) async {
      await run(tester, () async {
        final first = tester.widgetList<InkWell>(find.byWidgetPredicate((w) => w is InkWell && w.key.toString().contains('colour-ready-'))).first;
        expect(first.key, ValueKey('colour-ready-${hexOf(const Color(0xFF123456))}'));
        await tester.tap(find.text('Cancel'));
      }, extra: const [Color(0xFF123456)]);
    });
  });

  testWidgets('Settings > Calendar: Saturday blue, then Sunday the same from Saturday\'s', (tester) async {
    final w = await pump(tester, world());
    await goToTab(tester, 'Settings');
    final list = find.ancestor(of: find.byKey(const Key('theme-preference')), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(find.byKey(const Key('colour-day-header')), 300, scrollable: list);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('colour-saturday')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('colour-ready-${hexOf(const Color(blue))}')));
    await tester.tap(find.byKey(const Key('colour-use')));
    await tester.pumpAndSettle();
    expect(w.look.dayColours.saturday, blue);
    expect(find.descendant(of: find.byKey(const Key('colour-saturday')), matching: find.text('#1976D2')), findsOneWidget);
    await tester.tap(find.byKey(const Key('colour-sunday')));
    await tester.pumpAndSettle();
    // Saturday's colour first: one tap for one colour for both.
    final first = tester.widgetList<InkWell>(find.byWidgetPredicate((x) => x is InkWell && x.key.toString().contains('colour-ready-'))).first;
    await tester.tap(find.byWidget(first));
    await tester.tap(find.byKey(const Key('colour-use')));
    await tester.pumpAndSettle();
    expect(w.look.dayColours, const DayColours(saturday: blue, sunday: blue));
    // Saturday back to none.
    await tester.tap(find.byKey(const Key('colour-saturday')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('colour-none')));
    await tester.pumpAndSettle();
    expect(w.look.dayColours, const DayColours(sunday: blue));
  });

  testWidgets('the Calendar\'s month: Saturday and Sunday in their colours, the other days as before', (tester) async {
    await pump(tester, world(colours: const DayColours(saturday: red, sunday: blue)));
    await goToTab(tester, 'Calendar');
    expect(find.byKey(const Key('calendar-month')), findsOneWidget);
    Finder number(LocalDate d) => find.descendant(of: find.byKey(ValueKey('month-cell-$d')), matching: find.text('${d.day}'));
    expect(colourOf(tester, number(saturday))?.toARGB32(), red);
    expect(colourOf(tester, number(sunday))?.toARGB32(), blue);
    expect(colourOf(tester, number(tuesday))?.toARGB32(), isNot(anyOf(red, blue)));
    final header = find.descendant(of: find.byKey(const Key('calendar-month')), matching: find.text(weekdayShort(Weekday.saturday)));
    expect(colourOf(tester, header.first)?.toARGB32(), red);
  });

  testWidgets('the Timeline: Saturday\'s and Sunday\'s headers in theirs, the others in the headers\' colour, today as before',
      (tester) async {
    final w = world(colours: const DayColours(saturday: red, sunday: red, dayHeader: green));
    // The Timeline shows the days that have something.
    w.calendar.range = CalendarRange(events: const [], tasks: [
      for (final d in [testToday, tuesday, saturday, sunday])
        AgendaItem(taskId: 'x', title: 'Walk', originalDate: d, start: SchedulePointInput.date(d), isRepeating: true, isDone: false),
    ], conflicts: const []);
    await pump(tester, w);
    await goToTab(tester, 'Timeline');
    Finder header(LocalDate d) => find.descendant(of: find.byKey(ValueKey('day-$d')), matching: find.byType(Text));
    final list = find.ancestor(of: find.byKey(ValueKey('day-$testToday')), matching: find.byType(Scrollable)).first;
    await tester.scrollUntilVisible(header(sunday), 200, scrollable: list);
    expect(colourOf(tester, header(saturday))?.toARGB32(), red);
    expect(colourOf(tester, header(sunday))?.toARGB32(), red);
    expect(colourOf(tester, header(tuesday))?.toARGB32(), green);
    await tester.scrollUntilVisible(header(testToday), -200, scrollable: list);
    final ctx = tester.element(header(testToday));
    expect(colourOf(tester, header(testToday)), Theme.of(ctx).colorScheme.primary, reason: 'today keeps its own');
  });

  testWidgets('the Timeline\'s month calendar: Saturday and Sunday in their colours', (tester) async {
    await pump(tester, world(colours: const DayColours(saturday: red, sunday: blue)));
    await goToTab(tester, 'Timeline');
    await tester.tap(find.byKey(const Key('timeline-month')));
    await tester.pumpAndSettle();
    final s = find.byKey(ValueKey('tl-day-${saturday.year}-${saturday.month}-${saturday.day}'));
    expect(colourOf(tester, s)?.toARGB32(), red);
    expect(colourOf(tester, find.byKey(ValueKey('tl-day-${sunday.year}-${sunday.month}-${sunday.day}')))?.toARGB32(), blue);
    expect(colourOf(tester, find.byKey(const ValueKey('tl-dow-6')))?.toARGB32(), red);
    expect(find.byKey(ValueKey('tl-day-${tuesday.year}-${tuesday.month}-${tuesday.day}')), findsNothing, reason: 'as before');
  });

  testWidgets('no colours chosen: the calendars as before', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Timeline');
    await tester.tap(find.byKey(const Key('timeline-month')));
    await tester.pumpAndSettle();
    expect(find.byKey(ValueKey('tl-day-${saturday.year}-${saturday.month}-${saturday.day}')), findsNothing);
  });
}
