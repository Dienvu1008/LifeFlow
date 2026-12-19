// P04 T3 (ADR-0056, sync-protocol.md; spike S-04): one device's sync of one
// workspace with the server, end-to-end encrypted.
//   push   every record a pending outbox row names, as it is now, sealed,
//          with the version last synced as its base. Accepted: the copy
//          becomes the last synced one and its outbox rows are acked.
//          Conflict: left pending; the pull merges and pushes on top.
//   pull   the server's changes after this device's cursor, page by page.
//          A record this device did not change since the last sync is taken
//          as it is; one it changed too is merged per type (mergeRecord,
//          ADR-0015). Each page is applied as one command (SyncApplyHandler).
//   purge  the server is asked to drop the content of records deleted more
//          than 90 days ago; the tombstones reach every device (GS-14).
// Failures: no connection, a paused server or a lost answer leave
// everything pending for the next try (nothing is lost; a retry is the same
// operations, SYNC-001). A record the server refuses is set aside as failed
// so the rest still syncs.
import 'dart:convert';

import 'package:application/application.dart';
import 'package:domain/domain.dart' show cloudSyncAllowed, mergeRecord, SyncReviewReason;
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import '../app_database.dart';
import '../record_kinds.dart';
import '../sketch_rows.dart' show sketchRowError;
import 'file_sync.dart';
import 'sealing.dart';
import 'sync_apply_handler.dart';

/// Waiting time before the next try after [failures] failed syncs in a row:
/// 5 s, 15 s, 1 min, 5 min, then every 15 min.
Duration syncBackoff(int failures) => switch (failures) {
      <= 0 => Duration.zero,
      1 => const Duration(seconds: 5),
      2 => const Duration(seconds: 15),
      3 => const Duration(minutes: 1),
      4 => const Duration(minutes: 5),
      _ => const Duration(minutes: 15),
    };

const _opNamespace = '6f1b3a52-8c1e-4f0e-9c2b-7d4a1e5b9c33';

/// P04b T11 (ADR-0063): what is different when the workspace is a shared
/// space. Null for the personal workspace (P04a, unchanged).
class SpaceSyncMode {
  const SpaceSyncMode({
    required this.check,
    required this.currentKeyId,
    this.previous,
    this.canPush = true,
  });

  /// Before anything: null when the space is there and this device's key is
  /// its current one; otherwise the outcome to report.
  final Future<SyncOutcome?> Function() check;

  /// The space's current key id as the server says it now (asked only when
  /// a pulled row names a key this device does not know).
  final Future<String?> Function() currentKeyId;

  /// The key before the current one, while a rotation is not finished: rows
  /// still sealed with it are opened with it.
  final RecordSealer? previous;

  /// False for a viewer: nothing is pushed (the server would refuse it too,
  /// SHARE-002); pulling goes on.
  final bool canPush;
}

class SyncEngine {
  SyncEngine({
    required this.db,
    required this.gateway,
    required this.remote,
    required this.sealer,
    required this.workspaceId,
    required this.deviceId,
    this.pageSize = maxPullPage,
    this.space,
    this.files,
    this.orphanGrace = const Duration(days: 30),
    this.cleanEvery = const Duration(days: 1),
    DateTime Function()? clock,
  }) : clock = clock ?? DateTime.now;

  /// S5-4d (ADR-0161): a file on the server that no record names is removed
  /// once it has been so for [orphanGrace], looked at once every [cleanEvery].
  final Duration orphanGrace;
  final Duration cleanEvery;

  /// S5-4b (ADR-0159): the files of sketches, for the personal workspace;
  /// null where files do not sync (a space; a server without files yet).
  final SketchFileSync? files;

  /// Set for a shared space (P04b T11).
  final SpaceSyncMode? space;

  final AppDatabase db;
  final CommandGateway gateway;
  final RemoteGateway remote;
  final RecordSealer sealer;
  final String workspaceId;
  final String deviceId;
  final int pageSize;
  final DateTime Function() clock;

