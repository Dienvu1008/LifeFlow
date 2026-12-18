// P05a T9 (ADR-0074; p05-plan.md C11, GS-20): documents and all their
// revisions in the export; a `.zip` with the files beside the JSON when
// documents have files on this device; a plain JSON file otherwise.
//   round trip   a clean install gets the documents, their history, their
//                links and their files (kept encrypted with its own key)
//   same device  a file lost here comes back from the .zip
//   untrusted    only our names; each file checked against its hash; stored
//                entries only (no zip bomb); the JSON's own checks as ever
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:archive/archive.dart';
import 'package:foundation/foundation.dart' show LocalDate, TimeOfDayValue;
import 'package:infrastructure/infrastructure.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:test/test.dart';

import 'profile_harness.dart';

void main() {
  late Directory base;
  late MemoryKeys keys;
  late ProfileDirectory dir;
  late TestHost host;
  late DriftDataTransferService transfer;
  late String profileId;
  final cleanups = <Future<void> Function()>[];

  setUp(() async {
    base = Directory.systemTemp.createTempSync('lifeflow_zip_');
    keys = MemoryKeys();
    dir = await openDirectory(base, keys);
    host = TestHost(dir);
    await host.openActive();
    transfer = DriftDataTransferService(host.db, dir, clock: () => DateTime.utc(2026, 11, 7, 9));
    profileId = host.currentId!;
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

  String ok(CommandResult r) {
    expect(r, isA<CommandOk>(), reason: '$r');
    return (r as CommandOk).entityId;
  }

  DriftAttachmentService filesOf(ProfileDirectory d, String id, [AppDatabase? db]) =>
      DriftAttachmentService(db, folder: d.attachmentsDir(id), keys: d.attachmentKeys(id));

  final photo = Uint8List.fromList(utf8.encode('ảnh bảng trắng ' * 50));
  final pdf = Uint8List.fromList(List.generate(3000, (i) => i % 251));

  /// A document with a picture, an older version with a PDF (only in its
  /// history), a subdocument, a link to a task; and a file not on this device.
  Future<({String doc, String sub, AttachmentRef photo, AttachmentRef pdf, AttachmentRef elsewhere})> seed() async {
    final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
    final docs = DriftDocumentService(host.db, gw, deviceId: 'windows');
    final files = filesOf(dir, profileId, host.db);
    final p = (await files.add(photo, name: 'bảng.png', mime: 'image/png')).ref!;
    final f = (await files.add(pdf, name: 'biên bản.pdf', mime: 'application/pdf')).ref!;
    final elsewhere = AttachmentRef(hash: attachmentHashOf(utf8.encode('on the phone')), name: 'xa.jpg', size: 12, mime: 'image/jpeg');
    DocBlock fileBlock(String id, AttachmentRef r) => DocBlock(id, BlockType.attachment, attachment: r);
    final doc = ok(await docs.create('Họp'));
    ok(await docs.save(doc, title: 'Họp', body: DocumentBody([fileBlock('f', f)])));
    ok(await docs.save(doc,
        title: 'Họp',
        body: DocumentBody([
          DocBlock('a', BlockType.paragraph, runs: [TextRun('Xem ảnh')]),
          fileBlock('p', p),
          fileBlock('x', elsewhere),
        ])));
    final sub = ok(await docs.create('Chi tiết', parentId: doc));
    final t = ok(await DriftTaskService(host.db, gw).create('Gửi biên bản'));
    ok(await docs.link(doc, DocumentItemType.task, t));
    return (doc: doc, sub: sub, photo: p, pdf: f, elsewhere: elsewhere);
  }

  Future<Map<String, List<String>>> documentRows(AppDatabase db) async {
    List<String> j(Iterable<Map<String, dynamic>> rows) => rows.map(jsonEncode).toList()..sort();
    return {
      'documents': j((await db.select(db.documents).get()).map((r) => r.toJson())),
      'revisions': j((await db.select(db.documentRevisions).get()).map((r) => r.toJson())),
      'links': j((await db.select(db.documentLinks).get()).map((r) => r.toJson())),
    };
  }

  Future<ProfileDirectory> cleanInstall(MemoryKeys k) async {
    final b = Directory.systemTemp.createTempSync('lifeflow_zip_clean_');
    final d = await openDirectory(b, k);
    cleanups.add(() async {
      await d.close();
      if (b.existsSync()) b.deleteSync(recursive: true);
    });
    return d;
  }

  test('GS-20 with documents: the .zip carries the history and the files; a clean install gets them all', () async {
    final s = await seed();
    final before = await documentRows(host.db);
    final file = await transfer.exportActiveProfile();
    expect(file.suggestedName, endsWith('.lifeflow.zip'));
    expect(file.fileCount, 2, reason: 'the picture and the PDF only in the history; not the file from elsewhere');
    expect(isZipArchive(file.archive!), isTrue);
    final names = [for (final f in ZipDecoder().decodeBytes(file.archive!).files) f.name]..sort();
    expect(names, [
      ...[for (final h in [s.photo.hash, s.pdf.hash]) 'attachments/${h.substring(7)}']..sort(),
      'lifeflow-export.json',
    ]..sort());
    expect(ProfileExport.parse(file.contents, currentSchemaVersion: AppDatabase.currentSchemaVersion).records['documentRevision'],
        hasLength(4), reason: 'every revision (C11)');

    final cleanKeys = MemoryKeys();
    final clean = await cleanInstall(cleanKeys);
    final h = TestHost(clean);
    await h.openActive();
    cleanups.add(h.close);
    final r = await DriftDataTransferService(h.db, clean).restoreFile(file.archive!);
    expect(r, isA<Restored>(), reason: '$r');
    final store = await clean.openProfile(profileId);
    cleanups.add(store.db.close);
    expect(await documentRows(store.db), before);

    final there = filesOf(clean, profileId);
    expect((await there.open(s.photo.hash)).bytes, photo);
    expect((await there.open(s.pdf.hash)).bytes, pdf);
    expect(await there.availability(s.elsewhere.hash), AttachmentAvailability.elsewhere);
    expect(cleanKeys.values.containsKey(ProfileDirectory.attachmentKeyName(profileId)), isTrue,
        reason: 'kept with the clean install\'s own key');
    for (final f in clean.attachmentsDir(profileId).listSync().whereType<File>()) {
      expect(utf8.decode(f.readAsBytesSync(), allowMalformed: true), isNot(contains('bảng trắng')));
    }
    expect(await store.db.searchDocumentIds((await ProfileStore(store.db).personalWorkspaceId())!, 'xem ảnh'), [s.doc]);
  });

  // S5-2 (ADR-0150): a sketch's files go in the .zip, and come back on a clean install.
  test('S5-2: the .zip carries every file of a sketch (its revisions\' too); a clean install gets the sketch back and opens it', () async {
    final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
    final sketches = DriftSketchService(host.db, gw, files: filesOf(dir, profileId, host.db), deviceId: 'windows');
    final id = ok(await sketches.create('Floor plan'));
    final when = DateTime.utc(2026, 12, 16, 9);
    Uint8List drawing(int shapes) {
      final ids = [for (var i = 0; i < shapes; i++) 's$i'];
      final scene = se.Scene(
        layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: ids)],
        elements: {for (final e in ids) e: se.ShapeElement(id: e, kind: se.ShapeKind.rectangle, width: 5, height: 5)},
      );
      return se.encodeDocumentBinaryWithReport(se.SketchDocument(id: id, title: 'x', createdAt: when, updatedAt: when, scene: scene), embedAssets: false).$1;
    }

    ok(await sketches.save(id, drawing(2)));
    ok(await sketches.save(id, drawing(3)));
    // S5-3d: an image, kept in the store under its own id and named by the revision.
    final photo = Uint8List(33)
      ..setAll(0, [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0, 0, 0, 13, 0x49, 0x48, 0x44, 0x52, 0, 0, 0, 7, 0, 0, 0, 5, 8]);
    final asset = se.importImage(photo).asset!;
    final withImage = se.SketchDocument(
      id: id,
      title: 'x',
      createdAt: when,
      updatedAt: when,
      scene: se.Scene(
        layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: const ['i1'])],
        elements: {'i1': se.ImageElement(id: 'i1', asset: asset.ref, width: 7, height: 5)},
      ),
      assets: se.AssetStore.empty.put(asset),
    );
    ok(await sketches.save(id, se.encodeDocumentBinaryWithReport(withImage, embedAssets: false).$1, assets: [asset.ref.id], newAssets: {asset.ref.id: photo}));
    final hashes = {for (final r in await host.db.select(host.db.sketchRevisions).get()) r.skch};
    expect(hashes, hasLength(4), reason: 'the first drawing and three saves');
    final file = await transfer.exportActiveProfile();
    expect(file.fileCount, 5, reason: 'four sketch files and the image');
    final names = [for (final f in ZipDecoder().decodeBytes(file.archive!).files) f.name]..sort();
    expect(names, [...[for (final h in [...hashes, asset.ref.id]) 'attachments/${h.substring(7)}']..sort(), 'lifeflow-export.json']..sort());
    final cleanKeys = MemoryKeys();
    final clean = await cleanInstall(cleanKeys);
    final h = TestHost(clean);
    await h.openActive();
    cleanups.add(h.close);
    final r = await DriftDataTransferService(h.db, clean).restoreFile(file.archive!);
    expect(r, isA<Restored>(), reason: '$r');
    final store = await clean.openProfile(profileId);
    cleanups.add(store.db.close);
    expect([for (final x in await store.db.select(store.db.sketchRevisions).get()) x.skch].toSet(), hashes);
    final there = DriftSketchService(store.db, DriftCommandGateway(store.db, WorkspaceOwnerAuthorization(store.db)), files: filesOf(clean, profileId));
    final opened = (await there.sketch(id))!;
    expect((opened.title, opened.version, opened.file), ('Floor plan', 4, AttachmentAvailability.here));
    expect(se.decodeDocumentBinary(opened.bytes!).scene.elements, hasLength(1));
    expect((await there.images([asset.ref.id]))[asset.ref.id], orderedEquals(photo), reason: 'the image came back with the sketch');
    expect((await there.revisions(id)).map((x) => x.sketchVersion), [4, 3, 2, 1]);
  });
  test('the largest export file a restore picks is 2 GB, on every platform; above 100 MB an export asks first (ADR-0156)', () {
    expect(maxExportFileBytes, 2 * 1024 * 1024 * 1024);
    expect(exportWarnBytes, 100 * 1024 * 1024);
    expect(maxAttachmentBytes, 25 * 1024 * 1024, reason: 'one file of a document is still at most 25 MB');
  });

  // S5-3f (ADR-0156): the .zip on disk, one file at a time.
  group('the .zip on disk', () {
    /// [n] files of [size] bytes each, kept in the store and named by one document.
    Future<List<AttachmentRef>> manyFiles(int n, int size) async {
      final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
      final docs = DriftDocumentService(host.db, gw, deviceId: 'windows');
      final files = filesOf(dir, profileId, host.db);
      final refs = <AttachmentRef>[];
      for (var i = 0; i < n; i++) {
        final b = Uint8List(size)..fillRange(0, size, i % 256);
        b[0] = i ~/ 256;
        refs.add((await files.add(b, name: 'f$i.bin', mime: 'application/octet-stream')).ref!);
      }
      final doc = ok(await docs.create('Files'));
      ok(await docs.save(doc, title: 'Files', body: DocumentBody([for (final (i, r) in refs.indexed) DocBlock('b$i', BlockType.attachment, attachment: r)])));
      return refs;
    }

    test('the export is a file in the app\'s exports folder; its size is said; discard removes it', () async {
      await seed();
      final file = await transfer.exportActiveProfile();
      final path = file.archivePath!;
      expect(File(path).parent.path, '${dir.baseDir.path}${Platform.pathSeparator}exports');
      expect(file.archiveBytes, File(path).lengthSync());
      expect(isZipFile(path), isTrue);
      await transfer.discardExport(file);
      expect(File(path).existsSync(), isFalse);
      // A JSON export and a path outside the folder are left alone.
      final outside = File('${base.path}${Platform.pathSeparator}mine.zip')..writeAsBytesSync([1]);
      await transfer.discardExport(ExportFile(suggestedName: 'x', contents: '', taskCount: 0, archivePath: outside.path));
      expect(outside.existsSync(), isTrue, reason: 'only the exports folder is ever cleaned');
    });

    test('what an interrupted export left is removed by the next one', () async {
      await seed();
      final exports = Directory('${dir.baseDir.path}${Platform.pathSeparator}exports')..createSync(recursive: true);
      final stale = File('${exports.path}${Platform.pathSeparator}old.zip')..writeAsBytesSync([1, 2, 3]);
      final file = await transfer.exportActiveProfile();
      expect(stale.existsSync(), isFalse);
      expect(exports.listSync().map((e) => e.path), [file.archivePath]);
    });

    test('restored from the file on disk, every file and the data come back; inspect reads it the same', () async {
      final s = await seed();
      final before = await documentRows(host.db);
      final file = await transfer.exportActiveProfile();
      final clean = await cleanInstall(MemoryKeys());
      final h = TestHost(clean);
      await h.openActive();
      cleanups.add(h.close);
      final there = DriftDataTransferService(h.db, clean);
      expect(await there.inspectPath(file.archivePath!), isA<RestoreAsNewProfile>());
      expect(await there.restorePath(file.archivePath!), isA<Restored>());
      final store = await clean.openProfile(profileId);
      cleanups.add(store.db.close);
      expect(await documentRows(store.db), before);
      expect((await filesOf(clean, profileId, store.db).open(s.photo.hash)).bytes, orderedEquals(photo));
      expect((await filesOf(clean, profileId, store.db).open(s.pdf.hash)).bytes, orderedEquals(pdf));
    });

    test('a plain JSON export is read from its path too; a missing path is not an export', () async {
      final text = (await transfer.exportActiveProfile()).contents;
      final p = File('${base.path}${Platform.pathSeparator}e.json')..writeAsStringSync(text);
      expect(await transfer.inspectPath(p.path), isA<RestoreIdentical>());
      final missing = await transfer.inspectPath('${base.path}${Platform.pathSeparator}nope.zip');
      expect((missing as RestoreRejected).kind, RestoreRejection.notAnExport);
      expect(await transfer.restorePath('${base.path}${Platform.pathSeparator}nope.zip'), isA<RestoreRejected>());
    });

    test('many files: written and read one at a time, in order; the estimate is close to the file', () async {
      final refs = await manyFiles(40, 256 * 1024);
      final estimate = await transfer.estimateExport();
      final file = await transfer.exportActiveProfile();
      expect(file.fileCount, 40);
      expect(estimate, greaterThanOrEqualTo(file.archiveBytes), reason: 'never below the file: $estimate vs ${file.archiveBytes}');
      expect(estimate - file.archiveBytes, lessThan(file.archiveBytes ~/ 50), reason: 'within 2 %');
      expect(estimate, greaterThanOrEqualTo(40 * 256 * 1024));
      final src = ExportSource.openPath(file.archivePath!);
      addTearDown(src.close);
      expect(src.hashes.toSet(), {for (final r in refs) r.hash});
      // The next file is read only after the last one was used.
      final seen = <String>[];
      var busy = false;
      await src.forEachFile((h, b) async {
        expect(busy, isFalse, reason: 'one at a time');
        busy = true;
        expect(b.length, 256 * 1024);
        await Future<void>.delayed(Duration.zero);
        seen.add(h);
        busy = false;
      });
      expect(seen, hasLength(40));
      // Read twice from the same source (inspect, then restore).
      var again = 0;
      await src.forEachFile((_, __) async => again++);
      expect(again, 40);
    });

    test('a file on disk damaged in the middle: inspect says so before any choice, and a restore into a clean install leaves nothing', () async {
      await manyFiles(5, 4096);
      final file = await transfer.exportActiveProfile();
      final bytes = File(file.archivePath!).readAsBytesSync();
      // Flip a byte inside the third file's content (stored, so its bytes are as they are).
      final a = ZipDecoder().decodeBytes(bytes);
      final third = a.files.where((f) => f.name.startsWith('attachments/')).elementAt(2).readBytes()!;
      final at = _indexOf(bytes, third.sublist(0, 64));
      expect(at, greaterThan(0));
      bytes[at + 100] ^= 0xFF;
      final damaged = File('${base.path}${Platform.pathSeparator}damaged.zip')..writeAsBytesSync(bytes);
      final clean = await cleanInstall(MemoryKeys());
      final h = TestHost(clean);
      await h.openActive();
      cleanups.add(h.close);
      final there = DriftDataTransferService(h.db, clean);
      final p = await there.inspectPath(damaged.path);
      expect((p as RestoreRejected).kind, RestoreRejection.corrupted);
      final r = await there.restorePath(damaged.path);
      expect((r as RestoreRejected).kind, RestoreRejection.corrupted);
      expect(clean.attachmentsDir(profileId).existsSync(), isFalse, reason: 'the new profile\'s folder is removed');
      expect(await clean.attachmentKeys(profileId).read(), isNull, reason: 'and its key');
      expect((await clean.list()).map((e) => e.id), isNot(contains(profileId)));
    });

    test('a JSON export is read up to its limit, and refused one byte above it', () async {
      final text = (await transfer.exportActiveProfile()).contents;
      // The same export with spaces after it, up to the limit (JSON allows them).
      final pad = maxExportBytes - utf8.encode(text).length;
      final at = File('${base.path}${Platform.pathSeparator}at.json')..writeAsStringSync(text + ' ' * pad);
      expect(at.lengthSync(), maxExportBytes);
      expect(await transfer.inspectPath(at.path), isA<RestoreIdentical>(), reason: 'at the limit it is read');
      final over = File('${base.path}${Platform.pathSeparator}over.json')..writeAsStringSync('$text${' ' * (pad + 1)}');
      final r = await transfer.inspectPath(over.path);
      expect((r as RestoreRejected).kind, RestoreRejection.notAnExport, reason: 'one byte above, refused before it is read');
    });
    test('an export whose write fails leaves no file behind', () async {
      final p = '${base.path}${Platform.pathSeparator}w.zip';
      await expectLater(
          writeExportArchive(p, '{}', ['sha256:${'a' * 64}'], (_) async => throw const FileSystemException('disk full')),
          throwsA(isA<FileSystemException>()));
      expect(File(p).existsSync(), isFalse);
      // A file that is no longer here is left out, not an error, and the next ones are still written.
      final kept = Uint8List.fromList([7, 7, 7]);
      final hk = attachmentHashOf(kept);
      final gone = 'sha256:${'0' * 64}';
      expect(gone.compareTo(hk), lessThan(0), reason: 'the missing one comes first');
      expect(await writeExportArchive(p, '{}', [hk, gone], (h) async => h == hk ? kept : null), 1);
      final s1 = ExportSource.openPath(p);
      expect(s1.hashes, [hk]);
      s1.close();
      expect(await writeExportArchive(p, '{}', ['sha256:${'a' * 64}'], (_) async => null), 0);
      final s = ExportSource.openPath(p);
      expect(s.fileCount, 0);
      s.close();
    });

    test('an entry that says it is larger than a file can be is refused before it is read', () async {
      final big = Uint8List(maxAttachmentBytes + 1);
      final name = 'attachments/${attachmentHashOf(big).substring(7)}';
      final json = utf8.encode((await transfer.exportActiveProfile()).contents);
      final a = Archive()
        ..addFile(ArchiveFile.noCompress('lifeflow-export.json', json.length, json))
        ..addFile(ArchiveFile.noCompress(name, big.length, big));
      final p = File('${base.path}${Platform.pathSeparator}big.zip')..writeAsBytesSync(ZipEncoder().encodeBytes(a));
      final r = await transfer.inspectPath(p.path);
      expect((r as RestoreRejected).kind, RestoreRejection.notAnExport, reason: 'by its declared size, not after reading it (that would say "damaged")');
    });
    test('sizeOf: the content\'s size without reading it; null when not here', () async {
      final files = filesOf(dir, profileId, host.db);
      final r = (await files.add(pdf, name: 'a.pdf', mime: 'application/pdf')).ref!;
      expect(await files.sizeOf(r.hash), pdf.length);
      expect(await files.sizeOf(attachmentHashOf([1, 2, 3])), isNull);
    });
  });
  // S5-3 (ADR-0151): the files first, the data after.
  group('a restore keeps the files before it writes the data', () {
    test('a file that cannot be kept stops a restore into a clean install: no profile, no folder, no key', () async {
      await seed();
      final file = await transfer.exportActiveProfile();
      final cleanKeys = MemoryKeys();
      final clean = await cleanInstall(cleanKeys);
      final before = [for (final p in await clean.list()) p.id];
      // The folder of the files cannot be made: a plain file is where it goes.
      clean.attachmentsDir(profileId).parent.createSync(recursive: true);
      File(clean.attachmentsDir(profileId).path).writeAsStringSync('in the way');
      final h = TestHost(clean);
      await h.openActive();
      cleanups.add(h.close);
      final r = await DriftDataTransferService(h.db, clean).restoreFile(file.archive!);
      expect(r, isA<RestoreRejected>(), reason: '$r');
      expect((r as RestoreRejected).kind, RestoreRejection.storage);
      expect(r.message, contains('Nothing was changed'));
      expect([for (final p in await clean.list()) p.id], before, reason: 'no profile was made');
      expect(cleanKeys.values.containsKey(ProfileDirectory.attachmentKeyName(profileId)), isFalse, reason: 'no key was left');
    });

    test('into the open profile: a file that cannot be kept changes nothing; the data comes only with the files', () async {
      final s = await seed();
      final file = await transfer.exportActiveProfile();
      final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
      // A document made after the export: an overwrite would remove it.
      final later = ok(await DriftDocumentService(host.db, gw).create('After the export'));
      final before = await documentRows(host.db);
      // Another file arrives in the archive that the device cannot keep: the folder is a file.
      final folder = dir.attachmentsDir(profileId);
      final saved = folder.existsSync() ? folder.renameSync('${folder.path}.moved') : null;
      File(folder.path).writeAsStringSync('in the way');
      final r = await transfer.restoreFile(file.archive!, choice: const RestoreChoice.overwrite());
      File(folder.path).deleteSync();
      saved?.renameSync(folder.path);
      expect(r, isA<RestoreRejected>(), reason: '$r');
      expect(await documentRows(host.db), before, reason: 'the data was not touched');
      expect((await DriftDocumentQueries(host.db).document(later)), isNotNull);
      // With room again, the same file restores, and its files are there.
      final again = await transfer.restoreFile(file.archive!, choice: const RestoreChoice.overwrite());
      expect(again, isA<RestoredInto>(), reason: '$again');
      expect((await filesOf(dir, profileId).open(s.photo.hash)).bytes, photo);
    });

    test('the choice is asked for before any file is written', () async {
      await seed();
      final file = await transfer.exportActiveProfile();
      final folder = dir.attachmentsDir(profileId);
      if (folder.existsSync()) folder.deleteSync(recursive: true);
      final r = await transfer.restoreFile(file.archive!);
      expect(r, isA<RestoreRejected>(), reason: 'into the open profile needs a choice');
      expect(folder.existsSync(), isFalse, reason: 'nothing written yet');
    });

    test('a data restore that fails after the files went in takes a new profile\'s folder and key away again', () async {
      await seed();
      final file = await transfer.exportActiveProfile();
      final cleanKeys = MemoryKeys();
      final clean = await cleanInstall(cleanKeys);
      final h = TestHost(clean);
      await h.openActive();
      cleanups.add(h.close);
      // The profile's database file is already there (not in the registry): making the profile fails.
      File(clean.profileFile(profileId).path).writeAsStringSync('in the way');
      final r = await DriftDataTransferService(h.db, clean).restoreFile(file.archive!);
      expect(r, isA<RestoreRejected>(), reason: '$r');
      expect(clean.attachmentsDir(profileId).existsSync(), isFalse, reason: 'the folder made for it is gone');
      expect(cleanKeys.values.containsKey(ProfileDirectory.attachmentKeyName(profileId)), isFalse, reason: 'and its key');
    });
  });
  test('UX7: the .zip carries the files of tasks and events; a clean install gets them', () async {
    final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
    final files = filesOf(dir, profileId, host.db);
    final p = (await files.add(photo, name: 'hộ chiếu.png', mime: 'image/png')).ref!;
    final f = (await files.add(pdf, name: 'slides.pdf', mime: 'application/pdf')).ref!;
    final t = ok(await DriftTaskService(host.db, gw).create('Visa'));
    ok(await DriftTaskService(host.db, gw).setFiles(t, [p]));
    final day = LocalDate(2026, 12, 7);
    ok(await DriftEventService(host.db, gw).create(EventInput(
        title: 'Lecture', start: SchedulePointInput.at(day, TimeOfDayValue(9, 0), 'Asia/Ho_Chi_Minh'), files: [f])));
    final file = await transfer.exportActiveProfile();
    expect(file.fileCount, 2);
    final clean = await cleanInstall(MemoryKeys());
    final h = TestHost(clean);
    await h.openActive();
    cleanups.add(h.close);
    expect(await DriftDataTransferService(h.db, clean).restoreFile(file.archive!), isA<Restored>());
    final there = filesOf(clean, profileId);
    expect((await there.open(p.hash)).bytes, photo);
    expect((await there.open(f.hash)).bytes, pdf);
  });

  test('without files on this device the export stays a plain JSON file, read as before', () async {
    final gw = DriftCommandGateway(host.db, WorkspaceOwnerAuthorization(host.db));
    final docs = DriftDocumentService(host.db, gw);
    final d = ok(await docs.create('Chỉ chữ'));
    ok(await docs.save(d,
        title: 'Chỉ chữ',
        body: DocumentBody([
          DocBlock('x', BlockType.attachment,
              attachment: AttachmentRef(hash: attachmentHashOf([9]), name: 'xa.png', size: 1, mime: 'image/png')),
        ])));
    final file = await transfer.exportActiveProfile();
    expect((file.archive, file.fileCount, file.suggestedName), (null, 0, 'lifeflow-profile-2026-11-07.lifeflow.json'));
    final clean = await cleanInstall(MemoryKeys());
    final h = TestHost(clean);
    await h.openActive();
    cleanups.add(h.close);
    expect(await DriftDataTransferService(h.db, clean).restoreFile(Uint8List.fromList(utf8.encode(file.contents))),
        isA<Restored>());
  });

  test('on the same device: a file lost here comes back from the .zip', () async {
    final s = await seed();
    final file = await transfer.exportActiveProfile();
    dir.attachmentsDir(profileId).deleteSync(recursive: true);
    expect(await filesOf(dir, profileId).availability(s.photo.hash), AttachmentAvailability.elsewhere);
    expect(await transfer.inspectFile(file.archive!), isA<RestoreIdentical>());
    final r = await transfer.restoreFile(file.archive!, choice: const RestoreChoice.overwrite());
    expect(r, isA<RestoredInto>(), reason: '$r');
    expect((await filesOf(dir, profileId).open(s.photo.hash)).bytes, photo);
  });

  group('the .zip is untrusted (SR-14)', () {
    late ExportFile good;
    setUp(() async {
      await seed();
      good = await transfer.exportActiveProfile();
    });

    Uint8List rezip(void Function(Archive a) change) {
      final a = Archive();
      for (final f in ZipDecoder().decodeBytes(good.archive!).files) {
        final b = f.readBytes()!;
        a.addFile(ArchiveFile.noCompress(f.name, b.length, b));
      }
      change(a);
      return ZipEncoder().encodeBytes(a);
    }

    Future<RestoreRejection?> rejected(Uint8List bytes) async {
      final p = await transfer.inspectFile(bytes);
      final r = await transfer.restoreFile(bytes, choice: const RestoreChoice.overwrite());
      expect(r.runtimeType == RestoreRejected, p is RestoreRejected, reason: 'inspect and restore agree');
      return r is RestoreRejected ? r.kind : null;
    }

    test('a file that is not its hash, a forged export inside, no export inside, garbage', () async {
      final someHash = good.archive == null ? '' : ZipDecoder().decodeBytes(good.archive!).files.firstWhere((f) => f.name.startsWith('attachments/')).name;
      expect(
          await rejected(rezip((a) {
            final b = Uint8List.fromList([1, 2, 3]);
            a.addFile(ArchiveFile.noCompress(someHash, b.length, b));
          })),
          RestoreRejection.corrupted,
          reason: 'its bytes do not match its name');
      expect(
          await rejected(rezip((a) {
            final t = utf8.encode(good.contents.replaceFirst('Họp', 'Giả'));
            a.addFile(ArchiveFile.noCompress('lifeflow-export.json', t.length, t));
          })),
          isNotNull,
          reason: 'the JSON keeps its checksum');
      final noJson = Archive();
      final b = Uint8List.fromList([1]);
      noJson.addFile(ArchiveFile.noCompress('attachments/${attachmentHashOf(b).substring(7)}', b.length, b));
      expect(await rejected(ZipEncoder().encodeBytes(noJson)), RestoreRejection.notAnExport);
      expect(await rejected(Uint8List.fromList([0x50, 0x4b, 0x03, 0x04, 1, 2, 3])), RestoreRejection.notAnExport);
    });

    test('only stored entries are read (no zip bomb); entries that are not ours are ignored', () async {
      final compressed = Archive();
      for (final f in ZipDecoder().decodeBytes(good.archive!).files) {
        compressed.addFile(ArchiveFile.bytes(f.name, f.readBytes()!));
      }
      expect(await rejected(ZipEncoder().encodeBytes(compressed)), RestoreRejection.notAnExport);
      expect(
          await rejected(rezip((a) {
            final t = utf8.encode('hello');
            a.addFile(ArchiveFile.noCompress('../../evil.txt', t.length, t));
            a.addFile(ArchiveFile.noCompress('attachments/not-a-hash', t.length, t));
          })),
          isNull,
          reason: 'ignored, never written anywhere');
      expect(base.parent.listSync().whereType<File>().where((f) => f.path.endsWith('evil.txt')), isEmpty);
    });
  });
}

/// S5-3f: the export's .zip is a file on disk; the tests read it whole.
extension on ExportFile {
  Uint8List? get archive => archivePath == null ? null : File(archivePath!).readAsBytesSync();
}

/// Where [needle] first is in [hay], or -1.
int _indexOf(List<int> hay, List<int> needle) {
  outer:
  for (var i = 0; i + needle.length <= hay.length; i++) {
    for (var j = 0; j < needle.length; j++) {
      if (hay[i + j] != needle[j]) continue outer;
    }
    return i;
  }
  return -1;
}
