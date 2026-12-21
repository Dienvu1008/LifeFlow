// S5-5b (ADR-0163): what a sketch costs on a device, through LifeFlow's real
// stores (encrypted as on Android) and its real sketch page. Not a test of
// behaviour: it measures, and prints one line per measure ("LFPERF {json}").
//
// Built and run apart from the real app, under its own package name, so it
// never touches the owner's data (tools/perf/run_sketch_perf.ps1):
//   LIFEFLOW_ANDROID_ID_SUFFIX=.perf flutter build apk --profile
//       -t integration_test/sketch_perf_test.dart
//
//   store    save (encode, seal, write, revision), read (open, decrypt), decode
//   card     the grid card's decode
//   export   a PNG at 1x and 2x
//   page     from "open" to the canvas, the memory then, and the frames of a
//            pan at 100% and at "fit" (zoomed out)
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:integration_test/integration_test.dart';
// The Sketch packages come through ui (pinned there, ADR-0149).
// ignore: depend_on_referenced_packages
import 'package:sketch_engine/sketch_engine.dart' as se;
// ignore: depend_on_referenced_packages
import 'package:sketch_flutter/sketch_flutter.dart';
import 'package:ui/src/documents/document_page.dart' show openDocumentPage;
import 'package:ui/src/documents/sketch_thumbnail.dart' show sketchThumbOf;

import '../test/app_integration_test.dart' show World;

/// The sizes measured: a page of notes, and the engine's large scene (S4-4).
const sizes = [2000, 10000];

void report(String name, Map<String, Object?> values) =>
    // ignore: avoid_print
    print('LFPERF ${jsonEncode({'name': name, ...values})}');

int rssMb() => ProcessInfo.currentRss ~/ (1024 * 1024);

/// Handwriting: [n] strokes of 40 samples each, in rows over a 4000 x 3000 page.
Uint8List drawing(String id, int n) {
  final rnd = math.Random(7);
  final elements = <String, se.Element>{};
  for (var i = 0; i < n; i++) {
    final x = (i % 60) * 66.0, y = (i ~/ 60) % 45 * 66.0;
    final samples = [
      for (var k = 0; k < 40; k++)
        se.StrokeSample(k * 1.4, math.sin(k / 4 + i) * 12 + rnd.nextDouble() * 2, k * 8000),
    ];
    elements['s$i'] = se.InkStrokeElement(id: 's$i', ink: se.InkData.fromSamples(samples), frame: se.Frame(x, y));
  }
  final now = DateTime.utc(2026, 12, 19);
  final doc = se.SketchDocument(
    id: id,
    title: 'Perf $n',
    createdAt: now,
    updatedAt: now,
    scene: se.Scene(layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: elements.keys.toList())], elements: elements),
  );
  return se.encodeDocumentBinaryWithReport(doc, embedAssets: false).$1;
}

