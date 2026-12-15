// P05a T3 (ADR-0068): document commands and reads for the shown workspace
// (personal or a shared space, P04b), through the gateway.
import 'package:application/application.dart';
import 'package:domain/domain.dart' show documentKindOfStored, documentTitleError, relationsOf, resolveLink, withLinkTitles;
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:uuid/uuid.dart';

import 'app_database.dart';
import 'document_command_handler.dart';
import 'document_folder_handler.dart';
import 'flowchart_bodies.dart';
import 'mind_map_bodies.dart';
import 'profile_store.dart';
import 'search_index.dart';

class DriftDocumentService implements DocumentService {
  DriftDocumentService(this.db, this.gateway, {this.clock = const SystemClock(), this.deviceId})
      : _store = ProfileStore(db),
        _handler = DocumentCommandHandler(clock: clock);

  final AppDatabase db;
  final CommandGateway gateway;
  final Clock clock;

  /// Named in each revision (which device saved it).
  final String? deviceId;
  final ProfileStore _store;
  final DocumentCommandHandler _handler;
  final _uuid = const Uuid();

  Future<CommandResult> _run(String type, Map<String, Object?> payload, {Version? expected, CommandHandler? handler}) async {
    final ctx = await _store.commandContext();
    if (ctx == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'no active profile');
    return gateway.execute(
      Command(
        operationId: _uuid.v7(),
        actor: ctx.actor,
        workspaceId: ctx.workspaceId,
        type: type,
        payload: payload,
        expectedVersion: expected,
        issuedAt: clock.now(),
      ),
      handler ?? _handler,
    );
  }

  Future<DocumentRow?> _row(String id) => (db.select(db.documents)..where((d) => d.id.equals(id))).getSingleOrNull();

  Future<CommandResult> _update(String type, String id, Map<String, Object?> payload) async {
    final d = await _row(id);
    if (d == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'document not found');
    return _run(type, {...payload, 'id': id}, expected: Version(d.version));
  }

  @override
  Future<CommandResult> create(String title, {String? parentId, String? folderId, String? afterId}) => _run('CreateDocument', {
        'op': 'create',
        'id': _uuid.v7(),
        'revisionId': _uuid.v7(),
        'firstBlockId': _uuid.v4().substring(0, 8),
        'title': title,
        'parentId': parentId,
        if (folderId != null) 'folderId': folderId,
        if (afterId != null) 'afterId': afterId,
      });

  @override
  Future<CommandResult> createPdf(String title, AttachmentRef file, {String? parentId, String? folderId, String? afterId}) =>
      _run('CreateDocument', {
        'op': 'create',
        'id': _uuid.v7(),
        'revisionId': _uuid.v7(),
        'firstBlockId': _uuid.v4().substring(0, 8),
        'title': title,
        'parentId': parentId,
        if (folderId != null) 'folderId': folderId,
        if (afterId != null) 'afterId': afterId,
        'pdf': file.toJson(),
      });

  /// UX29 (ADR-0145): a mind map document with only its root (titled as it).
  @override
  Future<CommandResult> createMindMap(String title, {String? parentId, String? folderId, String? afterId}) async {
    if (documentTitleError(title) case final why?) return CommandFailure(CommandFailureKind.validationFailed, reason: why);
    final blockId = _uuid.v4().substring(0, 8);
    return _run('CreateDocument', {
      'op': 'create',
      'id': _uuid.v7(),
      'revisionId': _uuid.v7(),
      'firstBlockId': blockId,
      'title': title,
      'parentId': parentId,
      if (folderId != null) 'folderId': folderId,
      if (afterId != null) 'afterId': afterId,
      'mindmap': newMindMapBody(title.trim(), blockId: blockId).encode(),
    });
  }

