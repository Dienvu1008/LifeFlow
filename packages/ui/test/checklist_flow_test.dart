// UX6 (ADR-0117): a task's checklist under its notes; a repeating task's
// times ticked one by one, changed for one time, copied from an earlier time.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/task_actions.dart' show checklistTimeOf;

import 'fake_world.dart';
import 'nav.dart';

const milk = ChecklistItem('m', 'Milk');
const bread = ChecklistItem('b', 'Bread');

final weekly = TaskScheduleInput(
  start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
  repeat: const RepeatInput(frequency: RepeatFrequency.weekly),
);

TaskView shopping({List<ChecklistItem> list = const [milk, bread], TaskScheduleInput? schedule}) => TaskView(
      id: 't',
      title: 'Shopping',
      status: 'todo',
      parentId: null,
      createdAt: DateTime(2026),
      schedule: schedule,
      checklist: list,
    );

FakeWorld world(TaskView t) => FakeWorld(tasks: {'A': [t]}, profiles: [profile('A', 'Guest')], activeId: 'A');

Future<void> pumpApp(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
}

Future<void> addLine(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.byKey(const Key('cl-add')));
  await tester.enterText(find.byKey(const Key('cl-add')), text);
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pumpAndSettle();
}

Future<void> menu(WidgetTester tester, String action) async {
  await tapKey(tester, 'cl-menu');
  await tester.tap(find.byKey(Key('cl-$action')));
  await tester.pumpAndSettle();
}

/// The Timeline shows [items]; a tap on the first opens its task's page.
Future<void> openFromTimeline(WidgetTester tester, FakeWorld w, List<AgendaItem> items) async {
  w.calendar.range = CalendarRange(events: const [], tasks: items, conflicts: const []);
  await pumpApp(tester, w);
  await goToTab(tester, 'Timeline');
  await tester.tap(find.text('Shopping').first);
  await tester.pumpAndSettle();
  // UX10 (ADR-0121): the time's sheet, then the time's page.
  await tester.tap(find.byKey(const Key('sheet-open-time')));
  await tester.pumpAndSettle();
}

AgendaItem occurrence({String? extraId, bool repeating = true, LocalDate? date}) => AgendaItem(
      taskId: 't',
      title: 'Shopping',
      originalDate: date ?? testToday,
      start: SchedulePointInput.at(date ?? testToday, TimeOfDayValue(9, 0), testZone),
      isRepeating: repeating,
      isDone: false,
      extraId: extraId,
    );

