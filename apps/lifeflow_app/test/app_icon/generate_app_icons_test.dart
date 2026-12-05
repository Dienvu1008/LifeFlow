// UX3 (ADR-0110): writes the static icons from the owner's artwork.
// Skipped in a normal run; regenerate with
//   flutter test test/app_icon/generate_app_icons_test.dart --dart-define=LIFEFLOW_WRITE_ICONS=true
// (from apps/lifeflow_app) and commit the result.
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:lifeflow_app/app_icon/app_icon_art.dart';

import 'icon_files.dart';

const _write = bool.fromEnvironment('LIFEFLOW_WRITE_ICONS');
const _white = ui.Color(0xFFFFFFFF);

void main() {
  test('writes the Android year sets, the Windows icon and the widget art', () async {
    await TestWidgetsFlutterBinding.ensureInitialized().runAsync(() async {
      final art = await decodeArt();
      for (var year = firstIconYear; year <= lastIconYear; year++) {
        await _writeYear(art, year);
      }
      await _writeIco(art);
      File(IconFiles.widgetArt)
        ..createSync(recursive: true)
        ..writeAsBytesSync(File(IconArt.asset).readAsBytesSync());
    });
  }, skip: !_write, timeout: const Timeout(Duration(minutes: 10)));
}

Future<void> _writeYear(ui.Image art, int year) async {
  // Legacy icon (API 24-25): the art edge to edge, 1/48 padding each side.
  for (final MapEntry(key: bucket, value: px) in legacyBuckets.entries) {
    await _save(
      await renderAppIcon(art, px, hour: 10, minute: 10, year: year, scale: 46 / 48),
      IconFiles.legacy(year, bucket),
    );
  }
  // Adaptive layers (API 26+): every ink pixel inside the 66 dp safe circle
  // of the 108 dp layer, whatever mask the launcher uses.
  final fit = await _safeZoneFit(art, year);
  await _save(
    await renderAppIcon(art, adaptivePx,
        hour: 10, minute: 10, year: year, scale: fit.scale, focus: fit.focus),
    IconFiles.foreground(year),
  );
  await _save(
    await renderAppIcon(art, adaptivePx,
        hour: 10, minute: 10, year: year, scale: fit.scale, focus: fit.focus, solid: _white),
    IconFiles.monochrome(year),
  );
  // Play Store listing icon (512, opaque; the store rounds the corners).
  await _save(
    await renderAppIcon(art, 512,
        hour: 10, minute: 10, year: year, scale: 0.8, background: _white),
    IconFiles.playStore(year),
  );
}

/// Scale and centre that put the farthest ink pixel on the safe circle
/// (radius 33 dp of 108 dp).
Future<({double scale, ui.Offset focus})> _safeZoneFit(ui.Image art, int year) async {
  const n = 512;
  final img = await renderAppIcon(art, n, hour: 10, minute: 10, year: year);
  final rgba = (await img.toByteData(format: ui.ImageByteFormat.rawRgba))!;
  var minX = n, minY = n, maxX = -1, maxY = -1;
  final ink = <(int, int)>[];
  for (var y = 0; y < n; y++) {
    for (var x = 0; x < n; x++) {
      if (rgba.getUint8((y * n + x) * 4 + 3) > 16) {
        ink.add((x, y));
        minX = math.min(minX, x);
        maxX = math.max(maxX, x);
        minY = math.min(minY, y);
        maxY = math.max(maxY, y);
      }
    }
  }
  final focus = ui.Offset((minX + maxX + 1) / 2, (minY + maxY + 1) / 2);
  var far = 0.0;
  for (final (x, y) in ink) {
    far = math.max(far, (ui.Offset(x + 0.5, y + 0.5) - focus).distance + 0.71);
  }
  final safeRadiusPx = adaptivePx * 33 / 108;
  return (scale: safeRadiusPx * IconArt.size / (adaptivePx * far), focus: focus);
}

/// The Windows icon: no year (the running app shows it, window_icon.dart).
Future<void> _writeIco(ui.Image art) async {
  final pngs = <(int, Uint8List)>[
    for (final px in icoSizes)
      (px, await pngBytes(await renderAppIcon(art, px, hour: 10, minute: 10))),
  ];
  final out = BytesBuilder();
  final header = ByteData(6)
    ..setUint16(0, 0, Endian.little)
    ..setUint16(2, 1, Endian.little) // icon
    ..setUint16(4, pngs.length, Endian.little);
  out.add(header.buffer.asUint8List());
  var offset = 6 + 16 * pngs.length;
  for (final (px, bytes) in pngs) {
    final e = ByteData(16)
      ..setUint8(0, px >= 256 ? 0 : px)
      ..setUint8(1, px >= 256 ? 0 : px)
      ..setUint16(4, 1, Endian.little) // planes
      ..setUint16(6, 32, Endian.little) // bits per pixel
      ..setUint32(8, bytes.length, Endian.little)
      ..setUint32(12, offset, Endian.little);
    out.add(e.buffer.asUint8List());
    offset += bytes.length;
  }
  for (final (_, bytes) in pngs) {
    out.add(bytes);
  }
  File(IconFiles.windowsIco).writeAsBytesSync(out.takeBytes());
}

Future<void> _save(ui.Image image, String path) async {
  File(path)
    ..createSync(recursive: true)
    ..writeAsBytesSync(await pngBytes(image));
}
