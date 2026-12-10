// UX11 (ADR-0122): an event's notes: in its editor for every time; on a
// time's page for that time only (removed again); in the time's sheet.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';

import 'fake_world.dart';
import 'nav.dart';

EventItem lecture({String? notes, bool own = false}) => EventItem(
      eventId: 'e',
      title: 'Lecture',
      originalDate: testToday,
      start: SchedulePointInput.at(testToday, TimeOfDayValue(13, 0), testZone),
      end: SchedulePointInput.at(testToday, TimeOfDayValue(14, 0), testZone),
      location: 'D-505',
      isRepeating: true,
      notes: notes,
      ownNotes: own,
    );

FakeWorld world({String? notes, bool own = false}) {
  final w = FakeWorld(tasks: {'A': const []}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: [lecture(notes: notes, own: own)], tasks: const [], conflicts: const []);
  w.calendar.events['e'] = EventDetails(
    id: 'e',
    isCancelled: false,
    input: EventInput(
      title: 'Lecture',
      start: lecture().start,
      end: lecture().end,
      location: 'D-505',
      notes: 'Bring the slides',
      repeat: const RepeatInput(frequency: RepeatFrequency.weekly),
    ),
  );
  return w;
}

Future<void> pump(WidgetTester tester, FakeWorld w) async {
  tester.view.physicalSize = const Size(1000, 2000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Timeline');
  await tester.tap(find.text('Lecture').first);
  await tester.pumpAndSettle();
}

Future<void> tapKey(WidgetTester tester, String key) async {
  await tester.ensureVisible(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(Key(key)).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('the sheet shows this time\'s notes', (tester) async {
    await pump(tester, world(notes: 'Bring the slides'));
    expect(find.descendant(of: find.byKey(const Key('time-sheet')), matching: find.text('Bring the slides')), findsOneWidget);
  });

  testWidgets('notes for this time only, then removed; the title and place of the time are kept', (tester) async {
    final w = world(notes: 'Bring the slides');
    await pump(tester, w);
    await tapKey(tester, 'sheet-open-time');
    expect(tester.widget<TextField>(find.byKey(const Key('time-notes'))).controller!.text, 'Bring the slides');
    expect(tester.widget<Text>(find.byKey(const Key('time-notes-from'))).data, 'As the event has it');

    await tester.enterText(find.byKey(const Key('time-notes')), 'Quiz today');
    await tester.pump();
    await tapKey(tester, 'time-save-notes');
    expect(w.calls.last, 'event.change:e@$testToday:edit>Lecture~Quiz today', reason: 'the event\'s place is not copied');
    expect(tester.widget<Text>(find.byKey(const Key('time-notes-from'))).data, 'Changed here');
    expect(w.calendar.events['e']!.input.notes, 'Bring the slides', reason: 'the event keeps its own');

    // A change of the place keeps this time's notes.
    await tapKey(tester, 'time-place');
    await tester.enterText(find.byType(TextField).last, 'E-404');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(w.calls.last, 'event.change:e@$testToday:edit>Lecture@E-404~Quiz today');

    await tapKey(tester, 'time-clear-notes');
    expect(w.calls.last, 'event.change:e@$testToday:edit>Lecture@E-404', reason: 'the place of this time stays');
    expect(tester.widget<TextField>(find.byKey(const Key('time-notes'))).controller!.text, 'Bring the slides');
  });

  testWidgets('a time with its own notes says so; removing the last change gives the event back', (tester) async {
    final w = world(notes: 'Quiz today', own: true);
    await pump(tester, w);
    await tapKey(tester, 'sheet-open-time');
    expect(tester.widget<Text>(find.byKey(const Key('time-notes-from'))).data, 'Changed here');
    await tapKey(tester, 'time-clear-notes');
    expect(w.calls.last, 'event.change:e@$testToday:undo', reason: 'nothing else differs: no change of this time is left');
  });

  testWidgets('the editor keeps the notes for every time', (tester) async {
    final w = FakeWorld(tasks: {'A': const []}, profiles: [profile('A', 'Guest')], activeId: 'A');
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(w.dispose);
    await tester.pumpWidget(appWith(w));
    await tester.pumpAndSettle();
    await goToTab(tester, 'Calendar');
    await newEventFromSlot(tester);
    await tester.enterText(find.byKey(const Key('event-title')), 'Lecture');
    await tester.enterText(find.byKey(const Key('event-notes')), '  Bring the slides ');
    await tapKey(tester, 'event-save');
    expect(w.calendar.events.values.single.input.notes, 'Bring the slides');
  });
}
