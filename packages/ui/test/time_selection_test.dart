// UX17 (ADR-0133): choosing a span of time on the day and week grid, as in
// Google Calendar: a tap shows a frame with a dot at its top and its bottom
// (dragged, the span grows or shrinks) and the + offers what to add there
// (new event, new task, a task or an event scheduled there); its X lets go.
// A tapped item shows its sheet beside the grid and a frame around it whose
// dots change its start and end (one time of a repeat: that time only).
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'fake_world.dart';
import 'nav.dart';

final mon = testToday; // Monday 2026-11-09
final thu = mon.addDays(3);
SchedulePointInput at(LocalDate d, int h, [int m = 0]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), testZone);

FakeWorld world({List<EventItem> events = const [], List<AgendaItem> tasks = const [], List<TaskView> taskViews = const []}) {
  final w = FakeWorld(tasks: {'A': [...taskViews]}, profiles: [profile('A', 'Guest')], activeId: 'A');
  w.calendar.range = CalendarRange(events: events, tasks: tasks, conflicts: const []);
  return w;
}

EventItem ev(String id, LocalDate d, int from, int to, {bool repeating = false, String? extraId, LocalDate? endDay}) =>
    EventItem(
        eventId: id,
        title: 'Dentist',
        originalDate: d,
        start: at(d, from),
        end: at(endDay ?? d, to),
        isRepeating: repeating,
        extraId: extraId);

AgendaItem tk(String id, LocalDate d, int from, int to, {bool repeating = false, bool done = false, String? extraId}) =>
    AgendaItem(
        taskId: id,
        title: 'Write',
        originalDate: d,
        start: at(d, from),
        end: at(d, to),
        isRepeating: repeating,
        isDone: done,
        extraId: extraId);

