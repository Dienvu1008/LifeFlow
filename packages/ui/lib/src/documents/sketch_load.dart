// S5-3d (ADR-0154): a sketch's images, on the way in and out of the store.
// A SKCH file is written without image bytes (the S5-0 contract): it lists the
// images by their id (`sha256:` and the hash of the bytes), and the bytes are
// files of the profile's store under that same id. Opening a sketch reads the
// file, then the bytes of the images it lists, and decodes it again with them
// (the package's `AssetSource`); saving finds which images the drawing shows,
// sends the bytes of those the store has not yet, and says whether the save
// would lose an image (the contract: the host asks before it overwrites).
import 'dart:isolate';
import 'dart:typed_data';
import 'package:application/application.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;

/// A sketch as it opens: the drawing with its images, and the ids of the images
/// the store is known to hold (a save need not send those again).
class LoadedSketch {
  const LoadedSketch(this.document, this.kept);
  final se.SketchDocument document;
  final Set<String> kept;
}

/// The images of the store, as the package asks for them: by id.
class _StoreSource implements se.AssetSource {
  const _StoreSource(this.bytes);
  final Map<String, Uint8List> bytes;
  @override
  Uint8List? bytesFor(se.AssetRef ref, {String? hostKey}) => bytes[ref.id];
}

/// S5-5b2 (ADR-0164): from this size a sketch file is decoded on another
/// isolate, and from [sketchOffUiElements] elements a drawing is encoded on one:
/// on the Note10+ a 10,000-stroke drawing took 0.6 s to decode and 0.75 s to
/// encode, which the page would otherwise wait on. Below, starting an isolate
/// costs more than the work.
const sketchOffUiBytes = 256 * 1024;
const sketchOffUiElements = 300;

/// [file] decoded (with [images] as the store's images), on another isolate
/// when [large]. Only bytes are sent; the decoder's errors come back as they are.
Future<se.SketchDocument> _decode(Uint8List file, Map<String, Uint8List>? images, {required bool large}) {
  se.SketchDocument work() => se.decodeDocumentBinary(file, assetSource: images == null ? null : _StoreSource(images));
  return large ? Isolate.run(work) : Future.sync(work);
}

/// Decodes [file] with the images [queries] holds. Throws what the decoder
/// throws for a file that is newer or damaged (the caller says so); an image
/// that is not on this device is a placeholder, never an error.
Future<LoadedSketch> loadSketch(SketchQueries queries, Uint8List file) async {
  final large = file.length >= sketchOffUiBytes;
  final bare = await _decode(file, null, large: large);
  final ids = [for (final a in bare.assets.all) a.ref.id];
  if (ids.isEmpty) return LoadedSketch(bare, const {});
  final found = await queries.images(ids);
  final document = await _decode(file, found, large: large || found.values.any((b) => b.length >= sketchOffUiBytes));
  return LoadedSketch(document, {for (final a in document.assets.all) if (a.usable) a.ref.id});
}

/// What a save sends: the file, the ids of the images it shows (all in the
/// store when the save is made), the bytes of those the store has not, and
/// whether the file would lose an image.
class SketchSavePlan {
  const SketchSavePlan({required this.file, required this.assets, required this.newAssets, this.missing = 0, this.damaged = 0});
  final Uint8List file;
  final List<String> assets;
  final Map<String, Uint8List> newAssets;

  /// How many images the drawing shows whose bytes are missing (or not listed),
  /// and how many are damaged: the file keeps each as a placeholder, nothing
  /// more. (The package's own `lossy` is false for a file written without
  /// bytes, as every asset is then "external"; the host checks the bytes.)
  final int missing;
  final int damaged;
  bool get lossy => missing + damaged > 0;
}

/// The plan for saving [snap]; [kept] are the images the store holds already.
SketchSavePlan planSketchSave(se.SketchDocument snap, Set<String> kept) {
  final (file, report) = se.encodeDocumentBinaryWithReport(snap, embedAssets: false);
  return _planOf(snap, kept, file, report);
}

/// S5-5b2 (ADR-0164): [planSketchSave], with a large drawing encoded on another
/// isolate (the page goes on drawing meanwhile).
Future<SketchSavePlan> planSketchSaveOffUi(se.SketchDocument snap, Set<String> kept) async {
  if (snap.scene.elements.length < sketchOffUiElements) return planSketchSave(snap, kept);
  final (file, report) = await _encode(snap);
  return _planOf(snap, kept, file, report);
}

/// Only the drawing is sent to the other isolate; the file comes back.
Future<(Uint8List, se.AssetSaveReport)> _encode(se.SketchDocument snap) =>
    Isolate.run(() => se.encodeDocumentBinaryWithReport(snap, embedAssets: false));

SketchSavePlan _planOf(se.SketchDocument snap, Set<String> kept, Uint8List file, se.AssetSaveReport report) {
  final assets = <String>[];
  final fresh = <String, Uint8List>{};
  final shown = se.referencedAssetIds(snap.scene).toSet();
  var missing = 0, damaged = 0;
  for (final id in report.external) {
    final a = snap.assets[id];
    if (a != null && a.usable) {
      assets.add(id);
      if (!kept.contains(id)) fresh[id] = a.bytes!;
    } else if (shown.contains(id)) {
      if (a != null && a.status == se.AssetStatus.damaged) {
        damaged++;
      } else {
        missing++;
      }
    }
  }
  // An image element whose asset the document does not list at all.
  for (final id in shown) {
    if (snap.assets[id] == null) missing++;
  }
  return SketchSavePlan(file: file, assets: assets, newAssets: fresh, missing: missing, damaged: damaged);
}
