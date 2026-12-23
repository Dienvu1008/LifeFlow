// AUTH4 (ADR-0114): the Ninh Bình paintings behind the navigation header:
// the files, the credits, the random choice, the drawer and the wide rail.
import 'dart:io';
import 'dart:math' as math;

import 'package:application/application.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/ui.dart';

import 'fake_world.dart' as fake;

const me = ProfileView(
    id: 'B',
    displayName: '',
    isActive: true,
    isBound: true,
    provider: 'google',
    accountName: 'An Nguyen',
    email: 'an@example.com');

Future<void> pumpShell(WidgetTester tester,
    {required double width,
    NinhBinhPainting? painting,
    ValueChanged<int>? onSelected,
    ThemeData? theme,
    ProfileView profile = me}) async {
  tester.view.physicalSize = Size(width, 800);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(MaterialApp(
    theme: theme,
    home: AdaptiveScaffold(
      selectedIndex: 0,
      onSelected: onSelected ?? (_) {},
      profile: profile,
      painting: painting,
      body: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(leading: shellMenuButton(context), title: const Text('Tab')),
          body: const Center(child: Text('content')),
        ),
      ),
    ),
  ));
}

void main() {
  group('the files and the credits', () {
    test('every painting is a JPEG in the package assets, listed in SOURCES.md', () {
      final sources = File('assets/paintings/SOURCES.md').readAsStringSync();
      for (final p in NinhBinhPainting.values) {
        final bytes = File('assets/paintings/${p.file}.jpg').readAsBytesSync();
        expect(bytes.sublist(0, 3), [0xFF, 0xD8, 0xFF], reason: '${p.file} is a JPEG');
        expect(bytes.length, lessThan(200 * 1024), reason: '${p.file} stays small');
        expect(sources, contains('`${p.file}.jpg`'));
        expect(sources, contains(p.author));
        expect(sources, contains(p.licence));
        expect(sources, contains(p.licenceUrl));
      }
      expect(NinhBinhPainting.values.map((p) => p.place), ['Tràng An', 'Tam Cốc', 'Chùa Bái Đính', 'Cố đô Hoa Lư']);
      final pubspec = File('pubspec.yaml').readAsStringSync();
      expect(pubspec, contains('- assets/paintings/'));
    });

    test('the credits name each photo, its author, its licence and the change', () {
      final c = paintingCredits();
      expect(c, contains('turned into paintings'));
      for (final p in NinhBinhPainting.values) {
        expect(c, contains('"${p.commonsFile}" by ${p.author}, ${p.licence} (${p.licenceUrl})'));
        expect(c, contains(p.commonsUrl));
      }
      expect(NinhBinhPainting.tamCoc.commonsUrl,
          'https://commons.wikimedia.org/wiki/File:Tam_Coc_by_Tuan_Mai_%22007%22_(8888350545).jpg');
      expect(paintingsLicenseName, startsWith('Ninh Bình paintings'));
    });

    testWidgets('the credits are on the licenses page', (tester) async {
      // The app adds its licenses once per test isolate (router.dart), so the registry is
      // not reset here: a test before this one may already have built the app (phase C3, a
      // random order found it).
      final w = fake.FakeWorld(tasks: {'A': []}, profiles: [fake.profile('A', 'Guest')], activeId: 'A');
      addTearDown(w.dispose);
      await tester.pumpWidget(fake.appWith(w));
      await tester.pumpAndSettle();
      final entries = (await tester.runAsync(() => LicenseRegistry.licenses.toList()))!;
      final ours = entries.where((e) => e.packages.contains(paintingsLicenseName)).toList();
      expect(ours, hasLength(1));
      expect(ours.single.paragraphs.map((p) => p.text).join('\n'), contains('Jakub Hałun'));
    });
  });

  test('a painting is chosen at random from all four', () {
    final r = math.Random(1);
    final seen = {for (var i = 0; i < 200; i++) randomPainting(r)};
    expect(seen, NinhBinhPainting.values.toSet());
  });

  test('dimmer in the dark theme; the asset from the ui package', () {
    expect(paintingDecoration(NinhBinhPainting.hoaLu, dark: true).image!.colorFilter, isNotNull);
    expect(paintingDecoration(NinhBinhPainting.hoaLu, dark: false).image!.colorFilter, isNull);
    final img = NinhBinhPainting.baiDinh.image;
    expect((img.assetName, img.package), ('assets/paintings/bai_dinh.jpg', 'ui'));
  });

  group('the drawer', () {
    Future<Finder> open(WidgetTester tester, NinhBinhPainting? p, {ThemeData? theme}) async {
      await pumpShell(tester, width: 400, painting: p, theme: theme);
      await tester.tap(find.byKey(const Key('nav-menu')));
      await tester.pumpAndSettle();
      return find.byKey(const Key('drawer-profile'));
    }

    testWidgets('the painting behind the header, the text white over a scrim, tall enough', (tester) async {
      final header = await open(tester, NinhBinhPainting.tamCoc);
      final ink = find.descendant(of: header, matching: find.byKey(const Key('painting-tam_coc')));
      expect(ink, findsOneWidget);
      expect(find.descendant(of: header, matching: find.byWidgetPredicate((w) => w is Ink && w.decoration == paintingScrim)),
          findsOneWidget);
      final name = tester.widget<Text>(find.descendant(of: header, matching: find.text('An Nguyen')));
      expect(name.style!.color, Colors.white);
      expect(name.style!.shadows, isNotEmpty);
      expect(tester.getSize(header).height, greaterThanOrEqualTo(DrawerProfileHeader.paintedMinHeight));
      expect(tester.widget<Material>(header).color, Colors.transparent);
    });

    testWidgets('a short header (a guest: no email) is still tall enough for the painting', (tester) async {
      await pumpShell(tester,
          width: 400,
          painting: NinhBinhPainting.baiDinh,
          profile: const ProfileView(id: 'A', displayName: 'Guest', isActive: true, isBound: false));
      await tester.tap(find.byKey(const Key('nav-menu')));
      await tester.pumpAndSettle();
      expect(tester.getSize(find.byKey(const Key('drawer-profile'))).height,
          greaterThanOrEqualTo(DrawerProfileHeader.paintedMinHeight));
    });

    testWidgets('without a painting: the plain colour, as before', (tester) async {
      final header = await open(tester, null);
      expect(find.descendant(of: header, matching: find.byWidgetPredicate((w) => w.key.toString().contains('painting-'))),
          findsNothing);
      final scheme = Theme.of(tester.element(header)).colorScheme;
      expect(tester.widget<Material>(header).color, scheme.primaryContainer);
      final name = tester.widget<Text>(find.descendant(of: header, matching: find.text('An Nguyen')));
      expect(name.style!.color, scheme.onPrimaryContainer);
    });
  });

  group('the rail', () {
    testWidgets('wide (labels shown): the painted header, which opens Profiles', (tester) async {
      int? went;
      await pumpShell(tester, width: 1000, painting: NinhBinhPainting.trangAn, onSelected: (i) => went = i);
      final rail = find.byKey(const Key('rail-profile'));
      expect(find.descendant(of: rail, matching: find.byKey(const Key('painting-trang_an'))), findsOneWidget);
      expect(find.descendant(of: rail, matching: find.text('an@example.com')), findsOneWidget);
      expect(tester.getSize(rail).width, railHeaderWidth);
      expect(find.byType(RailProfileButton), findsNothing);
      await tester.tap(rail);
      expect(went, profilesIndex);
    });

    testWidgets('narrow (icons only): the round button, no painting', (tester) async {
      await pumpShell(tester, width: 700, painting: NinhBinhPainting.trangAn);
      expect(find.byType(RailProfileButton), findsOneWidget);
      expect(find.byKey(const Key('painting-trang_an')), findsNothing);
    });

    testWidgets('wide without a painting: the round button', (tester) async {
      await pumpShell(tester, width: 1000);
      expect(find.byType(RailProfileButton), findsOneWidget);
    });
  });

  testWidgets('the app passes its painting to the shell', (tester) async {
    final w = fake.FakeWorld(tasks: {'A': []}, profiles: [fake.profile('A', 'Guest')], activeId: 'A');
    addTearDown(w.dispose);
    tester.view.physicalSize = const Size(1000, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(fake.appWith(w, painting: NinhBinhPainting.hoaLu));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('painting-hoa_lu')), findsOneWidget);
  });
}