  /// UX30 (ADR-0146): a flowchart document: a Start step joined to an End.
  @override
  Future<CommandResult> createFlowchart(String title, {String? parentId, String? folderId, String? afterId}) async {
    if (documentTitleError(title) case final why?) return CommandFailure(CommandFailureKind.validationFailed, reason: why);
    final blockId = _uuid.v4().substring(0, 8);
    return _run('CreateDocument', {
      'op': 'create',
      'id': _uuid.v7(),
      'revisionId': _uuid.v7(),
      'firstBlockId': blockId,
      'title': title,
      'parentId': parentId,
      if (folderId != null) 'folderId': folderId,
      if (afterId != null) 'afterId': afterId,
      'flowchart': newFlowchartBody(title.trim(), blockId: blockId, id: _uuid.v7(), now: clock.now().utc).encode(),
    });
  }

  @override
  Future<CommandResult> save(String id, {required String title, required DocumentBody body}) async {
    final d = await _row(id);
    if (d == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'document not found');
    // UX29: a mind map (UX30: a flowchart) as it would be stored, so an
    // unchanged one writes nothing.
    if (body.kind.holdsData) {
      try {
        body = storedDataBody(body);
      } on FormatException catch (e) {
        return CommandFailure(CommandFailureKind.validationFailed, reason: e.message);
      }
    }
    // P05a T6 (ADR-0071): each `[[…]]` link is stored with its target's
    // current title (live, in the same workspace), so search finds what is
    // shown; a broken link keeps its text (DOC-003).
    final stored = await _withCurrentTitles(body, d.workspaceId);
    // Saving what is stored writes nothing: leaving or idling (C7) on an
    // unchanged document is no revision.
    if (d.deletedAt == null && title.trim() == d.title && stored.encode() == d.body) {
      return CommandOk(id, Version(d.version), const []);
    }
    return _run('SaveDocument', {
      'op': 'save',
      'id': id,
      'revisionId': _uuid.v7(),
      'title': title,
      'body': stored.encode(),
      'deviceId': deviceId,
    }, expected: Version(d.version));
  }

  Future<DocumentBody> _withCurrentTitles(DocumentBody body, String workspaceId) async {
    final targets = relationsOf(parentId: null, body: body).docLinks;
    if (targets.isEmpty) return body;
    final live = {
      for (final t in await (db.select(db.documents)
            ..where((x) => x.id.isIn(targets) & x.workspaceId.equals(workspaceId) & x.deletedAt.isNull()))
          .get())
        t.id: t.title
    };
    return withLinkTitles(body, (id) => live[id]);
  }

  @override
  Future<CommandResult> rename(String id, String title) async {
    final d = await _row(id);
    if (d == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'document not found');
    final DocumentBody body;
    try {
      body = DocumentBody.decode(d.body);
    } on FormatException {
      return const CommandFailure(CommandFailureKind.validationFailed, reason: 'the document cannot be read here');
    }
    return save(id, title: title, body: body);
  }

  @override
  Future<CommandResult> move(String id, {String? parentId, String? folderId, String? afterId}) =>
      _update('MoveDocument', id, {'op': 'move', 'parentId': parentId, 'folderId': folderId, 'afterId': afterId});

  // UX28 (ADR-0144): folders.
  static const _folders = DocumentFolderCommandHandler();

  Future<CommandResult> _onFolder(String type, String id, Map<String, Object?> payload) async {
    final f = await (db.select(db.documentFolders)..where((x) => x.id.equals(id))).getSingleOrNull();
    if (f == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'folder not found');
    return _run(type, {...payload, 'id': id}, expected: Version(f.version), handler: _folders);
  }

  @override
  Future<CommandResult> createFolder(String title) =>
      _run('CreateDocumentFolder', {'op': 'create', 'id': _uuid.v7(), 'title': title}, handler: _folders);

  @override
  Future<CommandResult> renameFolder(String id, String title) =>
      _onFolder('RenameDocumentFolder', id, {'op': 'rename', 'title': title});

