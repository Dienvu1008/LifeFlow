// P05a T8: in-memory documents, search and attachments for the UI tests.
// Calls are recorded (`doc.create:<title>`, `doc.save:<id>:<text>`, …); the
// rules are the few the screens rely on (a revision per save, nothing saved
// when nothing changed, the trash takes subdocuments).
import 'dart:async';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;
import 'package:flutter/foundation.dart' show listEquals;
import 'package:foundation/foundation.dart';
import 'package:mindmap_flutter/mindmap_flutter.dart' show MindMap, MindMapCodec, SequentialIdGenerator;

class FakeDoc {
  FakeDoc(this.id, this.title, this.body, {this.parentId, required this.order});
  final String id;
  String title;
  DocumentBody body;
  String? parentId;
  String? folderId; // UX28
  int order;
  int version = 1;
  bool trashed = false;
  bool unreadable = false;
  String? changedBy;
  final revisions = <DocumentRevisionView>[];
}

class FakeFolder {
  FakeFolder(this.id, this.title, {this.colorIndex});
  final String id;
  String title;
  int? colorIndex;
  bool trashed = false;
}

class FakeDocuments implements DocumentService, DocumentQueries, SearchQueries, AttachmentService {
  FakeDocuments(this.calls, {required this.tasks});
  final List<String> calls;

  /// The tasks searched by title (the world's).
  final List<TaskView> Function() tasks;
  final docs = <String, FakeDoc>{};
  final links = <(String doc, DocumentItemType type, String item)>[];
  final itemTitles = <String, String>{};
  final files = <String, Uint8List>{};

  /// P05b T2: the text of each page of a PDF on this device, by hash (found
  /// by search through the documents that name it).
  final pdfText = <String, List<String>>{};
  CommandFailure? failNext;

  /// The next save (not a create) is refused.
  CommandFailure? failSaveNext;
  final _changes = StreamController<void>.broadcast();
  var _n = 0;
  var _clock = 0;

  void dispose() => _changes.close();

  CommandFailure? _failure() {
    final f = failNext;
    failNext = null;
    return f;
  }

  static DocumentBody text(String s) => DocumentBody([DocBlock('b1', BlockType.paragraph, runs: [TextRun(s)])]);

  /// Test setup: a document (and its first revision).
  String put(String title, {String? parentId, DocumentBody? body, String? id, String? folderId}) {
    final d = FakeDoc(id ?? 'd${_n++}', title, body ?? DocumentBody([DocBlock('b1', BlockType.paragraph)]),
        parentId: parentId, order: _clock++)
      ..folderId = parentId == null ? folderId : null;
    docs[d.id] = d;
    _revision(d, RevisionReason.save);
    _changes.add(null);
    return d.id;
  }

  void _revision(FakeDoc d, RevisionReason reason) => d.revisions.insert(
      0,
      DocumentRevisionView(
          id: '${d.id}-r${d.version}',
          documentVersion: d.version,
          title: d.title,
          reason: reason,
          savedAt: Instant(DateTime.utc(2026, 11, 4, 9, d.version)),
          author: d.changedBy,
          deviceId: 'windows'));

  final _revisionBodies = <String, DocumentBody>{};

  // --- DocumentService ---------------------------------------------------------

