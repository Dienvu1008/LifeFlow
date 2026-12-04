// UX2 (ADR-0109): the Focus destination, the focus section of a task's page, and
// the focus page in the middle of the screen.
//   nav       "Focus" in the rail and the drawer, after Goals
//   empty     no session counted: said, with a button that starts one
//   stats     today, the last 7 days, all time; 14 bars, today last; by task, the
//             most focused first, with focus without a task and a deleted task;
//             a tap opens the task; live when a session is saved
//   task      its page: in all, the sessions, on average, the last day, recent ones
//   centre    the focus page's content is in the middle, also on a wide window
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'fake_world.dart';
import 'nav.dart';

final today = testToday; // Mon 9 Nov 2026
var _n = 0;

FocusEntry entry(LocalDate day, int minutes, {String? task}) {
  final start = Instant(DateTime.utc(day.year, day.month, day.day, 2));
  return FocusEntry(
      sessionId: 'e${_n++}', taskId: task, day: day, start: start, end: Instant(start.utc.add(Duration(minutes: minutes))), focused: Duration(minutes: minutes));
}

FakeWorld world() => FakeWorld(tasks: {'A': [task('t1', 'Write the report'), task('t2', 'Study')]}, profiles: [profile('A', 'Dien')], activeId: 'A');

Future<void> pumpApp(WidgetTester tester, FakeWorld w, {Size size = const Size(1200, 1000)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

void fill(FakeWorld w) {
  w.focus.titles.addAll({'t1': 'Write the report', 't2': 'Study'});
  w.focus.entries.addAll([
    entry(today, 25, task: 't1'),
    entry(today, 50, task: 't2'),
    entry(today.addDays(-1), 30),
    entry(today.addDays(-3), 60, task: 't2'),
    entry(today.addDays(-20), 45, task: 'gone'),
  ]);
}

void main() {
  testWidgets('Focus is a destination after Goals, in the rail and in the drawer', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    final rail = tester.widget<NavigationRail>(find.byType(NavigationRail));
    final labels = [for (final d in rail.destinations) (d.label as Text).data];
    expect(labels, ['Overview', 'Timeline', 'Calendar', 'Documents', 'Assistant', 'Habits', 'Goals', 'Focus', 'Archive', 'Trash', 'Settings']);
    await goToTab(tester, 'Focus');
    expect(find.byKey(const Key('focus-stats-empty')), findsOneWidget);
    await resize(tester, const Size(400, 900));
    await openDrawer(tester);
    expect(find.descendant(of: find.byKey(const Key('nav-drawer')), matching: find.text('Focus')), findsOneWidget);
  });

  testWidgets('no session counted: said, and the button starts one', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await goToTab(tester, 'Focus');
    expect(find.byKey(const Key('focus-stats-empty')), findsOneWidget);
    await tester.tap(find.text('Start a focus session'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('focus-start')));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'focus.start:pomodoro:25:null:null', reason: 'focus without a task');
  });

  testWidgets('today, the last 7 days and all time; 14 bars; by task, the most focused first', (tester) async {
    final w = world();
    fill(w);
    await pumpApp(tester, w);
    await goToTab(tester, 'Focus');
    Finder inCard(String key, String text) => find.descendant(of: find.byKey(Key(key)), matching: find.text(text));
    expect(inCard('focus-today', '1 h 15 min'), findsOneWidget);
    expect(inCard('focus-today', '2 sessions'), findsOneWidget);
    expect(inCard('focus-week', '2 h 45 min'), findsOneWidget);
    expect(inCard('focus-week', '4 sessions'), findsOneWidget);
    expect(inCard('focus-all', '3 h 30 min'), findsOneWidget);
    expect(inCard('focus-all', '5 sessions'), findsOneWidget);
    // 14 bars, today the tallest here
    for (var i = 0; i < 14; i++) {
      expect(find.byKey(ValueKey('focus-day-${today.addDays(-i)}')), findsOneWidget);
    }
    expect(find.byKey(ValueKey('focus-day-${today.addDays(-14)}')), findsNothing);
    double h(LocalDate d) => tester.getSize(find.byKey(ValueKey('focus-day-$d'))).height;
    expect(h(today), greaterThan(h(today.addDays(-3))));
    expect(h(today.addDays(-3)), greaterThan(h(today.addDays(-1))));
    expect(h(today.addDays(-2)), 0);
    // by task
    // Study 110 min, the deleted task 45, without a task 30, Write 25
    final ys = [for (final r in ['t2', 'gone', 'none', 't1']) tester.getTopLeft(find.byKey(ValueKey('focus-task-$r'))).dy];
    expect(ys, orderedEquals([...ys]..sort()), reason: 'the most focused first');
    expect(find.descendant(of: find.byKey(const ValueKey('focus-task-t2')), matching: find.text('1 h 50 min')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const ValueKey('focus-task-none')), matching: find.text('Focus without a task')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const ValueKey('focus-task-gone')), matching: find.text('A deleted task')), findsOneWidget);
  });

  testWidgets('a tap on a task opens its page; focus without a task and a deleted task open nothing', (tester) async {
    final w = world();
    fill(w);
    await pumpApp(tester, w);
    await goToTab(tester, 'Focus');
    expect(tester.widget<ListTile>(find.byKey(const ValueKey('focus-task-none'))).onTap, isNull);
    expect(tester.widget<ListTile>(find.byKey(const ValueKey('focus-task-gone'))).onTap, isNull);
    await tester.tap(find.byKey(const ValueKey('focus-task-t1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('task-page-title')), findsOneWidget);
    expect(tester.widget<Text>(find.byKey(const Key('task-page-title'))).data, 'Write the report');
  });

  testWidgets('the start button of the bar starts a session without a task; under a minute is said so', (tester) async {
    final w = world();
    w.focus.entries.add(FocusEntry(
        sessionId: 'short', day: today, start: Instant(DateTime.utc(2026, 11, 9, 2)), end: Instant(DateTime.utc(2026, 11, 9, 2, 0, 40)), focused: const Duration(seconds: 40)));
    await pumpApp(tester, w);
    await goToTab(tester, 'Focus');
    expect(find.descendant(of: find.byKey(const Key('focus-all')), matching: find.text('Less than a minute')), findsOneWidget);
    await tester.tap(find.byKey(const Key('focus-stats-start')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('focus-start')));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'focus.start:pomodoro:25:null:null');
  });

  testWidgets('a session saved when it ends is in the statistics at once', (tester) async {
    final w = world();
    w.focus.titles['t1'] = 'Write the report';
    await pumpApp(tester, w);
    await goToTab(tester, 'Focus');
    expect(find.byKey(const Key('focus-stats-empty')), findsOneWidget);
    await w.focus.start(mode: FocusSessionMode.stopwatch, taskId: 't1');
    w.tick(const Duration(minutes: 40));
    await w.focus.end(w.focus.active!.id, count: true);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('focus-stats-empty')), findsNothing);
    expect(find.descendant(of: find.byKey(const Key('focus-all')), matching: find.text('40 min')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('focus-all')), matching: find.text('1 session')), findsOneWidget);
    // one that is not saved does not count
    await w.focus.start(mode: FocusSessionMode.stopwatch);
    w.tick(const Duration(minutes: 10));
    await w.focus.end(w.focus.active!.id, count: false);
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byKey(const Key('focus-all')), matching: find.text('1 session')), findsOneWidget);
  });

  testWidgets('a phone with large text: the cards one under the other, nothing overflows', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.6;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final w = world();
    fill(w);
    await pumpApp(tester, w, size: const Size(360, 800));
    await goToTab(tester, 'Focus');
    expect(tester.takeException(), isNull);
    final a = tester.getTopLeft(find.byKey(const Key('focus-today'))), b = tester.getTopLeft(find.byKey(const Key('focus-week')));
    expect(b.dy, greaterThan(a.dy), reason: 'one under the other');
    await tester.drag(find.byKey(const Key('focus-stats')), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  group('the task page', () {
    Future<void> openTask(WidgetTester tester, String title) async {
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
    }

    testWidgets('a task with focus: in all, the sessions, on average, the last day, recent sessions', (tester) async {
      final w = world();
      fill(w);
      await pumpApp(tester, w, size: const Size(1200, 1600));
      await openTask(tester, 'Study');
      final section = find.byKey(const Key('task-focus'));
      await tester.ensureVisible(section);
      expect(find.descendant(of: section, matching: find.text('1 h 50 min · 2 sessions')), findsOneWidget);
      expect(find.descendant(of: section, matching: find.textContaining('55 min a session on average')), findsOneWidget);
      expect(find.descendant(of: section, matching: find.textContaining('Last: Mon 09 Nov')), findsOneWidget);
      await tester.tap(section);
      await tester.pumpAndSettle();
      expect(find.text('Recent sessions'), findsOneWidget);
      final recent = [for (final e in w.focus.entries) if (e.taskId == 't2') e];
      for (final e in recent) {
        expect(find.byKey(ValueKey('task-focus-${e.sessionId}')), findsOneWidget);
      }
      expect(tester.getTopLeft(find.byKey(ValueKey('task-focus-${recent[0].sessionId}'))).dy,
          lessThan(tester.getTopLeft(find.byKey(ValueKey('task-focus-${recent[1].sessionId}'))).dy),
          reason: 'the newest first');
    });

    testWidgets('a task without focus says so', (tester) async {
      final w = world();
      await pumpApp(tester, w, size: const Size(1200, 1600));
      await openTask(tester, 'Write the report');
      await tester.ensureVisible(find.byKey(const Key('task-focus-none')));
      expect(find.text('No focus has been counted on this task yet.'), findsOneWidget);
    });
  });

  testWidgets('the focus page: its content is in the middle of the screen, also on a wide one', (tester) async {
    final w = world();
    await pumpApp(tester, w, size: const Size(1400, 1000));
    await w.focus.start(mode: FocusSessionMode.stopwatch, taskId: 't1');
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('focus-bar')));
    await tester.pumpAndSettle();
    final body = tester.getRect(find.byKey(const Key('focus-body')));
    final time = tester.getCenter(find.byKey(const Key('focus-time')));
    expect(time.dx, moreOrLessEquals(body.center.dx, epsilon: 1), reason: 'in the middle across');
    final top = tester.getTopLeft(find.byKey(const Key('focus-task'))).dy, bottom = tester.getBottomLeft(find.byKey(const Key('focus-cancel'))).dy;
    // ignore: avoid_print
    print('BODY $body TOP $top BOTTOM $bottom');
    expect((top + bottom) / 2, moreOrLessEquals(body.center.dy, epsilon: 30), reason: 'in the middle down');
    expect(top - body.top, greaterThan(body.height / 4), reason: 'not at the top');
    expect(tester.getSize(find.byKey(const Key('focus-pause'))).width, lessThan(560));
    // a short window: it scrolls, nothing overflows
    await resize(tester, const Size(1400, 300));
    expect(tester.takeException(), isNull);
  });
}

Future<void> resize(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  await tester.pumpAndSettle();
}
