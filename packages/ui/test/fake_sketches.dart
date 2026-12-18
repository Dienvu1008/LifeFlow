// S5-2: in-memory sketches for the UI tests. A sketch is a catalog entry in
// FakeDocuments (kind sketch) and a SKCH file here, by id. Calls are recorded
// (`sketch.create:<title>`, `sketch.save:<id>:<reason>`), as the real service
// refuses a file that is not a sketch of this id or is what is saved already.
import 'dart:async';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:foundation/foundation.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;

import 'fake_documents.dart';

class FakeSketches implements SketchService, SketchQueries {
  FakeSketches(this.calls, this.documents);
  final List<String> calls;
  final FakeDocuments documents;

  /// The current SKCH file of each sketch, and its version.
  final files = <String, Uint8List>{};
  final versions = <String, int>{};
  final revisionList = <String, List<SketchRevisionView>>{};

  /// The file of each revision, by its id.
  final revisionFiles = <String, Uint8List>{};
  CommandFailure? failNext;

  /// S5-3d: the images in the store, by id (as `sha256:` and the hash).
  final imageStore = <String, Uint8List>{};

  /// The images each revision names, by revision id; and what each save was
  /// given (its ids, and the ids whose bytes came with it), for the tests.
  final revisionAssets = <String, List<String>>{};
  final assetsOf = <String, List<String>>{};
  final saves = <({String id, List<String> assets, List<String> sent})>[];
  var _n = 0;
  final _changes = StreamController<void>.broadcast(sync: true);

  @override
  Stream<void> changes() => _changes.stream;

  /// The SKCH file of an empty sketch [id].
  static Uint8List emptySketch(String id) {
    final when = DateTime.utc(2026, 12, 16, 9);
    final d = se.SketchDocument(id: id, title: 'x', createdAt: when, updatedAt: when, scene: se.Scene.empty());
    return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
  }

  /// Test setup: a sketch (and its entry).
  String put(String title, {String? parentId, String? folderId, Uint8List Function(String id)? file}) {
    final id = 'sk${_n++}';
    documents.put(title, parentId: parentId, folderId: folderId, id: id, body: DocumentBody.sketch('b1'));
    files[id] = (file ?? emptySketch)(id);
    versions[id] = 1;
    revisionFiles['$id-r1'] = files[id]!;
    revisionList[id] = [SketchRevisionView(id: '$id-r1', sketchVersion: 1, reason: SketchRevisionReason.save, savedAt: Instant(DateTime.utc(2026, 12, 16, 9)))];
    _changes.add(null);
    return id;
  }

  @override
  Future<CommandResult> create(String title, {String? parentId, String? folderId, String? afterId}) async {
    calls.add('sketch.create:$title:$parentId${folderId == null ? '' : ':in=$folderId'}');
    final f = failNext;
    failNext = null;
    if (f != null) return f;
    return CommandOk(put(title.trim(), parentId: parentId, folderId: folderId), Version.initial, const []);
  }

  @override
  Future<CommandResult> save(
    String id,
    Uint8List skch, {
    SketchSaveReason reason = SketchSaveReason.save,
    List<String> assets = const [],
    Map<String, Uint8List> newAssets = const {},
  }) async {
    final f = failNext;
    failNext = null;
    if (f != null) return f;
    if (!files.containsKey(id)) return const CommandFailure(CommandFailureKind.notFound, reason: 'sketch not found');
    if (documents.docs[id]!.trashed) return const CommandFailure(CommandFailureKind.validationFailed, reason: 'the sketch is in the trash');
    if (se.decodeDocumentBinary(skch).id != id) {
      return const CommandFailure(CommandFailureKind.validationFailed, reason: 'the file is the drawing of another sketch');
    }
    for (final e in newAssets.entries) {
      if (!assets.contains(e.key)) return const CommandFailure(CommandFailureKind.validationFailed, reason: 'an image is given that the drawing does not list');
      final r = se.importImage(e.value);
      if (!r.ok || r.asset!.ref.id != e.key) return const CommandFailure(CommandFailureKind.validationFailed, reason: 'an image cannot be kept');
    }
    for (final a in assets) {
      if (!newAssets.containsKey(a) && !imageStore.containsKey(a)) {
        return const CommandFailure(CommandFailureKind.validationFailed, reason: 'an image of the sketch is not in the store');
      }
    }
    if (_same(files[id]!, skch) && _sameIds(assetsOf[id] ?? const [], assets)) {
      return const CommandFailure(CommandFailureKind.validationFailed, reason: 'nothing changed');
    }
    imageStore.addAll(newAssets);
    saves.add((id: id, assets: [...assets], sent: [...newAssets.keys]));
    assetsOf[id] = [...assets];
    calls.add('sketch.save:$id:${reason.name}');
    files[id] = skch;
    final v = (versions[id] ?? 1) + 1;
    versions[id] = v;
    revisionFiles['$id-r$v'] = skch;
    revisionAssets['$id-r$v'] = [...assets];
    revisionList[id] = [
      SketchRevisionView(id: '$id-r$v', sketchVersion: v, reason: SketchRevisionReason.values.byName(reason.name), savedAt: Instant(DateTime.utc(2026, 12, 16, 9, v))),
      ...?revisionList[id],
    ];
    _changes.add(null);
    return CommandOk(id, Version(v), const []);
  }

  bool _sameIds(List<String> a, List<String> b) => a.length == b.length && a.every(b.contains);

  bool _same(Uint8List a, Uint8List b) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }

  @override
  Future<CommandResult> restoreRevision(String id, String revisionId) async {
    calls.add('sketch.restoreRevision:$id:$revisionId');
    final f = failNext;
    failNext = null;
    if (f != null) return f;
    final bytes = revisionFiles[revisionId];
    if (bytes == null) return const CommandFailure(CommandFailureKind.notFound, reason: 'revision not found');
    files[id] = bytes;
    assetsOf[id] = [...?revisionAssets[revisionId]];
    final v = (versions[id] ?? 1) + 1;
    versions[id] = v;
    revisionFiles['$id-r$v'] = bytes;
    revisionAssets['$id-r$v'] = [...?revisionAssets[revisionId]];
    revisionList[id] = [
      SketchRevisionView(id: '$id-r$v', sketchVersion: v, reason: SketchRevisionReason.restore, savedAt: Instant(DateTime.utc(2026, 12, 16, 9, v))),
      ...?revisionList[id],
    ];
    _changes.add(null);
    return CommandOk(id, Version(v), const []);
  }

  @override
  Future<SketchContent?> sketch(String id) async {
    final d = documents.docs[id];
    final bytes = files[id];
    if (d == null || bytes == null) return null;
    return SketchContent(
      id: id,
      title: d.title,
      version: versions[id] ?? 1,
      updatedAt: Instant(DateTime.utc(2026, 12, 16, 9)),
      file: AttachmentAvailability.here,
      bytes: bytes,
      isTrashed: d.trashed,
    );
  }

  @override
  Future<Map<String, Uint8List>> images(Iterable<String> ids) async => {for (final i in ids) if (imageStore[i] != null) i: imageStore[i]!};

  @override
  Future<List<SketchRevisionView>> revisions(String id) async => [...?revisionList[id]];

  @override
  Future<Uint8List?> revisionContent(String revisionId) async => revisionFiles[revisionId];
}