  @override
  Future<CommandResult> setFolderColor(String id, int? colorIndex) =>
      _onFolder('SetDocumentFolderColor', id, {'op': 'setColor', 'colorIndex': colorIndex});

  @override
  Future<CommandResult> moveFolder(String id, {String? afterId}) =>
      _onFolder('MoveDocumentFolder', id, {'op': 'move', 'afterId': afterId});

  @override
  Future<CommandResult> trashFolder(String id) => _onFolder('TrashDocumentFolder', id, {'op': 'trash'});

  @override
  Future<CommandResult> restoreFolder(String id) => _onFolder('RestoreDocumentFolder', id, {'op': 'restore'});

  @override
  Future<CommandResult> trash(String id) => _update('TrashDocument', id, {'op': 'trash'});

  @override
  Future<CommandResult> restore(String id) => _update('RestoreDocument', id, {'op': 'restore'});

  @override
  Future<CommandResult> restoreRevision(String id, String revisionId) => _update('RestoreDocumentRevision', id,
      {'op': 'restoreRevision', 'revisionId': _uuid.v7(), 'fromRevisionId': revisionId, 'deviceId': deviceId});

  @override
  Future<CommandResult> link(String id, DocumentItemType type, String itemId) =>
      _update('LinkDocument', id, {'op': 'link', 'itemType': type.name, 'itemId': itemId});

  @override
  Future<CommandResult> unlink(String id, DocumentItemType type, String itemId) =>
      _update('UnlinkDocument', id, {'op': 'unlink', 'itemType': type.name, 'itemId': itemId});

  /// UX25 (ADR-0141): a span as a pin's columns; null when it is not timed
  /// on one day of one zone.
  static Map<String, Object?>? _span(SchedulePointInput start, SchedulePointInput end) {
    if (!start.isTimed || !end.isTimed || start.date != end.date || start.zone != end.zone) return null;
    return {'day': '${start.date}', 'startTime': '${start.time}', 'endTime': '${end.time}', 'zone': start.zone};
  }

  static const _notOneDay = CommandFailure(CommandFailureKind.validationFailed, reason: 'a pin is a span of one day');

  @override
  Future<CommandResult> pin(String id, SchedulePointInput start, SchedulePointInput end) async {
    final span = _span(start, end);
    if (span == null) return _notOneDay;
    return _update('PinDocument', id, {'op': 'pin', 'pinId': _uuid.v7(), ...span});
  }

  @override
  Future<CommandResult> movePin(String id, String pinId, SchedulePointInput start, SchedulePointInput end) async {
    final span = _span(start, end);
    if (span == null) return _notOneDay;
    return _update('MoveDocumentPin', id, {'op': 'movePin', 'pinId': pinId, ...span});
  }

  @override
  Future<CommandResult> unpin(String id, String pinId) => _update('UnpinDocument', id, {'op': 'unpin', 'pinId': pinId});
}

class DriftDocumentQueries implements DocumentQueries {
  DriftDocumentQueries(this.db) : _store = ProfileStore(db);
  final AppDatabase db;
  final ProfileStore _store;

  Future<String?> _workspace() async => (await _store.getActiveProfile())?.activeWorkspaceId.value;

  DocumentNodeView _node(DocumentRow d, {String? folderId}) => DocumentNodeView(
      id: d.id, title: d.title, parentId: d.parentId, orderKey: d.orderKey, kind: documentKindOfStored(d.body), folderId: folderId);

