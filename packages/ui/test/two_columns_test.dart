// WS4b (ADR-0127): two columns where a pane is wide: a task's page and a
// time's page (what it is on the left, what goes with it on the right),
// Settings (its parts on the left, the chosen part on the right), and the
// goals as cards in a grid.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/widgets/two_columns.dart';
import 'fake_world.dart';
import 'nav.dart';

FakeWorld world() {
  final w = FakeWorld(
    tasks: {
      'A': [task('t', 'Visa'), task('u', 'Rent')]
    },
    profiles: [profile('A', 'Guest')],
    activeId: 'A',
  );
  w.look = const AppearanceSettings(workspace: true);
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w, {double width = 1400}) async {
  tester.view.physicalSize = Size(width, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

final mainColumn = find.byKey(const Key('two-columns-main'));
final sideColumn = find.byKey(const Key('two-columns-side'));

Future<void> pumpColumns(WidgetTester tester, double width, TextEditingController field) async {
  tester.view.physicalSize = Size(width, 700);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: TwoColumns(
        main: [TextField(key: const Key('field'), controller: field), const Text('left')],
        side: [const Text('right')],
      ),
    ),
  ));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('two columns side by side when wide, one list when narrow; what is typed stays', (tester) async {
    final field = TextEditingController();
    addTearDown(field.dispose);
    await pumpColumns(tester, 1300, field);
    expect(mainColumn, findsOneWidget);
    expect(tester.getCenter(find.text('right')).dx, greaterThan(tester.getCenter(find.text('left')).dx + 200));
    expect(tester.getSize(find.byType(Row).first).width, twoColumnsMaxWidth);
    await tester.enterText(find.byKey(const Key('field')), 'half a thought');
    final state = tester.state(find.byType(EditableText));
    tester.view.physicalSize = const Size(900, 700);
    await tester.pumpAndSettle();
    expect(mainColumn, findsNothing);
    expect(find.byType(ListView), findsOneWidget);
    expect(tester.getTopLeft(find.text('right')).dy, greaterThan(tester.getTopLeft(find.text('left')).dy));
    expect(identical(tester.state(find.byType(EditableText)), state), isTrue, reason: 'the same field');
    expect(field.text, 'half a thought');
  });

  testWidgets('a task\'s page in a wide pane: notes and subtasks on the left, its plan and place on the right', (tester) async {
    await pump(tester, world());
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    final page = find.byKey(const Key('task-page'));
    expect(find.descendant(of: page, matching: mainColumn), findsOneWidget);
    for (final k in ['task-page-title', 'task-page-notes', 'task-page-add-subtask']) {
      expect(find.descendant(of: mainColumn, matching: find.byKey(Key(k))), findsOneWidget, reason: k);
    }
    for (final k in ['task-page-schedule', 'task-page-habit', 'task-page-goals']) {
      expect(find.descendant(of: sideColumn, matching: find.byKey(Key(k))), findsOneWidget, reason: k);
    }
  });

  testWidgets('a task\'s page in a narrow pane: one list, the plan after the subtasks', (tester) async {
    await pump(tester, world(), width: 1000);
    await tester.tap(find.text('Visa'));
    await tester.pumpAndSettle();
    expect(mainColumn, findsNothing);
    expect(find.byKey(const Key('task-page-notes')), findsOneWidget);
  });

  testWidgets('a time\'s page in a wide pane: this time on the left, its place on the right', (tester) async {
    final w = world();
    w.calendar.range = CalendarRange(events: const [], tasks: [
      AgendaItem(
          taskId: 't',
          title: 'Visa',
          originalDate: testToday,
          start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
          isRepeating: false,
          isDone: false),
    ], conflicts: const []);
    await pump(tester, w);
    await goToTab(tester, 'Timeline');
    await tester.tap(find.text('Visa').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('sheet-open-time')));
    await tester.pumpAndSettle();
    expect(find.descendant(of: mainColumn, matching: find.byKey(const Key('time-header'))), findsOneWidget);
    expect(find.descendant(of: sideColumn, matching: find.text('Location')), findsOneWidget);
  });

  testWidgets('Settings in a wide pane: its parts on the left; a part shows alone on the right', (tester) async {
    await pump(tester, world());
    await goToTab(tester, 'Settings');
    expect(find.byKey(const Key('settings-sections')), findsOneWidget);
    expect(find.byKey(const Key('theme-preference')), findsOneWidget, reason: 'Appearance first');
    expect(find.byKey(const Key('week-start-monday')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('settings-section-calendar')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('week-start-monday')), findsOneWidget);
    expect(find.byKey(const Key('theme-preference')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('settings-section-about')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('open-source-licenses')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('settings-section-tasks')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('trash-policy-keep')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('trash-policy-keep')), findsOneWidget, reason: 'a setting still changes here');
  });

  testWidgets('Settings in a narrow pane: one list of every part', (tester) async {
    await pump(tester, world(), width: 1000);
    await goToTab(tester, 'Settings');
    expect(find.byKey(const Key('settings-sections')), findsNothing);
    expect(find.byKey(const Key('theme-preference')), findsOneWidget);
    await tester.scrollUntilVisible(find.byKey(const Key('week-start-monday')), 200, scrollable: find.ancestor(of: find.byKey(const Key('theme-preference')), matching: find.byType(Scrollable)).first);
    expect(find.byKey(const Key('week-start-monday')), findsOneWidget);
  });

  testWidgets('Goals in a wide pane: cards in a grid that open the goal', (tester) async {
    final w = world();
    for (final (id, title) in [('g1', 'Run a marathon'), ('g2', 'Learn Japanese'), ('g3', 'A new kitchen')]) {
      w.goals.goals[id] = GoalView(id: id, kind: GoalKindInput.goal, title: title, status: GoalState.active, progress: 0.4);
    }
    await pump(tester, w);
    await goToTab(tester, 'Goals');
    expect(find.byKey(const Key('goal-grid')), findsOneWidget);
    final a = tester.getRect(find.byKey(const ValueKey('goal-g1')));
    final b = tester.getRect(find.byKey(const ValueKey('goal-g2')));
    expect(b.top, a.top, reason: 'side by side');
    expect(b.left, greaterThan(a.right));
    await tester.tap(find.byKey(const ValueKey('goal-g2')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('goal-page')), findsOneWidget);
  });

  testWidgets('Goals in a narrow pane: the list', (tester) async {
    final w = world();
    w.goals.goals['g1'] = GoalView(id: 'g1', kind: GoalKindInput.goal, title: 'Run a marathon', status: GoalState.active);
    await pump(tester, w, width: 1000);
    await goToTab(tester, 'Goals');
    expect(find.byKey(const Key('goal-list')), findsOneWidget);
    expect(find.byKey(const Key('goal-grid')), findsNothing);
  });
}
