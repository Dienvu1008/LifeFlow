// UX6 (ADR-0117): a task's checklist and the checklists of its times on the
// real store:
//   task     stored, read back, trimmed, cleared; the rules refuse bad lists
//   time     the task's list ticked for one time only; a list of its own (an
//            empty one too); back to the task's list keeps the shared ticks;
//            only a real time of the repeat or of an extra time
//   earlier  the own lists of the other times, the latest first
//   goes     removing an extra time and purging the task take them along
//   files    an export keeps them; one of schema 22 reads with none; bad
//            rows are refused
//   merge    line by line: both sides' new lines stay; ticks one by one
import 'dart:convert';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show DataClassification, mergeChecklists, mergeRecord, mergeTicked;
import 'package:drift/drift.dart' show BooleanExpressionOperators, Variable, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

const zone = 'Asia/Ho_Chi_Minh';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r, [CommandFailureKind? kind]) {
  expect(r, isA<CommandFailure>(), reason: '$r');
  if (kind != null) expect((r as CommandFailure).kind, kind);
}

SchedulePointInput at(LocalDate d, int h) => SchedulePointInput.at(d, TimeOfDayValue(h, 0), zone);

// Monday 2026-11-09; shopping every Tuesday.
final mon = LocalDate(2026, 11, 9);
final tue = mon.addDays(1);

