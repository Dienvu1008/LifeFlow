// UX7 (ADR-0118): the files of a task and an event on the real store:
//   task     stored with the encrypted file, read back, removed; the rules
//   event    created and changed with its files
//   sweep    a file a task or an event names is kept; one no longer named
//            goes (after the grace)
//   goes     purge blanks the references
//   files    an export keeps them; one of schema 23 reads with none; an
//            oversized value is refused
//   merge    file by file
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show AttachmentRef, mergeItemFiles, mergeRecord;
import 'package:drift/drift.dart' show Variable, driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';

import 'profile_harness.dart' show MemoryKeys;

const zone = 'Asia/Ho_Chi_Minh';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

AttachmentRef fake(String c, {String name = 'f.txt', String mime = 'text/plain'}) =>
    AttachmentRef(hash: 'sha256:${c * 64}', name: name, size: 3, mime: mime);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftTaskService tasks;
  late DriftEventService events;
  late DriftShelfService shelf;
  late Directory folder;
  late DateTime now;
  late DriftAttachmentService store;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    await ProfileStore(db).ensureFirstProfile();
    tasks = DriftTaskService(db, gw);
    events = DriftEventService(db, gw);
    shelf = DriftShelfService(db, gw);
    folder = Directory.systemTemp.createTempSync('lifeflow_item_files_');
    now = DateTime.now(); // files carry the real clock's times
    store = DriftAttachmentService(db, folder: folder, keys: MemoryKeys()('lifeflow.attach.key.p1'), now: () => now);
  });
  tearDown(() async {
    await db.close();
    if (folder.existsSync()) folder.deleteSync(recursive: true);
  });

  Future<TaskView> view(String id) async => (await DriftTaskQueries(db).watchTasks().first).singleWhere((t) => t.id == id);
  Future<AttachmentRef> keep(String text, {String name = 'note.txt', String mime = 'text/plain'}) async =>
      (await store.add(Uint8List.fromList(utf8.encode(text)), name: name, mime: mime)).ref!;
  final day = LocalDate(2026, 12, 7);
  SchedulePointInput at(int h) => SchedulePointInput.at(day, TimeOfDayValue(h, 0), zone);

  group('a task', () {
    test('its files are stored, read back and removed', () async {
      final t = ok(await tasks.create('Visa'));
      final photo = await keep('jpeg bytes', name: 'passport.jpg', mime: 'image/jpeg');
      final form = await keep('pdf bytes', name: 'form.pdf', mime: 'application/pdf');
      ok(await tasks.setFiles(t, [photo, form]));
      expect((await view(t)).files, [photo, form]);
      expect((await store.open(photo.hash)).bytes, utf8.encode('jpeg bytes'));
      ok(await tasks.setFiles(t, [form]));
      expect((await view(t)).files, [form]);
      ok(await tasks.setFiles(t, const []));
      expect((await view(t)).files, isEmpty);
      expect((await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle()).files, isNull);
    });

    test('the rules: a hash, a name, no file twice, at most 30; nothing written', () async {
      final t = ok(await tasks.create('x'));
      for (final bad in [
        [const AttachmentRef(hash: 'md5:1', name: 'a', size: 1, mime: 'text/plain')],
        [fake('a', name: ' ')],
        [fake('a'), fake('a', name: 'again.txt')],
        [const AttachmentRef(hash: 'sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa', name: 'a', size: -1, mime: 'x/y')],
        [for (var i = 0; i <= maxItemFiles; i++) AttachmentRef(hash: 'sha256:${i.toRadixString(16).padLeft(64, '0')}', name: 'f', size: 1, mime: 'x/y')],
      ]) {
        final r = await tasks.setFiles(t, bad);
        expect((r as CommandFailure).kind, CommandFailureKind.validationFailed, reason: '$bad');
      }
      expect((await view(t)).files, isEmpty);
    });

    test('the handler refuses a payload that is not a list of files', () async {
      final t = ok(await tasks.create('x'));
      final ctx = (await ProfileStore(db).commandContext())!;
      for (final bad in [
        'file',
        [1],
        [{'hash': fake('a').hash, 'name': 'a', 'size': '3', 'mime': 'x/y'}],
        [{'hash': 'nope', 'name': 'a', 'size': 3, 'mime': 'x/y'}],
      ]) {
        final row = await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle();
        final r = await gw.execute(
            Command(
              operationId: 'op-$bad',
              actor: ctx.actor,
              workspaceId: ctx.workspaceId,
              type: 'SetTaskFiles',
              payload: {'id': t, 'op': 'setFiles', 'files': bad},
              expectedVersion: Version(row.version),
              issuedAt: Instant.now(),
            ),
            TaskCommandHandler());
        expect(r, isA<CommandFailure>(), reason: '$bad');
      }
    });

    test('a damaged stored value reads leniently', () async {
      final t = ok(await tasks.create('x'));
      final good = fake('b');
      await db.customUpdate('UPDATE tasks SET files = ? WHERE id = ?',
          variables: [
            Variable(jsonEncode([good.toJson(), good.toJson(), {'hash': 'x'}, {'hash': 'md5:1', 'name': 'a', 'size': 1, 'mime': 'x/y'}, 'z'])),
            Variable(t)
          ],
          updates: {db.tasks});
      expect((await view(t)).files, [good]);
    });

    test('deleting it for good blanks its files', () async {
      final t = ok(await tasks.create('x'));
      ok(await tasks.setFiles(t, [await keep('a')]));
      ok(await tasks.trash(t));
      ok(await shelf.purge(ShelfKind.task, t));
      expect((await (db.select(db.tasks)..where((x) => x.id.equals(t))).getSingle()).files, isNull);
    });
  });

  group('an event', () {
    test('created and changed with its files', () async {
      final slides = await keep('slides', name: 'slides.pdf', mime: 'application/pdf');
      final e = ok(await events.create(EventInput(title: 'Lecture', start: at(9), end: at(10), files: [slides])));
      expect((await events.details(e))!.input.files, [slides]);
      final photo = await keep('board', name: 'board.png', mime: 'image/png');
      ok(await events.update(e, EventInput(title: 'Lecture', start: at(9), end: at(10), files: [slides, photo])));
      expect((await events.details(e))!.input.files, [slides, photo]);
      final r = await events.update(e, EventInput(title: 'Lecture', start: at(9), files: [fake('c', name: '')]));
      expect((r as CommandFailure).kind, CommandFailureKind.validationFailed);
    });

    test('deleting it for good blanks its files', () async {
      final e = ok(await events.create(EventInput(title: 'x', start: at(9), files: [await keep('a')])));
      ok(await events.trash(e));
      ok(await shelf.purge(ShelfKind.event, e));
      expect((await (db.select(db.events)..where((x) => x.id.equals(e))).getSingle()).files, isNull);
    });
  });

  test('the sweep keeps the files tasks and events name, also in the trash, and removes the others', () async {
    final onTask = await keep('task file');
    final onEvent = await keep('event file');
    final loose = await keep('nobody\'s');
    final t = ok(await tasks.create('x'));
    ok(await tasks.setFiles(t, [onTask]));
    ok(await tasks.trash(t)); // in the trash: it may come back with its file
    ok(await events.create(EventInput(title: 'e', start: at(9), files: [onEvent])));
    now = now.add(const Duration(days: 2));
    expect(await store.sweep(), 1);
    expect(await store.availability(onTask.hash), AttachmentAvailability.here);
    expect(await store.availability(onEvent.hash), AttachmentAvailability.here);
    expect(await store.availability(loose.hash), AttachmentAvailability.elsewhere);
  });

  group('export', () {
    test('keeps them; a file of schema 23 reads with none', () async {
      final f = fake('d');
      final t = ok(await tasks.create('x'));
      ok(await tasks.setFiles(t, [f]));
      ok(await events.create(EventInput(title: 'e', start: at(9), files: [f])));
      final text = await ProfileExport.build(db);
      final parsed = ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(decodeItemFiles(parsed.records['task']!.single['files']), [f]);
      expect(decodeItemFiles(parsed.records['event']!.single['files']), [f]);

      final old = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      for (final key in ['tasks', 'events']) {
        for (final r in (old[key] as List).cast<Map>()) {
          r.remove('files');
        }
      }
      final back = ProfileExport.parse(ProfileExport.seal(old, schemaVersion: 23), currentSchemaVersion: AppDatabase.currentSchemaVersion);
      expect(back.records['task']!.single['files'], isNull);
      expect(back.records['event']!.single['files'], isNull);
    });

    test('an oversized value is refused', () async {
      ok(await tasks.create('x'));
      final text = await ProfileExport.build(db);
      final payload = ((jsonDecode(text) as Map)['payload'] as Map).cast<String, Object?>();
      ((payload['tasks'] as List).single as Map)['files'] = 'x' * (maxStoredFilesLength + 1);
      final env = ProfileExport.seal(payload, schemaVersion: AppDatabase.currentSchemaVersion);
      expect(() => ProfileExport.parse(env, currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
    });
  });

  group('merge', () {
    String list(List<AttachmentRef> f) => encodeItemFiles(f)!;
    final a = fake('a'), b = fake('b'), c = fake('c');

    test('added on either side stays; removed on either side goes', () {
      expect(decodeItemFiles(mergeItemFiles(list([a]), list([a, b]), list([a, c]))), [a, b, c]);
      expect(decodeItemFiles(mergeItemFiles(list([a, b]), list([a]), list([a, b, c]))), [a, c]);
      expect(mergeItemFiles(list([a]), null, list([a])), isNull);
      expect(decodeItemFiles(mergeItemFiles(null, list([a]), list([b]))), [a, b]);
    });

    test('in a task and an event record', () {
      for (final kind in ['task', 'event']) {
        final base = {'id': 'x', 'version': 1, 'updatedAt': 1, 'title': 'x', 'files': list([a])};
        final local = {...base, 'version': 2, 'updatedAt': 2, 'files': list([a, b])};
        final remote = {...base, 'version': 3, 'updatedAt': 3, 'files': list([a, c])};
        final m = mergeRecord(kind, base, local, remote, localDevice: 'a', remoteDevice: 'b');
        expect(decodeItemFiles(m.row['files']), [a, c, b], reason: kind);
        expect(m.reviews, isEmpty);
      }
    });
  });
}
