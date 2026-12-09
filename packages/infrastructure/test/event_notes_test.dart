// UX11 (ADR-0122): an event's notes, for every time and for one time.
//   event   stored with create and update, trimmed, cleared; too long refused
//   time    one time's notes (a repeat, a one-off event, a repeating extra
//           time): its own over the event's; '' = none that time; removed
//           with the change; the title and place of that time stay
//   goes    purge blanks them; export keeps them, a file of v26 reads with
//           none, too long refused
//   merge   notes changed on both sides go to review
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

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftEventService events;
  late DriftExtraTimes extras;
  late DriftShelfService shelf;
  late DriftCalendarQueries cal;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    events = DriftEventService(db, gw);
    extras = DriftExtraTimes(db, gw);
    shelf = DriftShelfService(db, gw);
    cal = DriftCalendarQueries(db, DriftAgendaQueries(db, _Time()));
  });
  tearDown(() => db.close());

  EventInput weekly({String? notes, String title = 'Lecture'}) => EventInput(
      title: title,
      start: at(mon, 9),
      end: at(mon, 11),
      location: 'D-505',
      notes: notes,
      repeat: const RepeatInput(frequency: RepeatFrequency.weekly));

  Future<EventItem> on(LocalDate d) async => (await cal.range(d, d)).events.single;

  group('the event\'s notes', () {
    test('stored with create and update, trimmed, cleared; every time shows them', () async {
      final e = ok(await events.create(weekly(notes: '  Bring the slides ')));
      expect((await events.details(e))!.input.notes, 'Bring the slides');
      final next = await on(mon.addDays(7));
      expect((next.notes, next.ownNotes), ('Bring the slides', false));
      ok(await events.update(e, weekly(notes: 'Room booked')));
      expect((await on(mon)).notes, 'Room booked');
      ok(await events.update(e, weekly(notes: '   ')));
      expect((await events.details(e))!.input.notes, isNull);
      refused(await events.update(e, weekly(notes: 'x' * 20001)));
    });
  });

  group('one time\'s notes', () {
    test('over the event\'s, for that time only; \'\' = none; the time\'s title and place stay; removed with the change', () async {
      final e = ok(await events.create(weekly(notes: 'Bring the slides')));
      ok(await events.changeOccurrence(e, mon, const EditEventOccurrence(title: 'Lecture (lab)', location: 'E-404', notes: 'Quiz today')));
      var t = await on(mon);
      expect((t.notes, t.ownNotes, t.title, t.location), ('Quiz today', true, 'Lecture (lab)', 'E-404'));
      expect((await on(mon.addDays(7))).notes, 'Bring the slides');
      expect((await events.details(e))!.input.notes, 'Bring the slides', reason: 'the event keeps its own');

      ok(await events.changeOccurrence(e, mon, const EditEventOccurrence(notes: '')));
      t = await on(mon);
      expect((t.notes, t.ownNotes, t.title), (null, true, 'Lecture'), reason: 'no notes this time; an edit is the whole change');

      ok(await events.changeOccurrence(e, mon, null));
      t = await on(mon);
      expect((t.notes, t.ownNotes), ('Bring the slides', false));
      refused(await events.changeOccurrence(e, mon, EditEventOccurrence(notes: 'x' * 20001)));
    });

    test('a one-off event and a time of a repeating extra time take their own notes too', () async {
      final once = ok(await events.create(EventInput(title: 'Exam', start: at(mon, 13), notes: 'Pencil')));
      ok(await events.changeOccurrence(once, mon, const EditEventOccurrence(notes: 'Pen only')));
      final exam = (await cal.range(mon, mon)).events.firstWhere((x) => x.eventId == once);
      expect((exam.notes, exam.ownNotes), ('Pen only', true));

      final e = ok(await events.create(EventInput(title: 'Club', start: at(mon, 18), notes: 'Shoes')));
      ok(await extras.add(ExtraTimeSubject.event, e,
          ExtraTimeInput(start: at(mon.addDays(2), 18), repeat: const RepeatInput(frequency: RepeatFrequency.weekly))));
      final x = (await extras.of(ExtraTimeSubject.event, e)).single.id;
      ok(await extras.changeEventOccurrence(x, mon.addDays(2), const EditEventOccurrence(notes: 'Bring water')));
      final wed = (await cal.range(mon.addDays(2), mon.addDays(2))).events.single;
      expect((wed.notes, wed.ownNotes), ('Bring water', true));
      final nextWed = (await cal.range(mon.addDays(9), mon.addDays(9))).events.single;
      expect(nextWed.notes, 'Shoes');
    });
  });

  test('purge blanks them; an export keeps them; a file of v26 reads with none; too long refused', () async {
    final e = ok(await events.create(weekly(notes: 'Bring the slides')));
    final text = await ProfileExport.build(db);
    expect(ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion).records['event']!.single['notes'],
        'Bring the slides');
    final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
    for (final r in (old['events'] as List).cast<Map>()) {
      r.remove('notes');
    }
    expect(ProfileExport.parse(ProfileExport.seal(old, schemaVersion: 26), currentSchemaVersion: AppDatabase.currentSchemaVersion)
        .records['event']!
        .single['notes'], isNull);
    final big = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
    ((big['events'] as List).single as Map)['notes'] = 'x' * (maxStoredTimeNotesLength + 1);
    expect(() => ProfileExport.parse(ProfileExport.seal(big, schemaVersion: AppDatabase.currentSchemaVersion),
        currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));

    ok(await events.trash(e));
    ok(await shelf.purge(ShelfKind.event, e));
    expect((await (db.select(db.events)..where((x) => x.id.equals(e))).getSingle()).notes, isNull);
  });

  test('merge: notes changed on both sides go to review', () {
    final base = {'id': 'e', 'version': 1, 'updatedAt': 1, 'title': 'x', 'notes': 'a'};
    final m = mergeRecord('event', base, {...base, 'version': 2, 'updatedAt': 2, 'notes': 'local'},
        {...base, 'version': 3, 'updatedAt': 3, 'notes': 'remote'}, localDevice: 'a', remoteDevice: 'b');
    expect(m.row['notes'], 'remote');
    expect(m.reviews.single.field, 'notes');
  });
}
