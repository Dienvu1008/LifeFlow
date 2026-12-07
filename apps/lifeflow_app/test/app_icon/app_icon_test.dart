// UX3 (ADR-0110): the icon drawing, the committed icon files and the live
// Windows icon timing.
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:lifeflow_app/app_icon/app_icon_art.dart';
import 'package:lifeflow_app/app_icon/window_icon.dart';

import 'icon_files.dart';

const _c = IconArt.clockCenter;

Future<ByteData> _rgba(ui.Image image) async =>
    (await image.toByteData(format: ui.ImageByteFormat.rawRgba))!;

ui.Color _at(ByteData rgba, int width, ui.Offset p) {
  final i = (p.dy.round() * width + p.dx.round()) * 4;
  return ui.Color.fromARGB(
      rgba.getUint8(i + 3), rgba.getUint8(i), rgba.getUint8(i + 1), rgba.getUint8(i + 2));
}

bool _isOrange(ui.Color c) => c.a > 0.9 && c.r > 0.9 && c.g > 0.4 && c.g < 0.6 && c.b < 0.25;
bool _isBlue(ui.Color c) => c.a > 0.9 && c.r < 0.1 && c.g > 0.55 && c.b > 0.85;

int _count(ByteData rgba, int width, ui.Rect box, bool Function(ui.Color) test) {
  var n = 0;
  for (var y = box.top.toInt(); y < box.bottom.toInt(); y++) {
    for (var x = box.left.toInt(); x < box.right.toInt(); x++) {
      if (test(_at(rgba, width, ui.Offset(x.toDouble(), y.toDouble())))) n++;
    }
  }
  return n;
}

