// UX23 (ADR-0139): adding a task or an event the same way everywhere: a
// sheet from the bottom with the title, when (start, end; a task's due),
// repeat, place and notes; a Task | Event switch that keeps what was typed;
// "Open the full page" for the rest. Editing stays on the item's page.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/screens/event_editor.dart' show EventEditorPage;
import 'package:ui/src/screens/task_page.dart' show TaskPage;

import 'fake_world.dart';
import 'nav.dart';

final thu = testToday.addDays(3);
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), testZone);

FakeWorld world() {
  final w = FakeWorld(tasks: {'A': [task('p', 'Trip')]}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = const CalendarRange(events: [], tasks: [], conflicts: []);
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w, {Size size = const Size(1000, 1000)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  final f = find.byKey(Key(key));
  await tester.ensureVisible(f);
  await tester.pumpAndSettle();
  await tester.tap(f);
  await tester.pumpAndSettle();
}

Future<void> openPlus(WidgetTester tester, String entry) async {
  await tester.tap(find.byKey(const Key('add-menu')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(entry)));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the Overview\'s New task: a sheet with the title focused, when, due, repeat, place and notes', (tester) async {
    await pump(tester, world());
    await openPlus(tester, 'add-task');
    expect(find.byKey(const Key('add-sheet')), findsOneWidget);
    expect(find.byType(BottomSheet), findsOneWidget);
    for (final k in ['add-title', 'add-start-value', 'add-end-value', 'add-due-value', 'repeat-switch', 'add-place', 'add-notes', 'add-full-page', 'add-save']) {
      expect(find.byKey(Key(k)), findsOneWidget, reason: k);
    }
    final title = tester.widget<TextField>(find.byKey(const Key('add-title')));
    expect(title.focusNode?.hasFocus ?? FocusManager.instance.primaryFocus?.context?.findAncestorWidgetOfExactType<TextField>() == title, isTrue);
  });

  testWidgets('a task: its title, notes and place in one go; nothing scheduled when no date is set', (tester) async {
    final w = world();
    await pump(tester, w);
    await openPlus(tester, 'add-task');
    await tester.enterText(find.byKey(const Key('add-title')), 'Call the bank');
    await tester.enterText(find.byKey(const Key('add-notes')), 'Ask about the card');
    await tester.enterText(find.byKey(const Key('add-place')), 'Branch 3');
    await tapKey(tester, 'add-save');
    expect(find.byKey(const Key('add-sheet')), findsNothing);
    final made = w.calls.where((c) => c.startsWith('create:') || c.startsWith('notes:') || c.startsWith('place:') || c.startsWith('setSchedule')).toList();
    expect(made, ['create:Call the bank:null', 'notes:new0:Ask about the card', allOf(startsWith('place:new0:'), contains('Branch 3'))]);
  });

  testWidgets('a task from a span on the grid: its start and end, and a due date too', (tester) async {
    final w = world();
    await pump(tester, w);
    await goToTab(tester, 'Calendar');
    await newTaskFromSlot(tester);
    expect(tester.widget<Text>(find.byKey(const Key('add-start-value'))).data, contains('09:00'));
    await tester.enterText(find.byKey(const Key('add-title')), 'Write');
    await tapKey(tester, 'add-save');
    expect(w.calls.last, startsWith('setSchedule:new0:start=${at(testToday, 9)};end=${at(testToday, 10)};'));
  });

  testWidgets('switching to Event keeps the title, notes and place; an event gets a start; it is made as an event', (tester) async {
    final w = world();
    await pump(tester, w);
    await openPlus(tester, 'add-task');
    await tester.enterText(find.byKey(const Key('add-title')), 'Dentist');
    await tester.enterText(find.byKey(const Key('add-notes')), 'Bring the card');
    await tester.enterText(find.byKey(const Key('add-place')), 'Clinic');
    await tester.tap(find.text('Event'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.byKey(const Key('event-title'))).controller!.text, 'Dentist');
    expect(tester.widget<TextField>(find.byKey(const Key('event-notes'))).controller!.text, 'Bring the card');
    expect(find.byKey(const Key('add-due-value')), findsNothing, reason: 'an event has no due date');
    expect(find.byKey(const Key('event-start-clear')), findsNothing, reason: 'an event needs its start');
    await tapKey(tester, 'event-save');
    expect(w.calls.last, 'event.create:Dentist|${at(testToday, 9)}|${at(testToday, 10)}|Clinic|-|-');
    expect(w.calendar.events.values.single.input.notes, 'Bring the card');
    expect(w.calls.where((c) => c.startsWith('create:')), isEmpty, reason: 'no task made');
  });

  testWidgets('the Overview\'s New event opens the sheet as an event, in no list', (tester) async {
    final w = world();
    await pump(tester, w);
    await openPlus(tester, 'add-event');
    expect(find.byKey(const Key('event-title')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('event-title')), 'Concert');
    await tapKey(tester, 'event-save');
    expect(w.calls.last, startsWith('event.create:Concert|'));
    expect(w.calendar.events.values.single.input.listId, isNull);
  });

  testWidgets('a list\'s Add task and Add event put them in that list', (tester) async {
    final w = world();
    w.overview.lists.add(const TaskListView(id: 'Home', title: 'Home', orderKey: ''));
    await pump(tester, w);
    Future<void> listMenu(String item) async {
      await tester.tap(find.byTooltip('Actions for Home'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(item).last);
      await tester.pumpAndSettle();
    }

    await listMenu('Add task');
    await tester.enterText(find.byKey(const Key('add-title')), 'Fix the door');
    await tapKey(tester, 'add-save');
    expect(w.calls, contains('create:Fix the door:null:Home'));
    await listMenu('Add event');
    expect(find.byKey(const Key('event-title')), findsOneWidget, reason: 'opened as an event');
    await tester.enterText(find.byKey(const Key('event-title')), 'Party');
    await tapKey(tester, 'event-save');
    expect(w.calendar.events.values.single.input.listId, 'Home');
  });

  testWidgets('no title: said in the sheet, nothing made', (tester) async {
    final w = world();
    await pump(tester, w);
    await openPlus(tester, 'add-task');
    await tapKey(tester, 'add-save');
    expect(find.text('Enter a title.'), findsOneWidget);
    expect(find.byKey(const Key('add-sheet')), findsOneWidget);
    expect(w.calls.where((c) => c.startsWith('create:')), isEmpty);
  });

  testWidgets('"Open the full page": the task is added and its page opens', (tester) async {
    final w = world();
    await pump(tester, w);
    await openPlus(tester, 'add-task');
    await tester.enterText(find.byKey(const Key('add-title')), 'Plan the trip');
    await tapKey(tester, 'add-full-page');
    expect(w.calls, contains('create:Plan the trip:null'));
    expect(find.byKey(const Key('add-sheet')), findsNothing);
    expect(find.byType(TaskPage), findsOneWidget);
  });

  testWidgets('"Open the full page" of an event: it is added and its editor opens on it', (tester) async {
    final w = world();
    await pump(tester, w);
    await openPlus(tester, 'add-event');
    await tester.enterText(find.byKey(const Key('event-title')), 'Concert');
    await tapKey(tester, 'add-full-page');
    expect(w.calls, contains(startsWith('event.create:Concert|')));
    expect(find.byType(EventEditorPage), findsOneWidget);
    expect(find.text('Edit event'), findsOneWidget, reason: 'the page of the event made, not a new one');
  });

  testWidgets('a subtask: a task only (no switch), under its parent', (tester) async {
    final w = world();
    await pump(tester, w);
    await tester.tap(find.byTooltip('Actions for Trip'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add subtask'));
    await tester.pumpAndSettle();
    expect(find.text('New subtask'), findsOneWidget);
    expect(find.byKey(const Key('add-kind')), findsNothing);
    await tester.enterText(find.byKey(const Key('add-title')), 'Book the hotel');
    await tapKey(tester, 'add-save');
    expect(w.calls, contains('create:Book the hotel:p'));
  });

  testWidgets('on a phone with a large font, nothing overflows', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await pump(tester, world(), size: const Size(360, 760));
    await openPlus(tester, 'add-task');
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Event'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byKey(const Key('event-save')).hitTestable(), findsOneWidget);
  });
}

/// From the 09:00 slot of today's day grid: the + then New task.
Future<void> newTaskFromSlot(WidgetTester tester) async {
  final day = find.byKey(const ValueKey('calendar-mode-day'));
  if (day.evaluate().isNotEmpty) {
    await tester.tap(day);
    await tester.pumpAndSettle();
  }
  final grid = find.byKey(ValueKey('grid-$testToday'));
  await tester.tapAt(tester.getTopLeft(grid) + Offset(30, 28 + 3 * 48 + 4));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('slot-task')));
  await tester.pumpAndSettle();
}
