// S5-3c (ADR-0153): a sketch's card in the Documents grid shows its drawing.
//   drawing   the card draws the SKCH file's scene, fitted and centred; no
//             image is stored; an empty page, a file too large for a card, and
//             a file that cannot be read show the icon
//   refresh   a save (which does not touch the document's row) changes the card
//   fit       the whole drawing is inside the card, centred, never enlarged
//   label     "This device only" stays on the card
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:ui/src/documents/sketch_thumbnail.dart';
import 'documents_flow_test.dart' show tapKey;
import 'documents_grid_flow_test.dart' as grid show pumpApp, world;

final _when = DateTime.utc(2026, 12, 16, 9);

/// A sketch file of [id] with one [w] x [h] rectangle.
Uint8List skchWithRectangle(String id, {double w = 200, double h = 100}) {
  final scene = se.Scene(
    layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: const ['r1'])],
    elements: {'r1': se.ShapeElement(id: 'r1', kind: se.ShapeKind.rectangle, width: w, height: h)},
  );
  final d = se.SketchDocument(id: id, title: 'x', createdAt: _when, updatedAt: _when, scene: scene);
  return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
}

void main() {
  const drawing = Key('doc-card-sketch-drawing');
  final icon = find.byIcon(Icons.draw_outlined);

  testWidgets('a sketch with a drawing: the card draws it, not the icon; it says this device only', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Plan', file: skchWithRectangle);
    await grid.pumpApp(tester, w);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsOneWidget);
    expect(find.descendant(of: card, matching: icon), findsNothing);
    expect(find.descendant(of: card, matching: find.text('This device only')), findsOneWidget);
    expect(find.descendant(of: card, matching: find.byKey(const Key('doc-card-sketch'))), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an empty page shows the icon', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Blank');
    await grid.pumpApp(tester, w);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: icon), findsOneWidget);
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsNothing);
  });

  testWidgets('a file that cannot be read shows the icon', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Broken', file: (_) => Uint8List.fromList([1, 2, 3, 4]));
    await grid.pumpApp(tester, w);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: icon), findsOneWidget);
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsNothing);
    expect(tester.takeException(), isNull);
  });

  test('a file over the limit is not decoded for a card; one at it is', () {
    final ok = skchWithRectangle('a');
    expect(sketchThumbOf(ok, 1), isNotNull);
    expect(sketchThumbOf(ok, 1, maxBytes: ok.length), isNotNull, reason: 'at the limit');
    expect(sketchThumbOf(ok, 1, maxBytes: ok.length - 1), isNull, reason: 'one byte over');
    expect(sketchThumbnailMaxBytes, 4 * 1024 * 1024);
    expect(sketchThumbOf(null, 1), isNull);
    expect(sketchThumbOf(Uint8List(0), 1), isNull);
  });

  testWidgets('a save changes the card without the document\'s row changing', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Plan');
    await grid.pumpApp(tester, w);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsNothing);
    await w.sketches.save(id, skchWithRectangle(id));
    await tester.pumpAndSettle();
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsOneWidget);
    expect(find.descendant(of: card, matching: icon), findsNothing);
  });

  testWidgets('restoring an older revision changes the card back', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Plan', file: skchWithRectangle);
    await grid.pumpApp(tester, w);
    final card = find.byKey(ValueKey('doc-card-$id'));
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsOneWidget);
    await w.sketches.save(id, FakeBlank.of(id));
    await tester.pumpAndSettle();
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsNothing);
    await w.sketches.restoreRevision(id, '$id-r1');
    await tester.pumpAndSettle();
    expect(find.descendant(of: card, matching: find.byKey(drawing)), findsOneWidget);
  });

  group('the view that fits a drawing into a card', () {
    const box = Size(100, 100);

    test('a wide drawing fits by its width and is centred', () {
      final v = sketchThumbnailView(box, const se.Rect(0, 0, 400, 200));
      expect(v.scale, closeTo((100 - 16) / 400, 1e-9));
      final (l, t) = v.toScreen(0, 0);
      final (r, b) = v.toScreen(400, 200);
      expect(l, closeTo(8, 1e-9));
      expect(r, closeTo(92, 1e-9));
      expect(t + b, closeTo(100, 1e-9), reason: 'centred up and down');
    });

    test('a tall drawing fits by its height', () {
      final v = sketchThumbnailView(box, const se.Rect(0, 0, 100, 800));
      expect(v.scale, closeTo((100 - 16) / 800, 1e-9));
    });

    test('a small drawing is not enlarged', () {
      final v = sketchThumbnailView(const Size(300, 300), const se.Rect(0, 0, 10, 10));
      expect(v.scale, 1);
      final (cx, cy) = v.toScreen(5, 5);
      expect((cx, cy), (150.0, 150.0));
    });

    test('a drawing far from the origin is still centred', () {
      final v = sketchThumbnailView(box, const se.Rect(10000, -5000, 10200, -4900));
      final (cx, cy) = v.toScreen(10100, -4950);
      expect((cx, cy), (50.0, 50.0));
    });
  });

  testWidgets('the painter puts ink inside the card, and only there', (tester) async {
    final data = sketchThumbOf(skchWithRectangle('a', w: 400, h: 200), 1)!;
    late ui.Image image;
    await tester.runAsync(() async {
      final rec = ui.PictureRecorder();
      final canvas = Canvas(rec);
      SketchThumbnailPainter(data).paint(canvas, const Size(100, 100));
      image = await rec.endRecording().toImage(100, 100);
    });
    final bytes = (await tester.runAsync(() => image.toByteData()))!;
    bool inked(int x, int y) => bytes.getUint8((y * 100 + x) * 4 + 3) != 0;
    var any = 0;
    for (var y = 0; y < 100; y++) {
      for (var x = 0; x < 100; x++) {
        if (inked(x, y)) any++;
      }
    }
    expect(any, greaterThan(20), reason: 'the rectangle is drawn');
    // 400 x 200 in a 100 box: 84 wide, 42 high, so the top and bottom rows
    // (above y = 29 and below y = 71) stay clear.
    for (var x = 0; x < 100; x++) {
      expect(inked(x, 5), isFalse, reason: 'above the drawing, x=$x');
      expect(inked(x, 95), isFalse, reason: 'below the drawing, x=$x');
    }
  });

  testWidgets('tapping the card still opens the sketch', (tester) async {
    final w = grid.world(layout: DocumentsLayout.grid);
    final id = w.sketches.put('Plan', file: skchWithRectangle);
    await grid.pumpApp(tester, w);
    await tapKey(tester, 'doc-card-$id');
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('doc-card-sketch')), findsNothing, reason: 'the grid is left for the page');
  });
}

/// An empty sketch file of an id.
class FakeBlank {
  static Uint8List of(String id) {
    final d = se.SketchDocument(id: id, title: 'x', createdAt: _when, updatedAt: _when, scene: se.Scene.empty());
    return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
  }
}
