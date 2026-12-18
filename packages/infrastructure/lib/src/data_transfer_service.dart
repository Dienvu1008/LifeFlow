// P01 T7/T7b: export / restore for the UI (UC-20a, ADR-0025).
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show relationsOf;
import 'package:drift/drift.dart' show Variable;
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import 'account_service.dart' show profileViewOf;
import 'app_database.dart';
import 'attachment_store.dart';
import 'export_archive.dart';
import 'app_service_impl.dart' show WorkspaceOwnerAuthorization;
import 'command_gateway.dart';
import 'local_store.dart' show StoreUnavailable;
import 'profile_directory.dart';
import 'profile_export.dart';
import 'profile_restore.dart';
import 'profile_store.dart';
import 'sketch_files.dart';

class DriftDataTransferService implements DataTransferService {
  /// [db] is the ACTIVE profile's store; [gateway] its command gateway.
  DriftDataTransferService(this.db, this.directory,
      {CommandGateway? gateway, DateTime Function()? clock})
      : gateway = gateway ?? DriftCommandGateway(db, WorkspaceOwnerAuthorization(db)),
        _clock = clock ?? DateTime.now;

  final AppDatabase db;
  final ProfileDirectory directory;
  final CommandGateway gateway;
  final DateTime Function() _clock;
  static const _handler = ProfileRestoreHandler();
  final _uuid = const Uuid();

  @override
  Future<ExportFile> exportActiveProfile() async {
    final profile = await ProfileStore(db).getActiveProfile();
    final now = _clock();
    final text = await ProfileExport.build(db, now: now);
    // P04b T8: the export holds the personal workspace only.
    final personal = await ProfileStore(db).personalWorkspaceId();
    final taskCount = (await (db.select(db.tasks)..where((t) => t.workspaceId.equals(personal ?? ''))).get()).length;
    final name = 'lifeflow-${_slug(profile?.displayName ?? '')}-${_date(now)}.lifeflow';
    // P05a T9 (C11, ADR-0074): the files its documents name, when they are
    // on this device, go beside it in a .zip; without any, plain JSON.
    if (profile == null) return ExportFile(suggestedName: '$name.json', contents: text, taskCount: taskCount);
    final store = _attachmentsOf(profile.profileId.value);
    final here = <String>[];
    for (final h in await _hashesNamedIn(personal)) {
      if (await store.availability(h) == AttachmentAvailability.here) here.add(h);
    }
    if (here.isEmpty) return ExportFile(suggestedName: '$name.json', contents: text, taskCount: taskCount);
    // S5-3f (ADR-0156): written to a file of the app's own folder one file at
    // a time; only one file of the store is in memory at once.
    final dir = _exportsDir()..createSync(recursive: true);
    _clearExports(dir); // what an interrupted export left
    final path = '${dir.path}${Platform.pathSeparator}${_uuid.v4()}.zip';
    final count = await writeExportArchive(path, text, here, (h) async => (await store.open(h)).bytes);
    return ExportFile(
      suggestedName: '$name.zip',
      contents: text,
      taskCount: taskCount,
      archivePath: path,
      archiveBytes: File(path).lengthSync(),
      fileCount: count,
    );
  }

  /// Where exports are written before the person saves them: the app's own
  /// folder, never a shared one (an export is the data in the clear).
  Directory _exportsDir() => Directory('${directory.baseDir.path}${Platform.pathSeparator}exports');

  void _clearExports(Directory dir) {
    if (!dir.existsSync()) return;
    for (final e in dir.listSync()) {
      try {
        e.deleteSync(recursive: true);
      } on FileSystemException {
        // in use (being saved): left for the next export
      }
    }
  }

  @override
  Future<void> discardExport(ExportFile file) async {
    final p = file.archivePath;
    if (p == null) return;
    final f = File(p);
    // Only a file of the exports folder is ever removed here.
    if (f.parent.absolute.path != _exportsDir().absolute.path) return;
    if (f.existsSync()) f.deleteSync();
  }

  @override
  Future<int> estimateExport() async {
    final profile = await ProfileStore(db).getActiveProfile();
    final text = await ProfileExport.build(db, now: _clock());
    var total = utf8.encode(text).length;
    if (profile == null) return total;
    final store = _attachmentsOf(profile.profileId.value);
    for (final h in await _hashesNamedIn(await ProfileStore(db).personalWorkspaceId())) {
      final n = await store.sizeOf(h);
      // An entry's own header and its line in the directory, each with its
      // 76-character name: 30 + 46 + 2 x 76 = 228 bytes; rounded up.
      if (n != null) total += n + 256;
    }
    return total;
  }

