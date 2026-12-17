// P05a T3 (ADR-0068; p05-plan C5, C7, C8; document-knowledge.md §8): the
// document commands. The document is the aggregate: its revisions and links
// are written in the same gateway transaction, each with its own outbox row
// (LF-INV-OUTBOX-001), and the document's version moves.
//
//   create           id, title, revisionId, firstBlockId, parentId?, afterId?,
//                    pdf? (UX19: a file: a PDF document of it),
//                    sketch? (S5-2: {file, revisionId}: a sketch's catalog entry,
//                    with its content row and first revision, in this command)
//   save             id, revisionId, title, body (an encoded body), deviceId?
//   move             id, parentId?, folderId?, afterId? (UX28: a top-level
//                    document's folder; create takes folderId too)
//   trash / restore  id (a document goes with its subdocuments, and comes back
//                    with the ones that went with it)
//   restoreRevision  id, revisionId (the new one), fromRevisionId
//   link / unlink    id, itemType (task|event|goal), itemId
//   pin / movePin    id, pinId, day, startTime, endTime, zone (UX25: a span of
//                    one day; pin makes a new pin, movePin moves one)
//   unpin            id, pinId
//
// Every save writes exactly one revision with the whole title and body; a
// revision is written once and never changed (DOC-002, DOC-006).
import 'dart:convert';

import 'package:application/application.dart';
import 'package:domain/domain.dart';
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';

import 'app_database.dart';
import 'command_gateway.dart';
import 'document_folder_handler.dart' show liveFolder;
import 'document_pin_rows.dart';
import 'mind_map_bodies.dart';
import 'organize_ops.dart' show Keyed, keyAfter, keyAtEnd;
import 'sketch_command_handler.dart' show createSketchContent;

/// The id of a document's link to a task, an event or a goal.
String documentLinkIdOf(String documentId, String itemType, String itemId) => '$documentId|$itemType:$itemId';

const documentItemTypes = {'task', 'event', 'goal'};

String _title(Command cmd) {
  final t = (cmd.payload['title'] as String?)?.trim() ?? '';
  final why = documentTitleError(t);
  if (why != null) throw DomainRejection(why);
  return t;
}

/// The body as stored: read, checked and written again in the fixed form,
/// so the same content is always the same bytes (ADR-0066).
String _body(Object? raw) {
  if (raw is! String) throw DomainRejection('a body is needed');
  final DocumentBody body;
  try {
    body = DocumentBody.decode(raw);
  } on FormatException catch (e) {
    throw DomainRejection('the body cannot be read: ${e.message}');
  }
  final why = body.validate();
  if (why != null) throw DomainRejection(why);
  // UX29 (ADR-0145): a mind map's map is read and written again by its
  // engine, and its text taken from the map.
  // UX30 (ADR-0146): a flowchart's too.
  if (body.kind.holdsData) {
    try {
      return storedDataBody(body).encode();
    } on FormatException catch (e) {
      throw DomainRejection(e.message);
    }
  }
  return body.encode();
}

/// UX19 (ADR-0135): a new document's body: empty, or a PDF document of the
/// file named by `pdf`. UX29: or a mind map, its body given (`mindmap`).
String _newBody(Command cmd) {
  final blockId = _id(cmd, 'firstBlockId');
  // S5-2 (ADR-0150): a sketch's entry holds nothing of the drawing.
  if (cmd.payload['sketch'] != null) return DocumentBody.sketch(blockId).encode();
  final m = cmd.payload['mindmap'];
  if (m != null) {
    final stored = _body(m);
    if (documentKindOfStored(stored) != DocumentKind.mindmap) throw DomainRejection('a mind map document holds its map');
    return stored;
  }
  // UX30 (ADR-0146): or a flowchart, its body given (`flowchart`).
  final fc = cmd.payload['flowchart'];
  if (fc != null) {
    final stored = _body(fc);
    if (documentKindOfStored(stored) != DocumentKind.flowchart) throw DomainRejection('a flowchart document holds its flowchart');
    return stored;
  }
  final f = cmd.payload['pdf'];
  if (f == null) return DocumentBody.empty(blockId).encode();
  if (f is! Map || f['hash'] is! String || f['name'] is! String || f['size'] is! int || f['mime'] is! String) {
    throw DomainRejection('a PDF document names its file');
  }
  final body = DocumentBody.pdf(
      blockId, AttachmentRef(hash: f['hash'] as String, name: f['name'] as String, size: f['size'] as int, mime: f['mime'] as String));
  final why = body.validate();
  if (why != null) throw DomainRejection(why);
  return body.encode();
}

