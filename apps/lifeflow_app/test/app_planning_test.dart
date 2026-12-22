// Composition-root integration (see support/app_world.dart): real per-profile stores,
// registry, gateway and authorization policy behind the real UI. Headless.
// Planning, execution and documents through the real UI: a schedule, a habit, a focus session, a goal, a document and its link, an event, a reminder.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:ui/src/documents/document_page.dart' show DocumentPage, DocumentPageState;
import 'support/app_world.dart';
void main() {
  testWidgets('P02 T6a: a schedule set in the UI is stored and shows in the Timeline',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Water the plants');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);

    // Not planned yet: Today is empty.
    await tester.tap(find.text('Timeline'));
    await settle(tester);
    expect(find.byKey(const Key('agenda-empty')), findsOneWidget);
    await tester.tap(find.text('Overview'));
    await settle(tester);

    await tester.tap(find.byTooltip('Actions for Water the plants'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Schedule…'));
    await settle(tester);
    await tester.tap(find.byKey(const Key('start-date')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OK')); // today, in the device zone
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('repeat-switch')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('schedule-save')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle(); // the editor's closing transition
    expect(find.text('Start Today · Every day'), findsOneWidget);

    await tester.tap(find.text('Timeline'));
    await settle(tester);
    // P03 UX U4: the Timeline shows the daily repeat on every day; today first.
    expect(find.text('Water the plants'), findsWidgets);
    // UX16 (ADR-0132): "Repeats" is in the time's sheet, not on the row.
    expect(find.text('Repeats'), findsNothing);

    // D5: ticking marks only today's occurrence; the task stays open.
    await tester.tap(find.bySemanticsLabel('Complete Water the plants').first);
    await tester.pump();
    await settle(tester);
    expect(find.bySemanticsLabel('Mark as not done: Water the plants'), findsOneWidget);

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final tasks = await s.db.select(s.db.tasks).get();
      final schedules = await s.db.select(s.db.schedules).get();
      final done = await s.db.select(s.db.occurrenceCompletions).get();
      final audit = await s.db.select(s.db.auditLog).get();
      await s.db.close();
      return (tasks: tasks, schedules: schedules, done: done, audit: audit);
    });
    expect(rows!.tasks.single.status, isNot('done'));
    expect(rows.schedules.single.frequency, 'daily');
    expect(rows.done, hasLength(1));
    expect(rows.audit.map((a) => a.action), containsAll(['SetTaskSchedule', 'CompleteOccurrence']));
    await finish(tester, w);
  });

  testWidgets('P03 T6a: a habit with a target made in the UI is stored; measurements and automatic completion',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    // Added in Habits (its own destination, U-D2): a daily habit (D6a).
    await tester.tap(find.text('Habits'));
    await settle(tester);
    expect(find.byKey(const Key('habits-empty')), findsOneWidget);
    await tester.tap(find.byTooltip('Add habit'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Walk');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester, 10);
    expect(find.byKey(const Key('habit-list')), findsOneWidget);

    // The habit page: a target and automatic completion.
    await tester.tap(find.text('Walk'));
    await settle(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('target-edit')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('target-min')), '6000');
    await tester.tap(find.byKey(const ValueKey('unit-steps')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('target-save')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.text('At least 6000 steps'), findsOneWidget);
    await tester.tap(find.text('From measurements'));
    await tester.pump();
    await settle(tester);

    for (final v in ['4000', '2500']) {
      await tester.tap(find.byKey(const Key('measure-add')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('measure-value')), v);
      await tester.tap(find.byKey(const Key('measure-save')));
      await tester.pump();
      await settle(tester);
      await tester.pumpAndSettle();
    }
    expect(find.text('6500 / 6000 steps · Achieved'), findsOneWidget);
    expect(find.text('Done automatically'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    // Today: the box shows the derived state and cannot be ticked (D8).
    await tester.tap(find.text('Timeline'));
    await settle(tester);
    expect(find.bySemanticsLabel('Done from measurements: Walk'), findsOneWidget);

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final tasks = await s.db.select(s.db.tasks).get();
      final m = await s.db.select(s.db.measurements).get();
      final audit = await s.db.select(s.db.auditLog).get();
      await s.db.close();
      return (tasks: tasks, m: m, audit: audit);
    });
    final t = rows!.tasks.single;
    expect((t.isHabit, t.targetType, t.targetMin, t.unit, t.completionPolicy),
        (true, 'atLeast', 6000.0, 'steps', 'automatic'));
    expect(t.status, isNot('done'), reason: 'never set by the data (LF-INV-TASK-010)');
    expect(rows.m.map((m) => (m.value, m.source)).toSet(), {(4000.0, 'manual'), (2500.0, 'manual')});
    expect(rows.audit.map((a) => a.action),
        containsAll(['SetTaskHabit', 'SetTaskSchedule', 'SetTaskTarget', 'SetTaskCompletion', 'RecordMeasurement']));
    await finish(tester, w);
  });

  testWidgets('P03 T6b: a focus session started in the UI shows in the bar and is saved as one record',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Write the report');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);

    await tester.tap(find.byTooltip('Actions for Write the report'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Focus…').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('focus-start'))); // pomodoro, 25 minutes
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.text('Write the report'), findsWidgets);
    // The real clock runs: 25:00 or a second or two less.
    final shown = tester.widget<Text>(find.byKey(const Key('focus-time'))).data!;
    expect(shown, matches(RegExp(r'^2[45]:\d\d$')));
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('focus-bar')), findsOneWidget);
    // The device gets the pomodoro end (D4).
    await settle(tester, 8);
    expect(w.device.pending.where((p) => p.key.startsWith('focus:')), hasLength(1));

    await tester.tap(find.byTooltip('End focus'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('focus-end-save')));
    await tester.pump();
    await settle(tester);
    expect(find.byKey(const Key('focus-bar')), findsNothing);
    await settle(tester, 8);
    expect(w.device.pending.where((p) => p.key.startsWith('focus:')), isEmpty);

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final sessions = await s.db.select(s.db.focusSessions).get();
      final records = await s.db.select(s.db.executionRecords).get();
      final tasks = await s.db.select(s.db.tasks).get();
      await s.db.close();
      return (sessions: sessions, records: records, tasks: tasks);
    });
    expect(rows!.sessions.single.state, 'ended');
    expect(rows.records.single.taskId, rows.tasks.single.id);
    expect(rows.tasks.single.status, isNot('done'), reason: 'a session never completes its task (D5)');
    await finish(tester, w);
  });

  testWidgets('P03 T6c: a goal made in the Goals tab links a task; progress is derived; the trash keeps the task',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Buy shoes');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);

    await tester.tap(find.text('Goals'));
    await settle(tester);
    await tester.tap(find.byTooltip('New goal or project'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('goal-title')), 'Get fit');
    await tester.tap(find.byKey(const Key('goal-save')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('goal-page')), findsOneWidget);
    expect(find.text('No progress yet'), findsOneWidget);

    await tester.tap(find.byKey(const Key('link-task')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Buy shoes').last);
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.text('0% · from linked tasks and habits'), findsOneWidget);

    // A milestone wins over the links; ticked by hand.
    await tester.tap(find.byKey(const Key('milestone-add')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('milestone-title')), 'Run 5 km');
    await tester.tap(find.byKey(const Key('milestone-save')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Run 5 km'));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.text('100% · 1 of 1 milestones'), findsOneWidget);

    await tester.tap(find.byTooltip('Actions for Get fit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Move to trash').last);
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final goals = await s.db.select(s.db.goals).get();
      final links = await s.db.select(s.db.goalLinks).get();
      final milestones = await s.db.select(s.db.milestones).get();
      final tasks = await s.db.select(s.db.tasks).get();
      await s.db.close();
      return (goals: goals, links: links, milestones: milestones, tasks: tasks);
    });
    expect(rows!.goals.single.deletedAt, isNotNull);
    expect(rows.links.single.deletedAt, isNull, reason: 'kept with the goal for a restore');
    expect(rows.milestones.single.isCompleted, isTrue);
    final t = rows.tasks.single;
    expect((t.title, t.deletedAt, t.status), ('Buy shoes', null, 'inbox'), reason: 'LF-INV-GOAL-001/002');
    await finish(tester, w);
  });

  testWidgets('P05a T8: a document made in Documents is stored with its revisions; found by search; a file kept encrypted',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    w.files.nextFile = PickedFile(name: 'bảng.txt', mime: 'text/plain', bytes: Uint8List.fromList(utf8.encode('bí mật')));
    await tester.tap(find.text('Documents'));
    await settle(tester);
    await tester.tap(find.byKey(const Key('docs-fab')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('fab-new-document')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Ghi chú họp');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    final page = tester.state<DocumentPageState>(find.byType(DocumentPage));
    final c = page.controller!;
    c.replaceText(0, 0, 'Thứ Hai lúc 9 giờ', const TextSelection.collapsed(offset: 17));
    await tester.tap(find.byKey(const Key('doc-tool-attach')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.text('Ghi chú họp'), findsOneWidget);

    // P06b W2: the search is in the options menu.
    await tester.tap(find.byKey(const Key('screen-options')).hitTestable().first);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('options-search')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('search-field')), 'ghi chú');
    await tester.pump(const Duration(milliseconds: 300));
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-results')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('doc-results')), matching: find.text('Ghi chú họp')), findsOneWidget);
    await tester.pageBack(); // the search is a page above the shell
    await tester.pumpAndSettle();

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final docs = await s.db.select(s.db.documents).get();
      final revisions = await s.db.select(s.db.documentRevisions).get();
      final audit = await s.db.select(s.db.auditLog).get();
      await s.db.close();
      final files = w.directory.attachmentsDir(id).listSync().whereType<File>().toList();
      return (docs: docs, revisions: revisions, audit: audit, files: files);
    });
    final d = rows!.docs.single;
    expect(d.title, 'Ghi chú họp');
    expect(d.body, contains('Thứ Hai lúc 9 giờ'));
    expect(d.body, contains('bảng.txt'), reason: 'the reference is in the body');
    // The first revision, then one per save (C5): 10 s idle may have saved
    // already while the editor animated; leaving saved the rest (C7).
    expect(rows.revisions.length, greaterThanOrEqualTo(2));
    final newest = rows.revisions.reduce((a, b) => a.documentVersion > b.documentVersion ? a : b);
    expect((newest.body, newest.documentVersion), (d.body, d.version), reason: 'the stored text is its newest revision');
    expect(rows.audit.where((a) => a.resourceType == 'document'), hasLength(rows.revisions.length));
    final stored = rows.files.single.readAsBytesSync();
    expect(utf8.decode(stored, allowMalformed: true), isNot(contains('bí mật')), reason: 'kept encrypted (ADR-0072)');

    // P05a T9 (C11): the export is a .zip with the file beside the JSON.
    await tester.tap(find.byKey(const Key('rail-profile')));
    await settle(tester);
    await tester.tap(find.text('Export this profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Export'));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(w.files.savedName, endsWith('.lifeflow.zip'));
    final zip = await readExportFile(w.files.savedBytes!);
    expect(zip.files.values.single, utf8.encode('bí mật'), reason: 'decrypted in the file the person chose to make');
    expect(zip.text, contains('Ghi chú họp'));
    await finish(tester, w);
  });

  testWidgets('P05a T10 step 6: a [[…]] link made in the editor shows as a backlink on its target', (tester) async {
    final w = await pumpApp(tester, StoragePlatform.windows);
    await tester.tap(find.text('Documents'));
    await settle(tester);
    Future<void> newDoc(String title) async {
      await tester.tap(find.byKey(const Key('docs-fab')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('fab-new-document')));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, title);
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pump();
      await settle(tester);
      await tester.pumpAndSettle();
    }

    Future<void> back() async {
      await tester.pageBack();
      await tester.pump();
      await settle(tester);
      await tester.pumpAndSettle();
    }

    await newDoc('Kế hoạch');
    await back();
    await newDoc('Nhật ký');
    final c = tester.state<DocumentPageState>(find.byType(DocumentPage)).controller!;
    c.replaceText(0, 0, 'Đọc [[', const TextSelection.collapsed(offset: 6));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-link-picker')), findsOneWidget);
    await tester.tap(find.descendant(of: find.byKey(const Key('doc-link-picker')), matching: find.text('Kế hoạch')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(c.document.toPlainText(), contains('Đọc Kế hoạch'));
    await back();

    // Step 5: rename the target on its page, then open the first again.
    await tester.tap(find.text('Kế hoạch'));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-title-edit'))); // P06b W3: the title opens under the bar
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('doc-title')), 'Kế hoạch mới');
    await back();
    await tester.tap(find.text('Nhật ký'));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(tester.state<DocumentPageState>(find.byType(DocumentPage)).controller!.document.toPlainText(),
        contains('Đọc Kế hoạch mới'));
    await back();

    await tester.tap(find.text('Kế hoạch mới'));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-page-menu'))); // P06b W3: the links are in the menu
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('doc-links')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.textContaining('Đọc Kế hoạch'), findsOneWidget, reason: 'the sentence of the backlink');
    await finish(tester, w);
  });

  testWidgets('P02 T6b: an event made in the Calendar tab is stored, shown, and overlaps a task',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android, width: 1200);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Gym');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);

    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await settle(tester);
    expect(find.byKey(const Key('calendar-month')), findsOneWidget);
    await tester.tap(find.descendant(of: find.byKey(const Key('calendar-mode')), matching: find.text('Day')));
    await settle(tester);
    // P03 UX U5: the day is a time grid.
    expect(find.byKey(const Key('calendar-grid')), findsOneWidget);

    // New event from the 09:00 slot (no + button, C1): 09:00–10:00 in the
    // device zone.
    await tester.drag(find.byKey(const Key('calendar-grid')), const Offset(0, 3000));
    await tester.pumpAndSettle();
    final column = find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key as ValueKey<String>).value.startsWith('grid-'));
    // UX22: the hours fit the height; one is the column's height (after the
    // night folded into 28 px) over the 18 hours shown.
    final hour = (tester.getSize(column.first).height - 28) / 18;
    await tester.tapAt(tester.getTopLeft(column.first) + Offset(30, 28 + 3 * hour + 4));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('slot-event')));
    await settle(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('event-title')), 'Standup');
    await tester.tap(find.byKey(const Key('event-save')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    // A block in the grid; it opens the full row.
    Future<void> openBlock(String title) async {
      final block = find.widgetWithText(InkWell, title).first;
      await tester.ensureVisible(block);
      await tester.pumpAndSettle();
      await tester.tap(block);
      await tester.pumpAndSettle();
    }

    await openBlock('Standup');
    // In the block and in the full row.
    expect(find.text('09:00–10:00'), findsNWidgets(2));
    Navigator.of(tester.element(find.text('09:00–10:00').last)).pop();
    await tester.pumpAndSettle();

    // Plan the task today 09:00–10:30 through its schedule editor.
    await tester.tap(find.byIcon(Icons.checklist_outlined));
    await settle(tester);
    await tester.tap(find.byTooltip('Actions for Gym'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Schedule…'));
    await settle(tester);
    await tester.pumpAndSettle();
    for (final key in ['start-date', 'start-time', 'end-date']) {
      await tester.tap(find.byKey(Key(key)));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK')); // today; 09:00
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byKey(const Key('end-time')));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.keyboard_outlined)); // type the time
    await tester.pumpAndSettle();
    final fields = find.descendant(of: find.byType(Dialog), matching: find.byType(TextField));
    await tester.enterText(fields.at(0), '10');
    await tester.enterText(fields.at(1), '30');
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('schedule-save')));
    await tester.pump();
    await settle(tester);
    await tester.pumpAndSettle();
    expect(find.text('Today 09:00–10:30'), findsOneWidget);

    // Back in the calendar day: both rows show the overlap (D7).
    await tester.tap(find.byIcon(Icons.calendar_month_outlined));
    await settle(tester);
    await openBlock('Standup');
    expect(find.text('Overlaps Gym'), findsOneWidget);
    Navigator.of(tester.element(find.text('Overlaps Gym'))).pop();
    await tester.pumpAndSettle();
    await openBlock('Gym');
    expect(find.text('Overlaps Standup'), findsOneWidget);

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final events = await s.db.select(s.db.events).get();
      final schedules = await s.db.select(s.db.schedules).get();
      final tasks = await s.db.select(s.db.tasks).get();
      await s.db.close();
      return (events: events, schedules: schedules, tasks: tasks);
    });
    expect(rows!.events.single.title, 'Standup');
    expect(rows.schedules.map((s) => s.subjectType).toSet(), {'event', 'task'});
    // D6: the event is not a task, and has its own id.
    expect(rows.tasks.map((t) => t.id), isNot(contains(rows.events.single.id)));
    await finish(tester, w);
  });

  testWidgets('P02 T7: a reminder set in the UI reaches the device; a profile switch replaces it',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    expect(w.device.plans, isNotEmpty); // synced on open
    expect(w.device.pending, isEmpty);

    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Pay the bill');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);

    // Tomorrow, all day, reminded on the day at 09:00 (device zone: UTC here).
    await tester.tap(find.byTooltip('Actions for Pay the bill'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Schedule…'));
    await settle(tester);
    await tester.pumpAndSettle();
    final tomorrow = DateTime.now().toUtc().add(const Duration(days: 1));
    await tester.tap(find.byKey(const Key('due-date')));
    await tester.pumpAndSettle();
    // Pick tomorrow in the open month (or the next one at a month end).
    if (tomorrow.day == 1) {
      await tester.tap(find.byTooltip('Next month'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('${tomorrow.day}').last);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('reminder-add')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('reminder-add')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('On the day, 09:00').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('schedule-save')));
    await tester.pump();
    await settle(tester, 14); // debounce of the sync
    await tester.pumpAndSettle();

    final p = w.device.pending.single;
    expect(p.title, 'Pay the bill');
    expect(p.at.utc, DateTime.utc(tomorrow.year, tomorrow.month, tomorrow.day, 9));
    expect(p.body, startsWith('Due '));

    // Switch to another (empty) profile: its plan replaces the pending set.
    await tester.runAsync(() => w.directory.createProfile(displayName: 'Work'));
    await tester.tap(find.byKey(const Key('rail-profile')));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Switch'));
    await settle(tester, 10);
    expect(w.device.pending, isEmpty);
    final n = w.device.plans.length;
    await settle(tester, 14); // the old profile never schedules again
    expect(w.device.plans, hasLength(n));
    expect(w.device.pending, isEmpty);
    await finish(tester, w);
  });
}