  int _pushed = 0, _pulled = 0, _merged = 0, _reviews = 0, _failed = 0, _withheld = 0, _refused = 0;
  bool _updateNeeded = false, _keyChanged = false;

  /// S5-4c (ADR-0160): why the files of this sync could not be put, if so.
  RemoteFailure? _filesFailure;

  /// S5-4d: this sync reached the point where its files are settled (so its
  /// files problem, or none, replaces the last one said).
  bool _filesSettled = false;

  /// Push, pull and push again until nothing is left (a conflict is merged
  /// by the pull and its merge pushed in the next round).
  Future<SyncReport> sync({int rounds = 4}) async {
    _pushed = _pulled = _merged = _reviews = _failed = _withheld = _refused = 0;
    _updateNeeded = _keyChanged = false;
    _filesFailure = null;
    _filesSettled = false;
    final state = await _state();
    if (state == null) throw StateError('sync is not on for this workspace on this device');
    SyncReport report;
    try {
      final space = this.space;
      if (space != null) {
        final stop = await space.check();
        if (stop != null) return await _finish(_report(stop));
      } else {
        // ADR-0057: is the workspace still there, sealed with this device's key?
        final here = (await remote.workspaces()).where((w) => w.workspaceId == workspaceId).firstOrNull;
        if (here == null) return await _finish(_report(SyncOutcome.workspaceGone));
        if (here.keyId.isNotEmpty && here.keyId != sealer.keyId) return await _finish(_report(SyncOutcome.keyChanged));
      }
      final canPush = space?.canPush ?? true;
      var settled = false;
      for (var i = 0; i < rounds && !settled && !_keyChanged; i++) {
        final conflicts = canPush ? await _push() : 0;
        await _pull();
        settled = conflicts == 0 && (!canPush || await _pendingCount() == 0);
      }
      if (_keyChanged) return await _finish(_report(SyncOutcome.keyChanged));
      final f = files;
      if (f != null && space == null) await _takeShownFiles(f);
      if (canPush) {
        try {
          await remote.purge(workspaceId, clock().subtract(const Duration(days: 90)));
        } on RemoteFailure {
          // Purging can wait for the next sync.
        }
      }
      // S5-4c: everything else is synced; the sketches wait for their files.
      final ff = _filesFailure;
      _filesSettled = true;
      // S5-4d (ADR-0161): with everything synced, the server's files are
      // counted and those no record names any more are cleaned.
      final fc = files;
      if (fc != null && space == null && ff == null && !_updateNeeded && await _pendingCount() == 0) {
        await _cleanFiles(fc);
      }
      report = _updateNeeded
          ? _report(SyncOutcome.updateNeeded)
          : ff == null
              ? _report(SyncOutcome.upToDate)
              : _report(ff.kind == RemoteFailureKind.unavailable ? SyncOutcome.offline : SyncOutcome.failed, 'files: ${ff.detail}');
    } on RemoteFailure catch (e) {
      report = _report(switch (e.kind) {
        RemoteFailureKind.unavailable => SyncOutcome.offline,
        RemoteFailureKind.signedOut => SyncOutcome.signedOut,
        RemoteFailureKind.notYours => SyncOutcome.notYours,
        RemoteFailureKind.refused => SyncOutcome.failed,
      }, e.detail);
    } catch (e) {
      // P04 T6: anything else (a store error while applying a page) is a
      // failed sync, never an exception out of "Sync now". The page's
      // transaction rolled back; the cursor did not move. Only the type is
      // kept: a store error can quote the values it was writing.
      report = _report(SyncOutcome.failed, 'error: ${e.runtimeType}');
    }
    return _finish(report);
  }

