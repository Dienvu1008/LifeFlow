// S5-2 (ADR-0150; the S5-0 integration contract): sketches, commands and
// reads for the shown workspace, through the gateway. The drawing is one SKCH
// file of the Sketch packages (written without image bytes) in the profile's
// encrypted file store; the rows (`sketch_documents`, `sketch_revisions`) name
// it by hash. The bytes are decoded and validated here before they are kept:
// the store holds no file this app cannot read.
import 'package:application/application.dart';
import 'package:domain/domain.dart' show DocumentKind, documentKindOfStored, documentTitleError;
import 'package:drift/drift.dart';
import 'package:foundation/foundation.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:uuid/uuid.dart';

import 'app_database.dart';
import 'document_command_handler.dart';
import 'off_ui.dart';
import 'profile_store.dart';
import 'sketch_command_handler.dart';

/// The name and type a sketch's file is kept under (the file store keeps both
/// with the reference; the content is addressed by its hash).
const sketchFileName = 'sketch.skch';
const sketchFileMime = 'application/x-lifeflow-sketch';

/// An image's id: `sha256:` and 64 lower-case hex digits.
final _imageId = RegExp(r'^sha256:[0-9a-f]{64}$');

/// S5-3b (ADR-0152; the contract's §5): how long a sketch's autosaves are kept.
/// A value, not a constant: a person's own setting can replace it.

class SketchRetention {
  const SketchRetention({this.keepAutosaves = 20, this.maxAge = const Duration(days: 30)});

  /// The latest autosaves kept (the newest revision and every save made on
  /// purpose, a restore or a conflict copy are kept besides, always).
  final int keepAutosaves;

  /// No autosave older than this is kept.
  final Duration maxAge;
}

class DriftSketchService implements SketchService, SketchQueries {
  DriftSketchService(this.db, this.gateway,
      {required this.files, this.clock = const SystemClock(), this.deviceId, this.retention = const SketchRetention(), this.fetchFile})
      : _store = ProfileStore(db);

  /// S5-4b (ADR-0159): takes a file of a sketch from the server when it is not
  /// on this device (true when it is here then); null where files do not sync.
  final Future<bool> Function(String hash)? fetchFile;

  /// A file of the store, taken from the server first when it is elsewhere.
  Future<AttachmentContent> _open(String hash) async {
    final c = await files.open(hash);
    final fetch = fetchFile;
    if (c.availability != AttachmentAvailability.elsewhere || fetch == null || !await fetch(hash)) return c;
    return files.open(hash);
  }

  final SketchRetention retention;

  final AppDatabase db;
  final CommandGateway gateway;

  /// The profile's encrypted file store.
  final AttachmentService files;
  final Clock clock;

  /// Named in each revision (which device saved it).
  final String? deviceId;
  final ProfileStore _store;
  final _uuid = const Uuid();

  Future<bool> _exists(String hash) async => await files.availability(hash) == AttachmentAvailability.here;

