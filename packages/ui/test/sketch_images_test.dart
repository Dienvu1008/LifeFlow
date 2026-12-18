// S5-3d (ADR-0154): images in a sketch.
//   insert    the toolbar's image button picks a file; the editor checks it by
//             its content; a save sends its bytes once, and the SKCH file holds
//             none; a later save names it and sends nothing
//   open      the images a sketch lists are read from the store and shown; one
//             that is not on this device is a placeholder, kept
//   lossy     a save that would leave an image a placeholder asks first (the
//             contract); "Save anyway" holds for the session; "Cancel" saves
//             nothing and says so, with a way back; leaving or the app pausing
//             saves nothing over the previous version without the answer
//   plan      the pure parts: what a save sends, what it counts as lost, and
//             how a file is opened with its images
import 'dart:typed_data';
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart' show SketchCanvas;
import 'package:ui/src/documents/sketch_load.dart';
import 'package:ui/src/documents/sketch_page.dart' show sketchIdleSave;
import 'documents_flow_test.dart' show openDocuments, pumpApp, world;
import 'fake_sketches.dart' show FakeSketches;
import 'fake_world.dart' show FakeWorld;
import 'sketch_documents_test.dart' show controller, newSketch, saves;

final _when = DateTime.utc(2026, 12, 16, 9);

/// A PNG that is only its header: enough for the engine's checks (type, size).
Uint8List png(int w, int h, [int tag = 0]) {
  final b = ByteData(33);
  for (final (i, v) in [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A].indexed) {
    b.setUint8(i, v);
  }
  b.setUint32(8, 13);
  for (final (i, v) in 'IHDR'.codeUnits.indexed) {
    b.setUint8(12 + i, v);
  }
  b.setUint32(16, w);
  b.setUint32(20, h);
  b.setUint8(24, 8);
  b.setUint8(32, tag);
  return b.buffer.asUint8List();
}

String idOf(Uint8List image) => se.importImage(image).asset!.ref.id;

/// A sketch file of [id] showing [image], written without its bytes.
Uint8List skchWithImage(String id, Uint8List image) {
  final a = se.importImage(image).asset!;
  final scene = se.Scene(
    layers: [se.Layer(id: 'layer-1', name: 'Layer 1', elementIds: const ['i1'])],
    elements: {'i1': se.ImageElement(id: 'i1', asset: a.ref, width: 10, height: 10)},
  );
  final d = se.SketchDocument(id: id, title: 'x', createdAt: _when, updatedAt: _when, scene: scene, assets: se.AssetStore.empty.put(a));
  return se.encodeDocumentBinaryWithReport(d, embedAssets: false).$1;
}

/// A sketch of the world that shows [image]; its bytes are in the store when [there].
String putWithImage(FakeWorld w, Uint8List image, {bool there = true, String title = 'Plan'}) {
  final id = w.sketches.put(title, file: (id) => skchWithImage(id, image));
  if (there) w.sketches.imageStore[idOf(image)] = image;
  w.sketches.assetsOf[id] = there ? [idOf(image)] : [];
  w.sketches.revisionAssets['$id-r1'] = there ? [idOf(image)] : [];
  return id;
}

Future<void> openSketch(WidgetTester tester, FakeWorld w, String id) async {
  await pumpApp(tester, w);
  await openDocuments(tester);
  await tester.tap(find.byKey(ValueKey('doc-$id')));
  await tester.pumpAndSettle();
}