  DriftAttachmentService _attachmentsOf(String profileId, {AppDatabase? store}) =>
      DriftAttachmentService(store, folder: directory.attachmentsDir(profileId), keys: directory.attachmentKeys(profileId));

  /// The files the documents, revisions, tasks, events and sketches of
  /// [workspaceId] name, by hash (whether they are on this device or not).
  Future<Set<String>> _hashesNamedIn(String? workspaceId) async {
    if (workspaceId == null) return const {};
    final named = <String>{};
    for (final table in const ['documents', 'document_revisions']) {
      for (final r in await db
          .customSelect('SELECT body FROM $table WHERE workspace_id = ?', variables: [Variable<String>(workspaceId)])
          .get()) {
        try {
          named.addAll(relationsOf(parentId: null, body: DocumentBody.decode(r.read<String>('body'))).attachments);
        } on FormatException {
          // a body this app cannot read: its files cannot be found either
        }
      }
    }
    // UX7 (ADR-0118): the files of its tasks and events.
    for (final table in const ['tasks', 'events']) {
      for (final r in await db
          .customSelect('SELECT files FROM $table WHERE workspace_id = ? AND files IS NOT NULL',
              variables: [Variable<String>(workspaceId)])
          .get()) {
        named.addAll(decodeItemFiles(r.read<String>('files')).map((f) => f.hash));
      }
    }
    // S5-2 (ADR-0150): the files of its sketches (current, revisions, images).
    named.addAll(await sketchFileHashes(db, workspaceId: workspaceId));
    return named;
  }

  @override
  Future<RestorePreview> inspectFile(Uint8List file) => _inspect(() => ExportSource.openBytes(file));

  @override
  Future<RestorePreview> inspectPath(String path) => _inspect(() => ExportSource.openPath(path));

  /// The preview of an export. S5-3f: every file of a `.zip` is read and
  /// checked against its name here, one at a time, so a damaged file is said
  /// before the person chooses anything.
  Future<RestorePreview> _inspect(ExportSource Function() open) async {
    final ExportSource s;
    try {
      s = open();
    } on ExportRejected catch (e) {
      return RestoreRejected(e.kind, e.message);
    } on FileSystemException {
      return const RestoreRejected(RestoreRejection.notAnExport, 'The file could not be read.');
    }
    try {
      await s.verifyFiles();
      return await inspect(s.text);
    } on ExportRejected catch (e) {
      return RestoreRejected(e.kind, e.message);
    } on FileSystemException {
      return const RestoreRejected(RestoreRejection.corrupted, 'The file could not be read.');
    } finally {
      s.close();
    }
  }

  @override
  Future<RestoreOutcome> restoreFile(Uint8List file, {RestoreChoice? choice}) =>
      _restoreFrom(() => ExportSource.openBytes(file), choice: choice);

  @override
  Future<RestoreOutcome> restorePath(String path, {RestoreChoice? choice}) =>
      _restoreFrom(() => ExportSource.openPath(path), choice: choice);

