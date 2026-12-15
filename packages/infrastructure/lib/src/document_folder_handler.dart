// UX28 (ADR-0144): the folders of documents, one level, as the Overview's
// lists (ADR-0046), on the single mutation path (ADR-0011) with the atomic
// set (ADR-0014). A folder holds top-level documents; their subdocuments go
// with them.
//
// DocumentFolderCommandHandler, payload['op']:
//   create    id, title, colorIndex?        (at the end of the folders)
//   rename    id, title
//   setColor  id, colorIndex?
//   move      id, afterId?                  (one row rewritten)
//   trash     id: the folder, its documents and all their subdocuments go
//             to the trash together (one tombstone time)
//   restore   id: the folder and what went to the trash with it (same time
//             and actor); documents trashed on their own before stay there
import 'dart:convert';

import 'package:application/application.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';

import 'app_database.dart';
import 'command_gateway.dart';
import 'organize_ops.dart';

/// The live folders of [ws], in order.
Future<List<Keyed>> folderSiblings(AppDatabase db, String ws, {String? exclude}) async {
  final rows = await (db.select(db.documentFolders)..where((f) => f.workspaceId.equals(ws) & f.deletedAt.isNull())).get();
  final out = [for (final f in rows) if (f.id != exclude) (id: f.id, key: f.orderKey)];
  return out..sort((a, b) => a.key == b.key ? a.id.compareTo(b.id) : a.key.compareTo(b.key));
}

/// Whether [id] is a live (not trashed, not archived) folder of [ws].
Future<bool> liveFolder(AppDatabase db, String ws, String id) async {
  final f = await (db.select(db.documentFolders)..where((f) => f.id.equals(id))).getSingleOrNull();
  return f != null && f.workspaceId == ws && f.deletedAt == null && f.archivedAt == null;
}

/// The top-level documents of folder [folderId] with all their
/// subdocuments, whose tombstone passes [take].
Future<List<DocumentRow>> folderContents(
    AppDatabase db, String ws, String folderId, bool Function(DateTime? deletedAt, String? deletedBy) take) async {
  final out = <DocumentRow>[
    for (final d in await (db.select(db.documents)
          ..where((d) => d.workspaceId.equals(ws) & d.folderId.equals(folderId) & d.parentId.isNull()))
        .get())
      if (take(d.deletedAt, d.deletedBy)) d
  ];
  final seen = {for (final d in out) d.id};
  for (var i = 0; i < out.length; i++) {
    for (final k in await (db.select(db.documents)..where((k) => k.parentId.equals(out[i].id))).get()) {
      if (take(k.deletedAt, k.deletedBy) && seen.add(k.id)) out.add(k);
    }
  }
  return out;
}

class DocumentFolderCommandHandler implements CommandHandler {
  const DocumentFolderCommandHandler();

  @override
  String get entityType => 'documentFolder';

  @override
  Future<Version?> currentVersion(TxContext tx, Command cmd) async {
    final db = (tx as DriftTx).db;
    final row = await (db.select(db.documentFolders)..where((f) => f.id.equals(cmd.payload['id'] as String))).getSingleOrNull();
    return row == null ? null : Version(row.version);
  }

  String _title(Command cmd) {
    final t = cmd.payload['title'];
    final s = t is String ? t.trim() : '';
    if (s.isEmpty) throw DomainRejection('title is empty');
    if (s.length > 200) throw DomainRejection('the title is too long');
    return s;
  }

