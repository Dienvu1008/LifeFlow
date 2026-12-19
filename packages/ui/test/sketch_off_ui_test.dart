// S5-5b2 (ADR-0164): a large sketch is decoded and encoded on another isolate,
// with the same result as on the UI isolate.
//   open    a large file decodes to the same drawing; a damaged one throws the
//           same error as before (the page says "cannot be shown")
//   save    a drawing of many elements gives the same file and plan
//   card    a large file's card is the same drawing
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:application/application.dart' show SketchQueries;
import 'package:flutter_test/flutter_test.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:ui/src/documents/sketch_load.dart';
import 'package:ui/src/documents/sketch_thumbnail.dart';


se.SketchDocument drawing(int n) {
  final elements = <String, se.Element>{
    for (var i = 0; i < n; i++)
      's$i': se.InkStrokeElement(
          id: 's$i',
          ink: se.InkData.fromSamples([for (var k = 0; k < 40; k++) se.StrokeSample(k * 1.5, math.sin(k / 4 + i) * 10, k * 8000)]),
          frame: se.Frame((i % 50) * 60.0, (i ~/ 50) * 60.0)),
  };
  final now = DateTime.utc(2026, 12, 19);
  return se.SketchDocument(
      id: 'sk',
      title: 'Plan',
      createdAt: now,
      updatedAt: now,
      scene: se.Scene(layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: elements.keys.toList())], elements: elements));
}

void main() {
  final big = drawing(400);
  final file = se.encodeDocumentBinaryWithReport(big, embedAssets: false).$1;

  test('the inputs are on the other isolate\'s side of the thresholds', () {
    expect(file.length, greaterThanOrEqualTo(sketchOffUiBytes));
    expect(big.scene.elements.length, greaterThanOrEqualTo(sketchOffUiElements));
  });

  test('open: a large file decodes to the same drawing', () async {
    final loaded = await loadSketch(_NoImages(), file);
    final again = se.encodeDocumentBinaryWithReport(loaded.document, embedAssets: false).$1;
    expect(again, orderedEquals(file));
    expect(loaded.document.scene.elements.length, 400);
  });

  test('open: a damaged large file throws what the decoder throws here', () async {
    final damaged = Uint8List.fromList(file)..[file.length ~/ 2] ^= 0xFF;
    Object? here;
    try {
      se.decodeDocumentBinary(damaged);
    } on Object catch (e) {
      here = e;
    }
    expect(here, isNotNull);
    await expectLater(loadSketch(_NoImages(), damaged), throwsA(isA<Object>().having((e) => e.runtimeType, 'type', here.runtimeType)));
  });

  test('save: many elements give the same file and plan as on the UI isolate', () async {
    final off = await planSketchSaveOffUi(big, const {});
    final on = planSketchSave(big, const {});
    expect(off.file, orderedEquals(on.file));
    expect(off.assets, orderedEquals(on.assets));
    expect((off.newAssets.length, off.missing, off.damaged, off.lossy), (on.newAssets.length, on.missing, on.damaged, on.lossy));
    final small = drawing(3);
    expect((await planSketchSaveOffUi(small, const {})).file, orderedEquals(planSketchSave(small, const {}).file));
  });

  test('card: a large file is the same drawing', () async {
    final off = (await sketchThumbOffUi(file, 4))!;
    final on = sketchThumbOf(file, 4)!;
    expect((off.version, off.scene.elements.length, off.bounds.width, off.bounds.height), (on.version, on.scene.elements.length, on.bounds.width, on.bounds.height));
    expect(await sketchThumbOffUi(null, 0), isNull);
  });
}

/// A store with no images (the drawings here show none).
class _NoImages implements SketchQueries {
  @override
  Future<Map<String, Uint8List>> images(Iterable<String> ids) async => const {};
  @override
  dynamic noSuchMethod(Invocation i) => throw UnimplementedError();
}