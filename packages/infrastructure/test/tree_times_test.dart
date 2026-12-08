// UX9 (ADR-0120): the task tree on a time, and the subtask lock.
//   ticks     a subtask (any level) ticked for one time only; it stays open;
//             only one below the task, alive; never for a whole repeat
//   items     Timeline items carry the subtasks of their time and its ticks
//   lock      stored and read; only a change; in an export; a file or a
//             pulled record from before v26 is unlocked
//   merge     ticks one by one; a field an older build does not have keeps
//             the other side's value
//   goes      purge blanks the ticks
import 'dart:convert';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show mergeRecord;
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

const zone = 'Asia/Ho_Chi_Minh';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r) => expect(r, isA<CommandFailure>(), reason: '$r');

class _Time implements DeviceTime {
  @override
  Instant now() => Instant(DateTime.utc(2026, 11, 9, 1));
  @override
  String zone() => 'Asia/Ho_Chi_Minh';
}

SchedulePointInput at(LocalDate d, int h) => SchedulePointInput.at(d, TimeOfDayValue(h, 0), zone);
final mon = LocalDate(2026, 11, 9);
final thu = mon.addDays(3);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftTaskService tasks;
  late DriftTaskScheduling scheduling;
  late DriftTaskChecklists times;
  late DriftShelfService shelf;
  late DriftAgendaQueries agenda;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    tasks = DriftTaskService(db, gw);
    scheduling = DriftTaskScheduling(db, gw);
    times = DriftTaskChecklists(db, gw);
    shelf = DriftShelfService(db, gw);
    agenda = DriftAgendaQueries(db, _Time());
  });
  tearDown(() => db.close());

  Future<TaskView> view(String id) async => (await DriftTaskQueries(db).watchTasks().first).singleWhere((t) => t.id == id);

  /// "Learn ML" every Thursday, with "Gradient descent" and under it "Several variables".
  Future<({String root, String gd, String deep})> ml() async {
    final root = ok(await tasks.create('Learn ML'));
    ok(await scheduling.setSchedule(root,
        TaskScheduleInput(start: at(thu, 9), repeat: const RepeatInput(frequency: RepeatFrequency.weekly, weekdays: {Weekday.thursday}))));
    final gd = ok(await tasks.create('Gradient descent', parentId: root));
    final deep = ok(await tasks.create('Several variables', parentId: gd));
    return (root: root, gd: gd, deep: deep);
  }

  group('subtasks ticked for one time', () {
    test('at any level, for this Thursday only; the subtasks stay open; shown on the items', () async {
      final m = await ml();
      final now = ChecklistTime.ofRule(m.root, thu), next = ChecklistTime.ofRule(m.root, thu.addDays(7));
      ok(await times.tickSubtask(now, m.gd, done: true));
      ok(await times.tickSubtask(now, m.deep, done: true));
      expect((await times.watchDetails(now).first).doneSubtasks, {m.gd, m.deep});
      expect((await times.watchDetails(next).first).doneSubtasks, isEmpty);
      expect((await view(m.gd)).isDone, isFalse, reason: 'the subtask itself stays open');
      final items = (await agenda.range(mon, mon.addDays(13))).items;
      expect(items.singleWhere((i) => i.originalDate == thu).doneSubtasks, {m.gd, m.deep});
      expect(items.singleWhere((i) => i.originalDate == thu.addDays(7)).doneSubtasks, isEmpty);

      ok(await times.tickSubtask(now, m.deep, done: false));
      expect((await times.watchDetails(now).first).doneSubtasks, {m.gd});
      refused(await times.tickSubtask(now, m.deep, done: false));
    });

    test('only one below the task, alive, for one time; a repeat\'s choice reaches its items', () async {
      final m = await ml();
      final now = ChecklistTime.ofRule(m.root, thu);
      final other = ok(await tasks.create('Other'));
      refused(await times.tickSubtask(now, other, done: true));
      refused(await times.tickSubtask(now, m.root, done: true));
      ok(await tasks.trash(m.deep));
      refused(await times.tickSubtask(now, m.deep, done: true));
      final row = await (db.select(db.tasks)..where((x) => x.id.equals(m.root))).getSingle();
      final ctx = (await ProfileStore(db).commandContext())!;
      refused(await gw.execute(
          Command(
            operationId: 'op-series-tick',
            actor: ctx.actor,
            workspaceId: ctx.workspaceId,
            type: 'TickSubtaskForTime',
            payload: {'id': m.root, 'op': 'setSubtaskTick', 'originalDate': '$thu', 'layer': 'series', 'subtaskId': m.gd, 'done': true},
            expectedVersion: Version(row.version),
            issuedAt: Instant.now(),
          ),
          TaskCommandHandler()));

      ok(await times.setSubtasks(now, TimeLayer.series, const []));
      final items = (await agenda.range(mon, mon.addDays(13))).items;
      expect(items.map((i) => i.subtaskIds), everyElement(isEmpty), reason: 'every Thursday: none');
    });

    test('purge blanks them; an export keeps them, a file of schema 25 reads with none, too long is refused', () async {
      final m = await ml();
      final now = ChecklistTime.ofRule(m.root, thu);
      ok(await times.tickSubtask(now, m.gd, done: true));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(parsed.records['timeChecklist']!.single['doneSubtasks'], jsonEncode([m.gd]));

      final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      for (final r in (old['timeChecklists'] as List).cast<Map>()) {
        r.remove('doneSubtasks');
      }
      for (final r in (old['tasks'] as List).cast<Map>()) {
        r.remove('lockSubtasks');
      }
      final back = ProfileExport.parse(ProfileExport.seal(old, schemaVersion: 25), currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(back.records['timeChecklist']!.single['doneSubtasks'], isNull);
      expect(back.records['task']!.map((r) => r['lockSubtasks']), everyElement(false));

      final big = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      ((big['timeChecklists'] as List).single as Map)['doneSubtasks'] = 'x' * (maxStoredTimeSubtasksLength + 1);
      expect(() => ProfileExport.parse(ProfileExport.seal(big, schemaVersion: AppDatabase.currentSchemaVersion),
          currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));

      ok(await tasks.trash(m.root));
      ok(await shelf.purge(ShelfKind.task, m.root));
      final gone = await (db.select(db.timeChecklists)).getSingle();
      expect((gone.deletedAt != null, gone.doneSubtasks), (true, null));
    });
  });

  group('the subtask lock', () {
    test('stored and read; only a change; in an export', () async {
      final m = await ml();
      expect((await view(m.root)).lockSubtasks, isFalse);
      ok(await tasks.setLockSubtasks(m.root, locked: true));
      expect((await view(m.root)).lockSubtasks, isTrue);
      refused(await tasks.setLockSubtasks(m.root, locked: true));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(parsed.records['task']!.singleWhere((r) => r['id'] == m.root)['lockSubtasks'], isTrue);
      ok(await tasks.setLockSubtasks(m.root, locked: false));
      expect((await view(m.root)).lockSubtasks, isFalse);
    });

    test('a pulled task of record schema 25 (no lock) reads unlocked', () async {
      final kind = recordKindByName['task']!;
      final t = ok(await tasks.create('x'));
      final row = (await kind.readOne(db, t))!..remove('lockSubtasks');
      kind.checkRows([row]);
      await db.batch((b) => kind.upsert(b, db, [row]));
      expect((await view(t)).lockSubtasks, isFalse);
    });
  });

  group('merge', () {
    test('a field an older build does not have keeps the other side\'s value', () {
      final base = {'id': 't', 'version': 1, 'updatedAt': 1, 'title': 'x', 'lockSubtasks': true, 'files': 'F'};
      final local = {...base, 'version': 2, 'updatedAt': 2};
      final older = {'id': 't', 'version': 3, 'updatedAt': 3, 'title': 'renamed'}; // an older build: no lock, no files
      final m = mergeRecord('task', base, local, older, localDevice: 'a', remoteDevice: 'b');
      expect((m.row['title'], m.row['lockSubtasks'], m.row['files']), ('renamed', true, 'F'));
      final m2 = mergeRecord('task', base, older, local, localDevice: 'a', remoteDevice: 'b');
      expect((m2.row['title'], m2.row['lockSubtasks'], m2.row['files']), ('renamed', true, 'F'));
    });

    test('the subtasks ticked for one time merge one by one', () {
      final base = {'id': 'task:t@d', 'version': 1, 'updatedAt': 1, 'taskId': 't', 'doneSubtasks': '["a"]'};
      final local = {...base, 'version': 2, 'updatedAt': 2, 'doneSubtasks': '["a","b"]'};
      final remote = {...base, 'version': 3, 'updatedAt': 3, 'doneSubtasks': null};
      expect(mergeRecord('timeChecklist', base, local, remote, localDevice: 'a', remoteDevice: 'b').row['doneSubtasks'], '["b"]');
    });
  });
}
