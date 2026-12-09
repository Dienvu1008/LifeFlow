// UX10 (ADR-0121): the one time of an item that does not repeat has its own
// information, as a time of a repeat does; changing it leaves the item alone.
//   task    notes, place, subtasks of its one time; only on its date; no
//           repeat layer; shown on its item
//   event   its one time takes its own title and place; a skip, cancel or
//           move is not of one time; the change is removed again
import 'package:application/application.dart';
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
final day = LocalDate(2026, 12, 5);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftTaskService tasks;
  late DriftTaskScheduling scheduling;
  late DriftTaskChecklists times;
  late DriftEventService events;
  late DriftAgendaQueries agenda;
  late DriftCalendarQueries cal;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    tasks = DriftTaskService(db, gw);
    scheduling = DriftTaskScheduling(db, gw);
    times = DriftTaskChecklists(db, gw);
    events = DriftEventService(db, gw);
    agenda = DriftAgendaQueries(db, _Time());
    cal = DriftCalendarQueries(db, agenda);
  });
  tearDown(() => db.close());

  Future<TaskView> view(String id) async => (await DriftTaskQueries(db).watchTasks().first).singleWhere((t) => t.id == id);

  group('a task that does not repeat', () {
    test('its one time has its own notes and place; the task keeps its own; shown on its item', () async {
      final t = ok(await tasks.create('Exam'));
      ok(await scheduling.setSchedule(t, TaskScheduleInput(start: at(day, 9), end: at(day, 11))));
      ok(await tasks.setNotes(t, 'Bring ID'));
      ok(await tasks.setPlace(t, const PlaceInput(name: 'D-505')));
      final time = ChecklistTime.ofRule(t, day, repeats: false);
      expect(time.hasSeries, isFalse);
      expect(time.ownTicks, isFalse);
      ok(await times.setNotes(time, TimeLayer.occurrence, 'Room changed'));
      ok(await times.setPlace(time, TimeLayer.occurrence, const PlaceInput(name: 'E-404')));
      final d = await times.watchDetails(time).first;
      expect((d.notes.value, d.notes.from, d.place.value?.name), ('Room changed', TimeLayer.occurrence, 'E-404'));
      final v = await view(t);
      expect((v.notes, v.place?.name), ('Bring ID', 'D-505'), reason: 'the task itself is unchanged');
      final item = (await agenda.range(day, day)).items.single;
      expect(item.place?.name, 'E-404');
    });

    test('its one time shows the task\'s own ticks (it has no other time)', () async {
      final t = ok(await tasks.create('Shopping'));
      ok(await scheduling.setSchedule(t, TaskScheduleInput(start: at(day, 9))));
      ok(await tasks.setChecklist(t, const [ChecklistItem('m', 'Milk', done: true), ChecklistItem('b', 'Bread')]));
      final c = (await times.watchDetails(ChecklistTime.ofRule(t, day, repeats: false)).first).checklist;
      expect(c.items.map((i) => i.done), [true, false]);
      expect(c.from, TimeLayer.task);
    });

    test('only on its date; no repeat layer; a task with no schedule has no time', () async {
      final t = ok(await tasks.create('Exam'));
      ok(await scheduling.setSchedule(t, TaskScheduleInput(start: at(day, 9))));
      refused(await times.setNotes(ChecklistTime.ofRule(t, day.addDays(1), repeats: false), TimeLayer.occurrence, 'x'));
      refused(await times.setNotes(ChecklistTime.ofRule(t, day, repeats: false), TimeLayer.series, 'x'));
      // The command checks it too, whatever the time says about itself.
      refused(await times.setNotes(ChecklistTime.ofRule(t, day), TimeLayer.series, 'x'));
      expect(await db.select(db.seriesVariations).get(), isEmpty);
      final none = ok(await tasks.create('Someday'));
      refused(await times.setNotes(ChecklistTime.ofRule(none, day, repeats: false), TimeLayer.occurrence, 'x'));
    });
  });

  group('an event that does not repeat', () {
    test('its one time takes its own title and place, then gives them back', () async {
      final e = ok(await events.create(EventInput(title: 'Lecture', start: at(day, 9), end: at(day, 11), location: 'D-505')));
      ok(await events.changeOccurrence(e, day, const EditEventOccurrence(title: 'Lecture (moved room)', location: 'E-404')));
      var item = (await cal.range(day, day)).events.single;
      expect((item.title, item.location, item.place?.name), ('Lecture (moved room)', 'E-404', 'E-404'));
      final whole = (await events.details(e))!.input;
      expect((whole.title, whole.location), ('Lecture', 'D-505'), reason: 'the event itself is unchanged');
      ok(await events.changeOccurrence(e, day, null));
      item = (await cal.range(day, day)).events.single;
      expect((item.title, item.location), ('Lecture', 'D-505'));
    });

    test('a skip, a cancel or a move is not of one time; another date is refused', () async {
      final e = ok(await events.create(EventInput(title: 'Lecture', start: at(day, 9))));
      refused(await events.changeOccurrence(e, day, const SkipEventOccurrence()));
      refused(await events.changeOccurrence(e, day, const CancelEventOccurrence()));
      refused(await events.changeOccurrence(e, day, MoveEventOccurrence(day.addDays(1))));
      refused(await events.changeOccurrence(e, day.addDays(1), const EditEventOccurrence(title: 'x')));
    });
  });
}
