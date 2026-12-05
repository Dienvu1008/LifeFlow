// UX3 (ADR-0110): the app icon. The owner's own artwork (a person pointing at
// a clock, assets/app_icon/clock_person.png, 512 x 512, hands removed) with
// the hands and the four-digit year drawn by code, so the same drawing makes
// the static icons (tool test generate_app_icons_test.dart) and the live
// Windows window icon (window_icon.dart).
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

/// Geometry and colours of the artwork, in its 512 x 512 pixel space
/// (measured on the owner's PNG).
abstract final class IconArt {
  static const double size = 512;
  static const String asset = 'assets/app_icon/clock_person.png';

  /// Centre of the clock; its orange ring has an outer radius of 161.5.
  static const ui.Offset clockCenter = ui.Offset(348.5, 164.5);
  static const double clockRadius = 161.5;

  static const ui.Color orange = ui.Color(0xFFFF7F27);
  static const ui.Color blue = ui.Color(0xFF00A8F3);
  static const ui.Color hub = ui.Color(0xFF35729A);

  static const double hourHand = 56;
  static const double minuteHand = 80;
  static const double handWidth = 14;

  /// The empty space below the clock, right of the person, for the year.
  static const ui.Rect yearBox = ui.Rect.fromLTRB(190, 336, 507, 506);
}

/// Hand angles in radians, clockwise from 12 o'clock.
({double hour, double minute}) handAngles(int hour, int minute) => (
      hour: ((hour % 12) + minute / 60) * math.pi / 6,
      minute: (minute % 60) * math.pi / 30,
    );

/// The point [length] from [center] at [angle] (clockwise from 12).
ui.Offset handTip(ui.Offset center, double angle, double length) =>
    center + ui.Offset(math.sin(angle), -math.cos(angle)) * length;

// Digit proportions, relative to the centre-line height h of a digit.
const double _digitWidth = 0.625; // w = 0.625 h, so h = 3.2 r (r = w / 2)
const double _stroke = 0.2;
const double _gap = 0.1;

/// The centre line of [digit] in a w x h box at the origin. The digits are
/// drawn from lines and arcs (no font), so every platform draws them the same
/// and no font license is involved.
ui.Path digitPath(int digit, double w, double h) {
  final r = w / 2;
  final p = ui.Path();
  final top = ui.Rect.fromCircle(center: ui.Offset(r, r), radius: r);
  final bowl = ui.Rect.fromCircle(center: ui.Offset(r, h - r), radius: r);
  switch (digit) {
    case 0:
      p.addRRect(ui.RRect.fromLTRBR(0, 0, w, h, ui.Radius.circular(r)));
    case 1:
      p
        ..moveTo(w * 0.28, h * 0.22)
        ..lineTo(w * 0.73, 0)
        ..lineTo(w * 0.73, h);
    case 2:
      p
        ..arcTo(top, math.pi, math.pi * 1.25, true)
        ..lineTo(0, h)
        ..lineTo(w, h);
    case 3:
      p
        ..moveTo(w * 0.05, 0)
        ..lineTo(w * 0.95, 0)
        ..lineTo(w * 0.45, h - 2 * r)
        ..arcTo(bowl, -math.pi / 2, math.pi * 1.25, false);
    case 4:
      p
        ..moveTo(w * 0.72, h)
        ..lineTo(w * 0.72, 0)
        ..lineTo(0, h * 0.66)
        ..lineTo(w, h * 0.66);
    case 5:
      p
        ..moveTo(w * 0.95, 0)
        ..lineTo(w * 0.08, 0)
        ..lineTo(w * 0.04, h - 2 * r)
        ..lineTo(r, h - 2 * r)
        ..arcTo(bowl, -math.pi / 2, math.pi * 1.25, false);
    case 6:
      p
        ..addOval(bowl)
        ..moveTo(w * 0.8, 0)
        ..quadraticBezierTo(w * 0.05, h * 0.25, 0, h - r);
    case 7:
      p
        ..moveTo(0, 0)
        ..lineTo(w, 0)
        ..lineTo(w * 0.3, h);
    case 8:
      final rt = (h - 2 * r) / 2;
      p
        ..addOval(ui.Rect.fromCircle(center: ui.Offset(r, rt), radius: rt))
        ..addOval(bowl);
    case 9:
      p
        ..addOval(top)
        ..moveTo(w * 0.2, h)
        ..quadraticBezierTo(w * 0.95, h * 0.75, w, r);
    default:
      throw ArgumentError.value(digit, 'digit', 'not 0-9');
  }
  return p;
}