  @override
  Future<CommandResult> create(String title, {String? parentId, String? folderId, String? afterId}) async {
    calls.add('doc.create:$title:$parentId${folderId == null ? '' : ':in=$folderId'}');
    final f = _failure();
    if (f != null) return f;
    final id = put(title, parentId: parentId, folderId: folderId);
    _revisionBodies['$id-r1'] = docs[id]!.body;
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> createPdf(String title, AttachmentRef file, {String? parentId, String? folderId, String? afterId}) async {
    calls.add('doc.createPdf:$title:${file.name}:$parentId${folderId == null ? '' : ':in=$folderId'}');
    final f = _failure();
    if (f != null) return f;
    final id = put(title, parentId: parentId, folderId: folderId, body: DocumentBody.pdf('b1', file));
    _revisionBodies['$id-r1'] = docs[id]!.body;
    return CommandOk(id, Version.initial, const []);
  }

  /// UX29: a mind map document: only its root (as the store makes it).
  @override
  Future<CommandResult> createMindMap(String title, {String? parentId, String? folderId, String? afterId}) async {
    calls.add('doc.createMindMap:$title:$parentId${folderId == null ? '' : ':in=$folderId'}');
    final f = _failure();
    if (f != null) return f;
    final t = title.trim();
    final map = MindMap.create(title: t, ids: SequentialIdGenerator(prefix: 'n'));
    final id = put(t, parentId: parentId, folderId: folderId, body: DocumentBody.mindMap('m', const MindMapCodec().encode(map), t));
    return CommandOk(id, Version.initial, const []);
  }

  /// UX30: a flowchart document: a Start step joined to an End step (as the
  /// store makes it).
  @override
  Future<CommandResult> createFlowchart(String title, {String? parentId, String? folderId, String? afterId}) async {
    calls.add('doc.createFlowchart:$title:$parentId${folderId == null ? '' : ':in=$folderId'}');
    final f = _failure();
    if (f != null) return f;
    final t = title.trim();
    fe.FlowNode step(String id, String type, double y, String text) =>
        fe.FlowNode(id: id, type: type, position: fe.Point(0, y), size: const fe.Size(120, 60), text: text);
    final doc = fe.FlowchartDocument(
      id: 'fc-${_n + 1}',
      title: t,
      createdAt: DateTime.utc(2026, 11, 4),
      nodes: [step('start', 'start', 0, 'Start'), step('end', 'end', 200, 'End')],
      edges: [fe.FlowEdge(id: 'e1', sourceId: 'start', targetId: 'end')],
    );
    final id = put(t, parentId: parentId, folderId: folderId, body: DocumentBody.flowchart('f', fe.encodeFlowchart(doc), 'Start\nEnd'));
    return CommandOk(id, Version.initial, const []);
  }

  @override
  Future<CommandResult> save(String id, {required String title, required DocumentBody body}) async {
    final d = docs[id]!;
    if (title.trim() == d.title && body.encode() == d.body.encode()) return CommandOk(id, Version(d.version), const []);
    calls.add('doc.save:$id:${title.trim()}:${body.plainText()}');
    final fs = failSaveNext;
    failSaveNext = null;
    if (fs != null) return fs;
    final f = _failure();
    if (f != null) return f;
    d
      ..title = title.trim()
      ..body = body
      ..version += 1;
    _revision(d, RevisionReason.save);
    _revisionBodies[d.revisions.first.id] = body;
    _changes.add(null);
    return CommandOk(id, Version(d.version), const []);
  }

  @override
  Future<CommandResult> rename(String id, String title) => save(id, title: title, body: docs[id]!.body);

  @override
  Future<CommandResult> move(String id, {String? parentId, String? folderId, String? afterId}) async {
    calls.add('doc.move:$id:$parentId${folderId == null ? '' : ':in=$folderId'}');
    if (afterId != null) calls.add('doc.after:$id:$afterId');
    docs[id]!
      ..parentId = parentId
      ..folderId = parentId == null ? folderId : null;
    // P06b W5: the place among its siblings, as the real service keeps it.
    final all = [for (final d in docs.values) if (d.id != id) d]..sort((a, b) => a.order.compareTo(b.order));
    final at = afterId == null
        ? all.indexWhere((d) => d.parentId == parentId && (parentId != null || d.folderId == folderId))
        : all.indexWhere((d) => d.id == afterId) + 1;
    all.insert(at < 0 ? all.length : at, docs[id]!);
    for (final (i, d) in all.indexed) {
      d.order = i;
    }
    _changes.add(null);
    return CommandOk(id, Version(docs[id]!.version), const []);
  }

  Iterable<FakeDoc> _subtree(String id) sync* {
    yield docs[id]!;
    for (final c in docs.values.where((d) => d.parentId == id)) {
      yield* _subtree(c.id);
    }
  }

  @override
  Future<CommandResult> trash(String id) async {
    calls.add('doc.trash:$id');
    final f = _failure();
    if (f != null) return f;
    for (final d in _subtree(id)) {
      d.trashed = true;
    }
    _changes.add(null);
    return CommandOk(id, Version(docs[id]!.version), const []);
  }

  @override
  Future<CommandResult> restore(String id) async {
    calls.add('doc.restore:$id');
    for (final d in _subtree(id)) {
      d.trashed = false;
    }
    _changes.add(null);
    return CommandOk(id, Version(docs[id]!.version), const []);
  }

  @override
  Future<CommandResult> restoreRevision(String id, String revisionId) async {
    calls.add('doc.restoreRevision:$id:$revisionId');
    final d = docs[id]!;
    d
      ..body = _revisionBodies[revisionId] ?? d.body
      ..version += 1;
    _revision(d, RevisionReason.restore);
    _changes.add(null);
    return CommandOk(id, Version(d.version), const []);
  }

  @override
  Future<CommandResult> link(String id, DocumentItemType type, String itemId) async {
    calls.add('doc.link:$id:${type.name}:$itemId');
    links.add((id, type, itemId));
    return CommandOk(id, Version(docs[id]!.version), const []);
  }

  @override
  Future<CommandResult> unlink(String id, DocumentItemType type, String itemId) async {
    calls.add('doc.unlink:$id:${type.name}:$itemId');
    links.remove((id, type, itemId));
    return CommandOk(id, Version(docs[id]!.version), const []);
  }

  // UX25 (ADR-0141): pins are recorded; the Calendar's range is the test's.
  CommandResult _pinned(String id, String call) {
    calls.add(call);
    if (_failure() case final f?) return f;
    return CommandOk(id, Version(docs[id]?.version ?? 1), const []);
  }

  @override
  Future<CommandResult> pin(String id, SchedulePointInput start, SchedulePointInput end) async =>
      _pinned(id, 'doc.pin:$id:$start-$end');

  @override
  Future<CommandResult> movePin(String id, String pinId, SchedulePointInput start, SchedulePointInput end) async =>
      _pinned(id, 'doc.movePin:$id:$pinId:$start-$end');

  @override
  Future<CommandResult> unpin(String id, String pinId) async => _pinned(id, 'doc.unpin:$id:$pinId');

  // --- DocumentQueries ---------------------------------------------------------

  DocumentNodeView _node(FakeDoc d) =>
      DocumentNodeView(
          id: d.id,
          title: d.title,
          parentId: d.parentId,
          orderKey: '${d.order}',
          kind: d.body.kind,
          folderId: d.parentId == null && folders.any((f) => f.id == d.folderId && !f.trashed) ? d.folderId : null);

  // --- UX28: folders ----------------------------------------------------------------
  final folders = <FakeFolder>[];

  /// Test setup: a folder at the end.
  String putFolder(String title, {int? colorIndex}) {
    final f = FakeFolder('f${_n++}', title, colorIndex: colorIndex);
    folders.add(f);
    _changes.add(null);
    return f.id;
  }

  CommandResult _folderDone(String id, String call) {
    calls.add(call);
    if (_failure() case final f?) return f;
    _changes.add(null);
    return CommandOk(id, Version.initial, const []);
  }

  FakeFolder _f(String id) => folders.firstWhere((f) => f.id == id);

  @override
  Future<CommandResult> createFolder(String title) async {
    final r = _folderDone('', 'doc.folder.create:$title');
    if (r is! CommandOk) return r;
    return CommandOk(putFolder(title), Version.initial, const []);
  }

  @override
  Future<CommandResult> renameFolder(String id, String title) async {
    _f(id).title = title;
    return _folderDone(id, 'doc.folder.rename:$id:$title');
  }

  @override
  Future<CommandResult> setFolderColor(String id, int? colorIndex) async {
    _f(id).colorIndex = colorIndex;
    return _folderDone(id, 'doc.folder.colour:$id:$colorIndex');
  }

  @override
  Future<CommandResult> moveFolder(String id, {String? afterId}) async {
    final f = _f(id);
    folders.remove(f);
    folders.insert(afterId == null ? 0 : folders.indexWhere((x) => x.id == afterId) + 1, f);
    return _folderDone(id, 'doc.folder.move:$id:$afterId');
  }

  @override
  Future<CommandResult> trashFolder(String id) async {
    _f(id).trashed = true;
    for (final d in docs.values.where((d) => d.parentId == null && d.folderId == id).toList()) {
      for (final s in _subtree(d.id)) {
        s.trashed = true;
      }
    }
    return _folderDone(id, 'doc.folder.trash:$id');
  }

  @override
  Future<CommandResult> restoreFolder(String id) async {
    _f(id).trashed = false;
    for (final d in docs.values.where((d) => d.parentId == null && d.folderId == id).toList()) {
      for (final s in _subtree(d.id)) {
        s.trashed = false;
      }
    }
    return _folderDone(id, 'doc.folder.restore:$id');
  }

  @override
  Stream<List<DocumentFolderView>> watchFolders() async* {
    List<DocumentFolderView> now() => [
          for (final (i, f) in folders.indexed)
            if (!f.trashed) DocumentFolderView(id: f.id, title: f.title, orderKey: '$i', colorIndex: f.colorIndex)
        ];
    yield now();
    await for (final _ in _changes.stream) {
      yield now();
    }
  }

  List<DocumentNodeView> _tree() {
    final live = [for (final d in docs.values) if (!d.trashed) d]..sort((a, b) => a.order.compareTo(b.order));
    final out = <DocumentNodeView>[];
    void walk(String? parent) {
      for (final d in live.where((d) => d.parentId == parent)) {
        out.add(_node(d));
        walk(d.id);
      }
    }

    walk(null);
    return out;
  }

  @override
  Stream<List<DocumentNodeView>> watchTree() async* {
    yield _tree();
    await for (final _ in _changes.stream) {
      yield _tree();
    }
  }

  @override
  Future<DocumentView?> document(String id) async {
    final d = docs[id];
    if (d == null) return null;
    return DocumentView(
      id: d.id,
      title: d.title,
      body: d.unreadable ? DocumentBody([]) : d.body,
      version: d.version,
      updatedAt: Instant(DateTime.utc(2026, 11, 4, 9)),
      parentId: d.parentId,
      isTrashed: d.trashed,
      changedBy: d.changedBy,
      isUnreadable: d.unreadable,
    );
  }

  @override
  Future<List<DocumentRevisionView>> revisions(String id) async => [...docs[id]!.revisions];

  @override
  Future<(String, DocumentBody)?> revisionContent(String revisionId) async {
    final b = _revisionBodies[revisionId];
    if (b == null) return null;
    final d = docs.values.firstWhere((d) => d.revisions.any((r) => r.id == revisionId));
    return (d.revisions.firstWhere((r) => r.id == revisionId).title, b);
  }

  @override
  Future<List<DocumentItemLinkView>> linksOf(String id) async => [
        for (final (doc, type, item) in links)
          if (doc == id) DocumentItemLinkView(itemType: type, itemId: item, title: itemTitles[item], state: itemTitles[item] == null ? LinkedItemState.missing : LinkedItemState.open),
      ];

  @override
  Future<List<DocumentNodeView>> trashed() async => [
        for (final d in docs.values)
          if (d.trashed && (d.parentId == null || docs[d.parentId]?.trashed != true)) _node(d)
      ];

  @override
  Future<List<DocumentNodeView>> documentsOf(DocumentItemType type, String itemId) async => [
        for (final (doc, t, item) in links)
          if (t == type && item == itemId && docs[doc]?.trashed == false) _node(docs[doc]!)
      ];

  @override
  Future<Map<String, DocumentLinkTarget>> linkTargets(Iterable<String> ids) async => {
        for (final id in ids)
          id: switch (docs[id]) {
            null => DocumentLinkTarget(id: id, state: LinkState.missing),
            final d => DocumentLinkTarget(id: id, state: d.trashed ? LinkState.inTrash : LinkState.ok, title: d.title),
          }
      };

  @override
  Future<List<BacklinkView>> backlinks(String id) async => [
        for (final d in docs.values)
          if (!d.trashed && d.id != id && d.body.blocks.any((b) => b.runs.any((r) => r.doc == id)))
            BacklinkView(id: d.id, title: d.title, snippets: backlinkSnippets(d.body, id)),
      ];

  @override
  Future<List<DocumentNodeView>> linkCandidates(String typed, {String? excludeId}) async {
    final t = typed.trim().toLowerCase();
    return [
      for (final d in docs.values)
        if (!d.trashed && d.id != excludeId && d.title.toLowerCase().contains(t)) _node(d)
    ];
  }

  // --- SearchQueries ---------------------------------------------------------------

  @override
  Future<SearchResults> search(String typed, {int limit = 50}) async {
    calls.add('search:$typed');
    final t = typed.trim().toLowerCase();
    if (t.isEmpty) return SearchResults.empty;
    final hits = <DocumentHitView>[];
    for (final d in docs.values.where((d) => !d.trashed)) {
      final text = d.body.plainText();
      final at = text.toLowerCase().indexOf(t);
      if (d.title.toLowerCase().contains(t) || at >= 0) {
        hits.add(DocumentHitView(
            id: d.id, title: d.title, passage: text, matches: at < 0 ? const [] : [(start: at, end: at + t.length)]));
      }
    }
    final pages = <FileHitView>[];
    for (final d in docs.values.where((d) => !d.trashed)) {
      for (final b in d.body.blocks) {
        final f = b.attachment;
        final text = f == null ? null : pdfText[f.hash];
        if (text == null) continue;
        for (var i = 0; i < text.length; i++) {
          final at = text[i].toLowerCase().indexOf(t);
          if (at < 0) continue;
          pages.add(FileHitView(
              documentId: d.id, documentTitle: d.title, file: f!, page: i + 1, passage: text[i], matches: [(start: at, end: at + t.length)]));
        }
      }
    }
    return SearchResults(files: pages, documents: hits, tasks: [
      for (final x in tasks())
        if (x.title.toLowerCase().contains(t)) TaskHitView(id: x.id, title: x.title, isDone: x.isDone)
    ]);
  }

  // --- AttachmentService ---------------------------------------------------------

  @override
  Future<AttachmentAdded> add(Uint8List bytes, {required String name, required String mime}) async {
    calls.add('file.add:$name');
    if (bytes.length > maxAttachmentBytes) return const AttachmentAdded.failed(AttachmentProblem.tooLarge);
    // The same bytes are kept once, under the same name (as the store does).
    final same = files.entries.where((e) => listEquals(e.value, bytes)).firstOrNull?.key;
    final hash = same ?? 'sha256:${(bytes.length + files.length).toRadixString(16).padLeft(64, '0')}';
    files[hash] = bytes;
    return AttachmentAdded.ok(AttachmentRef(hash: hash, name: name, size: bytes.length, mime: mime));
  }

  @override
  Future<AttachmentAvailability> availability(String hash) async =>
      files.containsKey(hash) ? AttachmentAvailability.here : AttachmentAvailability.elsewhere;

  @override
  Future<AttachmentContent> open(String hash) async => files.containsKey(hash)
      ? AttachmentContent(AttachmentAvailability.here, files[hash])
      : const AttachmentContent(AttachmentAvailability.elsewhere);

  @override
  Future<int> sweep({Duration grace = const Duration(days: 1)}) async => 0;
}