  /// P04b T11 (ADR-0063): after a rotation, on the owner's device. Every
  /// record of the space here (deleted ones too, so a device that has not
  /// pulled a delete still learns it) is sealed again with the current key
  /// and pushed under its new server id. A record someone already pushed
  /// under the new key is a conflict and stays as it is; the normal sync
  /// takes it. Returns how many the server took. Call after a full sync
  /// (so this device has everything), then finish the rotation.
  Future<int> resealAll() async {
    if (space == null) throw StateError('only a shared space is sealed again');
    final items = <(RecordPush, String, String, Row)>[];
    for (final kind in recordKinds) {
      if (!sharedSpaceKinds.contains(kind.name)) continue;
      for (final row in await kind.readAll(db)) {
        if (row['workspaceId'] != workspaceId || !cloudSyncAllowed(dataClassOf(kind.name, row))) continue;
        final id = row['id'] as String;
        final version = row['version'] as int;
        final sid = await sealer.serverId(kind.name, id);
        items.add((
          RecordPush(
            id: sid,
            base: null,
            version: version,
            deleted: row['deletedAt'] != null,
            sealed: await sealer.seal(sid, version, {
              'kind': kind.name,
              'id': id,
              'schemaVersion': AppDatabase.recordSchemaVersion,
              'row': row,
            }),
            operationId: const Uuid().v5(_opNamespace, '$deviceId:${kind.name}:$id:$version:${sealer.keyId}'),
          ),
          kind.name,
          id,
          row,
        ));
      }
    }
    var taken = 0;
    for (var i = 0; i < items.length; i += maxPushBatch) {
      final batch = items.sublist(i, i + maxPushBatch > items.length ? items.length : i + maxPushBatch);
      final result = await remote.push(workspaceId, deviceId, [for (final b in batch) b.$1], keyId: sealer.keyId);
      await db.transaction(() async {
        for (final (push, kind, id, row) in batch) {
          if (!result.accepted.containsKey(push.id)) continue;
          await db.into(db.syncBase).insertOnConflictUpdate(SyncBaseCompanion.insert(
                kind: kind,
                recordId: id,
                version: push.version,
                data: jsonEncode(row),
                serverId: Value(push.id),
                workspaceId: Value(workspaceId),
              ));
          taken++;
        }
      });
    }
    return taken;
  }

  Future<SyncReport> _finish(SyncReport report) async {
    await (db.update(db.syncState)..where((s) => s.workspaceId.equals(workspaceId))).write(SyncStateCompanion(
          lastResult: Value(report.outcome.name),
          // S5-4d (ADR-0161): what the sketches wait for, said until a sync puts them.
          filesProblem: files == null || space != null || !_filesSettled ? const Value.absent() : Value(report.filesProblem?.name),
        ));
    return report;
  }

  SyncFilesProblem? _filesProblem() {
    final e = _filesFailure;
    if (e == null) return null;
    if (e is NoRoomForFiles) return SyncFilesProblem.noRoom;
    return e.kind == RemoteFailureKind.unavailable ? SyncFilesProblem.unreachable : SyncFilesProblem.failed;
  }