void main() {
  const lossyTitle = 'Some images cannot be shown';

  group('inserting', () {
    testWidgets('the toolbar picks a file; the save sends the bytes once; the SKCH file holds none', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      final id = await newSketch(tester, w, 'Plan');
      final p = png(40, 30);
      w.pickFileResult = PickedFile(name: 'photo.png', mime: 'image/png', bytes: p);
      await tester.tap(find.byKey(const ValueKey('insert-image')));
      await tester.pumpAndSettle();
      expect(w.calls, contains('pickFile'));
      final c = controller(tester);
      expect(c.scene.elements.values.whereType<se.ImageElement>(), hasLength(1));
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(saves(w, id), ['sketch.save:$id:autosave']);
      final s = w.sketches.saves.single;
      expect(s.assets, [idOf(p)]);
      expect(s.sent, [idOf(p)]);
      expect(w.sketches.imageStore[idOf(p)], orderedEquals(p));
      expect(w.sketches.files[id]!.length, lessThan(3000), reason: 'a file without image bytes');
      // The next change names the image and does not send it again.
      c.rename('Plan v2');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      final s2 = w.sketches.saves.last;
      expect(s2.assets, [idOf(p)]);
      expect(s2.sent, isEmpty);
      expect(find.text(lossyTitle), findsNothing);
    });

    testWidgets('a cancelled pick, a file that is not an image, and one too large change nothing', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      final id = await newSketch(tester, w, 'Plan');
      await tester.tap(find.byKey(const ValueKey('insert-image')));
      await tester.pumpAndSettle();
      w.pickFileResult = PickedFile(name: 'notes.txt', mime: 'text/plain', bytes: Uint8List.fromList([1, 2, 3, 4, 5]));
      await tester.tap(find.byKey(const ValueKey('insert-image')));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsOneWidget, reason: 'the editor says why');
      w.pickTooLarge = true;
      await tester.tap(find.byKey(const ValueKey('insert-image')));
      await tester.pumpAndSettle();
      expect(find.byType(SnackBar), findsOneWidget, reason: 'too large is said');
      expect(controller(tester).scene.elements, isEmpty);
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      expect(saves(w, id), isEmpty);
    });

    testWidgets('an image over 8,192 px a side is refused by the editor, nothing is added', (tester) async {
      final w = world();
      await pumpApp(tester, w);
      await openDocuments(tester);
      await newSketch(tester, w, 'Plan');
      w.pickFileResult = PickedFile(name: 'huge.png', mime: 'image/png', bytes: png(8193, 10));
      await tester.tap(find.byKey(const ValueKey('insert-image')));
      await tester.pumpAndSettle();
      expect(controller(tester).scene.elements, isEmpty);
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('a sketch in the trash has no toolbar to insert with', (tester) async {
      final w = world();
      final id = putWithImage(w, png(10, 10));
      w.documents.docs[id]!.trashed = true;
      await pumpApp(tester, w);
      await openDocuments(tester);
      expect(find.byKey(const ValueKey('insert-image')), findsNothing);
    });
  });

  group('opening', () {
    testWidgets('the images a sketch lists are read from the store and are whole', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p);
      await openSketch(tester, w, id);
      final c = controller(tester);
      expect(c.assets[idOf(p)]!.status, se.AssetStatus.ok);
      expect(c.assets[idOf(p)]!.bytes, orderedEquals(p));
      // An edit saves without sending the image again, and without asking.
      c.rename('Plan v2');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      final s = w.sketches.saves.single;
      expect(s.assets, [idOf(p)]);
      expect(s.sent, isEmpty);
      expect(find.text(lossyTitle), findsNothing);
    });

    testWidgets('an image that is not on this device is a placeholder, and is kept', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p, there: false);
      await openSketch(tester, w, id);
      final c = controller(tester);
      expect(c.assets[idOf(p)]!.status, se.AssetStatus.missing);
      expect(c.scene.elements.values.whereType<se.ImageElement>(), hasLength(1), reason: 'the element stays');
      expect(find.byKey(const Key('sketch-unreadable')), findsNothing);
    });
  });

  group('a save that would lose an image asks first', () {
    testWidgets('Save anyway: saved, the image still a placeholder; not asked again', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p, there: false);
      await openSketch(tester, w, id);
      final c = controller(tester);
      c.rename('One');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.text(lossyTitle), findsOneWidget);
      expect(find.textContaining('1 image is missing'), findsOneWidget);
      expect(saves(w, id), isEmpty, reason: 'nothing is saved before the answer');
      await tester.tap(find.byKey(const Key('sketch-lossy-save')));
      await tester.pumpAndSettle();
      expect(saves(w, id), hasLength(1));
      expect(w.sketches.saves.single.assets, isEmpty, reason: 'it names no image it does not have');
      expect(se.referencedAssetIds(se.decodeDocumentBinary(w.sketches.files[id]!).scene), [idOf(p)], reason: 'the reference stays in the file');
      c.rename('Two');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.text(lossyTitle), findsNothing);
      expect(saves(w, id), hasLength(2));
    });

    testWidgets('Cancel: nothing saved, said on the page, no new question; the banner saves anyway', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30), there: false);
      await openSketch(tester, w, id);
      final c = controller(tester);
      c.rename('One');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sketch-lossy-cancel')));
      await tester.pumpAndSettle();
      expect(saves(w, id), isEmpty);
      expect(find.byKey(const Key('sketch-not-saved')), findsOneWidget);
      expect(c.isDirty, isTrue);
      c.rename('Two');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      expect(find.text(lossyTitle), findsNothing, reason: 'asked once');
      expect(saves(w, id), isEmpty);
      await tester.tap(find.byKey(const Key('sketch-lossy-banner-save')));
      await tester.pumpAndSettle();
      expect(saves(w, id), hasLength(1));
      expect(find.byKey(const Key('sketch-not-saved')), findsNothing);
      expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'Two');
    });

    testWidgets('the app leaving the front does not ask and does not save over the previous version', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30), there: false);
      await openSketch(tester, w, id);
      controller(tester).rename('One');
      await tester.pump();
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text(lossyTitle), findsNothing, reason: 'nobody is there to answer');
      expect(saves(w, id), isEmpty);
      expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'x', reason: 'the previous version stays');
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    });

    testWidgets('leaving the page asks; Cancel leaves the previous version as it is, nothing is saved behind it', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30), there: false);
      await openSketch(tester, w, id);
      controller(tester).rename('One');
      await tester.pump();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text(lossyTitle), findsOneWidget, reason: 'asked on the way out');
      await tester.tap(find.byKey(const Key('sketch-lossy-cancel')));
      await tester.pumpAndSettle();
      expect(saves(w, id), isEmpty);
      expect(se.decodeDocumentBinary(w.sketches.files[id]!).title, 'x');
    });
    testWidgets('leaving after Save anyway saves, images listed or not', (tester) async {
      final w = world();
      final id = putWithImage(w, png(40, 30), there: false);
      await openSketch(tester, w, id);
      final c = controller(tester);
      c.rename('One');
      await tester.pump(sketchIdleSave + const Duration(milliseconds: 100));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('sketch-lossy-save')));
      await tester.pumpAndSettle();
      c.rename('Two');
      await tester.pump();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(saves(w, id), hasLength(2));
    });
  });

  group('history', () {
    Future<void> openHistory(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('doc-page-menu')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('History').last);
      await tester.pumpAndSettle();
    }

    testWidgets('a revision is shown with its images, and restoring it brings them back', (tester) async {
      final w = world();
      final p = png(40, 30);
      final id = putWithImage(w, p);
      await openSketch(tester, w, id);
      // A newer version without the image.
      await w.sketches.save(id, FakeSketches.emptySketch(id));
      await tester.pumpAndSettle();
      await openHistory(tester);
      await tester.tap(find.byKey(ValueKey('sketch-revision-$id-r1')));
      await tester.pumpAndSettle();
      final shown = tester.widget<SketchCanvas>(find.byKey(const Key('sketch-revision-canvas'))).controller;
      expect(shown.assets[idOf(p)]!.status, se.AssetStatus.ok, reason: 'the revision\'s image was read from the store');
      await tester.tap(find.byKey(const Key('sketch-revision-restore')));
      await tester.pumpAndSettle();
      expect(w.sketches.assetsOf[id], [idOf(p)], reason: 'the restored version names its image');
      expect(controller(tester).assets[idOf(p)]!.status, se.AssetStatus.ok, reason: 'the editor reopened on it, image whole');
    });
  });
  group('the plan of a save and the opening of a file', () {
    final p = png(40, 30);
    final q = png(20, 20, 1);
    se.SketchDocument docWith(List<Uint8List> shown, {List<Uint8List> extra = const [], Set<String> unlisted = const {}}) {
      final assets = [for (final b in [...shown, ...extra]) se.importImage(b).asset!];
      final elements = <String, se.Element>{};
      final ids = <String>[];
      for (final (i, b) in shown.indexed) {
        elements['i$i'] = se.ImageElement(id: 'i$i', asset: se.importImage(b).asset!.ref, width: 5, height: 5);
        ids.add('i$i');
      }
      var store = se.AssetStore.empty;
      for (final a in assets) {
        if (!unlisted.contains(a.ref.id)) store = store.put(a);
      }
      return se.SketchDocument(
        id: 's',
        title: 'x',
        createdAt: _when,
        updatedAt: _when,
        scene: se.Scene(layers: [se.Layer(id: 'l', name: 'L', elementIds: ids)], elements: elements),
        assets: store,
      );
    }

    test('the bytes of an image are sent when the store has not got it, and not when it has', () {
      final doc = docWith([p, q]);
      final fresh = planSketchSave(doc, const {});
      expect(fresh.assets, unorderedEquals([idOf(p), idOf(q)]));
      expect(fresh.newAssets.keys, unorderedEquals([idOf(p), idOf(q)]));
      expect(fresh.lossy, isFalse);
      final some = planSketchSave(doc, {idOf(p)});
      expect(some.assets, unorderedEquals([idOf(p), idOf(q)]), reason: 'all are named');
      expect(some.newAssets.keys, [idOf(q)], reason: 'only the new one is sent');
      final all = planSketchSave(doc, {idOf(p), idOf(q)});
      expect(all.newAssets, isEmpty);
    });

    test('an image no element shows is not kept', () {
      final plan = planSketchSave(docWith([p], extra: [q]), const {});
      expect(plan.assets, [idOf(p)]);
      expect(plan.lossy, isFalse);
    });

    test('an image that no element shows is not counted, whatever its state', () {
      final d = docWith([p], extra: [q]);
      final store = se.AssetStore.empty.put(d.assets[idOf(p)]!).put(se.StoredAsset(d.assets[idOf(q)]!.ref, null, se.AssetStatus.missing));
      final plan = planSketchSave(d.copyWith(assets: store), const {});
      expect((plan.missing, plan.damaged, plan.lossy), (0, 0, false));
      expect(plan.assets, [idOf(p)]);
    });
    test('a missing image is counted, is not named, and makes the save lossy', () {
      final d = docWith([p, q]);
      final store = se.AssetStore.empty.put(se.StoredAsset(d.assets[idOf(p)]!.ref, null, se.AssetStatus.missing)).put(d.assets[idOf(q)]!);
      final plan = planSketchSave(d.copyWith(assets: store), const {});
      expect((plan.missing, plan.damaged, plan.lossy), (1, 0, true));
      expect(plan.assets, [idOf(q)]);
    });

    test('a damaged image is counted as damaged', () {
      final d = docWith([p]);
      final bad = se.StoredAsset(d.assets[idOf(p)]!.ref, Uint8List.fromList([1, 2, 3]), se.AssetStatus.damaged);
      final plan = planSketchSave(d.copyWith(assets: se.AssetStore.empty.put(bad)), const {});
      expect((plan.missing, plan.damaged, plan.lossy), (0, 1, true));
      expect(plan.assets, isEmpty);
    });

    test('an image element whose asset the file does not list is missing', () {
      final plan = planSketchSave(docWith([p], unlisted: {idOf(p)}), const {});
      expect((plan.missing, plan.lossy), (1, true));
    });

    test('a file without images opens without asking the store', () async {
      final q0 = _CountingQueries();
      final file = FakeSketches.emptySketch('s');
      final loaded = await loadSketch(q0, file);
      expect(loaded.kept, isEmpty);
      expect(q0.asked, 0);
    });

    test('a file with images opens with the bytes the store has; the rest are missing', () async {
      final file = skchWithImage('s', p);
      final store = _CountingQueries()..bytes[idOf(p)] = p;
      final there = await loadSketch(store, file);
      expect(there.document.assets[idOf(p)]!.status, se.AssetStatus.ok);
      expect(there.kept, {idOf(p)});
      final none = await loadSketch(_CountingQueries(), file);
      expect(none.document.assets[idOf(p)]!.status, se.AssetStatus.missing);
      expect(none.kept, isEmpty);
    });

    test('bytes that are not what the id says open as damaged, unchanged', () async {
      final file = skchWithImage('s', p);
      final store = _CountingQueries()..bytes[idOf(p)] = png(40, 30, 9);
      final loaded = await loadSketch(store, file);
      expect(loaded.document.assets[idOf(p)]!.status, se.AssetStatus.damaged);
      expect(loaded.kept, isEmpty, reason: 'not usable, so not known to be in the store');
    });
  });
}

class _CountingQueries implements SketchQueries {
  final bytes = <String, Uint8List>{};
  int asked = 0;
  @override
  Future<Map<String, Uint8List>> images(Iterable<String> ids) async {
    asked++;
    return {for (final i in ids) if (bytes[i] != null) i: bytes[i]!};
  }

  @override
  Stream<void> changes() => const Stream.empty();
  @override
  Future<SketchContent?> sketch(String id) async => null;
  @override
  Future<List<SketchRevisionView>> revisions(String id) async => const [];
  @override
  Future<Uint8List?> revisionContent(String revisionId) async => null;
}
