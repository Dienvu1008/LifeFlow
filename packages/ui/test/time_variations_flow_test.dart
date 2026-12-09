// UX8 (ADR-0119): a task's page opened from one time: the bar chooses what a
// change applies to (every time, this repeat, only this time); notes, the
// place, the checklist and the subtasks follow it; the Timeline item shows
// the place of its time.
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

TaskView sub(String id, String title, String key) =>
    TaskView(id: id, title: title, status: 'todo', parentId: 't', createdAt: DateTime(2026), orderKey: key);

FakeWorld world() => FakeWorld(
      tasks: {
        'A': [
          TaskView(
            id: 't',
            title: 'English',
            status: 'todo',
            parentId: null,
            createdAt: DateTime(2026),
            schedule: weekly,
            notes: 'Bring the book',
            place: const PlaceInput(name: 'D-505'),
            checklist: const [ChecklistItem('b', 'Book')],
          ),
          sub('r', 'Reading', 'a1'),
          sub('l', 'Listening', 'a2'),
          sub('s', 'Speaking', 'a3'),
          sub('w', 'Writing', 'a4'),
        ]
      },
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

AgendaItem occurrence({String? extraId, bool repeating = true, PlaceInput? place}) => AgendaItem(
      taskId: 't',
      title: 'English',
      originalDate: testToday,
      start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone),
      isRepeating: repeating,
      isDone: false,
      extraId: extraId,
      place: place,
    );