  /// S5-4d (ADR-0161): the server's files of this workspace: their room
  /// counted; one no record of this device names is noted, and removed once
  /// it has been so for [orphanGrace] (so a device's late push that names it
  /// still finds it); one named again is forgotten. A failure here waits for
  /// the next day: nothing of the sync depends on it.
  Future<void> _cleanFiles(SketchFileSync f) async {
    final now = clock().toUtc();
    final st = await _state();
    final last = st?.filesCheckedAt;
    // A clock set back (the last look after now) does not stop the looking.
    if (last != null && !now.isBefore(last.toUtc()) && now.difference(last.toUtc()) < cleanEvery) return;
    final Map<String, int> onServer;
    try {
      onServer = await f.remote.listFiles(workspaceId);
    } on RemoteFailure {
      return;
    }
    final named = <String>{};
    for (final r in await (db.select(db.sketchDocuments)..where((s) => s.workspaceId.equals(workspaceId))).get()) {
      for (final h in sketchRowFiles(r.toJson())) {
        named.add(await sealer.fileId(h));
      }
    }
    for (final r in await (db.select(db.sketchRevisions)..where((s) => s.workspaceId.equals(workspaceId))).get()) {
      for (final h in sketchRowFiles(r.toJson())) {
        named.add(await sealer.fileId(h));
      }
    }
    final noted = {
      for (final o in await (db.select(db.syncFileOrphans)..where((o) => o.workspaceId.equals(workspaceId))).get()) o.fileId: o.firstSeen,
    };
    final gone = <String>[];
    for (final id in onServer.keys) {
      if (named.contains(id)) continue;
      final since = noted[id];
      if (since == null || now.isBefore(since.toUtc())) {
        // Noted now (a time after now, from a clock set back, is noted again).
        await db.into(db.syncFileOrphans).insertOnConflictUpdate(SyncFileOrphansCompanion.insert(workspaceId: workspaceId, fileId: id, firstSeen: now));
      } else if (now.difference(since.toUtc()) >= orphanGrace) {
        gone.add(id);
      }
    }
    // Named again, or no longer on the server: not an orphan any more.
    for (final id in noted.keys) {
      if (named.contains(id) || !onServer.containsKey(id)) {
        await (db.delete(db.syncFileOrphans)..where((o) => o.workspaceId.equals(workspaceId) & o.fileId.equals(id))).go();
      }
    }
    var bytes = onServer.values.fold(0, (n, s) => n + s);
    if (gone.isNotEmpty) {
      try {
        await f.remote.deleteFiles(workspaceId, gone);
      } on RemoteFailure {
        return;
      }
      for (final id in gone) {
        bytes -= onServer[id]!;
        await (db.delete(db.syncFileOrphans)..where((o) => o.workspaceId.equals(workspaceId) & o.fileId.equals(id))).go();
      }
    }
    await (db.update(db.syncState)..where((s) => s.workspaceId.equals(workspaceId)))
        .write(SyncStateCompanion(filesBytes: Value(bytes), filesCheckedAt: Value(now)));
  }

  SyncReport _report(SyncOutcome o, [String detail = '']) => SyncReport(o,
      pushed: _pushed,
      pulled: _pulled,
      merged: _merged,
      reviews: _reviews,
      failedRecords: _failed,
      withheld: _withheld,
      notTaken: _refused,
      filesUp: files?.counts.up ?? 0,
      filesDown: files?.counts.down ?? 0,
      filesMissing: (files?.counts.missing ?? 0) + (files?.counts.broken ?? 0),
      filesProblem: _filesProblem(),
      detail: detail);

  Future<SyncStateRow?> _state() =>
      (db.select(db.syncState)..where((s) => s.workspaceId.equals(workspaceId))).getSingleOrNull();

  /// Pending outbox rows that name a record of this workspace.
  Future<int> _pendingCount() async {
    final kinds = recordKinds.map((k) => "'${k.name}'").join(',');
    return (await db.customSelect(
            "SELECT count(*) AS n FROM outbox WHERE status = 'pending' AND workspace_id = ? AND entity_type IN ($kinds)",
            variables: [Variable<String>(workspaceId)]).getSingle())
        .read<int>('n');
  }

  /// The last synced copy of a record in THIS workspace (P04b T12: a record
  /// moved between workspaces has one in each, ADR-0064).
  Future<SyncBaseRow?> _base(String kind, String id) => (db.select(db.syncBase)
        ..where((b) => b.workspaceId.equals(workspaceId) & b.kind.equals(kind) & b.recordId.equals(id)))
      .getSingleOrNull();

  Future<void> _setOutboxStatus(String kind, String id, String status) => db.customStatement(
      "UPDATE outbox SET status = ? WHERE status = 'pending' AND workspace_id = ? AND entity_type = ? AND entity_id = ?",
      [status, workspaceId, kind, id]);

  // --- push ------------------------------------------------------------------