/// The year laid out as strokes centred in [box]: the centre-line paths and
/// the stroke width. The ink (paths plus half the stroke) fits [box].
({List<ui.Path> paths, double stroke}) yearStrokes(int year, ui.Rect box) {
  if (year < 0) throw ArgumentError.value(year, 'year', 'negative');
  final digits = year.toString().padLeft(4, '0').split('').map(int.parse).toList();
  final n = digits.length;
  // Ink width = n (w + s) + (n - 1) g, ink height = h + s, all in units of h.
  final inkW = n * (_digitWidth + _stroke) + (n - 1) * _gap;
  const inkH = 1 + _stroke;
  final h = math.min(box.width / inkW, box.height / inkH);
  final w = h * _digitWidth;
  final s = h * _stroke;
  final left = box.center.dx - inkW * h / 2 + s / 2;
  final top = box.center.dy - inkH * h / 2 + s / 2;
  final laid = <ui.Path>[
    for (var i = 0; i < n; i++)
      digitPath(digits[i], w, h)
          .shift(ui.Offset(left + i * (w + s + _gap * h), top)),
  ];
  // A narrow digit (1) at an end would pull the year off centre.
  final ink = laid.map((p) => p.getBounds()).reduce((a, b) => a.expandToInclude(b));
  final dx = box.center.dx - ink.center.dx;
  return (paths: [for (final p in laid) p.shift(ui.Offset(dx, 0))], stroke: s);
}

/// Paints the icon in the 512 x 512 art space (scale the canvas first):
/// the artwork, the hands at [hour]:[minute] and, if given, the [year].
/// With [solid], everything is one colour (Android's monochrome layer).
void paintAppIcon(
  ui.Canvas canvas,
  ui.Image art, {
  required int hour,
  required int minute,
  int? year,
  ui.Color? solid,
}) {
  ui.Color tone(ui.Color c) => solid ?? c;
  canvas.drawImageRect(
    art,
    ui.Rect.fromLTWH(0, 0, art.width.toDouble(), art.height.toDouble()),
    const ui.Rect.fromLTWH(0, 0, IconArt.size, IconArt.size),
    ui.Paint()
      ..filterQuality = ui.FilterQuality.high
      ..colorFilter =
          solid == null ? null : ui.ColorFilter.mode(solid, ui.BlendMode.srcIn),
  );
  final angles = handAngles(hour, minute);
  final hand = ui.Paint()
    ..color = tone(IconArt.orange)
    ..strokeWidth = IconArt.handWidth
    ..strokeCap = ui.StrokeCap.round
    ..style = ui.PaintingStyle.stroke;
  const c = IconArt.clockCenter;
  canvas
    ..drawLine(c, handTip(c, angles.minute, IconArt.minuteHand), hand)
    ..drawLine(c, handTip(c, angles.hour, IconArt.hourHand), hand)
    ..drawCircle(c, 20, ui.Paint()..color = tone(IconArt.orange));
  if (solid == null) {
    canvas.drawCircle(c, 10, ui.Paint()..color = IconArt.hub);
  }
  if (year != null) {
    final strokes = yearStrokes(year, IconArt.yearBox);
    final ink = ui.Paint()
      ..color = tone(IconArt.blue)
      ..strokeWidth = strokes.stroke
      ..strokeCap = ui.StrokeCap.round
      ..strokeJoin = ui.StrokeJoin.round
      ..style = ui.PaintingStyle.stroke;
    for (final p in strokes.paths) {
      canvas.drawPath(p, ink);
    }
  }
}

/// Renders a [px] x [px] image. The art square is scaled by [scale] (1 =
/// edge to edge) and centred on [focus] (art coordinates; default the art's
/// centre), over [background] if given.
Future<ui.Image> renderAppIcon(
  ui.Image art,
  int px, {
  required int hour,
  required int minute,
  int? year,
  ui.Color? solid,
  double scale = 1,
  ui.Offset? focus,
  ui.Color? background,
}) {
  final recorder = ui.PictureRecorder();
  final canvas = ui.Canvas(recorder);
  if (background != null) {
    canvas.drawColor(background, ui.BlendMode.src);
  }
  final k = px / IconArt.size * scale;
  final f = focus ?? const ui.Offset(IconArt.size / 2, IconArt.size / 2);
  canvas
    ..translate(px / 2, px / 2)
    ..scale(k)
    ..translate(-f.dx, -f.dy);
  paintAppIcon(canvas, art, hour: hour, minute: minute, year: year, solid: solid);
  return recorder.endRecording().toImage(px, px);
}

/// [image] as PNG bytes.
Future<Uint8List> pngBytes(ui.Image image) async {
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  return data!.buffer.asUint8List();
}