  /// Parents before their children; siblings by order key, then id. UX28:
  /// a top-level document's folder when it is one of [folders] (live).
  List<DocumentNodeView> _treeOrder(List<DocumentRow> rows, {Set<String> folders = const {}}) {
    final ids = {for (final d in rows) d.id};
    DocumentNodeView node(DocumentRow d) =>
        _node(d, folderId: !ids.contains(d.parentId) && folders.contains(d.folderId) ? d.folderId : null);
    final byParent = <String?, List<DocumentRow>>{};
    for (final d in rows) {
      // A parent that is not live here: shown at the top.
      byParent.putIfAbsent(ids.contains(d.parentId) ? d.parentId : null, () => []).add(d);
    }
    for (final l in byParent.values) {
      l.sort((a, b) => a.orderKey == b.orderKey ? a.id.compareTo(b.id) : a.orderKey.compareTo(b.orderKey));
    }
    final out = <DocumentNodeView>[];
    void walk(String? parent) {
      for (final d in byParent[parent] ?? const <DocumentRow>[]) {
        out.add(node(d));
        walk(d.id);
      }
    }

    void walkFrom(String parent, Set<String> seen) {
      for (final d in byParent[parent] ?? const <DocumentRow>[]) {
        if (!seen.add(d.id)) continue;
        out.add(node(d));
        walkFrom(d.id, seen);
      }
    }

    walk(null);
    // P05a T4 (ADR-0069): two moves on two devices can merge into a loop (A
    // under B here, B under A there). Nothing in it is reachable from the
    // top, so each loop is shown from its smallest id, the same on every
    // device; nothing disappears from the tree.
    final shown = {for (final n in out) n.id};
    final rest = [for (final d in rows) if (!shown.contains(d.id)) d]..sort((a, b) => a.id.compareTo(b.id));
    for (final d in rest) {
      if (shown.contains(d.id)) continue;
      final start = out.length;
      out.add(node(d));
      walkFrom(d.id, shown..add(d.id));
      for (final n in out.skip(start)) {
        shown.add(n.id);
      }
    }
    return out;
  }

  Future<List<DocumentNodeView>> _tree() async {
    final ws = await _workspace();
    if (ws == null) return const [];
    final rows = await (db.select(db.documents)..where((d) => d.workspaceId.equals(ws) & d.deletedAt.isNull() & d.archivedAt.isNull())).get();
    return _treeOrder(rows, folders: {for (final f in await _liveFolders(ws)) f.id});
  }

  Future<List<DocumentFolderRow>> _liveFolders(String ws) async => (await (db.select(db.documentFolders)
            ..where((f) => f.workspaceId.equals(ws) & f.deletedAt.isNull() & f.archivedAt.isNull()))
          .get())
    ..sort((a, b) => a.orderKey == b.orderKey ? a.id.compareTo(b.id) : a.orderKey.compareTo(b.orderKey));

  @override
  Stream<List<DocumentNodeView>> watchTree() async* {
    yield await _tree();
    yield* db.tableUpdates(TableUpdateQuery.onAllTables([db.documents, db.documentFolders])).asyncMap((_) => _tree());
  }

  Future<List<DocumentFolderView>> _folders() async {
    final ws = await _workspace();
    if (ws == null) return const [];
    return [
      for (final f in await _liveFolders(ws)) DocumentFolderView(id: f.id, title: f.title, orderKey: f.orderKey, colorIndex: f.colorIndex)
    ];
  }

  @override
  Stream<List<DocumentFolderView>> watchFolders() async* {
    yield await _folders();
    yield* db.tableUpdates(TableUpdateQuery.onAllTables([db.documentFolders])).asyncMap((_) => _folders());
  }

  @override
  Future<DocumentView?> document(String id) async {
    final ws = await _workspace();
    final d = await (db.select(db.documents)..where((x) => x.id.equals(id))).getSingleOrNull();
    if (d == null || d.workspaceId != ws) return null;
    DocumentBody? body;
    try {
      body = DocumentBody.decode(d.body);
    } on FormatException {
      body = null;
    }
    return DocumentView(
      id: d.id,
      title: d.title,
      body: body ?? DocumentBody([]),
      isUnreadable: body == null,
      version: d.version,
      updatedAt: Instant(d.updatedAt.toUtc()),
      parentId: d.parentId,
      isTrashed: d.deletedAt != null,
      changedBy: d.changedBy,
    );
  }