  Future<int> _push() async {
    // Rows of things that never sync (a profile, a sync batch) are local.
    final kinds = recordKinds.map((k) => "'${k.name}'").join(',');
    await db.customStatement(
        "UPDATE outbox SET status = 'local' WHERE status = 'pending' AND entity_type NOT IN ($kinds)");
    // S5-4a (ADR-0157): a sketch's rows were kept here (marked local) before
    // sketches could sync; they go now. Only the personal sync: a sketch is
    // never in a space.
    if (space == null) {
      await db.customStatement(
          "UPDATE outbox SET status = 'pending' WHERE status = 'local' AND workspace_id = ? "
          "AND entity_type IN ('sketch', 'sketchRevision', 'document', 'documentRevision')",
          [workspaceId]);
    }
    var conflicts = await _pushMovedAway();
    if (_keyChanged) return conflicts;
    final touched = await db.customSelect(
        "SELECT DISTINCT entity_type, entity_id FROM outbox WHERE status = 'pending' AND workspace_id = ? "
        "AND entity_type IN ($kinds) ORDER BY entity_type, entity_id",
        variables: [Variable<String>(workspaceId)]).get();

    final items = <(RecordPush, String, String, Row)>[];
    for (final t in touched) {
      final kind = t.read<String>('entity_type');
      final id = t.read<String>('entity_id');
      final row = await recordKindByName[kind]!.readOne(db, id);
      final base = await _base(kind, id);
      if (row == null || (base != null && base.version == row['version'])) {
        await _setOutboxStatus(kind, id, 'acked');
        continue;
      }
      // P04 T7 (ADR-0059, LF-INV-PRIV-001/003): the classification decides
      // before anything is sealed or sent. Restricted data stays here.
      // P04b B2 (ADR-0063): a space never sends what stays personal.
      if (!cloudSyncAllowed(dataClassOf(kind, row)) || (space != null && !sharedSpaceKinds.contains(kind))) {
        await _setOutboxStatus(kind, id, 'local');
        _withheld++;
        continue;
      }
      final version = row['version'] as int;
      final sid = await sealer.serverId(kind, id);
      final sealed = await sealer.seal(sid, version, {
        'kind': kind,
        'id': id,
        'schemaVersion': AppDatabase.recordSchemaVersion,
        'row': row,
      });
      items.add((
        RecordPush(
          id: sid,
          base: base?.version,
          version: version,
          deleted: row['deletedAt'] != null,
          sealed: sealed,
          operationId: const Uuid().v5(_opNamespace, '$deviceId:$kind:$id:$version'),
        ),
        kind,
        id,
        row,
      ));
    }

    // S5-4b (ADR-0159): the files these records name reach the server first.
    // S5-4c (ADR-0160): if one cannot (out of reach, the server not set up
    // for files, no room), the sketches' records wait here, still pending;
    // every other record goes. A task never waits for a drawing.
    final f = files;
    if (f != null && space == null) {
      try {
        await f.upload({
          for (final (_, kind, _, row) in items)
            if (kind == 'sketch' || kind == 'sketchRevision') ...sketchRowFiles(row),
        });
      } on RemoteFailure catch (e) {
        if (e.kind == RemoteFailureKind.signedOut || e.kind == RemoteFailureKind.notYours) rethrow;
        _filesFailure = e;
        items.removeWhere((i) => i.$2 == 'sketch' || i.$2 == 'sketchRevision');
      }
    }
    for (var i = 0; i < items.length; i += maxPushBatch) {
      final batch = items.sublist(i, i + maxPushBatch > items.length ? items.length : i + maxPushBatch);
      conflicts += await _pushBatch(batch);
      if (_keyChanged) break;
    }
    return conflicts;
  }

  /// S5-4b (ADR-0159): the files of the drawings the sketches show now, and
  /// their images, taken from the server (older revisions' when opened). A
  /// file the server cannot give now is tried at the next sync; the records
  /// are synced either way.
  Future<void> _takeShownFiles(SketchFileSync f) async {
    final rows = await (db.select(db.sketchDocuments)
          ..where((s) => s.workspaceId.equals(workspaceId) & s.deletedAt.isNull()))
        .get();
    try {
      for (final r in rows) {
        for (final h in sketchRowFiles(r.toJson())) {
          await f.fetch(h);
        }
      }
    } on RemoteFailure {
      f.counts.missing++;
    }
  }

