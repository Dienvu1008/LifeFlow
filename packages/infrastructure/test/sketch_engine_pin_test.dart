// S5-1 (ADR-0149): the sketch engine is pinned and usable from infrastructure.
// Nothing stores a sketch yet (S5-2); this proves the dependency resolves to the
// pinned commit and that its codec round-trips, so the next stages build on it.
import 'dart:io';

import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:test/test.dart';

void main() {
  final when = DateTime.utc(2026, 12, 16, 9);
  se.SketchDocument empty(String id) =>
      se.SketchDocument(id: id, title: 'Plan', createdAt: when, updatedAt: when, scene: se.Scene.empty());

  test('an empty sketch is written as SKCH without image bytes and read back as it was', () {
    final (bytes, report) = se.encodeDocumentBinaryWithReport(empty('0192a5e0-0000-7000-8000-000000000001'), embedAssets: false);
    expect(report.lossy, isFalse);
    final back = se.decodeDocumentBinary(bytes);
    expect((back.id, back.title, back.scene.layers.length), ('0192a5e0-0000-7000-8000-000000000001', 'Plan', 1));
    expect(back.scene.elements, isEmpty);
    final (again, _) = se.encodeDocumentBinaryWithReport(back, embedAssets: false);
    expect(again, bytes, reason: 'the same content is the same bytes');
  });

  test('a damaged file is refused, not read', () {
    final (bytes, _) = se.encodeDocumentBinaryWithReport(empty('d'), embedAssets: false);
    final bad = bytes.sublist(0)..[bytes.length ~/ 2] ^= 0xff;
    expect(() => se.decodeDocumentBinary(bad), throwsA(anything));
    expect(() => se.decodeDocumentBinary(bytes.sublist(0, bytes.length - 3)), throwsA(anything));
  });

  test('both packages name the same full commit, and no branch or moving tag', () {
    final ref = RegExp(r'ref: ([0-9a-f]{40})\}').allMatches(File('pubspec.yaml').readAsStringSync()).map((m) => m[1]).toList();
    expect(ref, hasLength(greaterThanOrEqualTo(1)));
    final ui = File('../ui/pubspec.yaml').readAsStringSync();
    final uiRefs = RegExp(r'Sketch\.git, path: packages/sketch_\w+, ref: ([0-9a-f]{40})\}').allMatches(ui).map((m) => m[1]).toSet();
    final infraRefs = RegExp(r'Sketch\.git, path: packages/sketch_\w+, ref: ([0-9a-f]{40})\}')
        .allMatches(File('pubspec.yaml').readAsStringSync())
        .map((m) => m[1])
        .toSet();
    expect(uiRefs, hasLength(1));
    expect(uiRefs, infraRefs, reason: 'sketch_flutter reaches the engine by relative path: one ref for every package');
    expect(uiRefs.single, 'acf2472aa5c9c2fac473938d11906640878e1ce0');
  });
}
