// UX10 (ADR-0121): a tap on a Timeline or Calendar item shows its time's
// sheet (its item, what this time has, the ways on); the time's page shows and
// changes this time only; the whole task or event is on its own page.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';

import 'fake_world.dart';
import 'nav.dart';

final weekly = TaskScheduleInput(
  start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
  repeat: const RepeatInput(frequency: RepeatFrequency.weekly),
);

TaskView english({TaskScheduleInput? schedule}) => TaskView(
      id: 't',
      title: 'English',
      status: 'todo',
      parentId: null,
      createdAt: DateTime(2026),
      schedule: schedule ?? weekly,
      notes: 'Bring the book',
      checklist: const [ChecklistItem('b', 'Book', done: true), ChecklistItem('p', 'Pen')],
      links: const [LinkInput('https://lms.example.edu', title: 'Course')],
    );

AgendaItem time({bool repeating = true}) => AgendaItem(
      taskId: 't',
      title: 'English',
      originalDate: testToday,
      start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
      end: SchedulePointInput.at(testToday, TimeOfDayValue(11, 0), testZone),
      isRepeating: repeating,
      isDone: false,
    );

EventItem lecture({bool repeating = true}) => EventItem(
      eventId: 'e',
      title: 'Lecture',
      originalDate: testToday,
      start: SchedulePointInput.at(testToday, TimeOfDayValue(13, 0), testZone),
      end: SchedulePointInput.at(testToday, TimeOfDayValue(14, 0), testZone),
      location: 'D-505',
      isRepeating: repeating,
    );

FakeWorld world({TaskView? task, List<AgendaItem> tasks = const [], List<EventItem> events = const []}) {
  final w = FakeWorld(tasks: {'A': [task ?? english()]}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: events, tasks: tasks, conflicts: const []);
  return w;
}

Future<void> timeline(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Timeline');
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
}