  /// P04b T12 (ADR-0064, B3): records that were synced in this workspace and
  /// now live in another one of this store (moved into a shared space, or
  /// out of one) leave this workspace on the server: a tombstone of the last
  /// synced copy. From the personal workspace it says where the record went
  /// ("movedTo"), so the account's other devices take it out of their
  /// personal workspace too; to the other members of a space it is a delete
  /// (B3: "for the others it is like a delete").
  Future<int> _pushMovedAway() async {
    final items = <(RecordPush, String, String, Map<String, dynamic>)>[];
    for (final kind in recordKinds) {
      if (space != null && !sharedSpaceKinds.contains(kind.name)) continue;
      final rows = await db.customSelect(
          'SELECT b.record_id AS id, b.version AS version, b.data AS data, t.workspace_id AS now_in '
          'FROM sync_base b JOIN ${kind.tableName} t ON t.id = b.record_id '
          'WHERE b.workspace_id = ? AND b.kind = ? AND t.workspace_id <> ? '
          "AND json_extract(b.data, '\$.deletedAt') IS NULL",
          variables: [Variable<String>(workspaceId), Variable<String>(kind.name), Variable<String>(workspaceId)]).get();
      for (final r in rows) {
        final id = r.read<String>('id');
        final base = r.read<int>('version');
        final row = (jsonDecode(r.read<String>('data')) as Map).cast<String, dynamic>()
          ..['deletedAt'] = clock().toUtc().millisecondsSinceEpoch
          ..['version'] = base + 1;
        final sid = await sealer.serverId(kind.name, id);
        items.add((
          RecordPush(
            id: sid,
            base: base,
            version: base + 1,
            deleted: true,
            sealed: await sealer.seal(sid, base + 1, {
              'kind': kind.name,
              'id': id,
              'schemaVersion': AppDatabase.recordSchemaVersion,
              'row': row,
              if (space == null) 'movedTo': r.read<String>('now_in'),
            }),
            operationId: const Uuid().v5(_opNamespace, '$deviceId:${kind.name}:$id:moved:$base'),
          ),
          kind.name,
          id,
          row,
        ));
      }
    }
    if (items.isEmpty) return 0;
    var conflicts = 0;
    for (var i = 0; i < items.length; i += maxPushBatch) {
      final batch = items.sublist(i, i + maxPushBatch > items.length ? items.length : i + maxPushBatch);
      final PushResult result;
      try {
        result = await remote.push(workspaceId, deviceId, [for (final b in batch) b.$1],
            keyId: space == null ? '' : sealer.keyId);
      } on RemoteFailure catch (e) {
        if (e is SpaceFailure && e.reason == SpaceRefusal.staleKey) {
          _keyChanged = true;
          return conflicts;
        }
        rethrow;
      }
      await db.transaction(() async {
        for (final (push, kind, id, row) in batch) {
          final taken = result.accepted.containsKey(push.id);
          // Taken, or someone changed it meanwhile (their change comes in by
          // the pull): either way it is not sent again.
          await db.into(db.syncBase).insertOnConflictUpdate(SyncBaseCompanion.insert(
                kind: kind,
                recordId: id,
                version: taken ? push.version : push.version - 1,
                data: jsonEncode(row),
                serverId: Value(push.id),
                workspaceId: Value(workspaceId),
              ));
          if (taken) {
            _pushed++;
          } else {
            conflicts++;
          }
        }
      });
    }
    return conflicts;
  }