  /// S5-3 (ADR-0151): the files go in FIRST, the data after. A restore that
  /// writes the records and then fails to keep a file leaves records naming
  /// files that are not there (a photo "on another device", a sketch that
  /// cannot open). The files are content-addressed, in the profile's own
  /// store, and named by no record yet, so writing them first changes nothing
  /// a person sees: if one cannot be kept, nothing has changed; if the data
  /// then fails, only unnamed files are left (the sweep takes them, and a new
  /// profile's folder and key are removed here).
  ///
  /// S5-3f (ADR-0156): the files are read from the source one at a time, each
  /// checked against its name, kept, and let go. A file found damaged half
  /// way stops the restore as one that cannot be kept does.
  Future<RestoreOutcome> _restoreFrom(ExportSource Function() open, {RestoreChoice? choice}) async {
    final ExportSource src;
    try {
      src = open();
    } on ExportRejected catch (e) {
      return RestoreRejected(e.kind, e.message);
    } on FileSystemException {
      return const RestoreRejected(RestoreRejection.notAnExport, 'The file could not be read.');
    }
    try {
      if (src.fileCount == 0) return await restore(src.text, choice: choice);
      final ParsedExport parsed;
      try {
        parsed = _parse(src.text);
      } on ExportRejected catch (e) {
        return RestoreRejected(e.kind, e.message);
      }
      final t = await _target(parsed);
      // Where the files belong: the profile the data goes to. Another profile
      // of this device is refused by restore(), and an answer still to be
      // given (into the open profile) is asked for first: nothing is written.
      final String? target = switch (t.kind) {
        _Target.newProfile => t.data.profileId,
        _Target.active => choice == null ? null : (await ProfileStore(db).getActiveProfile())?.profileId.value,
        _Target.other => null,
      };
      if (target == null) return await restore(src.text, choice: choice);
      final made = t.kind == _Target.newProfile && !directory.attachmentsDir(target).existsSync();
      Future<void> cleanUp() async {
        // A new profile's folder and key exist only for this restore.
        if (!made) return;
        final dir = directory.attachmentsDir(target);
        if (dir.existsSync()) dir.deleteSync(recursive: true);
        await directory.attachmentKeys(target).delete();
      }

      final store = _attachmentsOf(target);
      var kept = true;
      try {
        await src.forEachFile((hash, bytes) async {
          if (!kept) return;
          // Kept under its hash; the name and type stay in the documents.
          final r = await store.add(bytes, name: hash.substring('sha256:'.length), mime: 'application/octet-stream');
          if (r.ref == null) kept = false;
        });
      } on ExportRejected catch (e) {
        await cleanUp();
        return RestoreRejected(e.kind, e.message);
      } on FileSystemException {
        kept = false;
      }
      if (!kept) {
        await cleanUp();
        return const RestoreRejected(RestoreRejection.storage, 'The files could not be kept on this device. Nothing was changed.');
      }
      final RestoreOutcome outcome;
      try {
        outcome = await restore(src.text, choice: choice);
      } catch (_) {
        await cleanUp();
        rethrow;
      }
      if (outcome is RestoreRejected || outcome is RestoreHierarchyConflict) await cleanUp();
      return outcome;
    } finally {
      src.close();
    }
  }
  /// Where a validated file belongs. The active profile when the file is its
  /// data (same profile, or the same account exported on another device);
  /// another profile on this device when that one matches; otherwise new.
  Future<({_Target kind, ParsedExport data, ProfileEntry? other})> _target(
      ParsedExport file) async {
    final ownRow = await db.select(db.profiles).getSingleOrNull();
    final aligned =
        ownRow == null ? null : alignToProfile(file, ownRow, personalWorkspaceId: await personalWorkspaceOf(db, ownRow));
    if (aligned != null) return (kind: _Target.active, data: aligned, other: null);
    final all = await directory.list();
    final sameId = all.where((e) => e.id == file.profileId).firstOrNull;
    final account = file.accountId;
    final sameAccount = account == null
        ? null
        : all
            .where((e) => e.accountId == account && e.provider == file.accountProvider)
            .firstOrNull;
    final other = sameId ?? sameAccount;
    if (other != null) return (kind: _Target.other, data: file, other: other);
    return (kind: _Target.newProfile, data: file, other: null);
  }

  ParsedExport _parse(String text) =>
      ProfileExport.parse(text, currentSchemaVersion: db.schemaVersion);

  @override
  Future<RestorePreview> inspect(String text) async {
    final ParsedExport file;
    try {
      file = _parse(text);
    } on ExportRejected catch (e) {
      return RestoreRejected(e.kind, e.message);
    }
    final t = await _target(file);
    switch (t.kind) {
      case _Target.newProfile:
        return RestoreAsNewProfile(
            displayName: file.displayName, taskCount: file.taskCount);
      case _Target.other:
        return RestoreOtherProfile(
            displayName: t.other!.displayName.trim().isNotEmpty
                ? t.other!.displayName
                : (t.other!.isBound ? 'Account profile' : 'Guest'),
            locked: t.other!.isLocked);
      case _Target.active:
        final diff = RestorePlanner.diff(
            await RecordSet.ofDatabase(db), RecordSet.ofExport(t.data));
        return diff.isIdentical ? const RestoreIdentical() : RestoreDifferent(diff);
    }
  }

