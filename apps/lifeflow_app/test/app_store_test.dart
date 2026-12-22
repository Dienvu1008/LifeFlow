// Composition-root integration (see support/app_world.dart): real per-profile stores,
// registry, gateway and authorization policy behind the real UI. Headless.
// The store and the layout: encrypted per platform, no banner (GS-19); a task, a list and a move land in the store with audit; the workspace tabs; switching profile; a missing file.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:lifeflow_app/bootstrap.dart';
import 'package:lifeflow_app/root.dart';
import 'support/app_world.dart';
void main() {
  for (final platform in [StoragePlatform.android, StoragePlatform.windows]) {
    testWidgets('${platform.name}: encrypted profile store, no banner (GS-19)',
        (tester) async {
      final w = await pumpApp(tester, platform);
      final id = (await tester.runAsync(() => w.directory.active()))!.id;

      expect(isPlainSqliteFile(w.directory.profileFile(id)), isFalse);
      expect(w.warnings, isEmpty);
      expect(find.byKey(const Key('storage-banner')), findsNothing);
      expect(find.textContaining('No tasks yet'), findsOneWidget);

      // Opening Profiles made no auth call either (SEC-002).
      await tester.tap(find.byKey(const Key('rail-profile')));
      await settle(tester);
      expect(find.byKey(const Key('account-card')), findsOneWidget);
      expect(w.auth.calls, isEmpty);
      await finish(tester, w);
    });
  }

  testWidgets('Windows plain fallback build shows the tracked exception',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.windows, fallback: true);
    expect(w.warnings, hasLength(1));
    expect(find.byKey(const Key('storage-banner')), findsOneWidget);
    await finish(tester, w);
  });

  testWidgets('a task added in the UI lands in the profile store with audit',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Write the report');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);
    expect(find.text('Write the report'), findsOneWidget);

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      // A second connection to the same file, for inspection only.
      final s = await w.directory.openProfile(id);
      final tasks = await s.db.select(s.db.tasks).get();
      final audit = await s.db.select(s.db.auditLog).get();
      await s.db.close();
      return (tasks: tasks, audit: audit);
    });
    expect(rows!.tasks.single.title, 'Write the report');
    expect(rows.audit.where((a) => a.action == 'CreateTask'), hasLength(1));
    await finish(tester, w);
  });

  testWidgets('WS1 (ADR-0123): on a wide window a task opens as a tab; renamed, its tab follows; trashed, it closes',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.windows, width: 1300, workspace: true);
    expect(find.byKey(const Key('ws-tabs-0')), findsOneWidget);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Write the report');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);
    await tester.tap(find.text('Write the report'));
    await settle(tester);
    expect(find.byKey(const Key('task-page')), findsOneWidget);
    final tab = find.byWidgetPredicate((x) => x.key is ValueKey<String> && (x.key! as ValueKey<String>).value.startsWith('ws-tab-task:'));
    expect(tab, findsOneWidget);
    // Renamed on its page: the tab follows the store.
    await tester.tap(find.byKey(const Key('task-page-rename')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Send the report');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pump();
    await settle(tester);
    expect(find.descendant(of: tab, matching: find.text('Send the report')), findsOneWidget);
    // The Overview is still there in its tab.
    await tester.tap(find.byKey(const ValueKey('ws-tab-screen:0')));
    await settle(tester);
    expect(find.byKey(const Key('task-page')), findsNothing);
    await tester.tap(tab);
    await settle(tester);
    await tester.tap(find.byKey(const Key('task-page-trash')));
    await tester.pump();
    await settle(tester);
    expect(tab, findsNothing);
    await finish(tester, w);
  });

  testWidgets('WS3 (ADR-0125): with the real store, the layout comes back when the app starts again', (tester) async {
    final w = await pumpApp(tester, StoragePlatform.windows, width: 1300, workspace: true);
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'Write the report');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);
    await tester.tap(find.text('Write the report'));
    await settle(tester);
    await tester.tap(find.byKey(const ValueKey('ws-split-0')));
    await settle(tester);
    // A moment later the layout is written.
    await tester.pump(const Duration(milliseconds: 500));
    await settle(tester);
    bool isTaskTab(Widget x) => x.key is ValueKey<String> && (x.key! as ValueKey<String>).value.startsWith('ws-tab-task:');
    Finder taskTabIn(int pane) =>
        find.descendant(of: find.byKey(ValueKey('ws-tabs-$pane')), matching: find.byWidgetPredicate(isTaskTab));
    expect(taskTabIn(1), findsOneWidget);
    // The app again on this device.
    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    await tester.pumpWidget(const SizedBox.shrink());
    await settle(tester, 2);
    await tester.pumpWidget(w.root(StoragePlatform.windows, initial: id));
    await settle(tester);
    await settle(tester);
    expect(taskTabIn(0), findsOneWidget);
    expect(taskTabIn(1), findsOneWidget);
    expect(find.byKey(const Key('task-page')), findsNWidgets(2), reason: 'each pane shows its page, as before');
    expect(find.descendant(of: taskTabIn(1), matching: find.text('Write the report')), findsOneWidget);
    await finish(tester, w);
  });

  testWidgets('P03 UX U3: a list, a task in it and a move land in the store with audit (ADR-0047)',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    Future<void> add(String title) async {
      // UX23: a task in the add sheet (its title), a list in a dialog.
      final sheet = find.byKey(const Key('add-title'));
      await tester.enterText(sheet.evaluate().isNotEmpty ? sheet : find.byType(TextField), title);
      await tester.tap(find.widgetWithText(FilledButton, 'Add'));
      await tester.pump();
      await settle(tester);
    }

    // A list from the + menu.
    await tester.tap(find.byKey(const Key('add-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('New list'));
    await tester.pumpAndSettle();
    await add('Work');
    // A task in it from the list's menu, and a loose task.
    await tester.tap(find.byTooltip('Actions for Work'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add task').last);
    await tester.pumpAndSettle();
    await add('Report');
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await add('Call mum');
    // The loose task into the list, from its menu.
    await tester.tap(find.byTooltip('Actions for Call mum'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Move to list…'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Work').last);
    await tester.pump();
    await settle(tester);
    expect(tester.getTopLeft(find.text('Call mum')).dx, tester.getTopLeft(find.text('Report')).dx);

    final id = (await tester.runAsync(() => w.directory.active()))!.id;
    final rows = await tester.runAsync(() async {
      final s = await w.directory.openProfile(id);
      final lists = await s.db.select(s.db.taskLists).get();
      final tasks = await s.db.select(s.db.tasks).get();
      final audit = await s.db.select(s.db.auditLog).get();
      await s.db.close();
      return (lists: lists, tasks: tasks, audit: audit);
    });
    final list = rows!.lists.single;
    expect(list.title, 'Work');
    final byTitle = {for (final t in rows.tasks) t.title: t};
    expect(byTitle['Report']!.taskListId, list.id);
    expect(byTitle['Call mum']!.taskListId, list.id);
    expect(byTitle['Report']!.orderKey.compareTo(byTitle['Call mum']!.orderKey) < 0, isTrue);
    expect([for (final a in rows.audit) a.action], containsAll(['CreateList', 'CreateTask', 'MoveTask']));
    await finish(tester, w);
  });

  testWidgets('switching profile in the UI swaps the store (SR-03, ID-002)',
      (tester) async {
    final w = await pumpApp(tester, StoragePlatform.android);
    final a = (await tester.runAsync(() => w.directory.active()))!.id;

    // A has a task.
    await tapAddTask(tester);
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'A-task');
    await tester.tap(find.widgetWithText(FilledButton, 'Add'));
    await tester.pump();
    await settle(tester);
    expect(find.text('A-task'), findsOneWidget);

    // A second profile exists on the device.
    final b = (await tester.runAsync(
        () => w.directory.createProfile(displayName: 'Work')))!;

    await tester.tap(find.byKey(const Key('rail-profile')));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Switch'));
    await settle(tester, 10);

    final root = tester.state<LifeFlowRootState>(find.byType(LifeFlowRoot));
    expect(root.activeProfileId, b.id);
    expect((await tester.runAsync(() => w.directory.active()))!.id, b.id);
    // The rebuilt scope shows B's (empty) store, never A's task.
    expect(find.text('A-task'), findsNothing);
    expect(find.textContaining('No tasks yet'), findsOneWidget);

    // And back to A.
    await tester.tap(find.byKey(const Key('rail-profile')));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Switch'));
    await settle(tester, 10);
    expect(root.activeProfileId, a);
    expect(find.text('A-task'), findsOneWidget);
    await finish(tester, w);
  });

  testWidgets('a missing profile file shows the store error, data untouched',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final w = World();
    await tester.runAsync(() => w.open(StoragePlatform.android));
    final b = (await tester.runAsync(() => w.directory.createProfile()))!;
    w.directory.profileFile(b.id).deleteSync();

    await tester.pumpWidget(w.root(StoragePlatform.android, initial: b.id));
    await settle(tester);
    expect(find.text('LifeFlow cannot open your data'), findsOneWidget);
    expect(find.textContaining('missing'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.runAsync(w.dispose);
  });

  test('storagePlatformFor maps target platforms', () {
    expect(storagePlatformFor(TargetPlatform.android), StoragePlatform.android);
    expect(storagePlatformFor(TargetPlatform.windows), StoragePlatform.windows);
    expect(storagePlatformFor(TargetPlatform.macOS), StoragePlatform.other);
  });
}
