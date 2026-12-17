// S5-2 (ADR-0150; the S5-0 integration contract): sketches, the ports. A
// sketch has a catalog entry in Documents (a document of kind sketch: the
// tree, the trash, the archive, which DocumentService and DocumentQueries
// already serve) and its content, here: one SKCH file of the Sketch packages,
// written without image bytes, kept in the profile's encrypted file store.
// The ports carry bytes and LifeFlow's own types, never the Sketch packages'
// (so this layer does not depend on them).
//
// Until binary sync (S5-4) a sketch is on this device only.
import 'dart:async';
import 'dart:typed_data';

import 'package:foundation/foundation.dart';

import 'attachments.dart' show AttachmentAvailability;
import 'command.dart';

/// Why a revision of a sketch was written.
enum SketchSaveReason {
  /// Saved on purpose: the Save button, leaving the editor.
  save,

  /// Saved by the editor after a pause, on a tab or pane switch, when the
  /// app pauses.
  autosave,
}

/// Why a revision of a sketch exists (what its row says).
enum SketchRevisionReason { save, autosave, conflict, restore }

/// One saved copy of a sketch, as the history lists it.
class SketchRevisionView {
  const SketchRevisionView({required this.id, required this.sketchVersion, required this.reason, required this.savedAt, this.deviceId});
  final String id;
  final int sketchVersion;
  final SketchRevisionReason reason;
  final Instant savedAt;
  final String? deviceId;
}

/// A sketch as the editor opens it.
class SketchContent {
  const SketchContent({
    required this.id,
    required this.title,
    required this.version,
    required this.updatedAt,
    required this.file,
    this.bytes,
    this.isTrashed = false,
  });

  /// The id of the catalog entry, also the sketch's.
  final String id;
  final String title;

  /// The sketch's version (it moves with every save).
  final int version;
  final Instant updatedAt;

  /// Whether the SKCH file is on this device and readable.
  final AttachmentAvailability file;

  /// The SKCH file's bytes when [file] is here.
  final Uint8List? bytes;
  final bool isTrashed;
}

abstract interface class SketchService {
  /// A new sketch titled [title]: an empty drawing, placed as
  /// [DocumentService.create] places a document. Its id is the entry's.
  Future<CommandResult> create(String title, {String? parentId, String? folderId, String? afterId});

  /// Saves [skch] (the SKCH file, written without image bytes) as the next
  /// revision of sketch [id]. The bytes are decoded and validated first, and
  /// refused when they are not a good sketch of this id, or are what is saved
  /// already.
  ///
  /// S5-3d: [assets] are the ids (`sha256:` and 64 hex digits, as the Sketch
  /// packages name an image) of the images this revision shows, all of which
  /// must be in the store when the save is made; [newAssets] holds the bytes of
  /// those that are not yet (the service validates each as an image, within the
  /// limits, and checks that its id is the hash of its bytes). An image the
  /// drawing refers to but is not in [assets] stays a placeholder.
  Future<CommandResult> save(
    String id,
    Uint8List skch, {
    SketchSaveReason reason = SketchSaveReason.save,
    List<String> assets = const [],
    Map<String, Uint8List> newAssets = const {},
  });

  /// Makes the sketch what revision [revisionId] was, as a new revision.
  Future<CommandResult> restoreRevision(String id, String revisionId);
}

abstract interface class SketchQueries {
  /// The sketch to open; null when there is none (or its catalog entry is
  /// not a sketch, or it was deleted for good).
  Future<SketchContent?> sketch(String id);

  /// The revisions of sketch [id], newest first.
  Future<List<SketchRevisionView>> revisions(String id);

  /// The SKCH file of a revision, or null when it is not on this device.
  Future<Uint8List?> revisionContent(String revisionId);

  /// S5-3d: the bytes of the images [ids] (their `sha256:` ids) that are on
  /// this device; an image that is not is left out of the result.
  Future<Map<String, Uint8List>> images(Iterable<String> ids);

  /// S5-3c: fires after any sketch is created, saved, restored, or removed. A save
  /// does not touch the document's own row, so a card showing the drawing needs
  /// this to know it is out of date.
  Stream<void> changes();
}