  Future<int> _pushBatch(List<(RecordPush, String, String, Row)> batch) async {
    PushResult result;
    try {
      // A space takes only its current key (ADR-0062); P04a names none.
      result = await remote.push(workspaceId, deviceId, [for (final b in batch) b.$1],
          keyId: space == null ? '' : sealer.keyId);
    } on RemoteFailure catch (e) {
      // The space's key was rotated meanwhile: nothing is set aside; the
      // device takes the new key and pushes again (ADR-0063).
      if (e is SpaceFailure && e.reason == SpaceRefusal.staleKey) {
        _keyChanged = true;
        return 0;
      }
      if (e.kind != RemoteFailureKind.refused || batch.length == 1) {
        if (e.kind == RemoteFailureKind.refused) {
          // The one record the server will not take: set aside, the rest goes on.
          await _setOutboxStatus(batch.single.$2, batch.single.$3, 'failed');
          _failed++;
          return 0;
        }
        rethrow;
      }
      // Find the record the server refuses; push the others one by one.
      var conflicts = 0;
      for (final b in batch) {
        conflicts += await _pushBatch([b]);
      }
      return conflicts;
    }
    await db.transaction(() async {
      for (final (push, kind, id, row) in batch) {
        if (!result.accepted.containsKey(push.id)) continue;
        await db.into(db.syncBase).insertOnConflictUpdate(SyncBaseCompanion.insert(
              kind: kind,
              recordId: id,
              version: push.version,
              data: jsonEncode(row),
              serverId: Value(push.id),
              workspaceId: Value(workspaceId),
            ));
        await _setOutboxStatus(kind, id, 'acked');
        _pushed++;
      }
    });
    return result.conflicts.length;
  }

  // --- pull ------------------------------------------------------------------

  Future<void> _pull() async {
    while (true) {
      final cursor = (await _state())!.cursor;
      final page = await remote.pull(workspaceId, cursor, limit: pageSize);
      if (page.isEmpty) return;
      final changes = <Map<String, Object?>>[];
      final reviews = <Map<String, Object?>>[];
      var last = cursor;
      var stop = false;
      for (final s in page) {
        final step = await _take(s, changes, reviews);
        if (!step) {
          stop = true;
          break;
        }
        last = s.seq;
      }
      if (last != cursor || changes.isNotEmpty || reviews.isNotEmpty) await _apply(last, changes, reviews);
      if (stop || page.length < pageSize) return;
    }
  }