void main() {
  group('a task\'s time', () {
    testWidgets('a tap shows its sheet: the item, its notes and checklist; the row opens the time\'s page', (tester) async {
      final w = world(tasks: [time()]);
      await timeline(tester, w);
      await tester.tap(find.text('English').first);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('time-sheet')), findsOneWidget);
      expect(find.byKey(const Key('task-page')), findsNothing, reason: 'no page yet: only looking');
      expect(find.text('Bring the book'), findsOneWidget);
      expect(find.text('0 of 2'), findsOneWidget, reason: 'this time\'s ticks');
      expect(find.text('Details of this time'), findsOneWidget);
      expect(find.text('See the whole task'), findsOneWidget);
      // The row in the sheet opens the time's page too.
      await tester.tap(find.descendant(of: find.byKey(const Key('time-sheet')), matching: find.text('English')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('time-sheet')), findsNothing);
      expect(find.byKey(const Key('task-time-page')), findsOneWidget);
    });

    testWidgets('its page: when, the box of this time, this time\'s notes; the task\'s links to open; the whole task', (tester) async {
      final w = world(tasks: [time()]);
      await timeline(tester, w);
      await tester.tap(find.text('English').first);
      await tester.pumpAndSettle();
      await tapKey(tester, 'sheet-open-time');
      expect(find.text('This time'), findsOneWidget);
      expect(tester.widget<Text>(find.byKey(const Key('time-when'))).data, 'Today · 09:00–11:00 · Repeats');
      expect(find.byKey(const Key('time-menu')), findsOneWidget);

      await tapKey(tester, 'time-done');
      expect(w.calls.last, 'occurrenceDone:t@$testToday:true');
      expect(tester.widget<Checkbox>(find.byKey(const Key('time-done'))).value, isTrue);

      await tester.enterText(find.byKey(const Key('tv-notes')), 'Quiz today');
      await tester.pump();
      await tapKey(tester, 'tv-save-notes');
      expect(w.calls.last, 'tv.notes:occurrence:Quiz today');
      expect(w.tasks('A').single.notes, 'Bring the book', reason: 'the task\'s own notes are kept');

      expect(find.text('Course'), findsOneWidget);
      expect(find.byKey(const Key('link-add')), findsNothing, reason: 'the task\'s links are changed on its page');
      expect(find.byKey(const Key('tv-task')), findsNothing);

      await tapKey(tester, 'time-open-whole');
      expect(find.byKey(const Key('task-page')), findsOneWidget);
    });

    testWidgets('a task that does not repeat: its one time, no bar; changes stay with that time', (tester) async {
      final w = world(
          task: english(schedule: TaskScheduleInput(start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone))),
          tasks: [time(repeating: false)]);
      await timeline(tester, w);
      await tester.tap(find.text('English').first);
      await tester.pumpAndSettle();
      await tapKey(tester, 'sheet-open-time');
      expect(tester.widget<Text>(find.byKey(const Key('time-when'))).data, 'Today · 09:00–11:00 · Once');
      expect(find.byKey(const Key('tv-bar')), findsNothing);
      await tester.enterText(find.byKey(const Key('tv-notes')), 'Room E');
      await tester.pump();
      await tapKey(tester, 'tv-save-notes');
      expect(w.calls.last, 'tv.notes:occurrence:Room E');
      expect(w.tasks('A').single.notes, 'Bring the book');
      // Its ticks are the task's: it has no other time.
      await tapKey(tester, 'cl-tick-p');
      expect(w.calls.last, 'checklist:t:[x]Book|[x]Pen');
    });

    testWidgets('the sheet\'s other way: the whole task', (tester) async {
      await timeline(tester, world(tasks: [time()]));
      await tester.tap(find.text('English').first);
      await tester.pumpAndSettle();
      await tapKey(tester, 'sheet-open-whole');
      expect(find.byKey(const Key('task-page')), findsOneWidget);
      expect(find.byKey(const Key('task-time-page')), findsNothing);
    });
  });

  group('an event\'s time', () {
    Future<void> openEventTime(WidgetTester tester, FakeWorld w) async {
      await timeline(tester, w);
      await tester.tap(find.text('Lecture').first);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('time-sheet')), findsOneWidget);
      await tapKey(tester, 'sheet-open-time');
      expect(find.byKey(const Key('event-time-page')), findsOneWidget);
    }

    testWidgets('renamed and moved to another room for this time only; then undone', (tester) async {
      final w = world(events: [lecture()]);
      w.calendar.events['e'] = EventDetails(
          id: 'e',
          isCancelled: false,
          input: EventInput(title: 'Lecture', start: lecture().start, end: lecture().end, location: 'D-505'));
      await openEventTime(tester, w);
      expect(tester.widget<Text>(find.byKey(const Key('time-when'))).data, 'Today · 13:00–14:00 · Repeats');
      expect(find.text('D-505'), findsOneWidget);

      await tapKey(tester, 'time-place');
      await tester.enterText(find.byType(TextField).last, 'E-404');
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'event.change:e@$testToday:edit>Lecture@E-404');
      expect(find.text('E-404'), findsOneWidget);

      await tapKey(tester, 'time-rename');
      await tester.enterText(find.byType(TextField).last, 'Lecture (lab)');
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'event.change:e@$testToday:edit>Lecture (lab)@E-404', reason: 'the place of this time stays');
      expect(find.text('For this time only; the event is called Lecture'), findsOneWidget);
      expect(w.calendar.events['e']!.input.title, 'Lecture', reason: 'the event itself is unchanged');

      await tapKey(tester, 'time-undo');
      expect(w.calls.last, 'event.change:e@$testToday:undo');
      expect(find.text('D-505'), findsOneWidget);
    });

    testWidgets('an event that does not repeat changes its one time too; the whole event opens', (tester) async {
      final w = world(events: [lecture(repeating: false)]);
      w.calendar.events['e'] = EventDetails(
          id: 'e', isCancelled: false, input: EventInput(title: 'Lecture', start: lecture().start, end: lecture().end));
      await openEventTime(tester, w);
      await tapKey(tester, 'time-rename');
      await tester.enterText(find.byType(TextField).last, 'Exam');
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'event.change:e@$testToday:edit>Exam@D-505');
      await tapKey(tester, 'time-open-whole');
      expect(find.byKey(const Key('event-title')), findsOneWidget);
    });
  });

  testWidgets('a Calendar item\'s sheet has the same ways on', (tester) async {
    final w = world(tasks: [time()]);
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(w.dispose);
    await tester.pumpWidget(appWith(w));
    await tester.pumpAndSettle();
    await goToTab(tester, 'Calendar');
    await tester.tap(find.byKey(ValueKey('month-cell-$testToday')));
    await tester.pumpAndSettle();
    await tester.tap(find.byWidgetPredicate((x) => x.key is ValueKey && '${(x.key as ValueKey).value}'.startsWith('chip-')).first);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('time-sheet')), findsOneWidget);
    await tapKey(tester, 'sheet-open-time');
    expect(find.byKey(const Key('task-time-page')), findsOneWidget);
  });
}
