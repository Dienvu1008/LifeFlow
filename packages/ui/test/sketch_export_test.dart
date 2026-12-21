// S5-3e (ADR-0155): a sketch's exports.
//   size      the size of a PNG is worked out before anything is drawn; a size
//             over the limits is shown as too large and cannot be chosen, and
//             is never lowered silently; the arithmetic is the renderer's
//   png       the file saved is the drawing at the size chosen; an empty sketch
//             says so; an image that could not be drawn is said
//   file      the SKCH export carries the images; a large file is confirmed; one
//             over the limit is refused with its size; a drawing with a missing
//             image asks first, as a save does
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart' show renderSceneImage;
import 'package:ui/src/documents/sketch_export.dart';
import 'documents_flow_test.dart' show openDocuments, world;
import 'fake_world.dart' show FakeWorld, appWith;
import 'sketch_images_test.dart' show idOf, png, putWithImage;

final _when = DateTime.utc(2026, 12, 16, 9);

se.Scene rectangle(double w, double h) => se.Scene(
      layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: const ['r1'])],
      elements: {'r1': se.ShapeElement(id: 'r1', kind: se.ShapeKind.rectangle, width: w, height: h)},
    );

/// The pixels of [scene] at [scale], as the renderer sizes them: its content
/// (strokes included) and 16 units around it.
(int, int) pixels(se.Scene scene, double scale) {
  final b = scene.contentBounds!.inflate(16);
  return ((b.width * scale).ceil(), (b.height * scale).ceil());
}

Uint8List skchOf(String id, se.Scene scene) =>
    se.encodeDocumentBinaryWithReport(se.SketchDocument(id: id, title: 'x', createdAt: _when, updatedAt: _when, scene: scene), embedAssets: false).$1;

Future<void> pump(WidgetTester tester, FakeWorld w, {SketchExportLimits? limits}) async {
  tester.view.physicalSize = const Size(1000, 1200);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w, extra: [if (limits != null) sketchExportLimitsProvider.overrideWithValue(limits)]));
  await tester.pumpAndSettle();
}

Future<void> openAndExport(WidgetTester tester, FakeWorld w, String id, String option) async {
  await openDocuments(tester);
  await tester.tap(find.byKey(ValueKey('doc-$id')));
  // S5-5b2: a sketch with a large image opens on another isolate, which only
  // the real event loop moves.
  for (var i = 0; i < 30 && find.byKey(const Key('sketch-canvas')).evaluate().isEmpty; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(const Key('doc-page-menu')));
  await tester.pumpAndSettle();
  await tester.tap(find.byKey(ValueKey(option)));
  await tester.pumpAndSettle();
}

/// Lets the engine's real async work (drawing, encoding) finish.
Future<void> settleReal(WidgetTester tester) async {
  // Each engine step (decode, frame, draw, encode) needs the real event loop,
  // and the next one starts only when the test's zone has run: take turns.
  for (var i = 0; i < 6; i++) {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 150)));
    await tester.pumpAndSettle();
  }
}

