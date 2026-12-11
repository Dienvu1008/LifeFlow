// UX12 (ADR-0128): the device's clock in lists (a zone only where an item is
// looked at and its zone shows another time), spaces closed in the drawer,
// a time's sheet open at once, subtasks right under a task's name.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/schedule_text.dart';
import 'package:ui/src/screens/spaces_ui.dart' show drawerSpacesOpenProvider;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'fake_world.dart';
import 'nav.dart';

TaskView node(String id, String title,
        {String? parent, String key = 'a0', TaskScheduleInput? schedule, List<ChecklistItem> checklist = const []}) =>
    TaskView(
        id: id,
        title: title,
        status: 'todo',
        parentId: parent,
        createdAt: DateTime(2026),
        orderKey: key,
        schedule: schedule,
        checklist: checklist);

/// "Call Berlin" at 09:00 in Berlin: 15:00 on the device.
final berlin = TaskScheduleInput(start: SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), 'Europe/Berlin'));

FakeWorld world() => FakeWorld(
      tasks: {
        'A': [
          node('c', 'Call Berlin',
              schedule: berlin, checklist: const [ChecklistItem('i1', 'Agenda'), ChecklistItem('i2', 'Numbers', done: true)]),
          node('k', 'Prepare notes', parent: 'c', key: 'a1'),
          node('h', 'Home', key: 'a2', schedule: TaskScheduleInput(start: SchedulePointInput.at(testToday, TimeOfDayValue(8, 0), testZone))),
        ]
      },
      profiles: [profile('A', 'Guest')],
      activeId: 'A',
    );

AgendaItem call() => AgendaItem(
      taskId: 'c',
      title: 'Call Berlin',
      originalDate: testToday,
      start: berlin.start,
      deviceStart: SchedulePointInput.at(testToday, TimeOfDayValue(15, 0), testZone),
      isRepeating: false,
      isDone: false,
    );

AgendaItem home() => AgendaItem(
      taskId: 'h',
      title: 'Home',
      originalDate: testToday,
      start: SchedulePointInput.at(testToday, TimeOfDayValue(8, 0), testZone),
      deviceStart: SchedulePointInput.at(testToday, TimeOfDayValue(8, 0), testZone),
      isRepeating: false,
      isDone: false,
    );

Future<FakeWorld> pump(WidgetTester tester, {double width = 1000}) async {
  final w = world();
  w.calendar.range = CalendarRange(events: const [], tasks: [call(), home()], conflicts: const []);
  tester.view.physicalSize = Size(width, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w));
  await tester.pumpAndSettle();
  return w;
}

Future<void> openSheet(WidgetTester tester, String title) async {
  await goToTab(tester, 'Timeline');
  await tester.tap(find.text(title).last);
  await tester.pumpAndSettle();
}

void main() {
  test('a time on the device\'s clock; its own only where asked and when it differs', () {
    final own = SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), 'Europe/Berlin');
    final shown = SchedulePointInput.at(testToday, TimeOfDayValue(15, 0), testZone);
    expect(deviceTimeText(own, shown), '15:00');
    expect(deviceTimeText(own, shown, withZone: true), '15:00 (09:00 Europe/Berlin)');
    // Another name, the same time (Asia/Bangkok on a Windows set to Vietnam).
    final bangkok = SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), 'Asia/Bangkok');
    expect(deviceTimeText(bangkok, SchedulePointInput.at(testToday, TimeOfDayValue(9, 0), testZone), withZone: true), '09:00');
    expect(deviceTimeText(SchedulePointInput.date(testToday), SchedulePointInput.date(testToday)), '');
  });

  testWidgets('the Overview shows the device\'s time, without a zone', (tester) async {
    await pump(tester);
    expect(find.textContaining('15:00'), findsWidgets);
    expect(find.textContaining('Europe/Berlin'), findsNothing);
    expect(find.textContaining('09:00'), findsNothing);
  });

  testWidgets('a time\'s sheet: the item\'s own time when its zone shows another; every checklist item and subtask', (tester) async {
    final w = await pump(tester);
    await openSheet(tester, 'Call Berlin');
    final sheet = find.byKey(const Key('time-sheet'));
    expect(find.descendant(of: sheet, matching: find.textContaining('15:00 (09:00 Europe/Berlin)')), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text('Agenda')), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text('Numbers')), findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text('Prepare notes')), findsOneWidget, reason: 'the subtasks open');
    expect(find.descendant(of: sheet, matching: find.byKey(const ValueKey('subtree-toggle-c@2026-11-09'))), findsNothing);
    await tester.tap(find.byKey(const ValueKey('sheet-tick-i1')));
    await tester.pumpAndSettle();
    expect(w.calls.where((c) => c.startsWith('cl.tick:') && c.endsWith(':i1:true')), hasLength(1));
  });

  testWidgets('a time in the device\'s zone: no zone in its sheet', (tester) async {
    await pump(tester);
    await openSheet(tester, 'Home');
    final sheet = find.byKey(const Key('time-sheet'));
    expect(find.descendant(of: sheet, matching: find.textContaining('08:00')), findsWidgets);
    expect(find.descendant(of: sheet, matching: find.textContaining('(')), findsNothing);
  });

  testWidgets('a time\'s page: the device\'s time and, as it differs, its own', (tester) async {
    await pump(tester);
    await openSheet(tester, 'Call Berlin');
    await tester.tap(find.byKey(const Key('sheet-open-time')));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(find.byKey(const Key('time-when'))).data, contains('15:00 (09:00 Europe/Berlin)'));
  });

  testWidgets('a task\'s page and a time\'s page: the subtasks right under the name', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Call Berlin'));
    await tester.pumpAndSettle();
    final sub = tester.getTopLeft(find.byKey(const ValueKey('task-page-sub-k'))).dy;
    expect(sub, greaterThan(tester.getTopLeft(find.byKey(const Key('task-page-title'))).dy));
    expect(sub, lessThan(tester.getTopLeft(find.byKey(const Key('task-page-notes'))).dy));
    expect(sub, lessThan(tester.getTopLeft(find.byKey(const Key('task-page-colour'))).dy));
  });

  testWidgets('the time\'s page: its subtasks before its notes', (tester) async {
    await pump(tester);
    await openSheet(tester, 'Call Berlin');
    await tester.tap(find.byKey(const Key('sheet-open-time')));
    await tester.pumpAndSettle();
    final page = find.byKey(const Key('task-time-page'));
    final sub = find.descendant(of: page, matching: find.text('Prepare notes'));
    final notes = find.descendant(of: page, matching: find.text('Notes'));
    expect(tester.getTopLeft(sub.first).dy, lessThan(tester.getTopLeft(notes.first).dy));
  });

  testWidgets('the spaces in the drawer are closed until opened', (tester) async {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(drawerSpacesOpenProvider), isFalse);
  });
}