const milk = ChecklistItem('m', 'Milk');
const bread = ChecklistItem('b', 'Bread');

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftTaskService tasks;
  late DriftTaskScheduling scheduling;
  late DriftExtraTimes extras;
  late DriftTaskChecklists lists;
  late DriftShelfService shelf;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    tasks = DriftTaskService(db, gw);
    scheduling = DriftTaskScheduling(db, gw);
    extras = DriftExtraTimes(db, gw);
    lists = DriftTaskChecklists(db, gw);
    shelf = DriftShelfService(db, gw);
  });
  tearDown(() => db.close());

  Future<TaskView> view(String id) async => (await DriftTaskQueries(db).watchTasks().first).singleWhere((t) => t.id == id);

  /// Shopping on Tuesdays, with milk and bread on its list.
  Future<String> shopping() async {
    final t = ok(await tasks.create('Shopping'));
    ok(await scheduling.setSchedule(
        t,
        TaskScheduleInput(
            start: at(tue, 17), repeat: const RepeatInput(frequency: RepeatFrequency.weekly, weekdays: {Weekday.tuesday}))));
    ok(await tasks.setChecklist(t, const [milk, bread]));
    return t;
  }

  Future<TimeChecklist> read(ChecklistTime time) => lists.watch(time).first;

  group('the task\'s list', () {
    test('stored and read back, trimmed; cleared', () async {
      final t = ok(await tasks.create('Shopping'));
      ok(await tasks.setChecklist(t, const [ChecklistItem('m', '  Milk '), ChecklistItem('b', 'Bread', done: true)]));
      expect((await view(t)).checklist, const [milk, ChecklistItem('b', 'Bread', done: true)]);
      final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
      expect(jsonDecode(row.checklist!), [
        {'id': 'm', 'text': 'Milk'},
        {'id': 'b', 'text': 'Bread', 'done': true},
      ]);
      ok(await tasks.setChecklist(t, const []));
      expect((await view(t)).checklist, isEmpty);
      expect((await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle()).checklist, isNull);
    });

    test('a damaged stored list reads leniently: a repeated id, a bad entry, bad text', () async {
      final t = ok(await tasks.create('x'));
      Future<void> store(String s) => db.customUpdate('UPDATE tasks SET checklist = ? WHERE id = ?',
          variables: [Variable<String>(s), Variable<String>(t)], updates: {db.tasks});
      await store('[{"id":"a","text":"Milk"},{"id":"a","text":"Again"},{"id":1,"text":"x"},"z",{"id":"b","text":"Bread","done":true}]');
      expect((await view(t)).checklist, const [ChecklistItem('a', 'Milk'), ChecklistItem('b', 'Bread', done: true)]);
      await store('{oops');
      expect((await view(t)).checklist, isEmpty);
    });

    test('the rules: lines, ids, length, count; nothing is written', () async {
      final t = ok(await tasks.create('x'));
      for (final bad in [
        const [ChecklistItem('a', '   ')],
        const [ChecklistItem('', 'x')],
        const [ChecklistItem('a', 'x'), ChecklistItem('a', 'y')],
        [ChecklistItem('a', 'x' * (maxChecklistItemLength + 1))],
        const [ChecklistItem('a', 'two\nlines')],
        [for (var i = 0; i <= maxChecklistItems; i++) ChecklistItem('i$i', 'x')],
      ]) {
        refused(await tasks.setChecklist(t, bad), CommandFailureKind.validationFailed);
      }
      expect((await view(t)).checklist, isEmpty);
    });

    test('the handler refuses a payload that is not a checklist', () async {
      final t = ok(await tasks.create('x'));
      final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
      final ctx = (await ProfileStore(db).commandContext())!;
      for (final bad in [
        'milk',
        [1],
        [{'id': 'a'}],
        [{'id': 'a', 'text': 'x', 'done': 'yes'}],
      ]) {
        final r = await gw.execute(
            Command(
              operationId: 'op-$bad',
              actor: ctx.actor,
              workspaceId: ctx.workspaceId,
              type: 'SetTaskChecklist',
              payload: {'id': t, 'op': 'setChecklist', 'checklist': bad},
              expectedVersion: Version(row.version),
              issuedAt: Instant.now(),
            ),
            TaskCommandHandler());
        refused(r);
      }
    });
  });

  group('one time of a repeating task', () {
    test('follows the task\'s list; ticked for that time only', () async {
      final t = await shopping();
      final now = ChecklistTime.ofRule(t, tue), next = ChecklistTime.ofRule(t, tue.addDays(7));
      expect((await read(now)).items, const [milk, bread]);
      expect((await read(now)).own, isFalse);

      ok(await lists.tick(now, 'm', done: true));
      expect((await read(now)).items, const [ChecklistItem('m', 'Milk', done: true), bread]);
      expect((await read(next)).items, const [milk, bread], reason: 'another time has its own ticks');
      expect((await view(t)).checklist, const [milk, bread], reason: 'the task\'s list is not ticked');
      final row = await (db.select(db.timeChecklists)).getSingle();
      expect((row.id, row.taskId, row.originalDate, row.extraId, row.items, row.ticked), ('task:$t@$tue', t, '$tue', null, null, '["m"]'));
      final out = await (db.select(db.outbox)..where((o) => o.entityType.equals('timeChecklist'))).get();
      expect(out.single.entityId, 'task:$t@$tue');

      // A line added to the task's list shows on the time, unticked.
      ok(await tasks.setChecklist(t, const [milk, bread, ChecklistItem('e', 'Eggs')]));
      expect((await read(now)).items.map((i) => (i.text, i.done)), [('Milk', true), ('Bread', false), ('Eggs', false)]);

      ok(await lists.tick(now, 'm', done: false));
      expect((await read(now)).items, const [milk, bread, ChecklistItem('e', 'Eggs')]);
    });

    test('only a line of the list, only a real time, only a change', () async {
      final t = await shopping();
      final now = ChecklistTime.ofRule(t, tue);
      refused(await lists.tick(now, 'nope', done: true));
      refused(await lists.tick(ChecklistTime.ofRule(t, mon), 'm', done: true), CommandFailureKind.validationFailed);
      refused(await lists.tick(now, 'm', done: false), CommandFailureKind.validationFailed);
      final oneOff = ok(await tasks.create('Once'));
      ok(await tasks.setChecklist(oneOff, const [milk]));
      refused(await lists.tick(ChecklistTime.ofRule(oneOff, tue), 'm', done: true));
      refused(await lists.tick(ChecklistTime.ofExtra(t, 'no-such'), 'm', done: true));
      expect(await db.select(db.timeChecklists).get(), isEmpty);
    });

    test('a list of its own: changed for that time; back to the task\'s list keeps the shared ticks', () async {
      final t = await shopping();
      final now = ChecklistTime.ofRule(t, tue);
      ok(await lists.setOwn(now, const [ChecklistItem('m', 'Milk', done: true), ChecklistItem('c', 'Coffee')]));
      var v = await read(now);
      expect(v.own, isTrue);
      expect(v.items, const [ChecklistItem('m', 'Milk', done: true), ChecklistItem('c', 'Coffee')]);
      expect((await view(t)).checklist, const [milk, bread]);
      ok(await lists.tick(now, 'c', done: true));
      expect((await read(now)).items.last.done, isTrue);
      refused(await lists.tick(now, 'c', done: true), CommandFailureKind.validationFailed); // no change
      refused(await lists.tick(now, 'b', done: true), CommandFailureKind.validationFailed); // not on this time's list

      ok(await lists.setOwn(now, null));
      v = await read(now);
      expect(v.own, isFalse);
      expect(v.items, const [ChecklistItem('m', 'Milk', done: true), bread]);
      refused(await lists.setOwn(now, null), CommandFailureKind.validationFailed);

      // An empty list of its own: nothing to do that time.
      ok(await lists.setOwn(now, const []));
      v = await read(now);
      expect(v.own, isTrue);
      expect(v.items, isEmpty);
      refused(await lists.setOwn(now, const [ChecklistItem('a', ' ')]), CommandFailureKind.validationFailed);
    });

    test('the own lists of earlier times, the latest first, without this one; unticked', () async {
      final t = await shopping();
      final w1 = ChecklistTime.ofRule(t, tue), w2 = ChecklistTime.ofRule(t, tue.addDays(7)), w3 = ChecklistTime.ofRule(t, tue.addDays(14));
      ok(await lists.setOwn(w1, const [ChecklistItem('a', 'Apples', done: true)]));
      ok(await lists.setOwn(w2, const [ChecklistItem('c', 'Coffee')]));
      ok(await lists.tick(w3, 'm', done: true)); // follows the task's list: not offered
      final e = await lists.earlier(t, except: w2);
      expect(e.map((x) => x.time), [w1]);
      expect(e.single.items, const [ChecklistItem('a', 'Apples')]);
      expect((await lists.earlier(t)).map((x) => x.time), [w2, w1]);
      expect(await lists.earlier(t, limit: 1), hasLength(1));
    });
  });

  group('extra times', () {
    test('a one-time extra time and each time of a repeating one have their own ticks', () async {
      final t = await shopping();
      ok(await extras.add(ExtraTimeSubject.task, t, ExtraTimeInput(start: at(mon.addDays(4), 10))));
      ok(await extras.add(
          ExtraTimeSubject.task,
          t,
          ExtraTimeInput(
              start: at(mon.addDays(3), 18),
              repeat: const RepeatInput(frequency: RepeatFrequency.weekly, weekdays: {Weekday.thursday}))));
      final xs = await extras.of(ExtraTimeSubject.task, t);
      final once = xs.firstWhere((x) => x.repeat == null).id, weekly = xs.firstWhere((x) => x.repeat != null).id;
      final onceTime = ChecklistTime.ofExtra(t, once);
      final thuTime = ChecklistTime.ofExtra(t, weekly, originalDate: mon.addDays(3));
      ok(await lists.tick(onceTime, 'b', done: true));
      ok(await lists.tick(thuTime, 'm', done: true));
      refused(await lists.tick(ChecklistTime.ofExtra(t, weekly, originalDate: mon.addDays(4)), 'm', done: true));
      expect((await read(onceTime)).items.map((i) => i.done), [false, true]);
      expect((await read(thuTime)).items.map((i) => i.done), [true, false]);
      final ids = [for (final r in await db.select(db.timeChecklists).get()) r.id]..sort();
      expect(ids, ['extra:$once', 'extra:$weekly@${mon.addDays(3)}']);

      // Removing the extra time takes its checklists along.
      ok(await extras.remove(weekly));
      final gone = await (db.select(db.timeChecklists)..where((c) => c.extraId.equals(weekly))).getSingle();
      expect((gone.deletedAt != null, gone.ticked), (true, null));
      expect((await read(onceTime)).items.map((i) => i.done), [false, true]);
    });
  });

  test('deleting the task for good blanks its list and its times\' lists', () async {
    final t = await shopping();
    ok(await lists.setOwn(ChecklistTime.ofRule(t, tue), const [ChecklistItem('c', 'Coffee')]));
    ok(await lists.tick(ChecklistTime.ofRule(t, tue.addDays(7)), 'm', done: true));
    ok(await tasks.trash(t));
    ok(await shelf.purge(ShelfKind.task, t));
    final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
    expect(row.checklist, isNull);
    for (final c in await db.select(db.timeChecklists).get()) {
      expect((c.deletedAt != null, c.items, c.ticked), (true, null, null));
    }
    final tombs = await (db.select(db.outbox)..where((o) => o.entityType.equals('timeChecklist') & o.operationType.equals('delete'))).get();
    expect(tombs, hasLength(2));
  });

  group('export', () {
    test('keeps them; a file of schema 22 reads with none', () async {
      final t = await shopping();
      ok(await lists.tick(ChecklistTime.ofRule(t, tue), 'm', done: true));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(decodeChecklist(parsed.records['task']!.single['checklist']), const [milk, bread]);
      expect(parsed.records['timeChecklist']!.single['ticked'], '["m"]');

      final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      old.remove('timeChecklists');
      for (final r in (old['tasks'] as List).cast<Map>()) {
        r.remove('checklist');
      }
      // A file of v22 has neither the table nor its count.
      final env = (jsonDecode(ProfileExport.seal(old, schemaVersion: 22)) as Map).cast<String, Object?>();
      (env['counts'] as Map).remove('timeChecklists');
      final back = ProfileExport.parse(jsonEncode(env), currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(back.records['task']!.single['checklist'], isNull);
      expect(back.records['timeChecklist'], isEmpty);
    });

    test('refuses an oversized list, a row keyed to another time, a time of an unknown task', () async {
      final t = await shopping();
      ok(await lists.tick(ChecklistTime.ofRule(t, tue), 'm', done: true));
      final text = await ProfileExport.build(db);
      void bad(void Function(Map<String, Object?> payload) change) {
        final payload = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
        change(payload);
        final env = ProfileExport.seal(payload, schemaVersion: AppDatabase.currentSchemaVersion);
        expect(() => ProfileExport.parse(env, currentSchemaVersion: AppDatabase.currentSchemaVersion),
            throwsA(isA<ExportRejected>()));
      }

      Map row(Map<String, Object?> p) => (p['timeChecklists'] as List).single as Map;
      bad((p) => ((p['tasks'] as List).single as Map)['checklist'] = 'x' * (maxStoredChecklistLength + 1));
      bad((p) => row(p)['items'] = 'x' * (maxStoredChecklistLength + 1));
      bad((p) => row(p)['ticked'] = 'x' * (maxStoredTickedLength + 1));
      bad((p) => row(p)['originalDate'] = '${tue.addDays(7)}');
      bad((p) => row(p)['originalDate'] = null);
      bad((p) => row(p)['taskId'] = 'nobody');
    });
  });

  test('a move to a shared space takes the checklists of its times along, nothing blocks it', () async {
    final t = await shopping();
    ok(await lists.tick(ChecklistTime.ofRule(t, tue), 'm', done: true));
    final set = await moveSetOf(db, 'task', t);
    expect([for (final (k, id) in set.records) if (k == 'timeChecklist') id], ['task:$t@$tue']);
    expect(set.blocker, isNull);
  });

  test('record kind: shared with a space, Confidential, belongs to its task', () {
    expect(sharedSpaceKinds, contains('timeChecklist'));
    expect(kindClasses['timeChecklist'], DataClassification.confidential);
    expect(requiredRefsOf('timeChecklist', {'taskId': 't', 'extraId': 'x'}), [('task', 't'), ('extraTime', 'x')]);
  });

  group('merge', () {
    String list(List<ChecklistItem> items) => encodeChecklist(items)!;

    test('lines added on both sides stay; the newer side\'s order, the other\'s new line after its neighbour', () {
      final base = list(const [milk, bread]);
      final newer = list(const [milk, bread, ChecklistItem('e', 'Eggs')]);
      final older = list(const [milk, ChecklistItem('c', 'Coffee'), bread]);
      expect(decodeChecklist(mergeChecklists(base, newer, older)).map((i) => i.text), ['Milk', 'Coffee', 'Bread', 'Eggs']);
    });

    test('removed on one side: gone, unless the other changed it; changed on both: per field', () {
      final base = list(const [milk, bread]);
      expect(decodeChecklist(mergeChecklists(base, list(const [milk]), base)).map((i) => i.id), ['m']);
      expect(decodeChecklist(mergeChecklists(base, list(const [milk]), list(const [milk, ChecklistItem('b', 'Rye bread')])))
          .map((i) => i.text), ['Milk', 'Rye bread']);
      // Text changed on one side, the tick on the other: both.
      expect(
          decodeChecklist(mergeChecklists(base, list(const [ChecklistItem('m', 'Oat milk'), bread]),
              list(const [ChecklistItem('m', 'Milk', done: true), bread]))).first,
          const ChecklistItem('m', 'Oat milk', done: true));
      // Both changed the text: the newer side's.
      expect(
          decodeChecklist(mergeChecklists(base, list(const [ChecklistItem('m', 'A'), bread]), list(const [ChecklistItem('m', 'B'), bread])))
              .first
              .text,
          'A');
      // Nothing in common: the older side's lines with nothing before them come first.
      expect(mergeChecklists(null, list(const [milk]), list(const [bread])), list(const [bread, milk]));
    });

    test('ticks one by one: ticked on either side since stays; unticked on either side goes', () {
      expect(mergeTicked('["a","b"]', '["a","b","c"]', '["b","d"]'), '["b","c","d"]');
      expect(mergeTicked(null, '["a"]', '["b"]'), '["a","b"]');
      expect(mergeTicked('["a"]', null, '["a"]'), isNull);
    });

    test('in a record: the task\'s checklist and a time\'s list and ticks', () {
      final base = {'id': 't', 'version': 1, 'updatedAt': 1, 'title': 'x', 'checklist': list(const [milk])};
      final local = {...base, 'version': 2, 'updatedAt': 2, 'checklist': list(const [milk, bread])};
      final remote = {...base, 'version': 3, 'updatedAt': 3, 'checklist': list(const [milk, ChecklistItem('e', 'Eggs')])};
      final m = mergeRecord('task', base, local, remote, localDevice: 'a', remoteDevice: 'b');
      // The remote side is newer: its order, then Bread after Milk.
      expect(decodeChecklist(m.row['checklist']).map((i) => i.text), ['Milk', 'Bread', 'Eggs']);
      expect(m.reviews, isEmpty, reason: 'nothing is lost');

      final tb = {'id': 'task:t@d', 'version': 1, 'updatedAt': 1, 'taskId': 't', 'items': list(const [milk]), 'ticked': null};
      final tl = {...tb, 'version': 2, 'updatedAt': 2, 'items': '[]'};
      final tr = {...tb, 'version': 3, 'updatedAt': 3, 'items': list(const [ChecklistItem('m', 'Milk', done: true)])};
      // Removed on one side, ticked on the other: kept, ticked.
      expect(decodeChecklist(mergeRecord('timeChecklist', tb, tl, tr, localDevice: 'a', remoteDevice: 'b').row['items']),
          const [ChecklistItem('m', 'Milk', done: true)]);
      // Each side removed the other's line: an empty list of its own stays its own.
      final eb = {...tb, 'items': list(const [milk, bread])};
      expect(
          mergeRecord('timeChecklist', eb, {...eb, 'version': 2, 'items': list(const [bread])}, {...eb, 'version': 3, 'items': list(const [milk])},
                  localDevice: 'a', remoteDevice: 'b')
              .row['items'],
          '[]');

      final kb = {'id': 'task:t@d', 'version': 1, 'updatedAt': 1, 'taskId': 't', 'items': null, 'ticked': '["m"]'};
      final kl = {...kb, 'version': 2, 'updatedAt': 2, 'ticked': '["b","m"]'};
      final kr = {...kb, 'version': 3, 'updatedAt': 3, 'ticked': null};
      expect(mergeRecord('timeChecklist', kb, kl, kr, localDevice: 'a', remoteDevice: 'b').row['ticked'], '["b"]');
    });
  });
}