Future<void> pumpDay(WidgetTester tester, FakeWorld w, {LocalDate? day}) async {
  tester.view.physicalSize = const Size(1000, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  await goToTab(tester, 'Calendar');
  await tester.tap(find.byKey(ValueKey('month-cell-${day ?? thu}')));
  await tester.pumpAndSettle();
}

/// The hour grid starts at 06:00 at its top in these tests (48 px an hour).
Offset slotAt(WidgetTester tester, LocalDate d, int minute) =>
    tester.getTopLeft(find.byKey(ValueKey('grid-$d'))) + Offset(30, 28 + (minute - 360) * 48 / 60 + 4);

Future<void> tapSlot(WidgetTester tester, LocalDate d, int minute) async {
  await tester.tapAt(slotAt(tester, d, minute));
  await tester.pumpAndSettle();
}

String selectionText(WidgetTester tester) => tester.widget<Text>(find.byKey(const Key('selection-time'))).data!;

Future<void> dragHandle(WidgetTester tester, String which, double dy) async {
  final h = find.byKey(ValueKey('selection-$which'));
  final g = await tester.startGesture(tester.getCenter(h));
  await g.moveBy(Offset(0, dy.sign * 20));
  await tester.pump();
  await g.moveBy(Offset(0, dy - dy.sign * 20));
  await tester.pump();
  await g.up();
  await tester.pumpAndSettle();
}

void main() {
  group('a new span', () {
    testWidgets('a tap: a frame of an hour and the + with four choices (no all-day event)', (tester) async {
      await pumpDay(tester, world());
      expect(find.byKey(const Key('selection-frame')), findsNothing);
      expect(find.byKey(const Key('slot-close')), findsNothing, reason: 'no + without a span');
      await tapSlot(tester, thu, 14 * 60 + 30);
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      expect(selectionText(tester), '14:30–15:30');
      for (final k in ['slot-event', 'slot-task', 'slot-schedule', 'slot-schedule-event']) {
        expect(find.byKey(Key(k)), findsOneWidget, reason: k);
      }
      expect(find.byKey(const Key('slot-allday')), findsNothing);
      expect(find.byType(BottomSheet), findsNothing, reason: 'no sheet any more');
    });

    testWidgets('its bottom dot makes it longer, its top dot starts it earlier; never under a quarter of an hour', (tester) async {
      await pumpDay(tester, world());
      await tapSlot(tester, thu, 14 * 60);
      await dragHandle(tester, 'bottom', 48); // an hour more
      expect(selectionText(tester), '14:00–16:00');
      await dragHandle(tester, 'top', -24); // half an hour earlier
      expect(selectionText(tester), '13:30–16:00');
      await dragHandle(tester, 'top', 48 * 4); // past the end
      expect(selectionText(tester), '15:45–16:00');
    });

    testWidgets('its bottom dot dragged above its start: a quarter of an hour', (tester) async {
      await pumpDay(tester, world());
      await tapSlot(tester, thu, 14 * 60);
      await dragHandle(tester, 'bottom', -48 * 2);
      expect(selectionText(tester), '14:00–14:15');
    });

    testWidgets('a new task takes the span; the span goes', (tester) async {
      final w = world();
      await pumpDay(tester, w);
      await tapSlot(tester, thu, 9 * 60);
      await dragHandle(tester, 'bottom', 24);
      await tester.tap(find.byKey(const Key('slot-task')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('add-title')), 'Call');
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'setSchedule:new0:start=${at(thu, 9)};end=${at(thu, 10, 30)};due=-;repeat=-');
      expect(find.byKey(const Key('selection-frame')), findsNothing);
      expect(find.byKey(const Key('slot-close')), findsNothing);
    });

    testWidgets('a new event takes the span\'s start and end', (tester) async {
      final w = world();
      await pumpDay(tester, w);
      await tapSlot(tester, thu, 10 * 60);
      await dragHandle(tester, 'bottom', 72);
      await tester.tap(find.byKey(const Key('slot-event')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('event-title')), 'Review');
      await tester.ensureVisible(find.byKey(const Key('event-save')));
      await tester.tap(find.byKey(const Key('event-save')));
      await tester.pumpAndSettle();
      expect(w.calls.last, 'event.create:Review|${at(thu, 10)}|${at(thu, 12, 30)}|-|-|-');
    });

    testWidgets('the X lets go; another tap moves the span', (tester) async {
      await pumpDay(tester, world());
      await tapSlot(tester, thu, 9 * 60);
      await tapSlot(tester, thu, 11 * 60);
      expect(selectionText(tester), '11:00–12:00');
      await tester.tap(find.byKey(const Key('slot-close')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsNothing);
      expect(find.byKey(const Key('slot-event')), findsNothing);
    });

    testWidgets('another day of the calendar lets go of it', (tester) async {
      await pumpDay(tester, world());
      await tapSlot(tester, thu, 9 * 60);
      await tester.tap(find.byTooltip('Next'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsNothing);
      expect(find.byKey(const Key('slot-close')), findsNothing);
    });
  });

  group('an item', () {
    testWidgets('a tap: its sheet beside the grid and a frame around it; the grid still answers', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1@$thu')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('time-sheet')), findsOneWidget);
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      expect(find.byKey(const Key('selection-bottom')), findsOneWidget);
      expect(find.byKey(const Key('slot-close')), findsNothing, reason: 'the + is for a new span');
      expect(find.byType(ModalBarrier).hitTestable(), findsNothing, reason: 'not a modal sheet');
      // A tap on an empty slot: the sheet goes, a new span.
      await tapSlot(tester, thu, 9 * 60);
      expect(find.byKey(const Key('time-sheet')), findsNothing);
      expect(selectionText(tester), '09:00–10:00');
    });

    testWidgets('an event at one time: its end dragged rewrites it, its details kept', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      w.calendar.events['e1'] = EventDetails(
          id: 'e1',
          isCancelled: false,
          input: EventInput(
              title: 'Dentist',
              start: at(thu, 14),
              end: at(thu, 15),
              location: 'Clinic',
              place: const PlaceInput(name: 'Clinic', detail: 'Room 4'),
              links: const [LinkInput('https://example.com/')],
              notes: 'Bring the card'));
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1@$thu')));
      await tester.pumpAndSettle();
      await dragHandle(tester, 'bottom', 48);
      expect(w.calls.last, 'event.update:e1:Dentist|${at(thu, 14)}|${at(thu, 16)}|Clinic|-|-');
      final kept = w.calendar.events['e1']!.input;
      expect(kept.notes, 'Bring the card', reason: 'a change of times keeps the notes');
      expect(kept.place?.detail, 'Room 4', reason: 'and the place');
      expect(kept.links, const [LinkInput('https://example.com/')], reason: 'and the links');
    });

    testWidgets('one time of a repeating event: that time only, with its own length', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15, repeating: true)]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1@$thu')));
      await tester.pumpAndSettle();
      await dragHandle(tester, 'top', -24);
      expect(w.calls.last, 'event.change:e1@$thu:move>$thu@13:30+90min');
    });

    testWidgets('one time of a repeating task: that time only', (tester) async {
      final w = world(tasks: [tk('r', thu, 9, 10, repeating: true)], taskViews: [task('r', 'Write')]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-task:r@$thu')));
      await tester.pumpAndSettle();
      await dragHandle(tester, 'bottom', 96);
      expect(w.calls.last, 'change:r@$thu:move>$thu@09:00+180min');
    });

    testWidgets('one time of a repeating extra time of a task: that time only', (tester) async {
      final w = world(tasks: [tk('r', thu, 9, 10, repeating: true, extraId: 'x1')], taskViews: [task('r', 'Write')]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-task:r#x1@$thu')));
      await tester.pumpAndSettle();
      await dragHandle(tester, 'bottom', 48);
      expect(w.calls.last, 'extra.change:x1@$thu:move>$thu@09:00+120min');
    });

    testWidgets('one time of a repeating extra time of an event: that time only', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15, repeating: true, extraId: 'x2')]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1#x2@$thu')));
      await tester.pumpAndSettle();
      await dragHandle(tester, 'bottom', 48);
      expect(w.calls.last, 'extra.change:x2@$thu:move>$thu@14:00+120min');
    });

    testWidgets('an event into the next day: the frame shows, without dots', (tester) async {
      final w = world(events: [ev('e1', thu, 18, 9, endDay: thu.addDays(1))]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1@$thu')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      expect(find.byKey(const Key('selection-bottom')), findsNothing);
      expect(find.byKey(const Key('selection-top')), findsNothing);
    });

    testWidgets('a done task: the frame shows, without dots; closing the sheet lets go', (tester) async {
      final w = world(tasks: [tk('d', thu, 9, 10, done: true)], taskViews: [task('d', 'Write', status: 'done')]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-task:d@$thu')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('selection-frame')), findsOneWidget);
      expect(find.byKey(const Key('selection-bottom')), findsNothing);
      await tester.drag(find.byKey(const Key('time-sheet')), const Offset(0, 500));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('time-sheet')), findsNothing);
      expect(find.byKey(const Key('selection-frame')), findsNothing);
    });

    testWidgets('"Details of this time" from the sheet opens the page; the Calendar stays under it', (tester) async {
      final w = world(events: [ev('e1', thu, 14, 15)]);
      await pumpDay(tester, w);
      await tester.tap(find.byKey(ValueKey('chip-event:e1@$thu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sheet-open-time')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('event-time-page')), findsOneWidget);
      expect(find.byKey(const Key('time-sheet')), findsNothing);
      await tester.tap(find.byType(CloseButton)); // a full-screen page: an X

      await tester.pumpAndSettle();
      expect(find.byKey(const Key('calendar-title')), findsOneWidget, reason: 'the sheet closed, not the screen');
      expect(find.byKey(const Key('time-sheet')), findsNothing, reason: 'the sheet does not come back');
    });
  });
}