void main() {
  group('hands', () {
    test('angles are clockwise from 12 and the hour hand moves with the minutes', () {
      final a = handAngles(10, 10);
      expect(a.minute, closeTo(math.pi / 3, 1e-9));
      expect(a.hour, closeTo((10 + 10 / 60) * math.pi / 6, 1e-9));
      final noon = handAngles(12, 0);
      expect(noon.hour, 0);
      expect(noon.minute, 0);
      expect(handAngles(15, 30).hour, closeTo(3.5 * math.pi / 6, 1e-9));
      expect(handAngles(0, 45).minute, closeTo(1.5 * math.pi, 1e-9));
    });

    test('a tip is length away in the hand direction (y grows downwards)', () {
      final up = handTip(const ui.Offset(5, 5), 0, 10);
      expect(up.dx, closeTo(5, 1e-9));
      expect(up.dy, closeTo(-5, 1e-9));
      final right = handTip(const ui.Offset(5, 5), math.pi / 2, 10);
      expect(right.dx, closeTo(15, 1e-9));
      expect(right.dy, closeTo(5, 1e-9));
    });
  });

  group('year digits', () {
    test('every digit has a shape; others are refused', () {
      for (var d = 0; d <= 9; d++) {
        final b = digitPath(d, 50, 80).getBounds();
        expect(b.width, greaterThan(20), reason: 'digit $d');
        expect(b.height, greaterThan(40), reason: 'digit $d');
        expect(b.left, greaterThanOrEqualTo(-0.01), reason: 'digit $d');
        expect(b.top, greaterThanOrEqualTo(-0.01), reason: 'digit $d');
        expect(b.right, lessThanOrEqualTo(50.01), reason: 'digit $d');
        expect(b.bottom, lessThanOrEqualTo(80.01), reason: 'digit $d');
      }
      expect(() => digitPath(10, 50, 80), throwsArgumentError);
      expect(() => digitPath(-1, 50, 80), throwsArgumentError);
      expect(() => yearStrokes(-1, IconArt.yearBox), throwsArgumentError);
    });

    test('four digits, left to right, as large as the year box allows', () {
      for (final year in [2026, 2031, 2050, 7, 9999]) {
        final s = yearStrokes(year, IconArt.yearBox);
        expect(s.paths, hasLength(4), reason: '$year');
        final boxes = s.paths.map((p) => p.getBounds()).toList();
        for (var i = 1; i < 4; i++) {
          expect(boxes[i].left, greaterThan(boxes[i - 1].right + s.stroke), reason: '$year');
        }
        final ink = boxes.reduce((a, b) => a.expandToInclude(b)).inflate(s.stroke / 2);
        const box = IconArt.yearBox;
        expect(ink.left, greaterThanOrEqualTo(box.left - 0.01), reason: '$year');
        expect(ink.top, greaterThanOrEqualTo(box.top - 0.01), reason: '$year');
        expect(ink.right, lessThanOrEqualTo(box.right + 0.01), reason: '$year');
        expect(ink.bottom, lessThanOrEqualTo(box.bottom + 0.01), reason: '$year');
        expect(ink.center.dx, closeTo(box.center.dx, 2), reason: '$year');
      }
      // The box is wide-limited: the digit centre lines are 88 px tall.
      final s = yearStrokes(2026, IconArt.yearBox);
      expect(s.stroke, closeTo(IconArt.yearBox.width / 3.6 * 0.2, 1e-6));
      expect(s.paths[1].getBounds().height,
          closeTo(IconArt.yearBox.width / 3.6, 0.5)); // the 0
    });
  });

  group('rendering', () {
    late ui.Image art;
    setUpAll(() async {
      art = (await TestWidgetsFlutterBinding.ensureInitialized().runAsync(decodeArt))!;
    });

    Future<ByteData> render({required int hour, required int minute, int? year, ui.Color? solid}) async {
      return (await TestWidgetsFlutterBinding.instance.runAsync(() async => _rgba(
          await renderAppIcon(art, 512, hour: hour, minute: minute, year: year, solid: solid))))!;
    }

    testWidgets('hands at 10:10 and at 3:00; the year in blue below the clock', (tester) async {
      final ten = await render(hour: 10, minute: 10, year: 2026);
      final a = handAngles(10, 10);
      expect(_isOrange(_at(ten, 512, handTip(_c, a.minute, 70))), isTrue);
      expect(_isOrange(_at(ten, 512, handTip(_c, a.hour, 48))), isTrue);
      expect(_at(ten, 512, handTip(_c, math.pi / 2, 60)).a, 0, reason: 'no 3:00 hand');
      expect(_at(ten, 512, handTip(_c, 0, 60)).a, 0, reason: 'no 12:00 hand');
      expect(_count(ten, 512, IconArt.yearBox, _isBlue), greaterThan(3000));

      final three = await render(hour: 3, minute: 0);
      expect(_isOrange(_at(three, 512, handTip(_c, math.pi / 2, 48))), isTrue);
      expect(_isOrange(_at(three, 512, handTip(_c, 0, 70))), isTrue);
      // the hour hand is shorter than the minute hand
      expect(_at(three, 512, handTip(_c, math.pi / 2, 70)).a, 0);
      expect(_count(three, 512, IconArt.yearBox, _isBlue), 0, reason: 'no year');
    });

    testWidgets('the monochrome layer is one colour', (tester) async {
      final mono = await render(hour: 10, minute: 10, year: 2026, solid: const ui.Color(0xFFFFFFFF));
      var opaque = 0;
      for (var i = 0; i < 512 * 512; i++) {
        final alpha = mono.getUint8(i * 4 + 3);
        if (alpha == 255) {
          opaque++;
          expect([mono.getUint8(i * 4), mono.getUint8(i * 4 + 1), mono.getUint8(i * 4 + 2)],
              [255, 255, 255]);
        }
      }
      expect(opaque, greaterThan(20000));
    });

    testWidgets('scale and focus place the art; a background fills the square', (tester) async {
      final img = (await tester.runAsync(() async => _rgba(await renderAppIcon(art, 100,
          hour: 10, minute: 10, scale: 0.5, focus: _c, background: const ui.Color(0xFFFFFFFF)))))!;
      // the clock centre lands in the middle: the hub is drawn there
      final hub = _at(img, 100, const ui.Offset(50, 50));
      expect(hub.b, greaterThan(hub.r), reason: 'grey-blue hub');
      expect(_at(img, 100, const ui.Offset(1, 98)).a, 1, reason: 'opaque background');
    });
  });

  group('committed icon files', () {
    test('a full set for every year 2026-2050, at the right sizes', () {
      for (var year = firstIconYear; year <= lastIconYear; year++) {
        for (final MapEntry(key: bucket, value: px) in legacyBuckets.entries) {
          expect(pngSize(File(IconFiles.legacy(year, bucket)).readAsBytesSync()), (px, px),
              reason: '$year $bucket');
        }
        expect(pngSize(File(IconFiles.foreground(year)).readAsBytesSync()), (432, 432));
        expect(pngSize(File(IconFiles.monochrome(year)).readAsBytesSync()), (432, 432));
        expect(pngSize(File(IconFiles.playStore(year)).readAsBytesSync()), (512, 512));
      }
      // the years differ
      expect(File(IconFiles.foreground(2026)).readAsBytesSync(),
          isNot(File(IconFiles.foreground(2027)).readAsBytesSync()));
      // no other year directories
      final dirs = Directory('android/app/src/icons').listSync().whereType<Directory>();
      expect(dirs.map((d) => d.uri.pathSegments[d.uri.pathSegments.length - 2]).toSet(),
          {for (var y = firstIconYear; y <= lastIconYear; y++) '$y'});
    });

    test('main res has no launcher image of its own (it would clash with the year set)', () {
      final clashes = Directory(IconFiles.mainRes)
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => RegExp(r'ic_launcher(_foreground|_monochrome)?\.png$').hasMatch(f.path));
      expect(clashes, isEmpty);
      final xml = File(IconFiles.adaptiveXml).readAsStringSync();
      expect(xml, contains('@drawable/ic_launcher_foreground'));
      expect(xml, contains('@drawable/ic_launcher_monochrome'));
      expect(xml, contains('@color/ic_launcher_background'));
      expect(File('android/app/build.gradle.kts').readAsStringSync(),
          contains(r'res.srcDir("src/icons/$iconYear/res")'));
    });

    test('the Windows icon holds every size as PNG', () {
      final ico = File(IconFiles.windowsIco).readAsBytesSync();
      final d = ByteData.sublistView(ico);
      expect(d.getUint16(0, Endian.little), 0);
      expect(d.getUint16(2, Endian.little), 1);
      final n = d.getUint16(4, Endian.little);
      expect(n, icoSizes.length);
      for (var i = 0; i < n; i++) {
        final e = 6 + 16 * i;
        final px = d.getUint8(e) == 0 ? 256 : d.getUint8(e);
        final size = d.getUint32(e + 8, Endian.little);
        final offset = d.getUint32(e + 12, Endian.little);
        expect(px, icoSizes[i]);
        expect(pngSize(Uint8List.sublistView(ico, offset, offset + size)), (px, px));
      }
    });

    test('the widget uses the same artwork and geometry', () {
      expect(File(IconFiles.widgetArt).readAsBytesSync(), File(IconArt.asset).readAsBytesSync());
      String res(String name) => File('${IconFiles.mainRes}/$name').readAsStringSync();
      // hands: length from the centre (161.5) of the 323 px clock square
      expect(res('drawable/widget_hand_hour.xml'),
          contains('L161.5,${161.5 - IconArt.hourHand}'));
      expect(res('drawable/widget_hand_minute.xml'),
          contains('L161.5,${161.5 - IconArt.minuteHand}'));
      expect(res('drawable/widget_hand_hour.xml'), contains('strokeWidth="${IconArt.handWidth.toInt()}"'));
      expect(IconArt.clockRadius * 2, 323);
      // the clock in the 110 dp square
      const k = 110 / IconArt.size;
      final layout = res('layout/clock_widget.xml');
      String dp(double v) => '${v.toStringAsFixed(1)}dp';
      expect(layout, contains('android:layout_width="${dp(2 * IconArt.clockRadius * k)}"'));
      expect(layout, contains('android:layout_marginStart="${dp((_c.dx - IconArt.clockRadius) * k)}"'));
      expect(layout, contains('android:layout_marginTop="${dp((_c.dy - IconArt.clockRadius) * k)}"'));
      expect(layout, contains('android:layout_marginStart="${dp(IconArt.yearBox.left * k)}"'));
      expect(layout, contains('android:layout_marginTop="${dp(IconArt.yearBox.top * k)}"'));
      expect(layout, contains('android:format24Hour="yyyy"'));
    });
  });

  group('live Windows icon', () {
    test('waits until the next minute starts', () {
      expect(untilNextMinute(DateTime(2026, 1, 1, 10, 10, 30)), const Duration(seconds: 30));
      expect(untilNextMinute(DateTime(2026, 12, 31, 23, 59, 59, 500)),
          const Duration(milliseconds: 500));
      expect(untilNextMinute(DateTime(2026, 1, 1, 10, 10)), const Duration(minutes: 1));
    });

    test('sizes follow the display scale', () {
      expect(windowIconSizes(1), (small: 16, big: 32));
      expect(windowIconSizes(1.5), (small: 24, big: 48));
      expect(windowIconSizes(0), (small: 16, big: 32));
    });

    testWidgets('draws now, again when the minute turns, and not after stop', (tester) async {
      await tester.runAsync(() async {
        final art = await decodeArt();
        final sent = <(int, int)>[];
        var clock = DateTime(2026, 5, 1, 9, 41, 59, 800);
        final icon = WindowIcon(
          art: art,
          now: () => clock,
          pixelRatio: () => 1.25,
          send: (small, big) async => sent.add((pngSize(small).$1, pngSize(big).$1)),
        );
        await icon.start();
        expect(sent, [(20, 40)]);
        // The next tick (200 ms) sees a clock 1 s before the next minute.
        // Waits are for the condition, not fixed: rendering is slow when the
        // test files run in parallel.
        clock = DateTime(2026, 5, 1, 9, 42, 59);
        for (var i = 0; i < 200 && sent.length < 2; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 25));
        }
        expect(sent, hasLength(2));
        icon.stop();
        await Future<void>.delayed(const Duration(milliseconds: 1500));
        expect(sent, hasLength(2), reason: 'stopped');
      });
    });
  });
}
