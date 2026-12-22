// Composition-root integration (see support/app_world.dart): real per-profile stores,
// registry, gateway and authorization policy behind the real UI. Headless.
// Opening a session (the running focus session, the ended habit periods), and sync on two devices of one account.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:lifeflow_app/bootstrap.dart';
import 'package:lifeflow_app/root.dart';
import 'support/app_world.dart';
void main() {
  focusRecoveryOnOpen();
  habitPeriodsCloseOnOpen();
  syncThroughTheUi();
}
/// P03 T3 (D1): opening a profile brings back the focus session a kill left.
void focusRecoveryOnOpen() {
  test('P03 T3: openSession recovers the running focus session (D1, LF-INV-EXEC-003)', () async {
    final w = World();
    await w.open(StoragePlatform.android);
    addTearDown(w.dispose);
    final id = (await w.directory.active())!.id;
    Future<AppWiring> open() => openSession(
        directory: w.directory, profileId: id, platform: StoragePlatform.android,
        auth: w.auth, host: NoHost(), files: w.files);

    final first = await open();
    expect(first.focusLaunch, isA<NoActiveFocus>());
    final focus = DriftFocusService(first.db, DriftCommandGateway(first.db, WorkspaceOwnerAuthorization(first.db)));
    final started = await focus.start(mode: FocusSessionMode.stopwatch);
    expect(started, isA<CommandOk>());
    await first.db.close(); // killed: no end, no cleanup

    final again = await open();
    addTearDown(again.close);
    expect(again.focusLaunch,
        isA<FocusResumed>().having((l) => l.session.id, 'id', (started as CommandOk).entityId));
  });
}

/// P03 T4 (D9): opening a profile stores the results of periods that ended.
void habitPeriodsCloseOnOpen() {
  test('P03 T4: openSession closes the ended periods of a habit', () async {
    final w = World();
    await w.open(StoragePlatform.android);
    addTearDown(w.dispose);
    final id = (await w.directory.active())!.id;
    Future<AppWiring> open() => openSession(
        directory: w.directory, profileId: id, platform: StoragePlatform.android,
        auth: w.auth, host: NoHost(), files: w.files);

    final first = await open();
    final db = first.db;
    final gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    final task = (await DriftTaskService(db, gw).create('Warm water') as CommandOk).entityId;
    final now = DateTime.now().toUtc();
    final start = LocalDate(now.year, now.month, now.day).addDays(-3);
    final p = (await ProfileStore(db).getActiveProfile())!;
    Command cmd(String op, Map<String, Object?> payload, int v) => Command(
        operationId: op,
        actor: ActorRef(ActorKind.owner, p.profileId.value),
        workspaceId: p.activeWorkspaceId.value,
        type: op,
        payload: {'id': task, ...payload},
        expectedVersion: Version(v),
        issuedAt: Instant.now());
    expect(
        await DriftTaskScheduling(db, gw).setSchedule(task,
            TaskScheduleInput(start: SchedulePointInput.date(start), repeat: const RepeatInput(frequency: RepeatFrequency.daily))),
        isA<CommandOk>());
    expect(await gw.execute(cmd('SetTaskHabit', {'op': 'setHabit', 'isHabit': true, 'today': '$start'}, 2), TaskCommandHandler()),
        isA<CommandOk>());
    await first.db.close();

    final again = await open();
    addTearDown(again.close);
    final results = await again.db.select(again.db.periodResults).get();
    expect(results.map((r) => r.outcome).toSet(), {'missed'});
    expect(results, hasLength(greaterThanOrEqualTo(2)), reason: 'the days before today (device zone)');
  });
}