String _id(Command cmd, String key) {
  final v = cmd.payload[key];
  if (v is! String || v.isEmpty) throw DomainRejection('$key is needed');
  return v;
}

class DocumentCommandHandler implements CommandHandler {
  const DocumentCommandHandler({this.clock = const SystemClock(), this.sketchFileExists});
  final Clock clock;

  /// S5-2: whether a sketch's file is in the profile's store; needed to make a
  /// sketch (null: this handler makes none).
  final Future<bool> Function(String hash)? sketchFileExists;

  @override
  String get entityType => 'document';

  @override
  Future<Version?> currentVersion(TxContext tx, Command cmd) async {
    final db = (tx as DriftTx).db;
    final row = await (db.select(db.documents)..where((d) => d.id.equals(cmd.payload['id'] as String))).getSingleOrNull();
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

  /// The documents under [parentId]; at the top (UX28), those of [folderId]
  /// (null: in no live folder).
  Future<List<Keyed>> _siblings(AppDatabase db, String ws, String? parentId, {String? folderId, String? exclude}) async {
    final rows = await (db.select(db.documents)
          ..where((d) =>
              d.workspaceId.equals(ws) &
              d.deletedAt.isNull() &
              (parentId == null ? d.parentId.isNull() : d.parentId.equals(parentId))))
        .get();
    final live = parentId != null
        ? const <String>{}
        : {
            for (final f in await (db.select(db.documentFolders)
                  ..where((f) => f.workspaceId.equals(ws) & f.deletedAt.isNull() & f.archivedAt.isNull()))
                .get())
              f.id
          };
    bool here(DocumentRow d) {
      if (parentId != null) return true;
      final f = live.contains(d.folderId) ? d.folderId : null;
      return f == folderId;
    }

    final out = [for (final d in rows) if (d.id != exclude && here(d)) (id: d.id, key: d.orderKey)];
    return out..sort((a, b) => a.key == b.key ? a.id.compareTo(b.id) : a.key.compareTo(b.key));
  }

  /// A live parent of the same workspace, and no cycle (DOC-001).
  Future<void> _checkParent(AppDatabase db, String ws, String? id, String? parentId) async {
    if (parentId == null) return;
    final chain = <String>{};
    String? at = parentId;
    while (at != null && chain.add(at)) {
      final p = await (db.select(db.documents)..where((d) => d.id.equals(at!))).getSingleOrNull();
      if (p == null || p.workspaceId != ws) throw DomainRejection('the parent document is not here');
      if (at == parentId && p.deletedAt != null) throw DomainRejection('the parent document is in the trash');
      at = p.parentId;
    }
    if (id != null) {
      final why = DocumentTreeRules.moveError(docId: id, newParentId: parentId, newParentAncestorsIncludingSelf: chain);
      if (why != null) throw DomainRejection(why);
    }
  }

  /// The document and every live subdocument under it, at any depth.
  Future<List<DocumentRow>> _subtree(AppDatabase db, DocumentRow root, {DateTime? trashedAt}) async {
    final out = [root];
    for (var i = 0; i < out.length; i++) {
      final kids = await (db.select(db.documents)
            ..where((d) =>
                d.parentId.equals(out[i].id) &
                d.workspaceId.equals(root.workspaceId) &
                (trashedAt == null ? d.deletedAt.isNull() : d.deletedAt.equals(trashedAt))))
          .get();
      out.addAll(kids);
    }
    return out;
  }

  Future<DocumentRevisionRow> _revision(AppDatabase db, Command cmd, DocumentRow doc, String reason, DateTime now) async {
    final rid = _id(cmd, 'revisionId');
    if (await (db.select(db.documentRevisions)..where((r) => r.id.equals(rid))).getSingleOrNull() != null) {
      throw DomainRejection('a revision is written once');
    }
    final device = cmd.payload['deviceId'];
    final r = DocumentRevisionRow(
      id: rid,
      workspaceId: doc.workspaceId,
      ownerId: doc.ownerId,
      version: 1,
      createdAt: now,
      updatedAt: now,
      documentId: doc.id,
      documentVersion: doc.version,
      title: doc.title,
      body: doc.body,
      reason: reason,
      deviceId: device is String ? device : null,
    );
    await db.into(db.documentRevisions).insert(r.toCompanion(false));
    await _outbox(db, cmd, 'documentRevision', rid, 'create', null, r.toJson(), now);
    return r;
  }

  /// UX28: the folder a command puts a document in: none under a parent; a
  /// live folder of [ws] at the top.
  Future<String?> _folder(AppDatabase db, String ws, Command cmd, String? parentId) async {
    final f = cmd.payload['folderId'];
    if (parentId != null || f == null) return null;
    if (f is! String || !await liveFolder(db, ws, f)) throw DomainRejection('the folder is not here');
    return f;
  }

  @override
  Future<HandlerOutcome> apply(TxContext tx, Command cmd, Version newVersion) async {
    final db = (tx as DriftTx).db;
    final op = cmd.payload['op'] as String;
    final id = _id(cmd, 'id');
    final now = clock.now().utc;
    final ws = cmd.workspaceId;
    final doc = await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingleOrNull();

    HandlerOutcome outcome(String type, Map<String, Object?> change, String event, [Map<String, Object?>? extra]) =>
        HandlerOutcome(
            entityId: id, operationType: type, changeSet: {'id': id, ...change}, events: [DomainEvent(event, {'id': id, ...?extra})]);

    Future<DocumentRow> write(DocumentsCompanion change) async {
      await (db.update(db.documents)..where((d) => d.id.equals(id)))
          .write(change.copyWith(version: Value(newVersion.value), updatedAt: Value(now)));
      return (await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingle());
    }

    if (op == 'create') {
      if (doc != null) throw DomainRejection('the document already exists');
      final title = _title(cmd);
      final parentId = cmd.payload['parentId'] as String?;
      await _checkParent(db, ws, null, parentId);
      final folderId = await _folder(db, ws, cmd, parentId);
      final siblings = await _siblings(db, ws, parentId, folderId: folderId);
      final key = cmd.payload.containsKey('afterId') ? keyAfter(siblings, cmd.payload['afterId']) : keyAtEnd(siblings);
      final body = _newBody(cmd);
      await db.into(db.documents).insert(DocumentsCompanion.insert(
            id: id,
            workspaceId: ws,
            ownerId: cmd.actor.id,
            createdAt: now,
            updatedAt: now,
            parentId: Value(parentId),
            folderId: Value(folderId),
            title: title,
            body: body,
            orderKey: Value(key),
            version: Value(newVersion.value),
          ));
      final created = (await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingle());
      final r = await _revision(db, cmd, created, 'save', now);
      if (cmd.payload['sketch'] != null) {
        final exists = sketchFileExists;
        if (exists == null) throw DomainRejection('this handler makes no sketch');
        await createSketchContent(db: db, cmd: cmd, id: id, ownerId: created.ownerId, now: now, fileExists: exists);
      }
      return outcome('create', {'title': title, 'parentId': parentId, 'folderId': folderId}, 'DocumentCreated', {'revisionId': r.id});
    }

    if (doc == null || doc.workspaceId != ws) throw DomainRejection('document not found');

    if (op == 'restore') {
      if (doc.deletedAt == null || doc.purgedAt != null) throw DomainRejection('the document is not in the trash');
      final gone = await _subtree(db, doc, trashedAt: doc.deletedAt);
      // Back where it was, unless its parent is not live: then at the top.
      String? parentId = doc.parentId;
      if (parentId != null) {
        final p = await (db.select(db.documents)..where((d) => d.id.equals(parentId!))).getSingleOrNull();
        if (p == null || p.deletedAt != null || p.workspaceId != ws) parentId = null;
      }
      // UX28: in its folder again, unless the folder is away: then in none.
      final folderId = doc.folderId != null && await liveFolder(db, ws, doc.folderId!) ? doc.folderId : null;
      await write(DocumentsCompanion(
          deletedAt: const Value(null), deletedBy: const Value(null), parentId: Value(parentId), folderId: Value(folderId)));
      for (final sub in gone.skip(1)) {
        final next = sub.copyWith(deletedAt: const Value(null), deletedBy: const Value(null), version: sub.version + 1, updatedAt: now);
        await db.into(db.documents).insertOnConflictUpdate(next.toCompanion(false));
        await _outbox(db, cmd, 'document', sub.id, 'update', sub.version, next.toJson(), now);
      }
      return outcome('update', {'tombstone': false, 'with': gone.length - 1}, 'DocumentRestored');
    }
    if (doc.deletedAt != null) throw DomainRejection('the document is in the trash');
    // S5-2: links and pins would sync as records of a sketch that stays on the
    // device (until S5-4), so a sketch takes none.
    if (const {'link', 'unlink', 'pin', 'movePin', 'unpin'}.contains(op) && documentKindOfStored(doc.body) == DocumentKind.sketch) {
      throw DomainRejection('a sketch takes no links or pins');
    }

    switch (op) {
      case 'save':
        // P05a T4 (ADR-0069): a body this app cannot read is never written
        // over; restoring a readable revision is the way back.
        final DocumentKind kind;
        try {
          kind = DocumentBody.decode(doc.body).kind;
        } on FormatException {
          throw DomainRejection('the document cannot be read here');
        }
        final title = _title(cmd);
        final body = _body(cmd.payload['body']);
        // UX19 (ADR-0135): a document stays what it was made as.
        if (documentKindOfStored(body) != kind) throw DomainRejection('a document keeps its kind');
        if (title == doc.title && body == doc.body) throw DomainRejection('nothing changed');
        final saved = await write(DocumentsCompanion(title: Value(title), body: Value(body)));
        final r = await _revision(db, cmd, saved, 'save', now);
        return outcome('update', {'title': title, 'revisionId': r.id}, 'DocumentRevised', {'revisionId': r.id});

      case 'restoreRevision':
        final from = _id(cmd, 'fromRevisionId');
        final old = await (db.select(db.documentRevisions)..where((r) => r.id.equals(from))).getSingleOrNull();
        if (old == null || old.documentId != id || old.deletedAt != null) throw DomainRejection('revision not found');
        // UX19: an earlier version brings back what the document was then
        // (a PDF an older app had turned into text is a PDF again).
        if (old.title == doc.title && old.body == doc.body) throw DomainRejection('the document is already like this');
        final saved = await write(DocumentsCompanion(title: Value(old.title), body: Value(old.body)));
        final r = await _revision(db, cmd, saved, 'restore', now);
        return outcome('update', {'from': from, 'revisionId': r.id}, 'DocumentRevised', {'revisionId': r.id, 'restored': from});

      case 'move':
        final parentId = cmd.payload['parentId'] as String?;
        await _checkParent(db, ws, id, parentId);
        final folderId = await _folder(db, ws, cmd, parentId);
        final key = keyAfter(await _siblings(db, ws, parentId, folderId: folderId, exclude: id), cmd.payload['afterId']);
        await write(DocumentsCompanion(parentId: Value(parentId), folderId: Value(folderId), orderKey: Value(key)));
        return outcome('update', {'parentId': parentId, 'folderId': folderId, 'orderKey': key}, 'DocumentMoved');

      case 'trash':
        // Its subdocuments go with it, at the same time, so a restore brings
        // back exactly those (as a list with its tasks, ORDER-004).
        final all = await _subtree(db, doc);
        await write(DocumentsCompanion(deletedAt: Value(now), deletedBy: Value(cmd.actor.toString())));
        for (final sub in all.skip(1)) {
          final next = sub.copyWith(
              deletedAt: Value(now), deletedBy: Value(cmd.actor.toString()), version: sub.version + 1, updatedAt: now);
          await db.into(db.documents).insertOnConflictUpdate(next.toCompanion(false));
          await _outbox(db, cmd, 'document', sub.id, 'delete', sub.version, next.toJson(), now);
        }
        return outcome('delete', {'tombstone': true, 'with': all.length - 1}, 'DocumentTrashed');

      case 'link':
      case 'unlink':
        final type = cmd.payload['itemType'];
        final itemId = cmd.payload['itemId'] as String?;
        if (!documentItemTypes.contains(type) || itemId == null) throw DomainRejection('a task, an event or a goal is needed');
        final lid = documentLinkIdOf(id, type as String, itemId);
        final existing = await (db.select(db.documentLinks)..where((l) => l.id.equals(lid))).getSingleOrNull();
        // P05a T5 (ADR-0070): a link left behind in another workspace by a
        // move is not this workspace's to change (as a goal link).
        if (existing != null && existing.workspaceId != ws) {
          throw DomainRejection(op == 'link' ? 'linked in another workspace' : 'not linked');
        }
        final live = existing != null && existing.deletedAt == null;
        final DocumentLinkRow next;
        if (op == 'link') {
          if (live) throw DomainRejection('already linked');
          final (itemWs, trashed) = switch (type) {
            'task' => await (db.select(db.tasks)..where((t) => t.id.equals(itemId)))
                .getSingleOrNull()
                .then((t) => (t?.workspaceId, t?.deletedAt != null)),
            'event' => await (db.select(db.events)..where((e) => e.id.equals(itemId)))
                .getSingleOrNull()
                .then((e) => (e?.workspaceId, e?.deletedAt != null)),
            _ => await (db.select(db.goals)..where((g) => g.id.equals(itemId)))
                .getSingleOrNull()
                .then((g) => (g?.workspaceId, g?.deletedAt != null)),
          };
          if (itemWs == null || trashed) throw DomainRejection('$type not found');
          if (itemWs != ws) throw DomainRejection('the $type is in another workspace');
          next = existing == null
              ? DocumentLinkRow(
                  id: lid,
                  workspaceId: ws,
                  ownerId: doc.ownerId,
                  version: 1,
                  createdAt: now,
                  updatedAt: now,
                  documentId: id,
                  itemType: type,
                  itemId: itemId)
              : existing.copyWith(
                  deletedAt: const Value(null), deletedBy: const Value(null), version: existing.version + 1, updatedAt: now);
        } else {
          if (!live) throw DomainRejection('not linked');
          next = existing.copyWith(
              deletedAt: Value(now), deletedBy: Value(cmd.actor.toString()), version: existing.version + 1, updatedAt: now);
        }
        await db.into(db.documentLinks).insertOnConflictUpdate(next.toCompanion(false));
        await _outbox(db, cmd, 'documentLink', lid, op == 'unlink' ? 'delete' : (existing == null ? 'create' : 'update'),
            existing?.version, next.toJson(), now);
        await write(const DocumentsCompanion());
        return outcome('update', {'link': lid, 'change': op}, op == 'link' ? 'DocumentLinked' : 'DocumentUnlinked',
            {'itemType': type, 'itemId': itemId});

      case 'pin':
      case 'movePin':
      case 'unpin':
        // UX25 (ADR-0141): a span to read it in; the document's version moves
        // with it, as with a link.
        final pinId = cmd.payload['pinId'];
        if (pinId is! String || pinId.isEmpty || pinId.length > maxPinIdLength) throw DomainRejection('a pin needs an id');
        final existing = await (db.select(db.documentPins)..where((p) => p.id.equals(pinId))).getSingleOrNull();
        final DocumentPinRow next;
        if (op == 'pin') {
          if (existing != null) throw DomainRejection('the pin already exists');
        } else if (existing == null || existing.deletedAt != null || existing.documentId != id || existing.workspaceId != ws) {
          throw DomainRejection('pin not found');
        }
        if (op == 'unpin') {
          next = existing!.copyWith(
              deletedAt: Value(now), deletedBy: Value(cmd.actor.toString()), version: existing.version + 1, updatedAt: now);
        } else {
          final p = cmd.payload;
          final why = pinSpanError(p['day'], p['startTime'], p['endTime'], p['zone']);
          if (why != null) throw DomainRejection(why);
          final (day, start, end, zone) = (p['day'] as String, p['startTime'] as String, p['endTime'] as String, p['zone'] as String);
          if (existing != null &&
              existing.day == day &&
              existing.startTime == start &&
              existing.endTime == end &&
              existing.zone == zone) {
            throw DomainRejection('nothing changed');
          }
          next = existing == null
              ? DocumentPinRow(
                  id: pinId,
                  workspaceId: ws,
                  ownerId: doc.ownerId,
                  version: 1,
                  createdAt: now,
                  updatedAt: now,
                  documentId: id,
                  day: day,
                  startTime: start,
                  endTime: end,
                  zone: zone)
              : existing.copyWith(day: day, startTime: start, endTime: end, zone: zone, version: existing.version + 1, updatedAt: now);
        }
        await db.into(db.documentPins).insertOnConflictUpdate(next.toCompanion(false));
        await _outbox(db, cmd, 'documentPin', pinId, switch (op) { 'pin' => 'create', 'unpin' => 'delete', _ => 'update' },
            existing?.version, next.toJson(), now);
        await write(const DocumentsCompanion());
        return outcome('update', {'pin': pinId, 'change': op}, switch (op) {
          'pin' => 'DocumentPinned',
          'unpin' => 'DocumentUnpinned',
          _ => 'DocumentPinMoved',
        });
    }
    throw DomainRejection('unknown op: $op');
  }
}