/// Build plus raster time of each frame, in ms: p50, p90, worst, and count.
Map<String, Object?> frameStats(List<FrameTiming> t) {
  if (t.isEmpty) return {'frames': 0};
  final total = [for (final f in t) f.totalSpan.inMicroseconds / 1000]..sort();
  final raster = [for (final f in t) f.rasterDuration.inMicroseconds / 1000]..sort();
  double at(List<double> v, double q) => v[((v.length - 1) * q).round()];
  return {
    'frames': t.length,
    'total_p50': at(total, .5),
    'total_p90': at(total, .9),
    'total_max': total.last,
    'raster_p50': at(raster, .5),
    'raster_p90': at(raster, .9),
  };
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('sketch costs on this device', (tester) async {
    report('device', {
      'os': Platform.operatingSystemVersion,
      'dpr': tester.view.devicePixelRatio,
      'size': '${tester.view.physicalSize.width.toInt()}x${tester.view.physicalSize.height.toInt()}',
      'rss_mb': rssMb(),
    });
    final w = World();
    await w.open(StoragePlatform.android);
    final profile = (await w.directory.active())!.id;
    final ids = <int, String>{};

    // The store, on a second connection that is closed before the app opens.
    final s = await w.directory.openProfile(profile);
    final gw = DriftCommandGateway(s.db, WorkspaceOwnerAuthorization(s.db));
    final files = DriftAttachmentService(s.db, folder: w.directory.attachmentsDir(profile), keys: w.directory.attachmentKeys(profile));
    final sketches = DriftSketchService(s.db, gw, files: files);
    for (final n in sizes) {
      final made = await sketches.create('Perf $n');
      final id = (made as CommandOk).entityId;
      ids[n] = id;
      var sw = Stopwatch()..start();
      final bytes = drawing(id, n);
      final encodeMs = sw.elapsedMilliseconds;
      sw = Stopwatch()..start();
      final saved = await sketches.save(id, bytes);
      final saveMs = sw.elapsedMilliseconds;
      if (saved is! CommandOk) throw StateError('save failed: $saved');
      sw = Stopwatch()..start();
      final content = (await sketches.sketch(id))!;
      final readMs = sw.elapsedMilliseconds;
      sw = Stopwatch()..start();
      se.decodeDocumentBinary(content.bytes!);
      final decodeMs = sw.elapsedMilliseconds;
      sw = Stopwatch()..start();
      final thumb = sketchThumbOf(content.bytes, content.version);
      final cardMs = sw.elapsedMilliseconds;
      report('store_$n', {
        'elements': n,
        'file_kb': bytes.length ~/ 1024,
        'encode_ms': encodeMs,
        'save_ms': saveMs,
        'read_ms': readMs,
        'decode_ms': decodeMs,
        'card_ms': cardMs,
        'card_drawn': thumb != null,
        'rss_mb': rssMb(),
      });
      // An autosave of the same drawing with one more stroke: the save a user waits on most.
      final more = se.decodeDocumentBinary(content.bytes!);
      final extra = se.InkStrokeElement(id: 'x', ink: se.InkData.fromSamples([for (var k = 0; k < 40; k++) se.StrokeSample(k * 1.0, 0, k * 8000)]));
      final next = se.SketchDocument(
        id: id,
        title: more.title,
        createdAt: more.createdAt,
        updatedAt: more.updatedAt.add(const Duration(seconds: 1)),
        scene: se.Scene(
          layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: [...more.scene.layers.first.elementIds, 'x'])],
          elements: {...more.scene.elements, 'x': extra},
        ),
      );
      sw = Stopwatch()..start();
      final again = se.encodeDocumentBinaryWithReport(next, embedAssets: false).$1;
      await sketches.save(id, again, reason: SketchSaveReason.autosave);
      report('autosave_$n', {'encode_and_save_ms': sw.elapsedMilliseconds});

      // Export: the drawing as a PNG, as "Export as PNG" renders it.
      for (final scale in [1.0, 2.0]) {
        final before = rssMb();
        sw = Stopwatch()..start();
        final info = await renderSceneImage(more.scene, scale: scale, background: const Color(0xFFFFFFFF));
        final data = await info.image.toByteData(format: ui.ImageByteFormat.png);
        report('png_${n}_${scale.toInt()}x', {
          'ms': sw.elapsedMilliseconds,
          'px': '${info.image.width}x${info.image.height}',
          'png_kb': (data?.lengthInBytes ?? 0) ~/ 1024,
          'clamped': info.clamped,
          'rss_before_mb': before,
          'rss_after_mb': rssMb(),
        });
        info.image.dispose();
      }
    }
    await s.db.close();

    // The real app on these stores; each sketch opened on its page.
    await tester.pumpWidget(w.root(StoragePlatform.android, initial: profile));
    for (var i = 0; i < 40; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
    for (final n in sizes) {
      final before = rssMb();
      final sw = Stopwatch()..start();
      openDocumentPage(tester.element(find.byType(Scaffold).first), ids[n]!);
      final canvas = find.byKey(const Key('sketch-canvas'));
      while (canvas.evaluate().isEmpty && sw.elapsed < const Duration(seconds: 60)) {
        await tester.pump(const Duration(milliseconds: 8));
      }
      final openMs = sw.elapsedMilliseconds;
      await tester.pump(const Duration(milliseconds: 500));
      final c = tester.widget<SketchCanvas>(canvas).controller;
      report('page_open_$n', {'ms': openMs, 'rss_before_mb': before, 'rss_after_mb': rssMb(), 'elements': c.snapshot().scene.elements.length});

      c.tool = SketchTool.pan;
      for (final (label, fit) in [('100', false), ('fit', true)]) {
        if (fit) c.fitToContent();
        await tester.pump(const Duration(milliseconds: 500));
        final timings = <FrameTiming>[];
        void collect(List<FrameTiming> t) => timings.addAll(t);
        SchedulerBinding.instance.addTimingsCallback(collect);
        await tester.timedDrag(canvas, const Offset(-500, -700), const Duration(milliseconds: 1500));
        await tester.timedDrag(canvas, const Offset(500, 700), const Duration(milliseconds: 1500));
        await tester.pump(const Duration(seconds: 1)); // the last timings arrive in a batch
        SchedulerBinding.instance.removeTimingsCallback(collect);
        report('pan_${n}_$label', {...frameStats(timings), 'rss_mb': rssMb()});
      }
      // S5-5b2 (ADR-0164): the pause a save makes. The page saves after an idle
      // moment; a timer ticks on the UI isolate every 8 ms meanwhile, so the
      // longest gap between two ticks is the longest time the UI was held.
      Future<int> revisions() async {
        final r = await w.directory.openProfile(profile);
        final count = (await (r.db.select(r.db.sketchRevisions)..where((x) => x.sketchId.equals(ids[n]!))).get()).length;
        await r.db.close();
        return count;
      }

      final revBefore = await revisions();
      final ticks = <int>[];
      final clock = Stopwatch()..start();
      final beat = Timer.periodic(const Duration(milliseconds: 8), (_) => ticks.add(clock.elapsedMicroseconds));
      c.rename('Perf $n, renamed');
      while (clock.elapsed < const Duration(seconds: 9)) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      beat.cancel();
      final gaps = [for (var i = 1; i < ticks.length; i++) (ticks[i] - ticks[i - 1]) / 1000]..sort();
      report('save_pause_$n', {
        'saved': await revisions() > revBefore,
        'gap_max_ms': gaps.isEmpty ? null : gaps.last,
        'gaps_over_50ms': gaps.where((g) => g > 50).length,
        'gaps_over_100ms': gaps.where((g) => g > 100).length,
      });
      await tester.pageBack();
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
    }
    report('done', {'rss_mb': rssMb()});
  });
}