  @override
  Future<List<DocumentRevisionView>> revisions(String id) async {
    final ws = await _workspace();
    final rows = await (db.select(db.documentRevisions)
          ..where((r) => r.documentId.equals(id) & r.deletedAt.isNull())
          ..orderBy([(r) => OrderingTerm.desc(r.documentVersion), (r) => OrderingTerm.desc(r.createdAt)]))
        .get();
    return [
      for (final r in rows)
        if (r.workspaceId == ws)
          DocumentRevisionView(
            id: r.id,
            documentVersion: r.documentVersion,
            title: r.title,
            reason: RevisionReason.values.where((x) => x.name == r.reason).firstOrNull ?? RevisionReason.save,
            savedAt: Instant(r.createdAt.toUtc()),
            author: r.changedBy,
            deviceId: r.deviceId,
          ),
    ];
  }

  @override
  Future<(String, DocumentBody)?> revisionContent(String revisionId) async {
    final ws = await _workspace();
    final r = await (db.select(db.documentRevisions)..where((x) => x.id.equals(revisionId))).getSingleOrNull();
    if (r == null || r.workspaceId != ws) return null;
    try {
      return (r.title, DocumentBody.decode(r.body));
    } on FormatException {
      return null;
    }
  }

  @override
  Future<List<DocumentItemLinkView>> linksOf(String id) async {
    // P05a T5 (ADR-0070): a link shows where its document is: one left
    // behind by a move into or out of a space does not.
    final ws = await _workspace();
    final rows = await (db.select(db.documentLinks)
          ..where((l) => l.documentId.equals(id) & l.deletedAt.isNull() & l.workspaceId.equals(ws ?? ''))
          ..orderBy([(l) => OrderingTerm(expression: l.createdAt), (l) => OrderingTerm(expression: l.id)]))
        .get();
    return [for (final l in rows) await _item(DocumentItemType.values.byName(l.itemType), l.itemId)];
  }

  /// P05a T6: a linked item read from its own table (as goal links are).
  Future<DocumentItemLinkView> _item(DocumentItemType type, String id) async {
    DocumentItemLinkView view(String? title, LinkedItemState state) =>
        DocumentItemLinkView(itemType: type, itemId: id, title: title, state: title == null ? LinkedItemState.missing : state);
    switch (type) {
      case DocumentItemType.task:
        final t = await (db.select(db.tasks)..where((x) => x.id.equals(id))).getSingleOrNull();
        return view(
            t?.title,
            t?.deletedAt != null
                ? LinkedItemState.trashed
                : switch (t?.status) { 'done' => LinkedItemState.done, 'cancelled' => LinkedItemState.cancelled, _ => LinkedItemState.open });
      case DocumentItemType.event:
        final e = await (db.select(db.events)..where((x) => x.id.equals(id))).getSingleOrNull();
        return view(
            e?.title,
            e?.deletedAt != null
                ? LinkedItemState.trashed
                : e?.status == 'cancelled'
                    ? LinkedItemState.cancelled
                    : LinkedItemState.open);
      case DocumentItemType.goal:
        final g = await (db.select(db.goals)..where((x) => x.id.equals(id))).getSingleOrNull();
        return view(g?.title, g?.deletedAt != null ? LinkedItemState.trashed : g?.status == 'done' ? LinkedItemState.done : LinkedItemState.open);
    }
  }

  @override
  Future<List<DocumentNodeView>> documentsOf(DocumentItemType type, String itemId) async {
    final ws = await _workspace();
    if (ws == null) return const [];
    final links = await (db.select(db.documentLinks)
          ..where((l) => l.itemType.equals(type.name) & l.itemId.equals(itemId) & l.deletedAt.isNull() & l.workspaceId.equals(ws)))
        .get();
    final docs = await (db.select(db.documents)
          ..where((d) => d.id.isIn([for (final l in links) l.documentId]) & d.workspaceId.equals(ws) & d.deletedAt.isNull()))
        .get();
    return [for (final d in docs..sort(_byTitle)) _node(d)];
  }

