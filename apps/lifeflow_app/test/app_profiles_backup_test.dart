// Composition-root integration (see support/app_world.dart): real per-profile stores,
// registry, gateway and authorization policy behind the real UI. Headless.
// Profiles and backups through the real UI: sign out and in, export then restore, a backup of another device, deleting a profile, a damaged export.
import 'dart:io';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:lifeflow_app/bootstrap.dart';
import 'package:lifeflow_app/root.dart';
import 'support/app_world.dart';
void main() {
  testWidgets('sign out locks; signing in again returns to the data (ADR-0024)',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final w = World();
    final auth = OkAuth();
    await tester.runAsync(() => w.open(StoragePlatform.android));
    final first = (await tester.runAsync(() => w.directory.active()))!.id;
    await tester.pumpWidget(LifeFlowRoot(
      initialProfileId: first,
      openSession: (id, host, route) => openSession(
        directory: w.directory, profileId: id, platform: StoragePlatform.android,
        auth: auth, host: host, initialRoute: route, files: w.files),
    ));
    await settle(tester);

    Future<void> tapAndSettle(Finder f, [int rounds = 8]) async {
      await tester.tap(f);
      await settle(tester, rounds);
    }

    // Sign in on the empty guest (binds in place), then add a task.
    await tapAndSettle(find.byKey(const Key('rail-profile')));
    await tapAndSettle(find.widgetWithText(FilledButton, 'Sign in'));
    await tapAndSettle(find.text('Continue with GitHub'), 12);
    expect(find.text('Signed in with GitHub.'), findsOneWidget);
    // Let the "Signed in." snackbar expire; it sits over the add button.
    await tester.pump(const Duration(seconds: 6));
    await settle(tester, 2);
    await tapAndSettle(find.byIcon(Icons.checklist_outlined));
    await tapAddTask(tester);
        await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('add-title')), 'My account task');
    await tapAndSettle(find.widgetWithText(FilledButton, 'Add'));
    expect(find.text('My account task'), findsOneWidget);

    // Sign out: lands on Profiles of a guest; the account profile is locked.
    await tapAndSettle(find.byKey(const Key('rail-profile')));
    await tapAndSettle(find.widgetWithText(OutlinedButton, 'Sign out'));
    await tapAndSettle(find.widgetWithText(FilledButton, 'Sign out'), 14);
    final root = tester.state<LifeFlowRootState>(find.byType(LifeFlowRoot));
    expect(root.activeProfileId, isNot(first));
    expect(find.byKey(const Key('account-card')), findsOneWidget); // on Profiles
    expect(find.textContaining('Using LifeFlow as a guest'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Sign in to open'), findsOneWidget);
    final locked = await tester.runAsync(() => w.directory.list());
    expect(locked!.firstWhere((e) => e.id == first).isLocked, isTrue);

    // Sign in again with the same account: back to the same profile + data.
    await tapAndSettle(find.widgetWithText(FilledButton, 'Sign in to open'));
    await tapAndSettle(find.text('Continue with GitHub'), 14);
    expect(root.activeProfileId, first);
    expect(find.text('Move your data to this account?'), findsNothing);
    // The reopened session starts on Tasks: the account's data is back.
    expect(find.text('My account task'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await settle(tester, 2);
    await tester.runAsync(w.dispose);
  });

  testWidgets('export then restore through the UI gives the same data (GS-20)',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final w = await pumpApp(tester, StoragePlatform.android);

    Future<void> tapAndSettle(Finder f, [int rounds = 8]) async {
      await tester.tap(f);
      await settle(tester, rounds);
    }

    // Two tasks and a subtask in the active profile.
    Future<void> add(String title, {String? under}) async {
      if (under == null) {
        await tapAddTask(tester);
        await tester.pumpAndSettle();
      } else {
        await tapAndSettle(find.byTooltip('Actions for $under'));
        await tapAndSettle(find.text('Add subtask'));
      }
      await tester.enterText(find.byKey(const Key('add-title')), title);
      await tapAndSettle(find.widgetWithText(FilledButton, 'Add'));
    }

    await add('Learn English');
    await add('Chapter 1', under: 'Learn English');
    await add('Pay rent');
    expect(find.text('Chapter 1'), findsOneWidget);
    final original = (await tester.runAsync(() => w.directory.active()))!.id;

    // Export from the Profiles screen.
    await tapAndSettle(find.byKey(const Key('rail-profile')));
    await tapAndSettle(find.text('Export this profile'));
    expect(find.textContaining('UNENCRYPTED'), findsOneWidget);
    await tapAndSettle(find.widgetWithText(FilledButton, 'Export'));
    expect(w.files.saved, isNotNull);
    expect(w.files.savedName, endsWith('.lifeflow.json'));
    expect(find.text('Exported 3 tasks.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6)); // let the snackbar go

    // Restore the same file into the same profile: nothing differs.
    await tapAndSettle(find.text('Restore from a file'));
    expect(find.text('Nothing to restore'), findsOneWidget);
    await tapAndSettle(find.widgetWithText(FilledButton, 'OK'));

    // The device drifts: one more task. Restoring now shows the difference.
    await tapAndSettle(find.byIcon(Icons.checklist_outlined));
    await add('Device only');
    expect(find.text('Device only'), findsOneWidget);
    await tapAndSettle(find.byKey(const Key('rail-profile')));
    await tapAndSettle(find.text('Restore from a file'));
    expect(find.byKey(const Key('restore-choice')), findsOneWidget);
    expect(find.text('Only on this device: 1'), findsOneWidget);

    // Overwrite: the profile becomes the file; the extra task goes to trash.
    await tapAndSettle(find.byKey(const Key('mode-overwrite')));
    await tapAndSettle(find.byKey(const Key('restore-go')), 12);
    expect(find.textContaining('Moved 1 item to the trash.'), findsOneWidget);
    await tapAndSettle(find.widgetWithText(FilledButton, 'OK'));
    // Never a second profile for the same data (owner decision, ADR-0025).
    final profiles = (await tester.runAsync(() => w.directory.list()))!;
    expect(profiles.single.id, original);

    await tapAndSettle(find.byIcon(Icons.checklist_outlined));
    expect(find.text('Device only'), findsNothing);
    expect(find.text('Learn English'), findsOneWidget);
    expect(find.text('Chapter 1'), findsOneWidget);
    expect(find.text('Pay rent'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Chapter 1')).dx,
        greaterThan(tester.getTopLeft(find.text('Learn English')).dx));

    // Undo brings the extra task back.
    await tapAndSettle(find.byKey(const Key('rail-profile')));
    await tapAndSettle(find.byKey(const Key('undo-restore')));
    await tapAndSettle(find.widgetWithText(FilledButton, 'Undo restore'), 12);
    await tester.pump(const Duration(seconds: 6));
    await settle(tester, 2);
    await tapAndSettle(find.byIcon(Icons.checklist_outlined));
    expect(find.text('Device only'), findsOneWidget);

    // Still one encrypted file for the profile (SR-03, GS-19).
    expect(isPlainSqliteFile(w.directory.profileFile(original)), isFalse);
    await finish(tester, w);
  });

  testWidgets('a backup of a profile that is not on the device is restored as '
      'a new profile with its own ids (GS-20 clean install)', (tester) async {
    tester.view.physicalSize = const Size(1000, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final w = await pumpApp(tester, StoragePlatform.android);
    Future<void> tapAndSettle(Finder f, [int rounds = 8]) async {
      await tester.tap(f);
      await settle(tester, rounds);
    }

    // A file from ANOTHER install (its own folder and keys): a profile with
    // one task, exported there.
    final other = (await tester.runAsync(() async {
      final oldBase = Directory.systemTemp.createTempSync('lifeflow_oldphone_');
      final oldKeys = MemoryKeys();
      final oldDir = await ProfileDirectory.open(
          baseDir: oldBase,
          policy: AtRestPolicy.encrypt,
          keysFor: oldKeys.call,
          background: false);
      final p = (await oldDir.active())!;
      final store = await oldDir.openProfile(p.id);
      final db = store.db;
      final ws = (await db.select(db.workspaces).getSingle()).id;
      await DriftCommandGateway(db, WorkspaceOwnerAuthorization(db)).execute(
          Command(
            operationId: 'op-old-1',
            actor: ActorRef(ActorKind.owner, p.id),
            workspaceId: ws,
            type: 'CreateTask',
            payload: {'op': 'create', 'id': 'old-task-1', 'title': 'Old phone task'},
            issuedAt: Instant.now(),
          ),
          TaskCommandHandler());
      final text = await ProfileExport.build(db);
      await db.close();
      await oldDir.close();
      oldBase.deleteSync(recursive: true);
      return (id: p.id, text: text);
    }))!;
    w.files.pickOverride = other.text;

    await tapAndSettle(find.byKey(const Key('rail-profile')));
    await tapAndSettle(find.text('Restore from a file'));
    expect(find.text('Restore as a new profile?'), findsOneWidget);
    await tapAndSettle(find.widgetWithText(FilledButton, 'Restore'), 12);
    expect(find.textContaining('was restored with 1 task'), findsOneWidget);
    final ids = (await tester.runAsync(() => w.directory.list()))!.map((e) => e.id);
    expect(ids, contains(other.id)); // original id kept (LF-INV-ID-001)
    await tapAndSettle(find.widgetWithText(FilledButton, 'OK'));
    await finish(tester, w);
  });

  testWidgets('deleting a profile through the UI removes its file and key '
      '(ADR-0027)', (tester) async {
    tester.view.physicalSize = const Size(1000, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final w = await pumpApp(tester, StoragePlatform.android);
    final extra = (await tester.runAsync(
        () => w.directory.createProfile(displayName: 'Old copy')))!;
    expect(w.directory.profileFile(extra.id).existsSync(), isTrue);

    await tester.tap(find.byKey(const Key('rail-profile')));
    await settle(tester);
    await tester.tap(find.byTooltip('Delete Old copy'));
    await settle(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Delete profile'));
    await settle(tester, 10);

    expect(find.text('Old copy'), findsNothing);
    final ids = (await tester.runAsync(() => w.directory.list()))!.map((e) => e.id);
    expect(ids, isNot(contains(extra.id)));
    expect(w.directory.profileFile(extra.id).existsSync(), isFalse);
    expect(w.keys.values.containsKey(ProfileDirectory.profileKeyName(extra.id)),
        isFalse);
    await tester.pump(const Duration(seconds: 6));
    await finish(tester, w);
  });

  testWidgets('a damaged export is rejected by the UI and changes nothing',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 1100);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final w = await pumpApp(tester, StoragePlatform.android);
    await tester.tap(find.byKey(const Key('rail-profile')));
    await settle(tester);
    w.files.pickOverride = '{"format":"lifeflow-export","formatVersion":1,'
        '"schemaVersion":2,"checksumSha256":"${'0' * 64}","counts":{},"payload":{}}';
    await tester.tap(find.text('Restore from a file'));
    await settle(tester);
    expect(find.text('Cannot restore'), findsOneWidget);
    expect(find.textContaining('Nothing was changed.'), findsOneWidget);
    expect((await tester.runAsync(() => w.directory.list()))!, hasLength(1));
    await finish(tester, w);
  });
}
