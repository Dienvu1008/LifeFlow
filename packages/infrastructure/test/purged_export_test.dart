// A profile with something deleted for good is exported and restored.
// Deleting for good leaves a tombstone: the row stays (so the delete syncs
// and is never undone by an old copy), its content blanked and `purgedAt`
// set. The export carries it; a restore must take it as it is, not refuse it
// as a row no command could write. Found in S5-4a: every document deleted for
// good made its profile's export one that could not be restored.
import 'dart:io';
import 'package:application/application.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';
import 'profile_harness.dart';

String ok(CommandResult r) {
  expect(r, isA<CommandOk>(), reason: r is CommandFailure ? '${r.kind}: ${r.reason}' : '$r');
  return (r as CommandOk).entityId;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory base;
  late ProfileDirectory dir;
  late TestHost host;
  late AppDatabase db;
  late DriftCommandGateway gw;
  late DriftShelfService shelf;
  late DriftDocumentService docs;
  final cleanups = <Future<void> Function()>[];

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_purged_');
    dir = await openDirectory(base, MemoryKeys());
    host = TestHost(dir);
    await host.openActive();
    db = host.db;
    gw = DriftCommandGateway(db, WorkspaceOwnerAuthorization(db));
    shelf = DriftShelfService(db, gw);
    docs = DriftDocumentService(db, gw, deviceId: 'w');
  });
  tearDown(() async {
    for (final c in cleanups.reversed) {
      await c();
    }
    cleanups.clear();
    await host.close();
    await dir.close();
    if (base.existsSync()) base.deleteSync(recursive: true);
  });

  /// The export restores into a clean install, and every row comes back as
  /// it was: the tombstones too, still blank and marked purged.
  Future<void> exportRestores() async {
    final file = await DriftDataTransferService(db, dir).exportActiveProfile();
    final b = Directory.systemTemp.createTempSync('lifeflow_purged_clean_');
    final clean = await openDirectory(b, MemoryKeys());
    cleanups.add(() async {
      await clean.close();
      if (b.existsSync()) b.deleteSync(recursive: true);
    });
    final h = TestHost(clean);
    await h.openActive();
    cleanups.add(h.close);
    final r = await DriftDataTransferService(h.db, clean).restore(file.contents);
    expect(r, isA<Restored>(), reason: '$r');
    final store = await clean.openProfile(host.currentId!);
    cleanups.add(store.db.close);
    for (final kind in recordKinds) {
      final mine = {for (final row in await kind.readAll(db)) row['id']: row};
      final there = {for (final row in await kind.readAll(store.db)) row['id']: row};
      expect(there.keys.toSet(), mine.keys.toSet(), reason: kind.name);
      for (final id in mine.keys) {
        expect(there[id]!['purgedAt'], mine[id]!['purgedAt'], reason: '${kind.name} $id');
        expect(there[id]!['title'], mine[id]!['title'], reason: '${kind.name} $id');
      }
    }
  }

  test('a text document deleted for good', () async {
    final d = ok(await docs.create('Notes'));
    ok(await docs.save(d, title: 'Notes', body: DocumentBody([DocBlock('b', BlockType.paragraph, runs: [TextRun('private')])])));
    ok(await docs.trash(d));
    ok(await shelf.purge(ShelfKind.document, d));
    await exportRestores();
  });

  test('a sketch deleted for good (its entry, its content and its revisions are tombstones)', () async {
    final files = DriftAttachmentService(db, folder: dir.attachmentsDir(host.currentId!), keys: dir.attachmentKeys(host.currentId!));
    final s = ok(await DriftSketchService(db, gw, files: files).create('Plan'));
    ok(await docs.trash(s));
    ok(await shelf.purge(ShelfKind.document, s));
    await exportRestores();
  });

  test('a task, an event, a list and a folder deleted for good', () async {
    final tasks = DriftTaskService(db, gw);
    final t = ok(await tasks.create('Call'));
    ok(await tasks.trash(t));
    ok(await shelf.purge(ShelfKind.task, t));
    final day = LocalDate(2026, 12, 20);
    final events = DriftEventService(db, gw);
    final e = ok(await events.create(EventInput(
        title: 'Dentist',
        start: SchedulePointInput.at(day, TimeOfDayValue(9, 0), 'UTC'),
        end: SchedulePointInput.at(day, TimeOfDayValue(10, 0), 'UTC'))));
    ok(await events.trash(e));
    ok(await shelf.purge(ShelfKind.event, e));
    final lists = DriftOverviewService(db, gw);
    final l = ok(await lists.createList('Old'));
    ok(await lists.trashList(l));
    ok(await shelf.purge(ShelfKind.list, l));
    final f = ok(await docs.createFolder('Old'));
    ok(await docs.trashFolder(f));
    ok(await shelf.purge(ShelfKind.folder, f));
    await exportRestores();
  });

  test('a tombstone holds nothing: a row marked purged that still has content is refused', () async {
    final d = ok(await docs.create('Notes'));
    ok(await docs.trash(d));
    ok(await shelf.purge(ShelfKind.document, d));
    final good = await ProfileExport.build(db);
    expect(() => ProfileExport.parse(good, currentSchemaVersion: AppDatabase.currentSchemaVersion), returnsNormally);
    Future<void> refused(String sql, List<Object?> args, String why) async {
      String? text;
      try {
        await db.transaction(() async {
          await db.customStatement(sql, args);
          text = await ProfileExport.build(db);
          throw _Undo();
        });
      } on _Undo {
        // the forged change is undone
      }
      expect(() => ProfileExport.parse(text!, currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()), reason: why);
    }

    await refused("UPDATE documents SET title = 'Still here' WHERE id = ?", [d], 'purged, yet with a title');
    final body = DocumentBody([DocBlock('b', BlockType.paragraph, runs: [TextRun('kept')])]).encode();
    await refused('UPDATE documents SET body = ? WHERE id = ?', [body, d], 'purged, yet with a body');
    await refused("UPDATE document_revisions SET reason = 'x' WHERE document_id = ?", [d], 'a blank revision with no known reason');
  });

  test('a sketch deleted for good whose content still names its drawing is refused', () async {
    final files = DriftAttachmentService(db, folder: dir.attachmentsDir(host.currentId!), keys: dir.attachmentKeys(host.currentId!));
    final s = ok(await DriftSketchService(db, gw, files: files).create('Plan'));
    ok(await docs.trash(s));
    ok(await shelf.purge(ShelfKind.document, s));
    await db.customStatement("UPDATE sketch_documents SET skch = ?, skch_size = 5 WHERE id = ?", ['sha256:${'a' * 64}', s]);
    final text = await ProfileExport.build(db);
    expect(() => ProfileExport.parse(text, currentSchemaVersion: AppDatabase.currentSchemaVersion), throwsA(isA<ExportRejected>()));
  });
}

/// Thrown to undo a forged change after it was checked.
class _Undo implements Exception {}