  static int _byTitle(DocumentRow a, DocumentRow b) {
    final t = a.title.toLowerCase().compareTo(b.title.toLowerCase());
    return t != 0 ? t : a.id.compareTo(b.id);
  }

  @override
  Future<Map<String, DocumentLinkTarget>> linkTargets(Iterable<String> ids) async {
    final ws = await _workspace();
    final wanted = ids.toSet();
    final rows = ws == null || wanted.isEmpty
        ? const <DocumentRow>[]
        : await (db.select(db.documents)..where((d) => d.id.isIn(wanted) & d.workspaceId.equals(ws))).get();
    final here = {for (final d in rows) d.id: d};
    return {
      for (final id in wanted)
        id: switch (resolveLink(id, (x) => here[x] == null ? null : here[x]!.deletedAt != null)) {
          LinkState.missing => DocumentLinkTarget(id: id, state: LinkState.missing),
          final s => DocumentLinkTarget(id: id, state: s, title: here[id]!.title),
        },
    };
  }

  @override
  Future<List<BacklinkView>> backlinks(String id) async {
    final ws = await _workspace();
    if (ws == null) return const [];
    final out = <BacklinkView>[];
    for (final from in await backlinkIdsIn(db, ws, id)) {
      final d = (await _row(from))!;
      DocumentBody body;
      try {
        body = DocumentBody.decode(d.body);
      } on FormatException {
        continue; // the index holds no link of a body it cannot read
      }
      out.add(BacklinkView(id: d.id, title: d.title, snippets: backlinkSnippets(body, id)));
    }
    // By title, letter case aside (as an item's documents).
    int key(BacklinkView a, BacklinkView b) {
      final t = a.title.toLowerCase().compareTo(b.title.toLowerCase());
      return t != 0 ? t : a.id.compareTo(b.id);
    }

    return out..sort(key);
  }

  Future<DocumentRow?> _row(String id) => (db.select(db.documents)..where((d) => d.id.equals(id))).getSingleOrNull();

  @override
  Future<List<DocumentNodeView>> linkCandidates(String typed, {String? excludeId}) async {
    final ws = await _workspace();
    if (ws == null) return const [];
    const most = 20;
    if (typed.trim().isEmpty) {
      final rows = await (db.select(db.documents)
            ..where((d) => d.workspaceId.equals(ws) & d.deletedAt.isNull() & d.archivedAt.isNull() & d.id.equals(excludeId ?? '').not())
            ..orderBy([(d) => OrderingTerm.desc(d.updatedAt), (d) => OrderingTerm(expression: d.id)])
            ..limit(most))
          .get();
      return [for (final d in rows) _node(d)];
    }
    final ids = [
      for (final x in await searchDocumentTitleIdsIn(db, ws, typed, limit: most + 1))
        if (x != excludeId) x
    ];
    final rows = {for (final d in await (db.select(db.documents)..where((d) => d.id.isIn(ids))).get()) d.id: d};
    return [for (final x in ids.take(most)) _node(rows[x]!)];
  }

  @override
  Future<List<DocumentNodeView>> trashed() async {
    final ws = await _workspace();
    if (ws == null) return const [];
    final rows = await (db.select(db.documents)..where((d) => d.workspaceId.equals(ws) & d.deletedAt.isNotNull() & d.purgedAt.isNull())).get();
    // Only what was trashed on its own: a subdocument that went with its
    // parent comes back with it.
    final byId = {for (final d in rows) d.id: d};
    final tops = [
      for (final d in rows)
        if (d.parentId == null || byId[d.parentId]?.deletedAt != d.deletedAt) d
    ];
    return [for (final d in tops..sort((a, b) => b.deletedAt!.compareTo(a.deletedAt!))) _node(d)];
  }
}