Future<void> openFromTimeline(WidgetTester tester, FakeWorld w, AgendaItem item) async {
  tester.view.physicalSize = const Size(1000, 2600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  w.calendar.range = CalendarRange(events: const [], tasks: [item], conflicts: const []);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Timeline');
  await tester.tap(find.text('English').first);
  await tester.pumpAndSettle();
  // UX10 (ADR-0121): the time's sheet, then the time's page.
  await tester.tap(find.byKey(const Key('sheet-open-time')));
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
}

Future<void> typeNotes(WidgetTester tester, String text) async {
  await tester.enterText(find.byKey(const Key('tv-notes')), text);
  await tester.pump();
  await tapKey(tester, 'tv-save-notes');
}

String fromText(WidgetTester tester, String field) => tester.widget<Text>(find.byKey(ValueKey('tv-from-$field'))).data!;

void main() {
  testWidgets('the bar: every time, this repeat, only this time (first); the task layer is the task page', (tester) async {
    final w = world();
    await openFromTimeline(tester, w, occurrence());
    expect(find.text('Changes apply to'), findsOneWidget);
    expect(find.byKey(const Key('task-time-page')), findsOneWidget);
    expect(find.byKey(const Key('tv-series')), findsOneWidget);
    expect(find.text('Only Today'), findsOneWidget);
    expect(tester.widget<SegmentedButton<TimeLayer>>(find.byKey(const Key('tv-bar'))).selected, {TimeLayer.occurrence});
    expect(tester.widget<TextField>(find.byKey(const Key('tv-notes'))).controller!.text, 'Bring the book');
    expect(fromText(tester, 'notes'), 'As the task has it');

    // UX10: every time is changed on the task's own page.
    expect(find.byKey(const Key('tv-task')), findsNothing);
    await tapKey(tester, 'time-open-whole');
    expect(find.byKey(const Key('task-page-notes')), findsOneWidget);
    expect(find.byKey(const Key('tv-bar')), findsNothing);
  });

  testWidgets('notes for this time only, then removed; for this repeat', (tester) async {
    final w = world();
    await openFromTimeline(tester, w, occurrence());
    final time = ChecklistTime.ofRule('t', testToday);
    await typeNotes(tester, 'Quiz today');
    expect(w.calls.last, 'tv.notes:occurrence:Quiz today');
    expect(fromText(tester, 'notes'), 'Changed here');
    await tapKey(tester, 'tv-clear-notes');
    expect(w.calls.last, 'tv.notes:occurrence:-');
    expect(tester.widget<TextField>(find.byKey(const Key('tv-notes'))).controller!.text, 'Bring the book');

    await tapKey(tester, 'tv-series');
    await typeNotes(tester, 'Test on Thursdays');
    expect(w.calls.last, 'tv.notes:series:Test on Thursdays');
    expect(w.checklists.seriesFields['t#rule']!['notes'], 'Test on Thursdays');
    await tapKey(tester, 'tv-occurrence');
    expect(fromText(tester, 'notes'), 'As every time of this repeat has it');
    expect(w.checklists.timeFields[time]?['notes'], isNull);
  });

  testWidgets('the place of this time: D-505 becomes E-404', (tester) async {
    final w = world();
    await openFromTimeline(tester, w, occurrence());
    expect(find.text('D-505'), findsWidgets);
    await tapKey(tester, 'place-tile');
    await tester.enterText(find.byKey(const Key('place-name')), 'E-404');
    await tester.pump();
    await tapKey(tester, 'place-save');
    expect(w.calls.last, 'tv.place:occurrence:E-404');
    expect(find.text('E-404'), findsOneWidget);
    expect(fromText(tester, 'place'), 'Changed here');
    expect(w.calls.where((c) => c.startsWith('place:')), isEmpty, reason: 'the task\'s place is kept');
    await tapKey(tester, 'tv-clear-place');
    expect(w.calls.last, 'tv.place:occurrence:-');
  });

  testWidgets('the subtasks of this repeat: reading and speaking only', (tester) async {
    final w = world();
    await openFromTimeline(tester, w, occurrence());
    await tapKey(tester, 'tv-series');
    expect(find.text('All subtasks'), findsOneWidget);
    await tapKey(tester, 'tv-choose-subtasks');
    await tester.tap(find.byKey(const ValueKey('tv-sub-l')));
    await tester.tap(find.byKey(const ValueKey('tv-sub-w')));
    await tester.pump();
    await tapKey(tester, 'tv-subtasks-save');
    expect(w.calls.last, 'tv.subtasks:series:r|s');
    expect(find.text('2 of 4 subtasks'), findsOneWidget);
    expect(find.byKey(const ValueKey('subtree-row-l')), findsNothing);
    expect(find.byKey(const ValueKey('subtree-row-s')), findsOneWidget);
    await tapKey(tester, 'time-open-whole');
    expect(find.byKey(const ValueKey('task-page-sub-l')), findsOneWidget, reason: 'the task has all four');
  });

  testWidgets('the list of this repeat: every time of it starts from it, not ticked there', (tester) async {
    final w = world();
    await openFromTimeline(tester, w, occurrence());
    await tapKey(tester, 'tv-series');
    expect(find.text('The task\'s list. A change here is for every time of this repeat.'), findsOneWidget);
    expect(find.byKey(const Key('cl-tick-b')), findsNothing);
    await tester.enterText(find.byKey(const Key('cl-add')), 'Dictionary');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pumpAndSettle();
    expect(w.calls.last, 'cl.own:series:Book|Dictionary');
    expect(find.text('Every time of this repeat starts from this list.'), findsOneWidget);
    await tapKey(tester, 'tv-occurrence');
    expect(find.text('This repeat\'s list, ticked for this time. A change here is for this time only.'), findsOneWidget);
    expect(find.text('Dictionary'), findsOneWidget);
  });

  testWidgets('a one-time extra time has no repeat to change', (tester) async {
    await openFromTimeline(tester, world(), occurrence(extraId: 'x', repeating: false));
    expect(find.byKey(const Key('tv-series')), findsNothing);
    expect(find.byKey(const Key('tv-bar')), findsNothing, reason: 'its one time is what the page changes');
  });

  testWidgets('a one-off task has no bar', (tester) async {
    await openFromTimeline(tester, world(), occurrence(repeating: false));
    expect(find.byKey(const Key('tv-bar')), findsNothing);
  });

  testWidgets('a Timeline item shows the place of its time', (tester) async {
    final w = world();
    w.calendar.range = CalendarRange(events: const [], tasks: [occurrence(place: const PlaceInput(name: 'E-404'))], conflicts: const []);
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(w.dispose);
    await tester.pumpWidget(appWith(w));
    await tester.pumpAndSettle();
    await goToTab(tester, 'Timeline');
    expect(find.descendant(of: find.byKey(const ValueKey('place-t')), matching: find.text('E-404')), findsOneWidget);
  });
}