void main() {
  test('the time of an item whose checklist is ticked on its own', () {
    expect(checklistTimeOf(occurrence()), ChecklistTime.ofRule('t', testToday));
    // UX10: a one-off task has its one time, whose ticks are the task's.
    expect(checklistTimeOf(occurrence(repeating: false)).ownTicks, isFalse);
    expect(checklistTimeOf(occurrence(repeating: false)).hasSeries, isFalse);
    expect(checklistTimeOf(occurrence(extraId: 'x', repeating: false)), const ChecklistTime.ofExtra('t', 'x'));
    expect(checklistTimeOf(occurrence(extraId: 'x')), ChecklistTime.ofExtra('t', 'x', originalDate: testToday));
  });

  group('a one-off task', () {
    testWidgets('lines are added, ticked, changed and removed under the notes', (tester) async {
      final w = world(shopping(list: const []));
      await pumpApp(tester, w);
      await tester.tap(find.text('Shopping'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('cl-title')), findsOneWidget);
      // Under the notes, above the location.
      expect(tester.getTopLeft(find.byKey(const Key('cl-title'))).dy,
          greaterThan(tester.getTopLeft(find.byKey(const Key('task-page-notes'))).dy));
      expect(tester.getTopLeft(find.byKey(const Key('cl-title'))).dy, lessThan(tester.getTopLeft(find.text('Location')).dy));

      await addLine(tester, 'Milk');
      expect(w.calls.last, 'checklist:t:Milk');
      await addLine(tester, '  Bread ');
      expect(w.calls.last, 'checklist:t:Milk|Bread');
      expect(find.byKey(const Key('cl-note')), findsNothing);

      final m = w.tasks('A').single.checklist.first;
      await tapKey(tester, 'cl-tick-${m.id}');
      expect(w.calls.last, 'checklist:t:[x]Milk|Bread');
      expect(find.text('1 of 2'), findsOneWidget);

      await tester.tap(find.text('Bread'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('cl-edit-text')), 'Rye bread');
      await tapKey(tester, 'cl-edit-save');
      expect(w.calls.last, 'checklist:t:[x]Milk|Rye bread');

      await tester.tap(find.byTooltip('Remove Milk'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'checklist:t:Rye bread');
      expect(find.byKey(const Key('cl-menu')), findsNothing, reason: 'no times to choose between');
    });

    testWidgets('a blank line is not added', (tester) async {
      final w = world(shopping(list: const []));
      await pumpApp(tester, w);
      await tester.tap(find.text('Shopping'));
      await tester.pumpAndSettle();
      await addLine(tester, '   ');
      expect(w.calls.where((c) => c.startsWith('checklist:')), isEmpty);
    });
  });

  group('a repeating task', () {
    testWidgets('its page without a time: the list for every time, not ticked', (tester) async {
      final w = world(shopping(schedule: weekly));
      await pumpApp(tester, w);
      await tester.tap(find.text('Shopping'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('cl-tick-m')), findsNothing);
      expect(find.textContaining('Ticked for each time'), findsOneWidget);
      await addLine(tester, 'Eggs');
      expect(w.calls.last, 'checklist:t:Milk|Bread|Eggs');
    });

    testWidgets('opened from a time: ticked for that time only', (tester) async {
      final w = world(shopping(schedule: weekly));
      await openFromTimeline(tester, w, [occurrence()]);
      final time = ChecklistTime.ofRule('t', testToday);
      expect(find.text('Checklist for Today'), findsOneWidget);
      expect(find.textContaining('ticked for this time'), findsOneWidget);
      await tapKey(tester, 'cl-tick-m');
      expect(w.calls.last, 'cl.tick:$time:m:true');
      expect(find.text('1 of 2'), findsOneWidget);
      expect(w.tasks('A').single.checklist, const [milk, bread], reason: 'the task\'s list is not ticked');
    });

    testWidgets('a change there is for that time only; the task\'s list comes back', (tester) async {
      final w = world(shopping(schedule: weekly));
      await openFromTimeline(tester, w, [occurrence()]);
      final time = ChecklistTime.ofRule('t', testToday);
      await tapKey(tester, 'cl-tick-m');
      await tester.tap(find.byTooltip('Remove Bread'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'cl.own:$time:[x]Milk', reason: 'the tick goes with it');
      expect(find.text('This time has a list of its own.'), findsOneWidget);
      expect(w.calls.where((c) => c.startsWith('checklist:')), isEmpty);

      await menu(tester, 'useTaskList');
      expect(w.calls.last, 'cl.own:$time:-');
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('1 of 2'), findsOneWidget, reason: 'Milk stays ticked');
    });

    testWidgets('the list of an earlier time is copied, unticked, then changed', (tester) async {
      final w = world(shopping(schedule: weekly));
      final lastWeek = ChecklistTime.ofRule('t', testToday.addDays(-7));
      w.checklists.rows[lastWeek] = (
        items: const [ChecklistItem('a', 'Milk', done: true), ChecklistItem('c', 'Coffee'), ChecklistItem('d', 'Apples')],
        ticked: const <String>{},
      );
      await openFromTimeline(tester, w, [occurrence()]);
      final time = ChecklistTime.ofRule('t', testToday);
      await menu(tester, 'copyEarlier');
      expect(find.text('Mon 2 Nov'), findsOneWidget);
      expect(find.text('3 items · Milk, Coffee, Apples'), findsOneWidget);
      await tester.tap(find.byKey(const Key('cl-earlier-0')));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'cl.own:$time:Milk|Coffee|Apples');
      expect(find.text('0 of 3'), findsOneWidget);
      await addLine(tester, 'Tea');
      expect(w.calls.last, 'cl.own:$time:Milk|Coffee|Apples|Tea');
    });

    testWidgets('no earlier list: said', (tester) async {
      final w = world(shopping(schedule: weekly));
      await openFromTimeline(tester, w, [occurrence()]);
      await menu(tester, 'copyEarlier');
      expect(find.text('No other time has a list of its own yet.'), findsOneWidget);
    });

    testWidgets('from a time, the list for every time is changed on the whole task (UX10)', (tester) async {
      final w = world(shopping(schedule: weekly));
      await openFromTimeline(tester, w, [occurrence()]);
      expect(find.byKey(const Key('tv-task')), findsNothing, reason: 'every time is the task\'s own page');
      await tapKey(tester, 'time-open-whole');
      expect(find.textContaining('Ticked for each time'), findsOneWidget);
      expect(find.byKey(const Key('cl-tick-m')), findsNothing);
      await addLine(tester, 'Eggs');
      expect(w.calls.last, 'checklist:t:Milk|Bread|Eggs');
      Navigator.of(tester.element(find.byKey(const Key('task-page')))).pop();
      await tester.pumpAndSettle();
      expect(find.text('Checklist for Today'), findsOneWidget);
      expect(find.text('Eggs'), findsOneWidget, reason: 'this time follows the task\'s list');
    });
  });

  testWidgets('a one-time extra time has its own ticks', (tester) async {
    final w = world(shopping());
    await openFromTimeline(tester, w, [occurrence(extraId: 'x', repeating: false)]);
    expect(find.text('Checklist for this time'), findsOneWidget);
    await tapKey(tester, 'cl-tick-b');
    expect(w.calls.last, 'cl.tick:${const ChecklistTime.ofExtra('t', 'x')}:b:true');
  });

  testWidgets('a one-off task opened from the Timeline is ticked in its list', (tester) async {
    final w = world(shopping());
    await openFromTimeline(tester, w, [occurrence(repeating: false)]);
    expect(find.text('Checklist for Today'), findsOneWidget);
    await tapKey(tester, 'cl-tick-b');
    expect(w.calls.last, 'checklist:t:Milk|[x]Bread');
  });
}