  Future<CommandResult> _run(String type, Map<String, Object?> payload, CommandHandler handler, {Version? expected}) async {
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
      handler,
    );
  }

  /// Keeps [bytes] in the store; the failure to report otherwise.
  Future<({AttachmentRef? ref, CommandFailure? failure})> _keep(Uint8List bytes) async {
    final r = await files.add(bytes, name: sketchFileName, mime: sketchFileMime);
    final ref = r.ref;
    if (ref != null) return (ref: ref, failure: null);
    return (
      ref: null,
      failure: CommandFailure(CommandFailureKind.validationFailed, reason: 'the sketch file could not be kept: ${r.problem?.name}'),
    );
  }

  @override
  Future<CommandResult> create(String title, {String? parentId, String? folderId, String? afterId}) async {
    if (documentTitleError(title) case final why?) return CommandFailure(CommandFailureKind.validationFailed, reason: why);
    final id = _uuid.v7();
    final now = clock.now().utc;
    final empty = se.SketchDocument(id: id, title: title.trim(), createdAt: now, updatedAt: now, scene: se.Scene.empty());
    final (bytes, _) = se.encodeDocumentBinaryWithReport(empty, embedAssets: false);
    final kept = await _keep(bytes);
    if (kept.failure != null) return kept.failure!;
    final ref = kept.ref!;
    return _run(
      'CreateDocument',
      {
        'op': 'create',
        'id': id,
        'revisionId': _uuid.v7(),
        'firstBlockId': _uuid.v4().substring(0, 8),
        'title': title,
        'parentId': parentId,
        if (folderId != null) 'folderId': folderId,
        if (afterId != null) 'afterId': afterId,
        'sketch': {
          'file': {'hash': ref.hash, 'size': ref.size},
          'revisionId': _uuid.v7(),
          if (deviceId != null) 'deviceId': deviceId,
        },
      },
      DocumentCommandHandler(clock: clock, sketchFileExists: _exists),
    );
  }


  /// Keeps the images [newAssets] in the store (S5-3d) and returns the ids of
  /// the images of the revision; the failure to report otherwise. Each image
  /// is checked as the editor checks one it imports (a real image, 25 MB and
  /// 8,192 px at most), and its id must be the hash of its bytes: the id is
  /// what the SKCH file names and the store keys.
  Future<({List<String>? ids, CommandFailure? failure})> _keepImages(List<String> assets, Map<String, Uint8List> newAssets) async {
    CommandFailure fail(String why) => CommandFailure(CommandFailureKind.validationFailed, reason: why);
    for (final e in newAssets.entries) {
      if (!assets.contains(e.key)) return (ids: null, failure: fail('an image is given that the drawing does not list'));
      final r = se.importImage(e.value);
      if (!r.ok || r.asset == null) return (ids: null, failure: fail('an image cannot be kept (${r.refusalCode?.name ?? 'unreadable'})'));
      if (r.asset!.ref.id != e.key) return (ids: null, failure: fail('an image is not what its id says'));
      final kept = await files.add(e.value, name: 'image', mime: r.asset!.ref.mimeType);
      if (kept.ref == null) return (ids: null, failure: fail('an image could not be kept: ${kept.problem?.name}'));
      if (kept.ref!.hash != e.key) return (ids: null, failure: fail('an image is not what its id says'));
    }
    return (ids: assets, failure: null);
  }

  @override
  Future<CommandResult> save(
    String id,
    Uint8List skch, {
    SketchSaveReason reason = SketchSaveReason.save,
    List<String> assets = const [],
    Map<String, Uint8List> newAssets = const {},
  }) async {
    final row = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingleOrNull();
    if (row == null || row.deletedAt != null) return const CommandFailure(CommandFailureKind.notFound, reason: 'sketch not found');
    if (await sketchFileProblem(id, skch) case final why?) return CommandFailure(CommandFailureKind.validationFailed, reason: why);
    final images = await _keepImages(assets, newAssets);
    if (images.failure != null) return images.failure!;
    final kept = await _keep(skch);
    if (kept.failure != null) return kept.failure!;
    final ref = kept.ref!;
    final r = await _run(
      'SaveSketch',
      {
        'op': 'save',
        'id': id,
        'revisionId': _uuid.v7(),
        'file': {'hash': ref.hash, 'size': ref.size},
        'assets': images.ids,
        'reason': reason.name,
        if (deviceId != null) 'deviceId': deviceId,
      },
      SketchCommandHandler(fileExists: _exists, clock: clock),
      expected: Version(row.version),
    );
    // Only after a newer revision is committed: the history is trimmed.
    if (r is CommandOk) await _prune(id);
    return r;
  }

  /// Trims the autosaves past the retention, when there are any. A failure
  /// here never fails a save: the history is only longer.
  Future<void> _prune(String id) async {
    try {
      final row = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingleOrNull();
      if (row == null) return;
      final rows = await (db.select(db.sketchRevisions)..where((r) => r.sketchId.equals(id))).get();
      if (SketchCommandHandler.prunable(rows, keep: retention.keepAutosaves, maxAge: retention.maxAge, now: clock.now().utc, current: row.skch).isEmpty) {
        return;
      }
      await _run(
        'PruneSketchHistory',
        {'op': 'prune', 'id': id, 'keep': retention.keepAutosaves, 'maxAgeDays': retention.maxAge.inDays},
        SketchCommandHandler(fileExists: _exists, clock: clock),
        expected: Version(row.version),
      );
    } on Object {
      // kept as it is
    }
  }

  @override
  Future<CommandResult> restoreRevision(String id, String revisionId) async {
    final row = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingleOrNull();
    if (row == null || row.deletedAt != null) return const CommandFailure(CommandFailureKind.notFound, reason: 'sketch not found');
    return _run(
      'RestoreSketchRevision',
      {
        'op': 'restoreRevision',
        'id': id,
        'revisionId': _uuid.v7(),
        'fromRevisionId': revisionId,
        if (deviceId != null) 'deviceId': deviceId,
      },
      SketchCommandHandler(fileExists: _exists, clock: clock),
      expected: Version(row.version),
    );
  }

  // --- reads ----------------------------------------------------------------------

  @override
  Future<SketchContent?> sketch(String id) async {
    final ws = (await _store.getActiveProfile())?.activeWorkspaceId.value;
    final entry = await (db.select(db.documents)..where((d) => d.id.equals(id))).getSingleOrNull();
    if (entry == null || entry.workspaceId != ws || documentKindOfStored(entry.body) != DocumentKind.sketch) return null;
    final row = await (db.select(db.sketchDocuments)..where((s) => s.id.equals(id))).getSingleOrNull();
    // A purged sketch's row is blank: it has no drawing any more.
    if (row == null || row.skch.isEmpty) return null;
    final c = await _open(row.skch);
    return SketchContent(
      id: id,
      title: entry.title,
      version: row.version,
      updatedAt: Instant(row.updatedAt.toUtc()),
      file: c.availability,
      bytes: c.bytes,
      isTrashed: entry.deletedAt != null,
    );
  }

  @override
  Future<List<SketchRevisionView>> revisions(String id) async {
    final rows = await (db.select(db.sketchRevisions)
          ..where((r) => r.sketchId.equals(id) & r.deletedAt.isNull())
          ..orderBy([(r) => OrderingTerm.desc(r.sketchVersion), (r) => OrderingTerm.desc(r.id)]))
        .get();
    return [
      for (final r in rows)
        SketchRevisionView(
          id: r.id,
          sketchVersion: r.sketchVersion,
          reason: SketchRevisionReason.values.where((x) => x.name == r.reason).firstOrNull ?? SketchRevisionReason.save,
          savedAt: Instant(r.createdAt.toUtc()),
          deviceId: r.deviceId,
        ),
    ];
  }

  @override
  Future<Uint8List?> revisionContent(String revisionId) async {
    final r = await (db.select(db.sketchRevisions)..where((x) => x.id.equals(revisionId))).getSingleOrNull();
    if (r == null || r.deletedAt != null || r.skch.isEmpty) return null;
    return (await _open(r.skch)).bytes;
  }

  @override
  Future<Map<String, Uint8List>> images(Iterable<String> ids) async {
    final out = <String, Uint8List>{};
    for (final id in ids) {
      if (out.containsKey(id) || !_imageId.hasMatch(id)) continue;
      final f = await _open(id);
      final b = f.bytes;
      if (b != null) out[id] = b;
    }
    return out;
  }

  @override
  Stream<void> changes() => db.tableUpdates(TableUpdateQuery.onAllTables([db.sketchDocuments, db.sketchRevisions])).map((_) {});
}

/// Why [bytes] cannot be the SKCH file of sketch [id], or null. S5-5b2
/// (ADR-0164): the check decodes the whole file (0.6 s for 10,000 strokes on
/// the Note10+), so a large file is read on another isolate.
Future<String?> sketchFileProblem(String id, Uint8List bytes) => offUi(bytes.length, () => _sketchFileProblem(id, bytes));

String? _sketchFileProblem(String id, Uint8List bytes) {
  if (bytes.isEmpty || bytes.length > maxAttachmentBytes) return 'a sketch file is 1 byte to $maxAttachmentBytes bytes';
  final se.SketchDocument d;
  try {
    d = se.decodeDocumentBinary(bytes);
  } on Object catch (e) {
    // Only the kind of error: a decoder can quote what it was reading.
    return 'the sketch cannot be read (${e.runtimeType})';
  }
  if (d.id != id) return 'the file is the drawing of another sketch';
  return null;
}