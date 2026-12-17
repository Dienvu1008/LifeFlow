// S5-2 (ADR-0150; the S5-0 integration contract): the commands of a sketch's
// content. A sketch is two things in the store: its catalog entry, a document
// of kind `sketch` (the tree, the trash, the archive: DocumentCommandHandler
// makes it, with the sketch row, in one command), and its content here, an
// aggregate of its own with the same id: `sketch_documents` (the current SKCH
// file) and `sketch_revisions` (one per save, written once, never changed).
//
//   save             id, revisionId, file {hash, size}, assets?, reason?,
//                    deviceId?   (reason: save | autosave)
//   restoreRevision  id, revisionId (the new one), fromRevisionId
//
// The SKCH file is in the profile's encrypted file store; the command names it
// by hash and the handler checks that it is there (and not that it is a good
// SKCH: the service checked the bytes it wrote, and every reader decodes and
// validates). Nothing of the drawing is in a body or a payload. Until binary
// sync (S5-4) every row here is Restricted (record_kinds.dart): it is written
// to the outbox like any record and then marked `local`, never sent.
import 'dart:convert';

import 'package:application/application.dart';
import 'package:domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';

import 'app_database.dart';
import 'command_gateway.dart';

/// A reference to a file of the store: `sha256:` and 64 lower-case hex digits.
final _fileHash = RegExp(r'^sha256:[0-9a-f]{64}$');

/// The reasons a revision of a sketch is written for. A conflict copy
/// (`conflict`) comes with binary sync (S5-4).
const sketchRevisionReasons = {'save', 'autosave', 'restore'};

/// The file a command names, read and checked: a [DomainRejection] otherwise.
({String hash, int size}) sketchFileOf(Object? raw) {
  if (raw is! Map || raw['hash'] is! String || raw['size'] is! int) throw DomainRejection('a sketch names its file');
  final hash = raw['hash'] as String;
  final size = raw['size'] as int;
  if (!_fileHash.hasMatch(hash)) throw DomainRejection('a file is named by its sha256');
  if (size < 1 || size > maxAttachmentBytes) throw DomainRejection('a sketch file is 1 byte to $maxAttachmentBytes bytes');
  return (hash: hash, size: size);
}

/// The image files a command names. None until images come (S5-3).
String sketchAssetsOf(Object? raw) {
  if (raw == null) return '[]';
  if (raw is! List) throw DomainRejection('the images are a list');
  if (raw.isNotEmpty) throw DomainRejection('a sketch holds no images in this version');
  return '[]';
}

class SketchCommandHandler implements CommandHandler {
  const SketchCommandHandler({required this.fileExists, this.clock = const SystemClock()});

  /// Whether the file of [hash] is in this profile's store.
  final Future<bool> Function(String hash) fileExists;
  final Clock clock;

  @override
  String get entityType => 'sketch';

