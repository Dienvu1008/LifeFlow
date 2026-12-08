// UX8 (ADR-0119): what differs per time, in three layers, each over the one
// before: (a) the task; (b) every time of one repeat (the task's rule, or one
// repeating extra time); (c) one time.
//   notes      a repeat's and a time's; '' = none there; back to the layer before
//   place      shown on the Timeline items of that repeat and that time
//   subtasks   only the task's own live subtasks; null = all
//   checklist  a repeat's own list is what its times tick
//   rules      no layer for a one-time extra time's repeat; only a change;
//              the task is changed through the task
//   goes       removing an extra time; purge
//   files      a move to a space, an export (one of schema 24), refused rows
//   merge      notes changed on both sides go to review; lists line by line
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

// Monday 2026-11-09. English: Thursdays by the rule, Tuesdays by an extra time.
final mon = LocalDate(2026, 11, 9);
final tue = mon.addDays(1), thu = mon.addDays(3);

const roomD = PlaceInput(name: 'D-505');
const roomE = PlaceInput(name: 'E-404', detail: 'floor 4');

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftTaskService tasks;
  late DriftTaskScheduling scheduling;
  late DriftExtraTimes extras;
  late DriftTaskChecklists times;
  late DriftShelfService shelf;
  late DriftAgendaQueries agenda;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    tasks = DriftTaskService(db, gw);
    scheduling = DriftTaskScheduling(db, gw);
    extras = DriftExtraTimes(db, gw);
    times = DriftTaskChecklists(db, gw);
    shelf = DriftShelfService(db, gw);
    agenda = DriftAgendaQueries(db, _Time());
  });
  tearDown(() => db.close());

  /// English on Thursdays (the rule) and Tuesdays (a repeating extra time),
  /// with four subtasks, notes and room D-505.
  Future<({String task, String extra, List<String> subs})> english() async {
    final t = ok(await tasks.create('English'));
    ok(await scheduling.setSchedule(t,
        TaskScheduleInput(start: at(thu, 9), end: at(thu, 11), repeat: const RepeatInput(frequency: RepeatFrequency.weekly, weekdays: {Weekday.thursday}))));
    ok(await extras.add(ExtraTimeSubject.task, t,
        ExtraTimeInput(start: at(tue, 9), end: at(tue, 11), repeat: const RepeatInput(frequency: RepeatFrequency.weekly, weekdays: {Weekday.tuesday}))));
    final x = (await extras.of(ExtraTimeSubject.task, t)).single.id;
    final subs = [for (final s in ['Reading', 'Listening', 'Speaking', 'Writing']) ok(await tasks.create(s, parentId: t))];
    ok(await tasks.setNotes(t, 'Bring the book'));
    ok(await tasks.setPlace(t, roomD));
    return (task: t, extra: x, subs: subs);
  }

  Future<TimeDetails> read(ChecklistTime time, {TimeLayer at = TimeLayer.occurrence}) => times.watchDetails(time, at: at).first;

  group('notes', () {
    test('a repeat\'s over the task\'s, a time\'s over the repeat\'s; back to the layer before', () async {
      final e = await english();
      final thisThu = ChecklistTime.ofRule(e.task, thu), nextThu = ChecklistTime.ofRule(e.task, thu.addDays(7));
      final aTue = ChecklistTime.ofExtra(e.task, e.extra, originalDate: tue);
      var d = await read(thisThu);
      expect((d.notes.value, d.notes.from), ('Bring the book', TimeLayer.task));

      ok(await times.setNotes(thisThu, TimeLayer.series, '  Test on Thursdays '));
      d = await read(nextThu);
      expect((d.notes.value, d.notes.from), ('Test on Thursdays', TimeLayer.series));
      expect((await read(aTue)).notes.value, 'Bring the book', reason: 'the Tuesday repeat is another repeat');

      ok(await times.setNotes(thisThu, TimeLayer.occurrence, 'Room change!'));
      d = await read(thisThu);
      expect((d.notes.value, d.notes.from), ('Room change!', TimeLayer.occurrence));
      expect((await read(thisThu, at: TimeLayer.series)).notes.value, 'Test on Thursdays', reason: 'seen from the repeat');
      expect((await read(nextThu)).notes.value, 'Test on Thursdays');

      ok(await times.setNotes(thisThu, TimeLayer.occurrence, ''));
      d = await read(thisThu);
      expect((d.notes.value, d.notes.from), ('', TimeLayer.occurrence), reason: 'no notes this time');

      ok(await times.setNotes(thisThu, TimeLayer.occurrence, null));
      expect((await read(thisThu)).notes.value, 'Test on Thursdays');
      ok(await times.setNotes(thisThu, TimeLayer.series, null));
      expect((await read(thisThu)).notes.from, TimeLayer.task);
      final row = await (db.select(db.seriesVariations)).getSingle();
      expect((row.id, row.taskId, row.extraId, row.notes), ('series:task:${e.task}', e.task, null, null));
    });

    test('only a change; not the task layer; not too long; not a repeat of a one-time extra time', () async {
      final e = await english();
      final thisThu = ChecklistTime.ofRule(e.task, thu);
      refused(await times.setNotes(thisThu, TimeLayer.occurrence, null)); // nothing set
      refused(await times.setNotes(thisThu, TimeLayer.task, 'x'));
      refused(await times.setNotes(thisThu, TimeLayer.occurrence, 'x' * 20001));
      ok(await extras.add(ExtraTimeSubject.task, e.task, ExtraTimeInput(start: at(mon.addDays(5), 8))));
      final once = (await extras.of(ExtraTimeSubject.task, e.task)).firstWhere((x) => x.repeat == null).id;
      final onceTime = ChecklistTime.ofExtra(e.task, once);
      refused(await times.setNotes(onceTime, TimeLayer.series, 'x'));
      ok(await times.setNotes(onceTime, TimeLayer.occurrence, 'Make-up class'));
      expect((await read(onceTime)).notes.value, 'Make-up class');
      refused(await times.setNotes(ChecklistTime.ofRule(e.task, mon), TimeLayer.occurrence, 'x')); // not a Thursday
      // The handler checks too (a command is untrusted): no repeat for a one-time extra time.
      final row = await (db.select(db.tasks)..where((x) => x.id.equals(e.task))).getSingle();
      final ctx = (await ProfileStore(db).commandContext())!;
      refused(await gw.execute(
          Command(
            operationId: 'op-series-once',
            actor: ctx.actor,
            workspaceId: ctx.workspaceId,
            type: 'SetTimeVariation',
            payload: {'id': e.task, 'op': 'setTimeField', 'extraId': once, 'layer': 'series', 'field': 'notes', 'value': 'x'},
            expectedVersion: Version(row.version),
            issuedAt: Instant.now(),
          ),
          TaskCommandHandler()));
      expect(await db.select(db.seriesVariations).get(), isEmpty);
    });
  });

  group('place', () {
    test('room D-505 changed to E-404 for one Thursday; the Tuesdays elsewhere; shown on the items', () async {
      final e = await english();
      final thisThu = ChecklistTime.ofRule(e.task, thu);
      ok(await times.setPlace(ChecklistTime.ofExtra(e.task, e.extra, originalDate: tue), TimeLayer.series, const PlaceInput(name: 'Library')));
      ok(await times.setPlace(thisThu, TimeLayer.series, const PlaceInput(name: 'Hall B')));
      ok(await times.setPlace(thisThu, TimeLayer.occurrence, roomE));
      // A one-off task in the same days keeps its own place.
      final once = ok(await tasks.create('Visa'));
      ok(await scheduling.setSchedule(once, TaskScheduleInput(start: at(mon.addDays(2), 14))));
      ok(await tasks.setPlace(once, const PlaceInput(name: 'Embassy')));
      final d = await read(thisThu);
      expect((d.place.value, d.place.from), (roomE, TimeLayer.occurrence));
      final items = (await agenda.range(mon, mon.addDays(13))).items;
      String? placeOn(LocalDate day) => items.singleWhere((i) => i.originalDate == day).place?.name;
      expect(placeOn(thu), 'E-404', reason: 'this time over its repeat');
      expect(placeOn(thu.addDays(7)), 'Hall B', reason: 'the repeat\'s');
      expect(items.singleWhere((i) => i.taskId == once).place, isNull, reason: 'a one-off task: its own place, on the task');
      expect(placeOn(tue), 'Library');
      expect(placeOn(tue.addDays(7)), 'Library');

      ok(await times.setPlace(thisThu, TimeLayer.occurrence, null));
      expect((await read(thisThu)).place.value, const PlaceInput(name: 'Hall B'), reason: 'back to the repeat\'s');
      refused(await times.setPlace(thisThu, TimeLayer.occurrence, PlaceInput(name: 'x' * 201)));
    });
  });

  group('subtasks', () {
    test('Tuesdays: reading and speaking only; null = all; only its own live subtasks', () async {
      final e = await english();
      final aTue = ChecklistTime.ofExtra(e.task, e.extra, originalDate: tue);
      expect((await read(aTue)).subtasks.value, isNull);
      ok(await times.setSubtasks(aTue, TimeLayer.series, [e.subs[0], e.subs[2]]));
      var d = await read(ChecklistTime.ofExtra(e.task, e.extra, originalDate: tue.addDays(7)));
      expect(d.subtasks.value, [e.subs[0], e.subs[2]]);
      expect(d.subtasks.from, TimeLayer.series);
      expect((await read(ChecklistTime.ofRule(e.task, thu))).subtasks.value, isNull, reason: 'Thursdays have all four');

      ok(await times.setSubtasks(aTue, TimeLayer.occurrence, const []));
      d = await read(aTue);
      expect(d.subtasks.value, isEmpty);
      expect(d.subtasks.from, TimeLayer.occurrence);

      final other = ok(await tasks.create('Other'));
      final grandchild = ok(await tasks.create('Deep', parentId: e.subs[0]));
      refused(await times.setSubtasks(aTue, TimeLayer.series, [other]));
      refused(await times.setSubtasks(aTue, TimeLayer.series, [grandchild]));
      refused(await times.setSubtasks(aTue, TimeLayer.series, [e.subs[1], e.subs[1]]));
      ok(await tasks.trash(e.subs[3]));
      refused(await times.setSubtasks(aTue, TimeLayer.series, [e.subs[3]]));
    });
  });

  group('checklist', () {
    test('a repeat\'s own list is what its times tick; a time\'s own over it; back', () async {
      final e = await english();
      ok(await tasks.setChecklist(e.task, const [ChecklistItem('b', 'Book')]));
      final thisThu = ChecklistTime.ofRule(e.task, thu);
      ok(await times.setOwn(thisThu, const [ChecklistItem('b', 'Book'), ChecklistItem('d', 'Dictionary')], layer: TimeLayer.series));
      var c = (await read(ChecklistTime.ofRule(e.task, thu.addDays(7)))).checklist;
      expect(c.from, TimeLayer.series);
      expect(c.items.map((i) => i.text), ['Book', 'Dictionary']);
      ok(await times.tick(thisThu, 'd', done: true));
      c = (await read(thisThu)).checklist;
      expect(c.items.map((i) => i.done), [false, true]);
      expect((await read(thisThu, at: TimeLayer.series)).checklist.items.map((i) => i.done), [false, false],
          reason: 'seen from the repeat, nothing is ticked');
      refused(await times.tick(thisThu, 'nope', done: true));
      refused(await times.setOwn(thisThu, null, layer: TimeLayer.task));

      ok(await times.setOwn(thisThu, null, layer: TimeLayer.series));
      c = (await read(thisThu)).checklist;
      expect(c.from, TimeLayer.task);
      expect(c.items.map((i) => i.text), ['Book']);
      refused(await times.setOwn(thisThu, null, layer: TimeLayer.series));
      // An empty list for every time of a repeat: nothing to take.
      ok(await times.setOwn(thisThu, const [], layer: TimeLayer.series));
      c = (await read(thisThu)).checklist;
      expect(c.from, TimeLayer.series);
      expect(c.items, isEmpty);
    });

    test('a tick of one time keeps what the time\'s row already had', () async {
      final e = await english();
      ok(await tasks.setChecklist(e.task, const [ChecklistItem('b', 'Book')]));
      final thisThu = ChecklistTime.ofRule(e.task, thu);
      ok(await times.setNotes(thisThu, TimeLayer.occurrence, 'Quiz'));
      ok(await times.setPlace(thisThu, TimeLayer.occurrence, roomE));
      ok(await times.tick(thisThu, 'b', done: true));
      final d = await read(thisThu);
      expect((d.notes.value, d.place.value, d.checklist.items.single.done), ('Quiz', roomE, true));
    });
  });

  test('removing the extra time takes its repeat\'s variations; purge blanks them all', () async {
    final e = await english();
    final aTue = ChecklistTime.ofExtra(e.task, e.extra, originalDate: tue);
    ok(await times.setNotes(aTue, TimeLayer.series, 'Tuesday notes'));
    ok(await times.setNotes(aTue, TimeLayer.occurrence, 'This Tuesday'));
    ok(await times.setNotes(ChecklistTime.ofRule(e.task, thu), TimeLayer.series, 'Thursday notes'));
    ok(await extras.remove(e.extra));
    final tueRow = await (db.select(db.seriesVariations)..where((s) => s.extraId.equals(e.extra))).getSingle();
    expect((tueRow.deletedAt != null, tueRow.notes), (true, null));
    final tueTime = await (db.select(db.timeChecklists)..where((s) => s.extraId.equals(e.extra))).getSingle();
    expect((tueTime.deletedAt != null, tueTime.notes), (true, null));

    ok(await tasks.trash(e.task));
    ok(await shelf.purge(ShelfKind.task, e.task));
    for (final s in await db.select(db.seriesVariations).get()) {
      expect((s.deletedAt != null, s.notes, s.place, s.items, s.subtasks), (true, null, null, null, null));
    }
  });

  test('a move to a shared space takes the variations along', () async {
    final e = await english();
    ok(await times.setNotes(ChecklistTime.ofRule(e.task, thu), TimeLayer.series, 'x'));
    ok(await times.setPlace(ChecklistTime.ofRule(e.task, thu), TimeLayer.occurrence, roomE));
    final set = await moveSetOf(db, 'task', e.task);
    final kinds = [for (final (k, _) in set.records) k];
    expect(kinds, containsAll(['seriesVariation', 'timeChecklist']));
    expect(set.blocker, isNull);
  });

  group('export', () {
    test('keeps them; a file of schema 24 reads with none for a time', () async {
      final e = await english();
      final thisThu = ChecklistTime.ofRule(e.task, thu);
      ok(await times.setNotes(thisThu, TimeLayer.series, 'Thursday notes'));
      ok(await times.setPlace(thisThu, TimeLayer.occurrence, roomE));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(parsed.records['seriesVariation']!.single['notes'], 'Thursday notes');
      expect(PlaceInput.decode(parsed.records['timeChecklist']!.single['place'] as String?), roomE);

      final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      old.remove('seriesVariations');
      for (final r in (old['timeChecklists'] as List).cast<Map>()) {
        r
          ..remove('notes')
          ..remove('place')
          ..remove('subtasks');
      }
      final env = (jsonDecode(ProfileExport.seal(old, schemaVersion: 24)) as Map).cast<String, Object?>();
      (env['counts'] as Map).remove('seriesVariations');
      final back = ProfileExport.parse(jsonEncode(env), currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(back.records['seriesVariation'], isEmpty);
      expect(back.records['timeChecklist']!.single['place'], isNull);
    });

    test('refuses a variation keyed to another task, and oversized values', () async {
      final e = await english();
      final thisThu = ChecklistTime.ofRule(e.task, thu);
      ok(await times.setNotes(thisThu, TimeLayer.series, 'x'));
      ok(await times.setNotes(thisThu, TimeLayer.occurrence, 'y'));
      final text = await ProfileExport.build(db);
      void bad(void Function(Map<String, Object?> payload) change) {
        final payload = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
        change(payload);
        final env = ProfileExport.seal(payload, schemaVersion: AppDatabase.currentSchemaVersion);
        expect(() => ProfileExport.parse(env, currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
      }

      Map series(Map<String, Object?> p) => (p['seriesVariations'] as List).single as Map;
      Map time(Map<String, Object?> p) => (p['timeChecklists'] as List).single as Map;
      bad((p) => series(p)['id'] = 'series:task:other');
      bad((p) => series(p)['extraId'] = e.extra);
      bad((p) => series(p)['notes'] = 'x' * (maxStoredTimeNotesLength + 1));
      bad((p) => series(p)['items'] = 'x' * (maxStoredChecklistLength + 1));
      bad((p) => time(p)['notes'] = 'x' * (maxStoredTimeNotesLength + 1));
      bad((p) => time(p)['place'] = 'x' * (maxStoredTimePlaceLength + 1));
      bad((p) => time(p)['subtasks'] = 'x' * (maxStoredTimeSubtasksLength + 1));
    });
  });

  test('merge: notes changed on both sides go to review; a repeat\'s list merges line by line', () {
    final base = {'id': 'series:task:t', 'version': 1, 'updatedAt': 1, 'taskId': 't', 'notes': 'a', 'items': encodeChecklist(const [ChecklistItem('b', 'Book')])};
    final local = {...base, 'version': 2, 'updatedAt': 2, 'notes': 'local', 'items': encodeChecklist(const [ChecklistItem('b', 'Book'), ChecklistItem('p', 'Pen')])};
    final remote = {...base, 'version': 3, 'updatedAt': 3, 'notes': 'remote', 'items': encodeChecklist(const [ChecklistItem('b', 'Book'), ChecklistItem('d', 'Dictionary')])};
    for (final kind in ['seriesVariation', 'timeChecklist']) {
      final m = mergeRecord(kind, base, local, remote, localDevice: 'a', remoteDevice: 'b');
      expect(m.row['notes'], 'remote', reason: kind);
      expect(m.reviews.single.field, 'notes', reason: kind);
      expect(decodeChecklist(m.row['items']).map((i) => i.text), ['Book', 'Pen', 'Dictionary'], reason: kind); // the newer side's order, Pen after Book
    }
    // Each side removed the other's line: an empty list of the repeat stays its own.
    final two = {...base, 'items': encodeChecklist(const [ChecklistItem('b', 'Book'), ChecklistItem('p', 'Pen')])};
    final emptied = mergeRecord('seriesVariation', two, {...two, 'version': 2, 'items': encodeChecklist(const [ChecklistItem('p', 'Pen')])},
        {...two, 'version': 3, 'items': encodeChecklist(const [ChecklistItem('b', 'Book')])},
        localDevice: 'a', remoteDevice: 'b');
    expect(emptied.row['items'], '[]', reason: 'an empty list of a repeat stays its own');
  });
}
