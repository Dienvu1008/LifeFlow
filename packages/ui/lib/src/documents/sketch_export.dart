// S5-3e (ADR-0155): a sketch's exports, PNG and the Sketch file (SKCH), with the
// checks the S5-0 contract asks for. The Sketch packages' own renderer lowers
// the scale by itself when a request is too large and says so only in a flag; a
// host that ignored the flag would reduce quality silently. Here the size is
// worked out first ([planRaster]), the choices that are too large are shown as
// such and cannot be made, and a render that still came out lowered is not
// written. The same for the file: its size is estimated before it is made, a
// large one is confirmed, and one over the limit is refused with the number.
// The limits are the contract's, provisional and not measured on devices.
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart';
import '../l10n.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;

/// What an export may ask of the device. Provisional: not measured on devices.
class SketchExportLimits {
  const SketchExportLimits({
    this.maxSide = maxExportSide,
    this.maxRgbaBytes = maxExportBytes,
    this.peakFactor = 2,
    this.warnFileBytes = 100 * 1024 * 1024,
    this.maxFileBytes = sketchFileMaxBytes,
  });

  /// The most pixels on a side of a PNG.
  final int maxSide;

  /// The most bytes of pixels (RGBA) a PNG is drawn in.
  final int maxRgbaBytes;

  /// The peak memory of a PNG is the pixels and a copy while it is encoded:
  /// this many times the pixels (an estimate, not a measurement).
  final int peakFactor;

  /// A file larger than this is confirmed first (the owner's requirement).
  final int warnFileBytes;

  /// A file larger than this is refused: it is made in memory.
  final int maxFileBytes;
}

/// The most a Sketch file export may be: 1 GB. It is made in memory (the
/// Sketch packages' encoder), so it does not follow the 2 GB of a backup,
/// which is written on disk (ADR-0156).
const sketchFileMaxBytes = 1024 * 1024 * 1024;

/// The limits the exports use (a value, so a test or a setting can change it).
final sketchExportLimitsProvider = Provider<SketchExportLimits>((ref) => const SketchExportLimits());

/// Why a PNG of a given size is not made.
enum RasterRefusal { empty, tooLarge }

/// The size of a PNG of a scene at one scale, before anything is drawn.
class RasterPlan {
  const RasterPlan({required this.scale, required this.width, required this.height, required this.refusal, required this.rgbaBytes, required this.peakBytes});
  final double scale;
  final int width;
  final int height;
  final int rgbaBytes;
  final int peakBytes;

  /// Null when it may be made.
  final RasterRefusal? refusal;
  bool get allowed => refusal == null;
}

/// The size of [scene] at [scale] (with [padding] document units around it, as
/// the renderer adds), and whether it is within [limits]. The same arithmetic as
/// the renderer's, but a request over the limits is refused, never lowered.
RasterPlan planRaster(se.Scene scene, double scale, {double padding = 16, SketchExportLimits limits = const SketchExportLimits()}) {
  final content = scene.contentBounds;
  if (content == null) return RasterPlan(scale: scale, width: 0, height: 0, refusal: RasterRefusal.empty, rgbaBytes: 0, peakBytes: 0);
  final r = content.inflate(padding);
  final w = math.max(r.width, 1e-6), h = math.max(r.height, 1e-6);
  final pw = math.max(1, (w * scale).ceil()), ph = math.max(1, (h * scale).ceil());
  final rgba = pw * ph * 4;
  final tooLarge = pw > limits.maxSide || ph > limits.maxSide || rgba > limits.maxRgbaBytes;
  return RasterPlan(
    scale: scale,
    width: pw,
    height: ph,
    refusal: tooLarge ? RasterRefusal.tooLarge : null,
    rgbaBytes: rgba,
    peakBytes: rgba * limits.peakFactor,
  );
}

/// The scales a person may choose from.
const sketchExportScales = [1.0, 2.0, 3.0, 4.0];

/// What the file of a drawing will weigh, and whether it is made.
enum FileVerdict { ok, confirm, tooLarge }

/// The estimate of an SKCH file with its images in it: the file without them
/// and the bytes of the images the drawing shows.
class FilePlan {
  const FilePlan({required this.bytes, required this.verdict});
  final int bytes;
  final FileVerdict verdict;
}

/// The estimate for [snap] (what the editor holds now) given the size of its
/// file written without images ([bare]).
FilePlan planSketchFile(se.SketchDocument snap, int bare, {SketchExportLimits limits = const SketchExportLimits()}) {
  var images = 0;
  for (final id in se.referencedAssetIds(snap.scene)) {
    final b = snap.assets[id]?.bytes;
    if (b != null) images += b.length;
  }
  final total = bare + images;
  return FilePlan(
    bytes: total,
    verdict: total > limits.maxFileBytes ? FileVerdict.tooLarge : (total > limits.warnFileBytes ? FileVerdict.confirm : FileVerdict.ok),
  );
}

int _mb(int bytes) => (bytes / (1024 * 1024)).ceil();

/// The file name of an export: the title made safe, and [ext].
String sketchExportFileName(String title, String ext) {
  final base = title.trim().isEmpty ? 'sketch' : title.trim().replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
  return '$base.$ext';
}