  @override
  Future<RestoreOutcome> restore(String text, {RestoreChoice? choice}) async {
    final ParsedExport file;
    try {
      file = _parse(text);
    } on ExportRejected catch (e) {
      return RestoreRejected(e.kind, e.message);
    }
    final t = await _target(file);
    final parsed = t.data;
    switch (t.kind) {
      case _Target.newProfile:
        return _restoreAsNew(parsed);
      case _Target.other:
        return const RestoreRejected(RestoreRejection.notApplicable,
            'This file belongs to another profile on this device. Open that '
            'profile, then restore the file there.');
      case _Target.active:
        if (choice == null) {
          return const RestoreRejected(RestoreRejection.notApplicable,
              'Choose how to restore this file into the profile.');
        }
        // Preview the plan first: a hierarchy conflict is answered by the
        // user, not by a failed command. The handler checks again in the
        // transaction.
        final plan = RestorePlanner.plan(
            await RecordSet.ofDatabase(db), RecordSet.ofExport(parsed), choice,
            now: _clock().toUtc(), actor: '');
        if (plan.conflictTitles.isNotEmpty) {
          return RestoreHierarchyConflict(plan.conflictTitles);
        }
        if (plan.changes.isEmpty) {
          return RestoredInto(
              added: 0, updated: 0, removed: 0, undoAvailable: await canUndoRestore());
        }
        return _run(restoreCommandType, {
          'op': 'restore',
          'text': text,
          'mode': choice.mode.name,
          'takeNewer': choice.takeNewer,
          'addMissing': choice.addMissing,
          'keepDeviceParents': choice.keepDeviceParents,
        }, undo: false);
    }
  }

  @override
  Future<bool> canUndoRestore() async =>
      (await (db.select(db.restoreSnapshots)..limit(1)).get()).isNotEmpty;

  @override
  Future<RestoreOutcome> undoLastRestore() async {
    if (!await canUndoRestore()) {
      return const RestoreRejected(
          RestoreRejection.notApplicable, 'There is no restore to undo.');
    }
    return _run(undoRestoreCommandType, {'op': 'undo'}, undo: true);
  }

  Future<RestoreOutcome> _run(String type, Map<String, Object?> payload,
      {required bool undo}) async {
    final profile = await ProfileStore(db).getActiveProfile();
    if (profile == null) {
      return const RestoreRejected(RestoreRejection.notApplicable, 'No profile is open.');
    }
    final id = profile.profileId.value;
    final row = await (db.select(db.profiles)..where((p) => p.id.equals(id))).getSingle();
    final CommandResult r;
    try {
      r = await gateway.execute(
        Command(
          operationId: _uuid.v7(),
          actor: ActorRef(ActorKind.owner, id),
          // P04b T8 (ADR-0060): export and restore are of the personal workspace.
          workspaceId: (await ProfileStore(db).personalWorkspaceId()) ?? profile.activeWorkspaceId.value,
          type: type,
          payload: {...payload, 'id': id},
          expectedVersion: Version(row.version),
          issuedAt: Instant.now(),
        ),
        _handler,
      );
    } catch (_) {
      return const RestoreRejected(RestoreRejection.storage,
          'The data could not be saved on this device. Nothing was changed.');
    }
    switch (r) {
      case CommandOk(:final events):
        final s = events.single.payload;
        return RestoredInto(
          added: s['added'] as int,
          updated: s['updated'] as int,
          removed: s['removed'] as int,
          undoAvailable: !undo,
        );
      case CommandFailure(:final kind, :final reason):
        if (reason == 'restore-hierarchy-conflict') {
          // The data changed between the preview and the write.
          return const RestoreRejected(RestoreRejection.notApplicable,
              'The profile changed while restoring. Nothing was changed; try again.');
        }
        return RestoreRejected(
            kind == CommandFailureKind.versionConflict
                ? RestoreRejection.notApplicable
                : RestoreRejection.storage,
            'The restore could not be applied${reason == null ? '' : ' ($reason)'}. '
            'Nothing was changed.');
    }
  }

  Future<RestoreOutcome> _restoreAsNew(ParsedExport parsed) async {
    try {
      final entry = await directory.restoreFromExport(parsed);
      return Restored(profileViewOf(entry, active: false),
          taskCount: parsed.taskCount);
    } on StoreUnavailable catch (e) {
      return RestoreRejected(RestoreRejection.storage, e.reason);
    } catch (_) {
      return const RestoreRejected(RestoreRejection.storage,
          'The data could not be saved on this device. Nothing was changed.');
    }
  }

  /// A file-name-safe label from the profile name (ASCII only).
  static String _slug(String name) {
    final s = name
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]+'), '-')
        .replaceAll(RegExp(r'^-+|-+$'), '');
    return s.isEmpty ? 'profile' : (s.length > 24 ? s.substring(0, 24) : s);
  }

  static String _date(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

enum _Target { newProfile, active, other }
