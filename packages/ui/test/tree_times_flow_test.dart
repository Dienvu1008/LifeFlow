// UX9 (ADR-0120): a time carries its task's subtree on its item (folded;
// ticked for that time; a direct subtask taken off it); a scheduled subtask is
// its own item; the subtask lock in the Overview and on the task's page.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/overview_tree.dart';
import 'package:ui/src/screens/overview_view.dart' show lockedOut;

import 'fake_world.dart';
import 'nav.dart';

final weekly = TaskScheduleInput(
  start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
  repeat: const RepeatInput(frequency: RepeatFrequency.weekly),
);

TaskView node(String id, String title, {String? parent, String key = 'a0', TaskScheduleInput? schedule, bool lock = false, String status = 'todo'}) =>
    TaskView(
      id: id,
      title: title,
      status: status,
      parentId: parent,
      createdAt: DateTime(2026),
      orderKey: key,
      schedule: schedule,
      lockSubtasks: lock,
    );

/// Learn ML (every week) > Gradient descent > Several variables; > Backprop;
/// > Project (its own time).
FakeWorld world({TaskScheduleInput? schedule}) => FakeWorld(
      tasks: {
        'A': [
          node('ml', 'Learn ML', schedule: schedule ?? weekly),
          node('gd', 'Gradient descent', parent: 'ml', key: 'a1'),
          node('sv', 'Several variables', parent: 'gd'),
          node('bp', 'Backprop', parent: 'ml', key: 'a2'),
          node('pj', 'Project', parent: 'ml', key: 'a3', schedule: TaskScheduleInput(start: SchedulePointInput.date(testToday))),
        ]
      },
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

AgendaItem item({bool repeating = true, List<String>? subtaskIds, Set<String> done = const {}}) => AgendaItem(
      taskId: 'ml',
      title: 'Learn ML',
      originalDate: testToday,
      start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
      isRepeating: repeating,
      isDone: false,
      subtaskIds: subtaskIds,
      doneSubtasks: done,
    );

Future<void> timeline(WidgetTester tester, FakeWorld w, AgendaItem i) async {
  tester.view.physicalSize = const Size(1000, 1800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  w.calendar.range = CalendarRange(events: const [], tasks: [i], conflicts: const []);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Timeline');
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(ValueKey(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(ValueKey(key)).first);
  await tester.pumpAndSettle();
}

final key = 'ml@$testToday';

void main() {
  group('a time\'s item carries the subtree', () {
    testWidgets('folded to its count; open: the levels; a scheduled subtask is left out', (tester) async {
      await timeline(tester, world(), item(done: {'sv'}));
      expect(find.text('1 of 3 subtasks'), findsOneWidget);
      expect(find.byKey(const ValueKey('subtree-row-gd')), findsNothing, reason: 'folded');
      await tapKey(tester, 'subtree-toggle-$key');
      for (final id in ['gd', 'sv', 'bp']) {
        expect(find.byKey(ValueKey('subtree-row-$id')), findsOneWidget, reason: id);
      }
      expect(find.byKey(const ValueKey('subtree-row-pj')), findsNothing, reason: 'its own time, its own item');
      expect(tester.getTopLeft(find.text('Several variables')).dx, greaterThan(tester.getTopLeft(find.text('Gradient descent')).dx));
      await tapKey(tester, 'subtree-toggle-$key');
      expect(find.byKey(const ValueKey('subtree-row-gd')), findsNothing);
    });

    testWidgets('a subtask is ticked for this time only; a direct one is taken off it', (tester) async {
      final w = world();
      await timeline(tester, w, item());
      await tapKey(tester, 'subtree-toggle-$key');
      await tapKey(tester, 'subtree-tick-sv');
      expect(w.calls.last, 'tv.subtick:${ChecklistTime.ofRule('ml', testToday)}:sv:true');
      expect(w.calls.where((c) => c.startsWith('complete:')), isEmpty, reason: 'the subtask stays open');
      expect(find.byKey(const ValueKey('subtree-remove-sv')), findsNothing, reason: 'only a direct subtask');
      await tapKey(tester, 'subtree-remove-bp');
      expect(w.calls.last, 'tv.subtasks:occurrence:gd|pj', reason: 'the others stay, the scheduled one too');
    });

    testWidgets('the subtasks this time has chosen', (tester) async {
      await timeline(tester, world(), item(subtaskIds: ['bp']));
      expect(find.text('0 of 1 subtasks'), findsOneWidget);
    });

    testWidgets('a one-off task\'s item ticks the subtask itself', (tester) async {
      final w = world(schedule: TaskScheduleInput(start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone)));
      w.tasks('A')[1] = node('gd', 'Gradient descent', parent: 'ml', key: 'a1', status: 'done');
      await timeline(tester, w, item(repeating: false, done: {'bp', 'sv'}));
      expect(find.text('1 of 3 subtasks'), findsOneWidget, reason: 'the subtasks\' own state, not ticks of a time');
      await tapKey(tester, 'subtree-toggle-$key');
      await tapKey(tester, 'subtree-tick-bp');
      expect(w.calls.last, 'complete:bp:false');
      expect(find.byKey(const ValueKey('subtree-remove-bp')), findsNothing);
    });
  });

  testWidgets('the task page opened from a time ticks its subtasks for that time', (tester) async {
    final w = world();
    await timeline(tester, w, item());
    await tester.tap(find.text('Learn ML').first);
    await tester.pumpAndSettle();
    await tapKey(tester, 'sheet-open-time');
    await tapKey(tester, 'subtree-tick-gd');
    expect(w.calls.last, 'tv.subtick:${ChecklistTime.ofRule('ml', testToday)}:gd:true');
    expect(find.byKey(const Key('task-page-lock')), findsNothing, reason: 'the lock is of the task, not of a time');
  });

  group('the subtask lock', () {
    FakeWorld overview({bool locked = false}) {
      final w = FakeWorld(
        tasks: {
          'A': [
            node('p', 'Plan', lock: locked),
            node('c1', 'Draft', parent: 'p', key: 'a1'),
            node('c2', 'Review', parent: 'p', key: 'a2'),
            node('x', 'Loose'),
          ]
        },
        profiles: [profile('A', 'Guest')],
        activeId: 'A',
      );
      w.look = const AppearanceSettings(dragHandles: DragHandles.always);
      w.overview.order.addAll(['p', 'c1', 'c2', 'x']);
      return w;
    }

    Future<void> pump(WidgetTester tester, FakeWorld w) async {
      tester.view.physicalSize = const Size(1000, 1000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      addTearDown(w.dispose);
      await tester.pumpWidget(appWith(w));
      await tester.pumpAndSettle();
    }

    Future<void> openMenu(WidgetTester tester, String title) async {
      await tester.tap(find.byTooltip('Actions for $title'));
      await tester.pumpAndSettle();
    }

    testWidgets('locked: its subtasks have no handle and no move entries; it unlocks from its menu', (tester) async {
      final w = overview(locked: true);
      await pump(tester, w);
      expect(find.byKey(const ValueKey('drag-p')), findsOneWidget, reason: 'the task itself still moves');
      expect(find.byKey(const ValueKey('drag-c1')), findsNothing);
      await openMenu(tester, 'Review');
      expect(find.text('Move up'), findsNothing);
      expect(find.text('Make it a subtask of the task above'), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      await openMenu(tester, 'Plan');
      await tester.tap(find.text('Unlock the subtasks'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'lock:p:false');
      expect(find.byKey(const ValueKey('drag-c1')), findsOneWidget);
    });

    testWidgets('unlocked: its menu locks it; its page has the switch', (tester) async {
      final w = overview();
      await pump(tester, w);
      expect(find.byKey(const ValueKey('drag-c1')), findsOneWidget);
      await openMenu(tester, 'Review');
      expect(find.text('Move up'), findsOneWidget);
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      await openMenu(tester, 'Plan');
      await tester.tap(find.text('Lock the subtasks'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'lock:p:true');
      await openMenu(tester, 'Loose');
      expect(find.text('Lock the subtasks'), findsNothing, reason: 'no subtasks to lock');
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Plan'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.byKey(const Key('task-page-lock')), 200,
          scrollable: find.descendant(of: find.byKey(const Key('task-page')), matching: find.byType(Scrollable)).first);
      await tapKey(tester, 'task-page-lock');
      expect(w.calls.last, 'lock:p:false');
    });

    test('a move that puts something among a locked task\'s subtasks, or moves one of them, is refused', () {
      final ix = OverviewIndex(
        lists: const [],
        tasks: [node('p', 'Plan', lock: true), node('c1', 'Draft', parent: 'p'), node('g', 'Deep', parent: 'c1'), node('x', 'Loose')],
        events: const [],
      );
      expect(lockedOut(ix, const MoveItemPlan('x', ItemKind.task, ItemPlace.under('p'))), isNull);
      expect(lockedOut(ix, const MoveItemPlan('x', ItemKind.task, ItemPlace.under('c1'))), isNull, reason: 'deeper too');
      expect(lockedOut(ix, const MoveItemPlan('g', ItemKind.task, ItemPlace.loose())), isNull);
      const free = MoveItemPlan('p', ItemKind.task, ItemPlace.loose(afterId: 'x'));
      expect(lockedOut(ix, free), free, reason: 'the locked task itself moves with its subtree');
      expect(lockedOut(ix, null), isNull);
    });
  });
}
