// UX3 (ADR-0110): on Windows, the window's own icon (title bar, taskbar,
// Alt+Tab) shows the clock at the current time and the year while the app
// runs. Redrawn at each minute; the runner swaps it in with WM_SETICON
// (windows/runner/flutter_window.cpp). The exe, shortcut and Start menu keep
// the static app_icon.ico.
import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'app_icon_art.dart';

/// Time from [now] to the start of the next minute.
Duration untilNextMinute(DateTime now) {
  final next = DateTime(now.year, now.month, now.day, now.hour, now.minute + 1);
  return next.difference(now);
}

/// Icon sizes in pixels for a display scale: the small icon is 16 px and
/// the big one 32 px at 100 %.
({int small, int big}) windowIconSizes(double devicePixelRatio) {
  final k = devicePixelRatio <= 0 ? 1.0 : devicePixelRatio;
  return (small: (16 * k).round(), big: (32 * k).round());
}

typedef IconSender = Future<void> Function(Uint8List small, Uint8List big);

class WindowIcon {
  WindowIcon({
    required this.art,
    required this.send,
    DateTime Function()? now,
    double Function()? pixelRatio,
  })  : _now = now ?? DateTime.now,
        _pixelRatio = pixelRatio ?? (() => 1);

  static const channel = MethodChannel('app.lifeflow/window_icon');

  /// Starts the live icon with the bundled artwork; logs and gives up if
  /// the artwork or the runner is unavailable (the static icon stays).
  static Future<WindowIcon?> startDefault() async {
    try {
      final data = await rootBundle.load(IconArt.asset);
      final codec = await ui.instantiateImageCodec(data.buffer.asUint8List());
      final art = (await codec.getNextFrame()).image;
      final icon = WindowIcon(
        art: art,
        send: (small, big) => channel.invokeMethod<void>('set', {'small': small, 'big': big}),
        pixelRatio: () {
          final views = ui.PlatformDispatcher.instance.views;
          return views.isEmpty ? 1 : views.first.devicePixelRatio;
        },
      );
      await icon.start();
      return icon;
    } catch (e) {
      debugPrint('[window icon] unavailable: $e');
      return null;
    }
  }

  final ui.Image art;
  final IconSender send;
  final DateTime Function() _now;
  final double Function() _pixelRatio;
  Timer? _timer;

  /// Draws the icon now, then at the start of every minute.
  Future<void> start() async {
    stop();
    await refresh();
    _schedule();
  }

  void _schedule() {
    _timer = Timer(untilNextMinute(_now()), () async {
      try {
        await refresh();
      } catch (e) {
        debugPrint('[window icon] $e');
      }
      if (_timer != null) _schedule();
    });
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Renders both sizes at the current time and hands them to the runner.
  Future<void> refresh() async {
    final t = _now();
    final sizes = windowIconSizes(_pixelRatio());
    Future<Uint8List> at(int px) async => pngBytes(
        await renderAppIcon(art, px, hour: t.hour, minute: t.minute, year: t.year));
    await send(await at(sizes.small), await at(sizes.big));
  }
}
