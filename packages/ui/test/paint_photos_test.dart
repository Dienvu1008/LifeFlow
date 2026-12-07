// AUTH4 (ADR-0114): turns the four Ninh Bình photos (Wikimedia Commons)
// into paintings.
// Skipped in a normal run; with the photos in a folder:
//   flutter test test/paint_photos_test.dart --dart-define=LIFEFLOW_PHOTOS=<folder>
// writes <folder>/out/<scene>.png; JPEG (quality 82) of those are the app's
// assets/paintings/<scene>.jpg. The photo files are the 1280-wide copies of
// the Commons files listed in assets/paintings/SOURCES.md, named as there.
//
// The look: an oil-paint filter (in a round brush, the most common
// brightness level's mean colour), so areas become flat, rounded strokes
// while edges stay; a second, smaller pass; a little more colour; soft ink
// on the strongest edges; a faint paper grain.
import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';

const _dir = String.fromEnvironment('LIFEFLOW_PHOTOS');

/// Scene -> (photo file, crop in photo pixels of the 1280-wide copy, brush
/// radius: smaller where fine shapes, such as the tower, must stay).
const scenes = {
  'trang_an': ('ta1.jpg', ui.Rect.fromLTWH(0, 70, 1280, 720), 4),
  'tam_coc': ('tc4.jpg', ui.Rect.fromLTWH(0, 40, 1190, 669), 4),
  'bai_dinh': ('bd1.jpg', ui.Rect.fromLTWH(400, 110, 800, 450), 2),
  'hoa_lu': ('hl1.jpg', ui.Rect.fromLTWH(0, 60, 1280, 720), 4),
};

const outW = 960, outH = 540;

void main() {
  test('paints the photos', () async {
    await TestWidgetsFlutterBinding.ensureInitialized().runAsync(() async {
      for (final MapEntry(key: name, value: (file, crop, brush)) in scenes.entries) {
        final rgba = await _load(File('$_dir/$file').readAsBytesSync(), crop);
        var img = oilPaint(rgba, outW, outH, brush, 20);
        img = oilPaint(img, outW, outH, 2, 24);
        img = finish(img, outW, outH);
        await _savePng(img, outW, outH, '$_dir/out/$name.png');
      }
    });
  }, skip: _dir.isEmpty, timeout: const Timeout(Duration(minutes: 5)));
}

Future<Uint8List> _load(Uint8List bytes, ui.Rect crop) async {
  final codec = await ui.instantiateImageCodec(bytes);
  final photo = (await codec.getNextFrame()).image;
  final rec = ui.PictureRecorder();
  ui.Canvas(rec).drawImageRect(photo, crop, ui.Rect.fromLTWH(0, 0, outW.toDouble(), outH.toDouble()),
      ui.Paint()..filterQuality = ui.FilterQuality.high);
  final img = await rec.endRecording().toImage(outW, outH);
  return (await img.toByteData(format: ui.ImageByteFormat.rawRgba))!.buffer.asUint8List();
}

/// The oil-paint filter: within a round brush of radius [r], the pixel takes
/// the mean colour of the most common of [levels] brightness levels. Flat,
/// rounded strokes; edges stay where the brightness jumps.
Uint8List oilPaint(Uint8List src, int w, int h, int r, int levels) {
  final level = Uint8List(w * h);
  for (var i = 0; i < w * h; i++) {
    final l = 0.299 * src[i * 4] + 0.587 * src[i * 4 + 1] + 0.114 * src[i * 4 + 2];
    level[i] = (l * levels / 256).floor();
  }
  final offsets = <(int, int)>[
    for (var dy = -r; dy <= r; dy++)
      for (var dx = -r; dx <= r; dx++)
        if (dx * dx + dy * dy <= r * r + r) (dx, dy),
  ];
  final count = Int32List(levels);
  final sr = Int32List(levels), sg = Int32List(levels), sb = Int32List(levels);
  final out = Uint8List(w * h * 4);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      count.fillRange(0, levels, 0);
      sr.fillRange(0, levels, 0);
      sg.fillRange(0, levels, 0);
      sb.fillRange(0, levels, 0);
      for (final (dx, dy) in offsets) {
        final xx = (x + dx).clamp(0, w - 1), yy = (y + dy).clamp(0, h - 1);
        final j = yy * w + xx;
        final k = level[j];
        count[k]++;
        sr[k] += src[j * 4];
        sg[k] += src[j * 4 + 1];
        sb[k] += src[j * 4 + 2];
      }
      var best = 0;
      for (var k = 1; k < levels; k++) {
        if (count[k] > count[best]) best = k;
      }
      final o = (y * w + x) * 4;
      out[o] = sr[best] ~/ count[best];
      out[o + 1] = sg[best] ~/ count[best];
      out[o + 2] = sb[best] ~/ count[best];
      out[o + 3] = 255;
    }
  }
  return out;
}

/// More colour, soft ink on strong edges, a faint paper grain.
Uint8List finish(Uint8List src, int w, int h) {
  double l(int x, int y) {
    final i = (y.clamp(0, h - 1) * w + x.clamp(0, w - 1)) * 4;
    return 0.299 * src[i] + 0.587 * src[i + 1] + 0.114 * src[i + 2];
  }

  final out = Uint8List(w * h * 4);
  final grain = math.Random(7);
  for (var y = 0; y < h; y++) {
    for (var x = 0; x < w; x++) {
      final gx = l(x + 1, y - 1) + 2 * l(x + 1, y) + l(x + 1, y + 1) - l(x - 1, y - 1) - 2 * l(x - 1, y) - l(x - 1, y + 1);
      final gy = l(x - 1, y + 1) + 2 * l(x, y + 1) + l(x + 1, y + 1) - l(x - 1, y - 1) - 2 * l(x, y - 1) - l(x + 1, y - 1);
      final edge = (math.sqrt(gx * gx + gy * gy) / 255 - 0.35).clamp(0.0, 1.0) * 0.45;
      final i = (y * w + x) * 4;
      final r = src[i].toDouble(), g = src[i + 1].toDouble(), b = src[i + 2].toDouble();
      final m = (r + g + b) / 3;
      final paper = (grain.nextDouble() - 0.5) * 8;
      for (final (c, v) in [(0, r), (1, g), (2, b)]) {
        final sat = m + (v - m) * 1.18; // a little more colour
        final warm = c == 0 ? 4 : (c == 2 ? -3 : 0); // a warm paper tint
        out[i + c] = (sat * (1 - edge) + 30 * edge + paper + warm).round().clamp(0, 255);
      }
      out[i + 3] = 255;
    }
  }
  return out;
}

Future<void> _savePng(Uint8List rgba, int w, int h, String path) async {
  final buf = await ui.ImmutableBuffer.fromUint8List(rgba);
  final desc = ui.ImageDescriptor.raw(buf, width: w, height: h, pixelFormat: ui.PixelFormat.rgba8888);
  final frame = await (await desc.instantiateCodec()).getNextFrame();
  final png = await frame.image.toByteData(format: ui.ImageByteFormat.png);
  File(path)
    ..createSync(recursive: true)
    ..writeAsBytesSync(png!.buffer.asUint8List());
}
