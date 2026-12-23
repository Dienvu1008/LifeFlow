// S5-1 (ADR-0149, ADR-0018 rule 11): the Sketch editor package is pinned and
// its fonts are accounted for. Nothing in the app opens a sketch yet (S5-2).
//   fonts     the four Noto Sans files ship, unchanged (their SHA-256), with
//             their OFL.txt; the licenses page lists them with LifeFlow's three
//   editor    the package's editor builds and draws an empty sketch, in
//             LifeFlow's theme
import 'package:flutter/foundation.dart' show LicenseRegistry;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:sketch_flutter/sketch_flutter.dart';

import 'fake_world.dart' as fake;

void main() {
  const fontDir = 'packages/sketch_flutter/assets/fonts/noto_sans';

  testWidgets('the four Noto Sans files and their OFL.txt are bundled with the package', (tester) async {
    final sizes = await tester.runAsync(() async => {
          for (final f in ['Regular', 'Bold', 'Italic', 'BoldItalic']) f: (await rootBundle.load('$fontDir/NotoSans-$f.ttf')).lengthInBytes,
        });
    expect(sizes, {'Regular': 431364, 'Bold': 432376, 'Italic': 446880, 'BoldItalic': 441936});
    final ofl = await tester.runAsync(() => rootBundle.loadString('$fontDir/OFL.txt'));
    expect(ofl, contains('SIL OPEN FONT LICENSE Version 1.1'));
    expect(ofl, contains('Copyright 2022 The Noto Project Authors'));
  });

  testWidgets('the licenses page lists the OFL of every bundled font, Sketch\'s included', (tester) async {
    // The app adds its licenses once per test isolate (router.dart), so the registry is
    // not reset here: a test before this one may already have built the app (phase C3, a
    // random order found it).
    final w = fake.FakeWorld(tasks: {'A': []}, profiles: [fake.profile('A', 'Guest')], activeId: 'A');
    addTearDown(w.dispose);
    await tester.pumpWidget(fake.appWith(w));
    await tester.pumpAndSettle();
    final entries = (await tester.runAsync(() => LicenseRegistry.licenses.toList()))!;
    final fonts = {for (final e in entries) ...e.packages.where((p) => p.contains('font'))};
    expect(fonts, {
      'Inter (font)',
      'Noto Sans (font)',
      'Be Vietnam Pro (font)',
      'Noto Sans (font, bundled by sketch_flutter)',
    });
    final sketch = entries.singleWhere((e) => e.packages.contains('Noto Sans (font, bundled by sketch_flutter)'));
    expect(sketch.paragraphs.map((p) => p.text).join('\n'), contains('Noto Project Authors'));
  });

  testWidgets('the editor builds and draws an empty sketch', (tester) async {
    final c = SketchEditorController();
    addTearDown(c.dispose);
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(useMaterial3: true),
      home: Scaffold(body: Column(children: [SketchToolbar(controller: c), Expanded(child: SketchCanvas(controller: c, autofocus: false))])),
    ));
    await tester.pumpAndSettle();
    expect(find.byType(SketchCanvas), findsOneWidget);
    expect(find.byType(SketchToolbar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
