// S5-3c (ADR-0153): a sketch's card in the Documents grid shows the drawing,
// drawn small from its SKCH file by the Sketch package's own scene painter
// (the same drawing as the page), fitted into the card. No image is stored: the
// file is read and drawn when the card is, at a low level of detail. A file too
// large to decode for a card, or one that cannot be read, shows the icon.
import 'dart:isolate';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart';
import '../l10n.dart';
import '../providers.dart';
import 'sketch_load.dart' show sketchOffUiBytes;

/// The largest SKCH file a card decodes (bytes). A card is drawn while the
/// grid scrolls, so a bigger drawing shows the icon; its page is not limited.
const sketchThumbnailMaxBytes = 4 * 1024 * 1024;

/// The most a thumbnail enlarges a small drawing (as a map thumbnail does).
const _maxScale = 1.0;

/// The space kept around the drawing, in card pixels.
const _padding = 8.0;

/// What a card draws of a sketch: its scene and the box that holds it.
class SketchThumbData {
  const SketchThumbData({required this.scene, required this.bounds, required this.version});
  final se.Scene scene;
  final se.Rect bounds;

  /// The version of the sketch this was read at; a new version is a new drawing.
  final int version;
}

/// Fires when any sketch changes (a save does not touch the document's row).
final sketchChangesProvider = StreamProvider.autoDispose<void>((ref) => ref.watch(sketchQueriesProvider).changes());

/// The drawing of sketch [id]; null when there is nothing to draw (no file,
/// too large, unreadable, an empty page). Read again when a sketch changes.
final sketchThumbProvider = FutureProvider.autoDispose.family<SketchThumbData?, String>((ref, id) async {
  ref.watch(sketchChangesProvider);
  final c = await ref.watch(sketchQueriesProvider).sketch(id);
  return sketchThumbOffUi(c?.bytes, c?.version ?? 0);
});

/// S5-5b2 (ADR-0164): [sketchThumbOf], with a large file decoded on another
/// isolate (a grid of cards would otherwise hold the UI while it scrolls).
Future<SketchThumbData?> sketchThumbOffUi(Uint8List? bytes, int version) {
  if (bytes == null || bytes.length < sketchOffUiBytes || bytes.length > sketchThumbnailMaxBytes) {
    return Future.sync(() => sketchThumbOf(bytes, version));
  }
  return Isolate.run(() => sketchThumbOf(bytes, version));
}

/// The drawing in [bytes] (a SKCH file); null as above.
SketchThumbData? sketchThumbOf(Uint8List? bytes, int version, {int maxBytes = sketchThumbnailMaxBytes}) {
  if (bytes == null || bytes.length > maxBytes) return null;
  try {
    final d = se.decodeDocumentBinary(bytes);
    final b = d.scene.contentBounds;
    if (b == null) return null;
    return SketchThumbData(scene: d.scene, bounds: b, version: version);
  } on Object {
    return null;
  }
}

/// The sketch [id]'s drawing, or the icon until it is read or when there is
/// nothing to draw.
class SketchCardThumbnail extends ConsumerWidget {
  const SketchCardThumbnail({super.key, required this.id});
  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final quiet = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    final data = ref.watch(sketchThumbProvider(id)).valueOrNull;
    return Column(key: const Key('doc-card-sketch'), children: [
      Expanded(
        child: data == null
            ? Center(child: Icon(Icons.draw_outlined, size: 40, color: theme.colorScheme.primary))
            : ExcludeSemantics(
                child: RepaintBoundary(
                  child: CustomPaint(
                    key: const Key('doc-card-sketch-drawing'),
                    painter: SketchThumbnailPainter(data),
                    size: Size.infinite,
                  ),
                ),
              ),
      ),
      // S5-4d (ADR-0161): said only while sync is off.
      if (!(ref.watch(syncStatusProvider).valueOrNull?.on ?? false)) ...[
        const SizedBox(height: 4),
        Text(context.l10n.skThisDeviceOnly, style: quiet, maxLines: 1, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
      ],
    ]);
  }
}

/// The view that fits [b] into [box], centred, never enlarging past [_maxScale].
se.ViewTransform sketchThumbnailView(Size box, se.Rect b) {
  final w = b.width <= 0 ? 1.0 : b.width;
  final h = b.height <= 0 ? 1.0 : b.height;
  final s = [_maxScale, (box.width - 2 * _padding) / w, (box.height - 2 * _padding) / h].reduce((a, c) => a < c ? a : c);
  final scale = s <= 0 ? 0.01 : s;
  return se.ViewTransform(scale: scale, ox: box.width / 2 - b.centerX * scale, oy: box.height / 2 - b.centerY * scale);
}

/// Draws a sketch fitted into its size, with the low-detail simplification a
/// small drawing allows.
class SketchThumbnailPainter extends CustomPainter {
  SketchThumbnailPainter(this.data);
  final SketchThumbData data;
  final _paths = PathCache();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final view = sketchThumbnailView(size, data.bounds);
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    SketchScenePainter(
      scene: data.scene,
      view: () => view,
      paths: _paths,
      lod: const LodPolicy(maxDeviationPx: 1, startBelowScale: 1),
    ).paint(canvas, size);
    canvas.restore();
  }

  @override
  bool shouldRepaint(SketchThumbnailPainter old) => !identical(old.data.scene, data.scene);
}