  @override
  Future<HandlerOutcome> apply(TxContext tx, Command cmd, Version newVersion) async {
    final db = (tx as DriftTx).db;
    final op = cmd.payload['op'] as String;
    final id = cmd.payload['id'] as String;
    final now = DateTime.now().toUtc();
    final ws = cmd.workspaceId;
    final existing = await (db.select(db.documentFolders)..where((f) => f.id.equals(id))).getSingleOrNull();

    HandlerOutcome outcome(String type, String event, Map<String, Object?> change) => HandlerOutcome(
        entityId: id, operationType: type, changeSet: {'id': id, ...change}, events: [DomainEvent(event, {'id': id})]);

    void live() {
      if (existing == null || existing.deletedAt != null || existing.workspaceId != ws) {
        throw DomainRejection('folder not found');
      }
    }

    Future<void> write(DocumentFoldersCompanion c) => (db.update(db.documentFolders)..where((f) => f.id.equals(id)))
        .write(c.copyWith(version: Value(newVersion.value), updatedAt: Value(now)));

    switch (op) {
      case 'create':
        if (existing != null) throw DomainRejection('the folder already exists');
        final title = _title(cmd);
        final key = keyAtEnd(await folderSiblings(db, ws));
        await db.into(db.documentFolders).insert(DocumentFoldersCompanion.insert(
              id: id,
              workspaceId: ws,
              ownerId: cmd.actor.id,
              createdAt: now,
              updatedAt: now,
              title: title,
              colorIndex: Value(colorOf(cmd.payload)),
              orderKey: Value(key),
              version: Value(newVersion.value),
            ));
        return outcome('create', 'FolderCreated', {'title': title, 'orderKey': key});

      case 'rename':
        live();
        final title = _title(cmd);
        await write(DocumentFoldersCompanion(title: Value(title)));
        return outcome('update', 'FolderUpdated', {'title': title});

      case 'setColor':
        live();
        final color = colorOf(cmd.payload);
        await write(DocumentFoldersCompanion(colorIndex: Value(color)));
        return outcome('update', 'FolderUpdated', {'colorIndex': color});

      case 'move':
        live();
        final key = keyAfter(await folderSiblings(db, ws, exclude: id), cmd.payload['afterId']);
        await write(DocumentFoldersCompanion(orderKey: Value(key)));
        return outcome('update', 'FolderMoved', {'orderKey': key});

      case 'trash':
        live();
        final by = cmd.actor.toString();
        await write(DocumentFoldersCompanion(deletedAt: Value(now), deletedBy: Value(by)));
        final docs = await folderContents(db, ws, id, (at, _) => at == null);
        await _setTombstones(db, cmd, docs, now, by, trash: true);
        return outcome('delete', 'FolderTrashed', {'tombstone': true, 'documents': docs.length});

      case 'restore':
        if (existing == null || existing.workspaceId != ws) throw DomainRejection('folder not found');
        final at = existing.deletedAt;
        if (at == null || existing.purgedAt != null) throw DomainRejection('the folder is not in the trash');
        final by = existing.deletedBy;
        await write(const DocumentFoldersCompanion(deletedAt: Value(null), deletedBy: Value(null)));
        final docs = await folderContents(db, ws, id, (d, who) => d != null && d.isAtSameMomentAs(at) && who == by);
        await _setTombstones(db, cmd, docs, now, null, trash: false);
        return outcome('update', 'FolderRestored', {'tombstone': false, 'documents': docs.length});
    }
    throw DomainRejection('unknown op: $op');
  }

  /// Trashes or restores [docs], each with its own version and outbox row.
  Future<void> _setTombstones(AppDatabase db, Command cmd, List<DocumentRow> docs, DateTime now, String? by,
      {required bool trash}) async {
    for (final d in docs) {
      final next = d.copyWith(
          deletedAt: Value(trash ? now : null), deletedBy: Value(by), version: d.version + 1, updatedAt: now);
      await db.into(db.documents).insertOnConflictUpdate(next.toCompanion(false));
      await db.into(db.outbox).insert(OutboxCompanion.insert(
            operationId: cmd.operationId,
            entityId: d.id,
            entityType: 'document',
            workspaceId: cmd.workspaceId,
            actorId: cmd.actor.toString(),
            operationType: trash ? 'delete' : 'update',
            baseVersion: Value(d.version),
            payload: jsonEncode(next.toJson()),
            createdAt: now,
          ));
    }
  }
}
