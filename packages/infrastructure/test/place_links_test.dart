// UX5 (ADR-0116): a task's and an event's place and links on the real store:
// commands and their checks, the read models, a time renamed elsewhere, the
// purge, an export (and one from schema 21), the merge as one value.
import 'dart:convert';
import 'dart:io';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show mergeRecord;
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

import 'fake_auth.dart';
import 'profile_harness.dart';

class TestTime implements DeviceTime {
  @override
  Instant now() => Instant(DateTime.utc(2026, 12, 1, 1));
  @override
  String zone() => 'Asia/Ho_Chi_Minh';
}

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: '$r');
  return (r as CommandOk).entityId;
}

void main() {
  late Directory base;
  late ProfileDirectory dir;
  late TestHost host;
  late Services svc;
  late DriftEventService events;
  late DriftShelfService shelf;
  late DriftCalendarQueries cal;
  late AppDatabase db;
  late DriftCommandGateway gw;

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_place_');
    dir = await openDirectory(base, MemoryKeys());
    host = TestHost(dir);
    await host.openActive();
    svc = Services(host, FakeAuthGateway());
    db = host.db;
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    events = DriftEventService(db, gw);
    shelf = DriftShelfService(db, gw);
    cal = DriftCalendarQueries(db, DriftAgendaQueries(db, TestTime()));
  });
  tearDown(() async {
    await host.close();
    await dir.close();
    if (base.existsSync()) base.deleteSync(recursive: true);
  });

  const place = PlaceInput(name: 'Building D', detail: 'room 505', latitude: 21.0285, longitude: 105.8542);
  const links = [LinkInput('https://lms.example.edu/course/42', title: 'Course'), LinkInput('https://drive.example.com/x')];
  final day = LocalDate(2026, 12, 3);
  SchedulePointInput at(int h) => SchedulePointInput.at(day, TimeOfDayValue(h, 0), 'Asia/Ho_Chi_Minh');
  Future<TaskView> task(String id) async => (await svc.queries.watchTasks().first).singleWhere((t) => t.id == id);

  group('a task', () {
    test('its place and links are stored and read back; cleared again', () async {
      final t = ok(await svc.tasks.create('English class'));
      ok(await svc.tasks.setPlace(t, const PlaceInput(name: '  Building D ', detail: 'room 505', latitude: 21.02849999, longitude: 105.8542)));
      ok(await svc.tasks.setLinks(t, links));
      var v = await task(t);
      expect(v.place, place);
      expect(v.links, links);
      final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
      expect(jsonDecode(row.place!), {'name': 'Building D', 'detail': 'room 505', 'lat': 21.0285, 'lng': 105.8542});
      ok(await svc.tasks.setPlace(t, const PlaceInput(name: ' ')));
      ok(await svc.tasks.setLinks(t, const []));
      v = await task(t);
      expect(v.place, isNull);
      expect(v.links, isEmpty);
      final cleared = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
      expect((cleared.place, cleared.links), (null, null));
    });

    test('the service refuses what the rules refuse; nothing is written', () async {
      final t = ok(await svc.tasks.create('x'));
      final before = (await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle()).version;
      for (final r in [
        await svc.tasks.setPlace(t, const PlaceInput(latitude: 95, longitude: 1)),
        await svc.tasks.setPlace(t, PlaceInput(name: 'n' * (maxPlaceNameLength + 1))),
        await svc.tasks.setLinks(t, const [LinkInput('javascript:alert(1)')]),
        await svc.tasks.setLinks(t, List.filled(maxLinks + 1, const LinkInput('https://a.example'))),
      ]) {
        expect((r as CommandFailure).kind, CommandFailureKind.validationFailed);
      }
      expect((await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle()).version, before);
    });

    test('the handler refuses a payload that is not a place or links', () async {
      final t = ok(await svc.tasks.create('x'));
      Future<CommandResult> run(String op, Map<String, Object?> extra) async {
        final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
        return gw.execute(
          Command(
            operationId: EntityId.generate().value,
            actor: ActorRef(ActorKind.owner, row.ownerId),
            workspaceId: row.workspaceId,
            type: 'x',
            payload: {'op': op, 'id': t, ...extra},
            expectedVersion: Version(row.version),
            issuedAt: Instant.now(),
          ),
          TaskCommandHandler(),
        );
      }

      for (final (op, extra) in [
        ('setPlace', {'place': 'Building D'}),
        ('setPlace', {'place': {'name': 3}}),
        ('setPlace', {'place': {'lat': '21', 'lng': 105}}),
        ('setPlace', {'place': {'lat': 21}}),
        ('setPlace', {'place': {'name': 'A', 'secret': 'x'}}),
        ('setLinks', {'links': 'https://a.example'}),
        ('setLinks', {'links': [{'url': 'file:///etc/passwd'}]}),
        ('setLinks', {'links': [{'url': 'https://a.example', 'title': 5}]}),
      ]) {
        expect(await run(op, extra), isA<CommandFailure>(), reason: '$op $extra');
      }
      ok(await run('setPlace', {'place': {'name': 'A'}}));
      ok(await run('setLinks', {'links': [{'url': 'https://a.example', 'title': '  '}]}));
      expect((await task(t)).links, [const LinkInput('https://a.example')]);
    });

    test('a damaged stored value reads as none, not as an error', () async {
      final t = ok(await svc.tasks.create('x'));
      await db.customStatement("UPDATE tasks SET place = '{oops', links = '[{\"url\":\"javascript:x\"}]' WHERE id = ?", [t]);
      final v = await task(t);
      expect(v.place, isNull);
      expect(v.links, isEmpty);
    });

    test('deleting it for good blanks its place and links', () async {
      final t = ok(await svc.tasks.create('x'));
      ok(await svc.tasks.setPlace(t, place));
      ok(await svc.tasks.setLinks(t, links));
      ok(await svc.tasks.trash(t));
      ok(await shelf.purge(ShelfKind.task, t));
      final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
      expect((row.place, row.links, row.purgedAt != null), (null, null, true));
    });
  });

  group('an event', () {
    test('created and changed with a place and links; its times carry the place', () async {
      final e = ok(await events.create(EventInput(title: 'Lecture', start: at(9), end: at(11), place: place, links: links)));
      var d = (await events.details(e))!;
      expect(d.input.place, place);
      expect(d.input.location, 'Building D', reason: 'the name is the location too');
      expect(d.input.links, links);
      var item = (await cal.range(day, day)).events.single;
      expect((item.location, item.place), ('Building D', place));

      // A change without a place clears it; an old-style name alone is a place.
      ok(await events.update(e, EventInput(title: 'Lecture', start: at(9), end: at(11), location: 'Room 2')));
      d = (await events.details(e))!;
      expect((d.input.place, d.input.location), (const PlaceInput(name: 'Room 2'), 'Room 2'));
      expect(d.input.links, isEmpty);
      item = (await cal.range(day, day)).events.single;
      expect(item.place, const PlaceInput(name: 'Room 2'));
    });

    test('a time renamed elsewhere has that name only, without the map point', () async {
      final e = ok(await events.create(EventInput(
          title: 'Class', start: at(9), end: at(11), place: place,
          repeat: const RepeatInput(frequency: RepeatFrequency.daily, end: RepeatTimes(3)))));
      ok(await events.changeOccurrence(e, day, const EditEventOccurrence(location: 'Building E, room 404')));
      final items = (await cal.range(day, day.addDays(1))).events;
      expect(items.first.place, const PlaceInput(name: 'Building E, room 404'));
      expect(items.last.place, place);
    });

    test('a bad place or link is refused before anything is written', () async {
      final r = await events.create(EventInput(title: 'x', start: at(9), links: const [LinkInput('mailto:a@b.co')]));
      expect((r as CommandFailure).kind, CommandFailureKind.validationFailed);
      final r2 = await events.create(EventInput(title: 'x', start: at(9), place: const PlaceInput(latitude: 1, longitude: 500)));
      expect(r2, isA<CommandFailure>());
      expect(await db.select(db.events).get(), isEmpty);
    });

    test('deleting it for good blanks its place and links', () async {
      final e = ok(await events.create(EventInput(title: 'x', start: at(9), place: place, links: links)));
      ok(await events.trash(e));
      ok(await shelf.purge(ShelfKind.event, e));
      final row = await (db.select(db.events)..where((x) => x.id.equals(e))).getSingle();
      expect((row.location, row.place, row.links), (null, null, null));
    });
  });

  group('export and sync', () {
    test('an export keeps them; a file of schema 21 reads with none', () async {
      final t = ok(await svc.tasks.create('x'));
      ok(await svc.tasks.setPlace(t, place));
      ok(await events.create(EventInput(title: 'e', start: at(9), links: links)));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(parsed.records['task']!.single['place'], PlaceInput.encode(place));
      expect(parsed.records['event']!.single['links'], LinkInput.encodeAll(links));

      final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      for (final key in ['tasks', 'events']) {
        for (final r in (old[key] as List).cast<Map>()) {
          r
            ..remove('place')
            ..remove('links');
        }
      }
      final env = (jsonDecode(ProfileExport.seal(old, schemaVersion: 21)) as Map).cast<String, Object?>();
      final back = ProfileExport.parse(jsonEncode(env), currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(back.records['task']!.single['place'], isNull);
      expect(back.records['event']!.single['links'], isNull);
    });

    test('an export with an oversized place is refused', () async {
      ok(await svc.tasks.create('x'));
      final text = await ProfileExport.build(db);
      final payload = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      ((payload['tasks'] as List).single as Map)['place'] = 'x' * (maxStoredPlaceLength + 1);
      final env = ProfileExport.seal(payload, schemaVersion: AppDatabase.currentSchemaVersion);
      expect(() => ProfileExport.parse(env, currentSchemaVersion: AppDatabase.currentSchemaVersion),
          throwsA(isA<ExportRejected>()));
    });

    test('a merge keeps one whole place: never a name from one device and a point from the other', () {
      final base = {'id': 't', 'version': 1, 'updatedAt': 1, 'title': 'x', 'place': PlaceInput.encode(const PlaceInput(name: 'D'))};
      final local = {...base, 'version': 2, 'updatedAt': 2, 'place': PlaceInput.encode(const PlaceInput(name: 'E, room 404'))};
      final remote = {...base, 'version': 3, 'updatedAt': 3, 'place': PlaceInput.encode(const PlaceInput(name: 'D', latitude: 21, longitude: 105))};
      final m = mergeRecord('task', base, local, remote, localDevice: 'a', remoteDevice: 'b');
      expect(PlaceInput.decode(m.row['place'] as String), const PlaceInput(name: 'D', latitude: 21, longitude: 105));
      // only one side changed it: that side's
      final m2 = mergeRecord('task', base, local, {...base, 'version': 3, 'title': 'y'}, localDevice: 'a', remoteDevice: 'b');
      expect(PlaceInput.decode(m2.row['place'] as String), const PlaceInput(name: 'E, room 404'));
    });

    test('a pulled task of record schema 21 (no place, no links) reads with none', () async {
      final kind = recordKindByName['task']!;
      final t = ok(await svc.tasks.create('x'));
      final row = (await kind.readOne(db, t))!..remove('place')..remove('links');
      kind.checkRows([row]);
      await db.batch((b) => kind.upsert(b, db, [row]));
      final v = await task(t);
      expect(v.place, isNull);
      expect(v.links, isEmpty);
    });
  });
}