  /// Decides what one server change does here; false = stop the pull here
  /// (a change this app version cannot read yet).
  Future<bool> _take(SealedRecord s, List<Map<String, Object?>> changes, List<Map<String, Object?>> reviews) async {
    if (s.sealed == null) {
      final known = await (db.select(db.syncBase)
            ..where((b) => b.workspaceId.equals(workspaceId) & b.serverId.equals(s.id)))
          .getSingleOrNull();
      if (known != null) changes.add({'kind': known.kind, 'mode': 'purge', 'id': known.recordId, 'serverId': s.id});
      return true;
    }
    // P04b T11 (ADR-0063): during a rotation a space holds rows of the old
    // and the new key. The previous key opens the old ones; a row of a key
    // this device does not know is older (skipped) if this device's key is
    // still the current one, or newer (the pull stops before it, to go on
    // once the device has the new key).
    var opener = sealer;
    final space = this.space;
    if (space != null && s.keyId.isNotEmpty && s.keyId != sealer.keyId) {
      final previous = space.previous;
      if (previous != null && s.keyId == previous.keyId) {
        opener = previous;
      } else if (await space.currentKeyId() == sealer.keyId) {
        return true;
      } else {
        _keyChanged = true;
        return false;
      }
    }
    final Map<String, dynamic> env;
    try {
      env = await opener.open(s.id, s.version, s.sealed!);
    } on SealBroken {
      reviews.add({'kind': '?', 'recordId': s.id, 'field': '*', 'kept': null, 'other': null, 'reason': 'unreadable'});
      return true;
    }
    final kindName = env['kind'];
    final kind = kindName is String ? recordKindByName[kindName] : null;
    final schema = env['schemaVersion'];
    if (kind == null || schema is! int || schema > AppDatabase.recordSchemaVersion) {
      _updateNeeded = true;
      return false;
    }
    final id = env['id'] as String;
    final remoteRow = (env['row'] as Map).cast<String, dynamic>();
    // S5-4a (ADR-0157): a sketch's row is checked as a command writes it
    // (its file and images named by hash); one that is not is not taken.
    if ((kind.name == 'sketch' || kind.name == 'sketchRevision') && sketchRowError(kind.name, remoteRow) != null) {
      reviews.add({'kind': kind.name, 'recordId': id, 'field': '*', 'kept': null, 'other': null, 'reason': 'unreadable'});
      return true;
    }
    // P04b T11: what a space does not hold (B2), and a record of this id in
    // another workspace of this store (a member cannot overwrite a personal
    // record, nor one of another space, by naming its id), are not taken.
    var local = await kind.readOne(db, id);
    if (space != null) {
      if (!sharedSpaceKinds.contains(kind.name) ||
          remoteRow['workspaceId'] != workspaceId ||
          // P04b T13: a member card is of one member of this space.
          (kind.name == 'memberCard' && remoteRow['id'] != '$workspaceId:${remoteRow['accountId']}')) {
        _refused++;
        return true;
      }
      if (local != null && local['workspaceId'] != workspaceId) {
        // P04b T12 (ADR-0064): kept aside. If this device's own account
        // moved the record into the space elsewhere, the personal sync's
        // "moved away" brings the space's cursor back here.
        await db.into(db.syncParked).insertOnConflictUpdate(
            SyncParkedCompanion.insert(workspaceId: workspaceId, kind: kind.name, recordId: id, seq: s.seq));
        _refused++;
        return true;
      }
    }
    final base = await _base(kind.name, id);
    // P04b T12 (ADR-0064): the account's own personal workspace (trusted,
    // only its devices write it).
    if (space == null) {
      // "Moved away" into a shared space on another device of the account:
      // the record leaves the personal workspace here too.
      if (env['movedTo'] case final String to) {
        if (base != null && base.version == s.version) return true; // this device's own
        _pulled++;
        changes.add({'kind': kind.name, 'mode': 'movedAway', 'id': id, 'to': to, 'row': remoteRow, 'serverId': s.id});
        return true;
      }
      // Moved out of a shared space into the personal workspace on another
      // device: the personal copy wins over the space's copy here.
      if (local != null && local['workspaceId'] != workspaceId) local = null;
    }
    if (base != null && base.version == s.version) {
      // This device's own push, or already here. After a rotation the same
      // version comes again under its new server id: remember that id, so a
      // later purge of it is recognised.
      if (base.serverId != s.id) {
        await (db.update(db.syncBase)
              ..where((b) => b.workspaceId.equals(workspaceId) & b.kind.equals(kind.name) & b.recordId.equals(id)))
            .write(SyncBaseCompanion(serverId: Value(s.id)));
      }
      return true;
    }
    _pulled++;
    final unchangedHere = local == null || (base != null && local['version'] == base.version);
    if (unchangedHere) {
      changes.add({'kind': kind.name, 'mode': 'remote', 'row': remoteRow, 'serverId': s.id});
      return true;
    }
    final m = mergeRecord(kind.name, base == null ? null : (jsonDecode(base.data) as Map).cast<String, dynamic>(),
        local, remoteRow, localDevice: deviceId, remoteDevice: s.deviceId);
    _merged++;
    changes.add({'kind': kind.name, 'mode': 'merged', 'row': m.row, 'base': remoteRow, 'serverId': s.id});
    for (final r in m.reviews) {
      _reviews++;
      reviews.add({
        'kind': kind.name,
        'recordId': id,
        'field': r.field,
        'kept': r.kept,
        'other': r.other,
        'reason': r.reason == SyncReviewReason.changedOnBoth ? 'changedOnBoth' : 'deletedAndEdited',
      });
    }
    return true;
  }

  Future<void> _apply(int cursor, List<Map<String, Object?>> changes, List<Map<String, Object?>> reviews) async {
    final r = await gateway.execute(
      Command(
        operationId: const Uuid().v7(),
        actor: ActorRef(ActorKind.sync, deviceId),
        workspaceId: workspaceId,
        type: syncApplyAction,
        payload: {'op': 'apply', 'id': workspaceId, 'cursor': cursor, 'changes': changes, 'reviews': reviews},
        issuedAt: Instant(clock().toUtc()),
      ),
      const SyncApplyHandler(),
    );
    if (r is! CommandOk) throw RemoteFailure(RemoteFailureKind.refused, 'applying pulled changes failed: $r');
  }
}