/// P04 T5 (ADR-0058; D5, D9, D15): two devices of one account, each with its
/// own stores and secure storage, one in-memory server, through the real UI:
/// the first turns sync on with a recovery key, the second joins with the
/// words and merges; each sees the other's task, and the status shows.
void syncThroughTheUi() {
  testWidgets('P04 T5: sync on with a recovery key on one device; a second joins and merges', (tester) async {
    tester.view.physicalSize = const Size(1000, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final server = MemoryRemoteServer();

    Future<void> tapAndSettle(Finder f, [int rounds = 8]) async {
      await tester.ensureVisible(f);
      await settle(tester, 2);
      await tester.tap(f);
      await settle(tester, rounds);
    }

    Future<World> device() async {
      final w = World();
      await tester.runAsync(() => w.open(StoragePlatform.android));
      final first = (await tester.runAsync(() => w.directory.active()))!.id;
      final auth = OkAuth();
      await tester.pumpWidget(LifeFlowRoot(
        initialProfileId: first,
        openSession: (id, host, route) => openSession(
          directory: w.directory,
          profileId: id,
          platform: StoragePlatform.android,
          auth: auth,
          host: host,
          initialRoute: route,
          files: w.files,
          sync: SyncWiring(remoteFor: (accountOf) => AccountRemote(server, accountOf), keysFor: w.keys.call),
        ),
      ));
      await settle(tester);
      // Sign in on the empty guest (binds in place).
      await tapAndSettle(find.byKey(const Key('rail-profile')));
      await tapAndSettle(find.widgetWithText(FilledButton, 'Sign in'));
      await tapAndSettle(find.text('Continue with GitHub'), 12);
      expect(find.text('Signed in with GitHub.'), findsOneWidget);
      await tester.pump(const Duration(seconds: 6)); // the snackbar goes
      await settle(tester, 2);
      return w;
    }

    Future<void> addTask(String title) async {
      await tapAndSettle(find.byIcon(Icons.checklist_outlined));
      await tapAddTask(tester);
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('add-title')), title);
      await tapAndSettle(find.widgetWithText(FilledButton, 'Add'));
      expect(find.text(title), findsOneWidget);
    }

    Future<void> openSyncSettings() async {
      await tapAndSettle(find.byIcon(Icons.settings_outlined));
      final list = tester.state<ScrollableState>(find.byType(Scrollable).last).position;
      for (var i = 0; i < 20 && find.byKey(const Key('sync-settings')).evaluate().isEmpty; i++) {
        list.jumpTo((list.pixels + 400).clamp(0, list.maxScrollExtent));
        await settle(tester, 1);
      }
      await tapAndSettle(find.byKey(const Key('sync-settings')));
    }

    Future<void> close(World w) async {
      await tester.pumpWidget(const SizedBox.shrink());
      await settle(tester, 2);
      await tester.runAsync(w.dispose);
    }

    // Device A: a task, then sync on with a recovery key.
    final a = await device();
    await addTask('From A');
    await openSyncSettings();
    await tapAndSettle(find.byKey(const Key('sync-switch')), 10);
    await tapAndSettle(find.byKey(const Key('setup-recovery-key')));
    final words = [
      for (var n = 1; n <= 24; n++) (tester.widget<Text>(find.byKey(Key('key-word-$n'))).data!).split(' ').last
    ];
    await tapAndSettle(find.byKey(const Key('setup-next')));
    final prompt = tester.widget<Text>(find.textContaining('Type words')).data!;
    final positions = [for (final m in RegExp(r'\d+').allMatches(prompt)) int.parse(m[0]!)];
    await tester.enterText(find.byKey(const Key('setup-word-1')), words[positions[0] - 1]);
    await tester.enterText(find.byKey(const Key('setup-word-2')), words[positions[1] - 1]);
    await tapAndSettle(find.byKey(const Key('setup-turn-on')), 16);
    expect(find.text('Sync is on.'), findsOneWidget);
    final onServer = (await tester.runAsync(() => MemoryRemoteGateway(server, accountId: 'acc-gh').workspaces()))!;
    expect(server.dump(onServer.single.workspaceId), isNotEmpty, reason: 'uploaded, sealed');
    expect(find.textContaining('Synced'), findsWidgets);
    expect(a.keys.values.keys.where((k) => k.startsWith('lifeflow.sync.key.')), hasLength(1),
        reason: 'the workspace key is in secure storage');
    await close(a);

    // Device B: its own task, then joins with the 24 words; merge (default).
    final b = await device();
    await addTask('From B');
    await openSyncSettings();
    await tapAndSettle(find.byKey(const Key('sync-switch')), 10);
    expect(find.text('Join your synced data'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('join-key')), words.join(' '));
    await tapAndSettle(find.byKey(const Key('join-submit')), 20);
    expect(find.text('This device now syncs with your account.'), findsOneWidget);
    expect(find.byKey(const Key('sync-undo-join')), findsOneWidget);
    await tapAndSettle(find.byIcon(Icons.checklist_outlined));
    expect(find.text('From A'), findsOneWidget);
    expect(find.text('From B'), findsOneWidget);
    await close(b);
  });
}