  @override
  Future<Version?> currentVersion(TxContext tx, Command cmd) async {
    final db = (tx as DriftTx).db;
    final row = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(cmd.payload['id'] as String))).getSingleOrNull();
    return row == null ? null : Version(row.version);
  }

  Future<void> _outbox(AppDatabase db, Command cmd, String type, String id, String op, int? base, Object row, DateTime now) =>
      db.into(db.outbox).insert(OutboxCompanion.insert(
            operationId: cmd.operationId,
            entityId: id,
            entityType: type,
            workspaceId: cmd.workspaceId,
            actorId: cmd.actor.toString(),
            operationType: op,
            baseVersion: Value(base),
            payload: jsonEncode(row),
            createdAt: now,
          ));

  String _id(Command cmd, String key) {
    final v = cmd.payload[key];
    if (v is! String || v.isEmpty) throw DomainRejection('$key is needed');
    return v;
  }

  @override
  Future<HandlerOutcome> apply(TxContext tx, Command cmd, Version newVersion) async {
    final db = (tx as DriftTx).db;
    final op = cmd.payload['op'] as String;
    final id = _id(cmd, 'id');
    final ws = cmd.workspaceId;
    final now = clock.now().utc;

    // Its catalog entry says whether it can be written: a sketch of this
    // workspace, not in the trash.
    final entry = await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingleOrNull();
    if (entry == null || entry.workspaceId != ws || documentKindOfStored(entry.body) != DocumentKind.sketch) {
      throw DomainRejection('sketch not found');
    }
    if (entry.deletedAt != null) throw DomainRejection('the sketch is in the trash');
    final sketch = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingleOrNull();
    if (sketch == null || sketch.workspaceId != ws || sketch.deletedAt != null) throw DomainRejection('sketch not found');

    final String hash;
    final int size;
    final String assets;
    final String reason;
    switch (op) {
      case 'save':
        final f = sketchFileOf(cmd.payload['file']);
        (hash, size) = (f.hash, f.size);
        assets = sketchAssetsOf(cmd.payload['assets']);
        reason = (cmd.payload['reason'] as String?) ?? 'save';
        if (reason != 'save' && reason != 'autosave') throw DomainRejection('a save is a save or an autosave');
        if (hash == sketch.skch) throw DomainRejection('nothing changed');
      case 'restoreRevision':
        final from = _id(cmd, 'fromRevisionId');
        final old = await (db.select(db.sketchRevisions)..where((r) => r.id.equals(from))).getSingleOrNull();
        if (old == null || old.sketchId != id || old.deletedAt != null || old.skch.isEmpty) throw DomainRejection('revision not found');
        if (old.skch == sketch.skch) throw DomainRejection('the sketch is already like this');
        (hash, size) = (old.skch, old.skchSize);
        assets = old.assets;
        reason = 'restore';
      default:
        throw DomainRejection('unknown op: $op');
    }
    if (!await fileExists(hash)) throw DomainRejection('the file of the sketch is not in the store');

    final rid = _id(cmd, 'revisionId');
    if (await (db.select(db.sketchRevisions)..where((r) => r.id.equals(rid))).getSingleOrNull() != null) {
      throw DomainRejection('a revision is written once');
    }
    await (db.update(db.sketchDocuments)..where((s) => s.id.equals(id))).write(SketchDocumentsCompanion(
        skch: Value(hash), skchSize: Value(size), assets: Value(assets), version: Value(newVersion.value), updatedAt: Value(now)));
    final next = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingle();
    final device = cmd.payload['deviceId'];
    final revision = SketchRevisionRow(
      id: rid,
      workspaceId: ws,
      ownerId: sketch.ownerId,
      version: 1,
      createdAt: now,
      updatedAt: now,
      sketchId: id,
      sketchVersion: next.version,
      skch: hash,
      skchSize: size,
      assets: assets,
      reason: reason,
      deviceId: device is String ? device : null,
    );
    await db.into(db.sketchRevisions).insert(revision.toCompanion(false));
    // The sketch's own outbox row is the gateway's; the revision is written here.
    await _outbox(db, cmd, 'sketchRevision', rid, 'create', null, revision.toJson(), now);
    return HandlerOutcome(
      entityId: id,
      operationType: 'update',
      changeSet: {'id': id, 'revisionId': rid, 'reason': reason},
      events: [
        DomainEvent('SketchRevised', {'id': id, 'revisionId': rid, if (op == 'restoreRevision') 'restored': cmd.payload['fromRevisionId']})
      ],
    );
  }
}

/// Makes a sketch's content row and its first revision in the command that
/// makes its catalog entry (the document [id]). Called by
/// DocumentCommandHandler, inside the same transaction.
Future<void> createSketchContent({
  required AppDatabase db,
  required Command cmd,
  required String id,
  required String ownerId,
  required DateTime now,
  required Future<bool> Function(String hash) fileExists,
}) async {
  final sk = cmd.payload['sketch'];
  if (sk is! Map) throw DomainRejection('a sketch names its first file');
  final f = sketchFileOf(sk['file']);
  final rid = sk['revisionId'];
  if (rid is! String || rid.isEmpty) throw DomainRejection('revisionId is needed');
  if (!await fileExists(f.hash)) throw DomainRejection('the file of the sketch is not in the store');
  final assets = sketchAssetsOf(sk['assets']);
  final ws = cmd.workspaceId;
  final row = SketchRecord(
    id: id,
    workspaceId: ws,
    ownerId: ownerId,
    version: 1,
    createdAt: now,
    updatedAt: now,
    skch: f.hash,
    skchSize: f.size,
    assets: assets,
  );
  final revision = SketchRevisionRow(
    id: rid,
    workspaceId: ws,
    ownerId: ownerId,
    version: 1,
    createdAt: now,
    updatedAt: now,
    sketchId: id,
    sketchVersion: 1,
    skch: f.hash,
    skchSize: f.size,
    assets: assets,
    reason: 'save',
    deviceId: sk['deviceId'] is String ? sk['deviceId'] as String : null,
  );
  await db.into(db.sketchDocuments).insert(row.toCompanion(false));
  await db.into(db.sketchRevisions).insert(revision.toCompanion(false));
  for (final (type, rowId, json) in [('sketch', id, row.toJson()), ('sketchRevision', rid, revision.toJson())]) {
    await db.into(db.outbox).insert(OutboxCompanion.insert(
          operationId: cmd.operationId,
          entityId: rowId,
          entityType: type,
          workspaceId: ws,
          actorId: cmd.actor.toString(),
          operationType: 'create',
          baseVersion: const Value(null),
          payload: jsonEncode(json),
          createdAt: now,
        ));
  }
}