void main() {
  group('the size of a PNG, before it is drawn', () {
    test('the renderer\'s arithmetic: the content and 16 units around it, times the scale, rounded up', () {
      final scene = rectangle(400, 200);
      final b = scene.contentBounds!;
      expect(b.width, greaterThanOrEqualTo(400), reason: 'the stroke is part of the content');
      final p = planRaster(scene, 2);
      final (pw, ph) = pixels(scene, 2);
      expect((p.width, p.height), (pw, ph));
      expect(p.width, ((b.width + 32) * 2).ceil());
      expect(p.rgbaBytes, pw * ph * 4);
      expect(p.peakBytes, pw * ph * 4 * 2, reason: 'the pixels and a copy while it is encoded');
      expect(p.allowed, isTrue);
      expect(planRaster(rectangle(400.3, 200.1), 1).width, (rectangle(400.3, 200.1).contentBounds!.width + 32).ceil(), reason: 'rounded up');
    });

    test('an empty sketch has nothing to export', () {
      final p = planRaster(se.Scene.empty(), 1);
      expect(p.refusal, RasterRefusal.empty);
      expect(p.allowed, isFalse);
    });

    test('over the side limit is refused, at the limit is allowed', () {
      final scene = rectangle(400, 200);
      final side = planRaster(scene, 2).width;
      final lim = SketchExportLimits(maxSide: side);
      expect(planRaster(scene, 2, limits: lim).allowed, isTrue, reason: 'exactly at it');
      expect(planRaster(scene, 2.02, limits: lim).refusal, RasterRefusal.tooLarge);
    });

    test('over the bytes of pixels is refused, at the limit is allowed', () {
      final scene = rectangle(400, 200);
      final at = SketchExportLimits(maxRgbaBytes: planRaster(scene, 2).rgbaBytes);
      expect(planRaster(scene, 2, limits: at).allowed, isTrue);
      expect(planRaster(scene, 3, limits: at).refusal, RasterRefusal.tooLarge);
    });

    test('the defaults are the contract\'s: 16,000 px a side, 256 MB of pixels, 100 MB to confirm', () {
      const d = SketchExportLimits();
      expect((d.maxSide, d.maxRgbaBytes, d.warnFileBytes, d.maxFileBytes), (16000, 256 * 1024 * 1024, 100 * 1024 * 1024, 1024 * 1024 * 1024));
      final extra = rectangle(100, 100).contentBounds!.width - 100;
      final exact = 16000 - 32 - extra;
      expect(planRaster(rectangle(exact, 100), 1).width, 16000);
      expect(planRaster(rectangle(exact, 100), 1).allowed, isTrue, reason: 'exactly 16,000');
      expect(planRaster(rectangle(exact + 2, 100), 1).allowed, isFalse);
    });

    testWidgets('a size that is allowed is drawn at exactly that size, never lowered', (tester) async {
      final scene = rectangle(1234.5, 777.7);
      for (final s in sketchExportScales) {
        final plan = planRaster(scene, s);
        expect(plan.allowed, isTrue);
        final info = await tester.runAsync(() => renderSceneImage(scene, scale: s));
        expect((info!.image.width, info.image.height, info.clamped), (plan.width, plan.height, false), reason: '$s x');
        info.image.dispose();
      }
    });
  });

  group('the size of a file', () {
    final snap = se.SketchDocument(id: 's', title: 'x', createdAt: _when, updatedAt: _when, scene: rectangle(10, 10));

    test('the file and the images the drawing shows', () {
      final p = png(40, 30);
      final a = se.importImage(p).asset!;
      final withImage = snap.copyWith(
        scene: se.Scene(
          layers: [se.Layer(id: 'l', name: 'L', elementIds: const ['i'])],
          elements: {'i': se.ImageElement(id: 'i', asset: a.ref, width: 5, height: 5)},
        ),
        assets: se.AssetStore.empty.put(a),
      );
      expect(planSketchFile(withImage, 1000).bytes, 1000 + p.length);
      expect(planSketchFile(snap.copyWith(assets: se.AssetStore.empty.put(a)), 1000).bytes, 1000, reason: 'an image no element shows is not written');
    });

    test('ok, confirm above the warning, refused above the limit; the edges belong to the lower', () {
      const lim = SketchExportLimits(warnFileBytes: 100, maxFileBytes: 200);
      expect(planSketchFile(snap, 100, limits: lim).verdict, FileVerdict.ok);
      expect(planSketchFile(snap, 101, limits: lim).verdict, FileVerdict.confirm);
      expect(planSketchFile(snap, 200, limits: lim).verdict, FileVerdict.confirm);
      expect(planSketchFile(snap, 201, limits: lim).verdict, FileVerdict.tooLarge);
    });
  });

  group('PNG', () {
    testWidgets('the sizes are listed with their pixels; the one chosen is saved at that size', (tester) async {
      final w = world();
      final id = w.sketches.put('Plan', file: (id) => skchOf(id, rectangle(400, 200)));
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      expect(find.text('Choose a size'), findsOneWidget);
      final scene = rectangle(400, 200);
      final (w1, h1) = pixels(scene, 1);
      final (w2, h2) = pixels(scene, 2);
      expect(find.text('1× · $w1 × $h1 px'), findsOneWidget);
      expect(find.text('2× · $w2 × $h2 px'), findsOneWidget);
      expect(find.textContaining('Too large'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('sk-export-scale-2')));
      await tester.pumpAndSettle();
      await settleReal(tester);
      final saved = w.savedFiles['Plan.png']!;
      expect(saved.sublist(0, 4), [0x89, 0x50, 0x4E, 0x47], reason: 'a PNG');
      final bd = ByteData.sublistView(saved);
      expect((bd.getUint32(16), bd.getUint32(20)), (w2, h2));
      final codec = await tester.runAsync(() => ui.instantiateImageCodec(saved));
      final frame = await tester.runAsync(() => codec!.getNextFrame());
      final px = (await tester.runAsync(() => frame!.image.toByteData()))!;
      // White paper, with the drawing's ink in it.
      expect(px.getUint8(3), 255, reason: 'opaque');
      expect(px.getUint8(0), 255, reason: 'white at the corner');
      var dark = 0;
      for (var i = 0; i < px.lengthInBytes; i += 4) {
        if (px.getUint8(i) < 100) dark++;
      }
      expect(dark, greaterThan(100), reason: 'the rectangle is drawn');
    });

    testWidgets('a size over the limits is shown as too large, cannot be chosen, and nothing is saved', (tester) async {
      final w = world();
      final id = w.sketches.put('Big', file: (id) => skchOf(id, rectangle(6000, 3000)));
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      final big = rectangle(6000, 3000);
      final (w1, h1) = pixels(big, 1);
      final (w2, h2) = pixels(big, 2);
      expect(find.text('1× · $w1 × $h1 px'), findsOneWidget);
      expect(find.text('2× · $w2 × $h2 px'), findsOneWidget);
      expect(find.textContaining(RegExp('Too large: more than 16.?000 px a side or 256 MB of pixels')), findsNWidgets(3), reason: '2x is inside the side limit but over the 256 MB of pixels');
      await tester.tap(find.byKey(const ValueKey('sk-export-scale-3')), warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.text('Choose a size'), findsOneWidget, reason: 'still asking');
      expect(w.savedFiles, isEmpty);
    });

    testWidgets('every size too large: all say so, none can be chosen', (tester) async {
      final w = world();
      final id = w.sketches.put('Huge', file: (id) => skchOf(id, rectangle(20000, 100)));
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      expect(find.textContaining('Too large'), findsNWidgets(4));
      expect(w.savedFiles, isEmpty);
    });

    testWidgets('a render the package lowered anyway is not written (limits wider than the renderer\'s)', (tester) async {
      final w = world();
      final id = w.sketches.put('Wide', file: (id) => skchOf(id, rectangle(20000, 100)));
      await pump(tester, w, limits: const SketchExportLimits(maxSide: 100000, maxRgbaBytes: 1 << 40));
      await openAndExport(tester, w, id, 'sk-export-png');
      await tester.tap(find.byKey(const ValueKey('sk-export-scale-1')));
      await tester.pumpAndSettle();
      await settleReal(tester);
      expect(find.text('The export could not be made.'), findsOneWidget, reason: 'said, not saved smaller');
      expect(w.savedFiles, isEmpty);
    });

    testWidgets('an image of the sketch is drawn into the PNG (its bytes were decoded before the render)', (tester) async {
      final w = world();
      // A real 20 x 20 red PNG.
      final red = (await tester.runAsync(() async {
        final rec = ui.PictureRecorder();
        Canvas(rec).drawRect(const Rect.fromLTWH(0, 0, 20, 20), Paint()..color = const Color(0xFFFF0000));
        final img = await rec.endRecording().toImage(20, 20);
        return (await img.toByteData(format: ui.ImageByteFormat.png))!.buffer.asUint8List();
      }))!;
      final id = putWithImage(w, red);
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      await tester.tap(find.byKey(const ValueKey('sk-export-scale-1')));
      await tester.pumpAndSettle();
      await settleReal(tester);
      final saved = w.savedFiles['Plan.png']!;
      final codec = await tester.runAsync(() => ui.instantiateImageCodec(saved));
      final frame = await tester.runAsync(() => codec!.getNextFrame());
      final img = frame!.image;
      final px = (await tester.runAsync(() => img.toByteData()))!;
      final at = ((img.height ~/ 2) * img.width + img.width ~/ 2) * 4;
      expect((px.getUint8(at), px.getUint8(at + 1), px.getUint8(at + 2)), (255, 0, 0), reason: 'the middle of the image is red');
      expect(find.textContaining('could not be drawn'), findsNothing);
    });
    testWidgets('a tall sketch is refused by its height, as a wide one by its width', (tester) async {
      final w = world();
      final id = w.sketches.put('Tall', file: (id) => skchOf(id, rectangle(100, 20000)));
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      expect(find.textContaining('Too large'), findsNWidgets(4));
      expect(w.savedFiles, isEmpty);
    });
    testWidgets('an empty sketch says there is nothing to export', (tester) async {
      final w = world();
      final id = w.sketches.put('Blank');
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      expect(find.text('Nothing to export: the sketch is empty.'), findsOneWidget);
      expect(find.text('Choose a size'), findsNothing);
      expect(w.savedFiles, isEmpty);
    });

    testWidgets('an image that cannot be drawn is said after the file is saved', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30), there: false);
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-png');
      await tester.tap(find.byKey(const ValueKey('sk-export-scale-1')));
      await tester.pumpAndSettle();
      await settleReal(tester);
      expect(w.savedFiles.keys, ['Plan.png']);
      expect(find.textContaining('could not be drawn'), findsOneWidget);
    });
  });

  group('the Sketch file', () {
    testWidgets('the file carries the images, whole', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p);
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-skch');
      await settleReal(tester);
      final saved = w.savedFiles['Plan.skch']!;
      final d = se.decodeDocumentBinary(saved);
      expect(d.assets[idOf(p)]!.status, se.AssetStatus.ok);
      expect(d.assets[idOf(p)]!.bytes, orderedEquals(p), reason: 'the bytes are in the file, as a standalone file holds them');
      expect(find.byType(AlertDialog), findsNothing, reason: 'nothing to ask');
    });

    testWidgets('a drawing with an image that is missing asks first; Cancel saves nothing; the file keeps a placeholder', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p, there: false);
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-skch');
      expect(find.text('Some images cannot be shown'), findsOneWidget);
      await tester.tap(find.byKey(const Key('sk-export-cancel')));
      await tester.pumpAndSettle();
      expect(w.savedFiles, isEmpty);
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('sk-export-skch')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sk-export-go')));
      await tester.pumpAndSettle();
      await settleReal(tester);
      final d = se.decodeDocumentBinary(w.savedFiles['Plan.skch']!);
      expect(se.referencedAssetIds(d.scene), [idOf(p)], reason: 'the reference stays');
    });

    testWidgets('a damaged image is counted as damaged, not missing, before the file is written', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p);
      w.sketches.imageStore[idOf(p)] = png(40, 30, 9); // not the bytes the id says
      await pump(tester, w);
      await openAndExport(tester, w, id, 'sk-export-skch');
      expect(find.text('Some images cannot be shown'), findsOneWidget);
      expect(find.textContaining('1 image is damaged'), findsOneWidget);
      expect(find.textContaining('missing'), findsNothing);
      await tester.tap(find.byKey(const Key('sk-export-cancel')));
      await tester.pumpAndSettle();
      expect(w.savedFiles, isEmpty);
    });
    testWidgets('a large file is confirmed; Cancel saves nothing, Export saves', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30));
      await pump(tester, w, limits: const SketchExportLimits(warnFileBytes: 10, maxFileBytes: 1000000));
      await openAndExport(tester, w, id, 'sk-export-skch');
      expect(find.text('A large file'), findsOneWidget);
      expect(find.textContaining('about 1 MB'), findsOneWidget);
      await tester.tap(find.byKey(const Key('sk-export-cancel')));
      await tester.pumpAndSettle();
      expect(w.savedFiles, isEmpty);
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('sk-export-skch')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sk-export-go')));
      await tester.pumpAndSettle();
      await settleReal(tester);
      expect(w.savedFiles.keys, ['Plan.skch']);
    });

    testWidgets('the refusal names its numbers the right way round: its size, then the most', (tester) async {
      final w = world();
      final big = Uint8List(3 * 1024 * 1024)..setAll(0, png(40, 30));
      final id = putWithImage(w, big);
      await pump(tester, w, limits: const SketchExportLimits(warnFileBytes: 1, maxFileBytes: 2 * 1024 * 1024));
      await openAndExport(tester, w, id, 'sk-export-skch');
      expect(find.text('Too large to export: about 4 MB; the most is 2 MB.'), findsOneWidget);
      expect(w.savedFiles, isEmpty);
    });
    testWidgets('a file over the limit is refused, with its size and the limit; nothing is made', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30));
      await pump(tester, w, limits: const SketchExportLimits(warnFileBytes: 1, maxFileBytes: 2));
      await openAndExport(tester, w, id, 'sk-export-skch');
      expect(find.textContaining('Too large to export: about 1 MB; the most is 1 MB.'), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);
      expect(w.savedFiles, isEmpty);
    });
  });

  test('the file names are the sketch\'s title, made safe', () {
    expect(sketchExportFileName('Floor: plan?', 'png'), 'Floor_ plan_.png');
    expect(sketchExportFileName('   ', 'skch'), 'sketch.skch');
  });
}
