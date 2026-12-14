// UX25 (ADR-0141): a document pinned to a span of one day, to plan reading
// it; no repeat (pinning it again is another pin).
//   pin      made, moved, removed; each moves the document's version and
//            writes its outbox row; a span not of one day, an end before the
//            start, an unknown zone, a trashed document refused
//   range    the Calendar's range has the pins of its days, on the device's
//            clock; a trashed or archived document's pins are not there
//   goes     purge tombstones them; a move to a space takes them; an export
//            keeps them, a file of v27 reads with none, a bad pin refused
//   kind     shared with a space, Personal, belongs to its document
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart' show Value, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

const zone = 'Asia/Ho_Chi_Minh';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void refused(CommandResult r, {String? reason}) => expect(r, isA<CommandFailure>(), reason: reason ?? '$r');

class _Time implements DeviceTime {
  _Time(this._zone);
  final String _zone;
  @override
  Instant now() => Instant(DateTime.utc(2026, 11, 9, 1));
  @override
  String zone() => _zone;
}

SchedulePointInput at(LocalDate d, int h, [int m = 0, String z = zone]) => SchedulePointInput.at(d, TimeOfDayValue(h, m), z);
final mon = LocalDate(2026, 11, 9);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftDocumentService docs;
  late DriftShelfService shelf;
  late DriftCalendarQueries cal;
  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    docs = DriftDocumentService(db, gw);
    shelf = DriftShelfService(db, gw);
    cal = DriftCalendarQueries(db, DriftAgendaQueries(db, _Time(zone)));
  });
  tearDown(() => db.close());

  Future<int> version(String id) async => (await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingle()).version;
  Future<List<DocumentPinItem>> pins(LocalDate from, LocalDate to) async => (await cal.range(from, to)).pins;
  Future<List<String>> outbox() async =>
      [for (final o in await db.select(db.outbox).get()) if (o.entityType == 'documentPin') o.operationType];

  group('a pin', () {
    test('made, moved and removed; the document\'s version moves each time; outbox rows', () async {
      final d = ok(await docs.create('Chapter 3'));
      final v0 = await version(d);
      ok(await docs.pin(d, at(mon, 20), at(mon, 21, 30)));
      final p = (await pins(mon, mon)).single;
      expect((p.documentId, p.title, p.start, p.end), (d, 'Chapter 3', at(mon, 20), at(mon, 21, 30)));
      expect(await version(d), v0 + 1);
      // Pinned again: another pin, no repeat.
      ok(await docs.pin(d, at(mon.addDays(2), 7), at(mon.addDays(2), 8)));
      expect([for (final x in await pins(mon, mon.addDays(6))) x.date], [mon, mon.addDays(2)]);
      ok(await docs.movePin(d, p.pinId, at(mon.addDays(1), 9), at(mon.addDays(1), 10)));
      expect([for (final x in await pins(mon, mon.addDays(6))) (x.pinId == p.pinId, x.date)],
          [(true, mon.addDays(1)), (false, mon.addDays(2))]);
      refused(await docs.movePin(d, p.pinId, at(mon.addDays(1), 9), at(mon.addDays(1), 10))); // nothing changed
      ok(await docs.unpin(d, p.pinId));
      expect([for (final x in await pins(mon, mon.addDays(6))) x.pinId == p.pinId], [false]);
      refused(await docs.unpin(d, p.pinId));
      expect(await version(d), v0 + 4);
      expect(await outbox(), ['create', 'create', 'update', 'delete']);
    });

    test('refused: not one day, the end not after the start, an unknown zone, another document\'s pin, a trashed document',
        () async {
      final d = ok(await docs.create('Notes'));
      refused(await docs.pin(d, at(mon, 22), at(mon.addDays(1), 1)));
      refused(await docs.pin(d, at(mon, 9), at(mon.addDays(1), 10)), reason: 'not one day, even with a later hour');
      refused(await docs.pin(d, at(mon, 10), at(mon, 10)));
      refused(await docs.pin(d, at(mon, 10), at(mon, 9)));
      refused(await docs.pin(d, SchedulePointInput.date(mon), SchedulePointInput.date(mon)));
      refused(await docs.pin(d, at(mon, 9, 0, 'Mars/Olympus'), at(mon, 10, 0, 'Mars/Olympus')));
      refused(await docs.pin(d, at(mon, 9), at(mon, 10, 0, 'Europe/Berlin')));
      final other = ok(await docs.create('Other'));
      ok(await docs.pin(other, at(mon, 9), at(mon, 10)));
      final p = (await pins(mon, mon)).single;
      refused(await docs.unpin(d, p.pinId));
      refused(await docs.movePin(d, p.pinId, at(mon, 11), at(mon, 12)));
      ok(await docs.trash(other));
      refused(await docs.pin(other, at(mon, 9), at(mon, 10)));
      expect(await db.select(db.documentPins).get(), hasLength(1));
    });

    test('a pin id is used once (a command that names an existing pin is refused)', () async {
      final d = ok(await docs.create('Notes'));
      ok(await docs.pin(d, at(mon, 9), at(mon, 10)));
      final p = (await pins(mon, mon)).single;
      final ctx = (await ProfileStore(db).commandContext())!;
      final again = await gw.execute(
        Command(
          operationId: 'again',
          actor: ctx.actor,
          workspaceId: ctx.workspaceId,
          type: 'PinDocument',
          payload: {'op': 'pin', 'id': d, 'pinId': p.pinId, 'day': '$mon', 'startTime': '11:00', 'endTime': '12:00', 'zone': zone},
          expectedVersion: Version(await version(d)),
          issuedAt: Instant(DateTime.utc(2026, 11, 9)),
        ),
        const DocumentCommandHandler(),
      );
      refused(again);
      expect((await pins(mon, mon)).single.start, at(mon, 9));
    });
  });

  group('the range', () {
    test('the pins of its days, on the device\'s clock; a trashed or archived document\'s are not there', () async {
      final d = ok(await docs.create('Paper'));
      ok(await docs.pin(d, at(mon, 9, 0, 'Europe/Berlin'), at(mon, 10, 0, 'Europe/Berlin')));
      final p = (await pins(mon, mon)).single;
      // Berlin 09:00 is 15:00 in Ho Chi Minh City (UTC+1 / UTC+7 in November).
      expect((p.deviceStart, p.deviceEnd), (at(mon, 15), at(mon, 16)));
      expect(await pins(mon.addDays(1), mon.addDays(3)), isEmpty, reason: 'another day');
      ok(await shelf.archive(ShelfKind.document, d));
      expect(await pins(mon, mon), isEmpty, reason: 'archived');
      ok(await shelf.unarchive(ShelfKind.document, d));
      ok(await docs.trash(d));
      expect(await pins(mon, mon), isEmpty, reason: 'in the trash');
      ok(await docs.restore(d));
      expect(await pins(mon, mon), hasLength(1), reason: 'back with it');
    });

    test('the Calendar\'s stream updates when a pin changes alone (as a sync writes it)', () async {
      final d = ok(await docs.create('Paper'));
      ok(await docs.pin(d, at(mon, 9), at(mon, 10)));
      final seen = <int>[];
      final sub = cal.watchRange(mon, mon).listen((r) => seen.add(r.pins.length));
      await pumpEventQueue();
      await db.update(db.documentPins).write(DocumentPinsCompanion(deletedAt: Value(DateTime.utc(2026, 11, 9))));
      await pumpEventQueue();
      await sub.cancel();
      expect(seen, [1, 0]);
    });

    test('the Calendar\'s stream updates when a pin is made', () async {
      final d = ok(await docs.create('Paper'));
      final seen = <int>[];
      final sub = cal.watchRange(mon, mon).listen((r) => seen.add(r.pins.length));
      await pumpEventQueue();
      ok(await docs.pin(d, at(mon, 9), at(mon, 10)));
      await pumpEventQueue();
      await sub.cancel();
      expect(seen.first, 0);
      expect(seen.last, 1);
    });
  });

  group('where pins go', () {
    test('a purge tombstones them; a move to a space takes them', () async {
      final d = ok(await docs.create('Paper'));
      ok(await docs.pin(d, at(mon, 9), at(mon, 10)));
      final set = await moveSetOf(db, 'document', d);
      expect([for (final (k, _) in set.records) if (k == 'documentPin') k], ['documentPin']);
      ok(await docs.trash(d));
      ok(await shelf.purge(ShelfKind.document, d));
      final row = await db.select(db.documentPins).getSingle();
      expect(row.deletedAt, isNotNull);
    });

    test('an export keeps them; a file of v27 reads with none; a bad pin is refused', () async {
      final d = ok(await docs.create('Paper'));
      ok(await docs.pin(d, at(mon, 9), at(mon, 10)));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(parsed.records['documentPin']!.single['startTime'], '09:00');
      final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>()..remove('documentPins');
      final env = (jsonDecode(ProfileExport.seal(old, schemaVersion: 27)) as Map).cast<String, Object?>();
      (env['counts'] as Map).remove('documentPins');
      expect(ProfileExport.parse(jsonEncode(env), currentSchemaVersion: AppDatabase.currentSchemaVersion).records['documentPin'],
          isEmpty);
      void bad(void Function(Map row) change) {
        final p = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
        change(((p['documentPins'] as List).single as Map));
        expect(() => ProfileExport.parse(ProfileExport.seal(p, schemaVersion: AppDatabase.currentSchemaVersion),
            currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
      }

      bad((r) => r['endTime'] = '08:00');
      bad((r) => r['day'] = 'someday');
      bad((r) => r['zone'] = 'Mars/Olympus');
      bad((r) => r['documentId'] = 'nobody');
    });

    test('record kind: shared with a space, Personal, belongs to its document', () {
      expect(sharedSpaceKinds, contains('documentPin'));
      expect(kindClasses['documentPin'], DataClassification.personal);
      expect(requiredRefsOf('documentPin', {'documentId': 'd'}), [('document', 'd')]);
    });
  });
}
