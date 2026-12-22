// The upgrade tests of old profile stores, one for each old schema version (ADR-0025, ADR-0029):
// an existing store of version N opens, upgrades to the latest schema, and keeps its data.
// They were one loop in profile_directory_test.dart (24 tests, 86 s of the file's 133 s). They are
// shared here and run by three small files (profile_upgrade_a_test.dart, _b_ and _c_), a slice of
// the versions each, so that the files can run side by side (CI performance plan B4).
// Same names, same bodies: only the file they live in changed.

import 'dart:io';
import 'package:domain/domain.dart' show isValidOrderKey;
import 'package:drift/drift.dart' show TableInfo;
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';
import 'fake_auth.dart';
import 'profile_harness.dart';

/// The versions the original loop covered, as it listed them.
const expectedUpgradeVersions = [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30];

/// The slices, one for each file. Together they must be exactly [expectedUpgradeVersions].
const upgradeVersionSlices = <List<int>>[
  [2, 3, 4, 5, 6, 7, 8, 9],
  [10, 11, 12, 13, 14, 15, 21, 22],
  [23, 24, 25, 26, 27, 28, 29, 30],
];

/// Throws, when the slices are loaded, unless they are the expected versions, each exactly once:
/// a version lost or listed twice makes every file that uses the slices fail to load.
void _checkSlices() {
  final all = [for (final s in upgradeVersionSlices) ...s];
  final sorted = [...all]..sort();
  final expected = [...expectedUpgradeVersions]..sort();
  if (sorted.length != expected.length || [for (var i = 0; i < sorted.length; i++) sorted[i] == expected[i]].contains(false)) {
    throw StateError('the upgrade slices are not the expected versions, each once: got $sorted, expected $expected');
  }
}

/// Registers the upgrade tests of slice [slice] (0, 1 or 2).
void profileUpgradeTests(int slice) {
  _checkSlices();
  late Directory base;
  late MemoryKeys keys;
  setUp(() {
    base = Directory.systemTemp.createTempSync('lifeflow_dir_');
    keys = MemoryKeys();
  });
  tearDown(() {
    if (base.existsSync()) base.deleteSync(recursive: true);
  });
  group('schema v1 -> v2 on existing files (ADR-0024)', () {
    for (final from in upgradeVersionSlices[slice]) {
      test('an existing v$from profile store upgrades to the latest schema, '
          'data intact (ADR-0025, ADR-0029)', () async {
        var dir = await openDirectory(base, keys);
        final id = (await dir.active())!.id;
        final host = TestHost(dir);
        await host.openActive();
        await Services(host, FakeAuthGateway()).tasks.create('Kept across upgrade');
        await rewindProfileStore(host.db, from);
        await host.close();
        await dir.close();

        dir = await openDirectory(base, keys);
        addTearDown(dir.close);
        final store = await dir.openProfile(id);
        addTearDown(store.db.close);
        final db = store.db;
        expect((await db.select(db.tasks).get()).single.title, 'Kept across upgrade');
        expect(await db.select(db.restoreSnapshots).get(), isEmpty);
        for (final TableInfo t in [db.calendars, db.events, db.schedules,
            db.occurrenceExceptions, db.occurrenceCompletions, db.reminders,
            db.focusSessions, db.executionRecords, db.measurements, db.periodResults,
            db.goals, db.milestones, db.goalLinks]) {
          expect(await db.select(t).get(), isEmpty, reason: t.actualTableName);
        }
        // The planning (v4) and execution (v5) indexes exist after the
        // upgrade, as on a new store.
        final idx = await db.customSelect(
            "SELECT name FROM sqlite_master WHERE type = 'index' AND name IN "
            "('schedules_range','exceptions_subject','completions_task','reminders_subject',"
            "'measurements_task_date','focus_sessions_state','execution_records_task','period_results_task',"
            "'milestones_goal','goal_links_goal','goal_links_item','outbox_status')").get();
        expect(idx, hasLength(12));
        // S5-2 (v30): the sketches' tables and their index, empty, and usable.
        expect(await db.select(db.sketchDocuments).get(), isEmpty);
        expect(await db.select(db.sketchRevisions).get(), isEmpty);
        expect(await db.customSelect("SELECT name FROM sqlite_master WHERE type = 'index' AND name = 'sketch_revisions_sketch'").get(), hasLength(1));
        // P03 task columns get their defaults on existing rows (ADR-0037).
        final task = (await db.select(db.tasks).get()).single;
        expect((task.targetAggregation, task.isHabit, task.trackedSince), ('sum', false, null));
        final v = await db.customSelect('PRAGMA user_version').getSingle();
        expect(v.data.values.first, AppDatabase.currentSchemaVersion);
        // The upgraded store works: a task with a schedule can be written.
        await db.into(db.schedules).insert(SchedulesCompanion.insert(
            id: 'task:x', workspaceId: 'w', ownerId: 'o', subjectType: 'task',
            subjectId: 'x', firstDate: '2026-11-09',
            createdAt: DateTime.utc(2026), updatedAt: DateTime.utc(2026)));
        expect(await db.select(db.schedules).get(), hasLength(1));
        // Every column of every table exists after the upgrade (Drift reads a
        // missing nullable column as null, so reads alone would not show it).
        for (final table in db.allTables) {
          final cols = {
            for (final r in await db.customSelect('PRAGMA table_info(${table.actualTableName})').get())
              r.read<String>('name')
          };
          expect(cols, containsAll([for (final c in table.$columns) c.name]), reason: table.actualTableName);
        }
        // P03 UX U2 (v7): no colour; a valid order key (ADR-0046).
        expect((task.colorIndex, isValidOrderKey(task.orderKey)), (null, true));
      });
    }
  });
}