/// "Export as PNG": the person chooses a size (those too large are shown as
/// such), the drawing is rendered with its images, and the file is saved where
/// they choose. What could not be drawn faithfully is said.
Future<void> exportSketchPng(BuildContext context, WidgetRef ref, SketchEditorController c, String title) async {
  final limits = ref.read(sketchExportLimitsProvider);
  final l = context.l10n;
  final sk = SketchLocalizations.of(context);
  final files = ref.read(fileGatewayProvider);
  final snap = c.snapshot();
  final plans = [for (final s in sketchExportScales) planRaster(snap.scene, s, limits: limits)];
  if (plans.first.refusal == RasterRefusal.empty) {
    showMessage(context, l.skExportEmpty);
    return;
  }
  final chosen = await showDialog<RasterPlan>(
    context: context,
    builder: (ctx) => SimpleDialog(
      title: Text(l.skExportSizeTitle),
      children: [
        for (final p in plans)
          SimpleDialogOption(
            key: ValueKey('sk-export-scale-${p.scale.toInt()}'),
            onPressed: p.allowed ? () => Navigator.of(ctx).pop(p) : null,
            child: ListTile(
              enabled: p.allowed,
              title: Text(l.skExportSize(p.scale.toStringAsFixed(0), p.width, p.height)),
              subtitle: p.allowed ? null : Text(l.skExportTooBig(_mb(limits.maxRgbaBytes), limits.maxSide)),
            ),
          ),
      ],
    ),
  );
  if (chosen == null || !context.mounted) return;
  ui.Image? image;
  try {
    await c.images.preload(se.referencedAssetIds(snap.scene));
    final info = await renderSceneImage(snap.scene, scale: chosen.scale, background: const Color(0xFFFFFFFF), images: c.images);
    image = info.image;
    // The plan said this size is allowed; a render that still came out smaller
    // would be a silent loss of quality, so it is not written.
    if (info.clamped || image.width != chosen.width || image.height != chosen.height) {
      if (context.mounted) showMessage(context, l.skExportFailed);
      return;
    }
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    if (data == null) {
      if (context.mounted) showMessage(context, l.skExportFailed);
      return;
    }
    await files.saveBytes(sketchExportFileName(title, 'png'), data.buffer.asUint8List(), mime: 'image/png');
    if (context.mounted && info.warnings.isNotEmpty) showMessage(context, sk.renderWarning(info.warnings.first));
  } on Object {
    if (context.mounted) showMessage(context, l.skExportFailed);
  } finally {
    image?.dispose();
  }
}

/// "Export as Sketch file": the drawing and its images in one SKCH file, as the
/// package writes a standalone file. A large one is confirmed, one over the limit
/// is refused with its size, and a drawing with an image that is missing or
/// damaged says so before it is written (the file keeps a placeholder for it).
Future<void> exportSketchFile(BuildContext context, WidgetRef ref, SketchEditorController c, String title) async {
  final limits = ref.read(sketchExportLimitsProvider);
  final l = context.l10n;
  final sk = SketchLocalizations.of(context);
  final files = ref.read(fileGatewayProvider);
  final snap = c.snapshot();
  final plan = planSketchFile(snap, se.encodeDocumentBinary(snap, embedAssets: false).length, limits: limits);
  if (plan.verdict == FileVerdict.tooLarge) {
    showMessage(context, l.skExportFileTooBig(_mb(limits.maxFileBytes), _mb(plan.bytes)));
    return;
  }
  if (plan.verdict == FileVerdict.confirm) {
    final go = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.skExportBigTitle),
        content: Text(l.skExportBigBody(_mb(plan.bytes))),
        actions: [
          TextButton(key: const Key('sk-export-cancel'), onPressed: () => Navigator.of(ctx).pop(false), child: Text(ctx.l10n.cancel)),
          FilledButton(key: const Key('sk-export-go'), onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.skExportContinue)),
        ],
      ),
    );
    if (go != true || !context.mounted) return;
  }
  try {
    final (Uint8List bytes, report) = se.encodeDocumentBinaryWithReport(snap, embedAssets: true);
    final shown = se.referencedAssetIds(snap.scene).toSet();
    final missing = report.missing.where(shown.contains).length;
    final damaged = report.carriedDamaged.where(shown.contains).length;
    if (missing + damaged > 0) {
      final go = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(sk.lossySaveTitle),
          content: Text(sk.lossySaveMessage(missing: missing, damaged: damaged)),
          actions: [
            TextButton(key: const Key('sk-export-cancel'), onPressed: () => Navigator.of(ctx).pop(false), child: Text(ctx.l10n.cancel)),
            FilledButton(key: const Key('sk-export-go'), onPressed: () => Navigator.of(ctx).pop(true), child: Text(sk.lossySaveConfirm)),
          ],
        ),
      );
      if (go != true || !context.mounted) return;
    }
    await files.saveBytes(sketchExportFileName(title, 'skch'), bytes, mime: sketchFileMimeType);
  } on Object {
    if (context.mounted) showMessage(context, l.skExportFailed);
  }
}

/// The type a Sketch file is saved under.
const sketchFileMimeType = 'application/x-lifeflow-sketch';
