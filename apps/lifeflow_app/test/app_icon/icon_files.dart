// UX3 (ADR-0110): where the generated icons live (paths from apps/lifeflow_app).
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:lifeflow_app/app_icon/app_icon_art.dart';

/// The year sets in `android/app/src/icons/<year>`; the build picks the current
/// year's (android/app/build.gradle.kts).
const firstIconYear = 2026;
const lastIconYear = 2050;

const legacyBuckets = {'mdpi': 48, 'hdpi': 72, 'xhdpi': 96, 'xxhdpi': 144, 'xxxhdpi': 192};

/// 108 dp at xxxhdpi; one nodpi image serves every density.
const adaptivePx = 432;

const icoSizes = [16, 20, 24, 32, 40, 48, 64, 128, 256];

abstract final class IconFiles {
  static const _sets = 'android/app/src/icons';
  static String yearRes(int year) => '$_sets/$year/res';
  static String legacy(int year, String bucket) =>
      '${yearRes(year)}/mipmap-$bucket/ic_launcher.png';
  static String foreground(int year) =>
      '${yearRes(year)}/drawable-nodpi/ic_launcher_foreground.png';
  static String monochrome(int year) =>
      '${yearRes(year)}/drawable-nodpi/ic_launcher_monochrome.png';
  static String playStore(int year) => '$_sets/$year/play_store_512.png';
  static const mainRes = 'android/app/src/main/res';
  static const adaptiveXml = '$mainRes/mipmap-anydpi-v26/ic_launcher.xml';
  static const widgetArt = '$mainRes/drawable-nodpi/widget_clock_person.png';
  static const windowsIco = 'windows/runner/resources/app_icon.ico';
}

Future<ui.Image> decodeArt() async {
  final codec = await ui.instantiateImageCodec(File(IconArt.asset).readAsBytesSync());
  return (await codec.getNextFrame()).image;
}

/// Width and height from a PNG's IHDR chunk.
(int, int) pngSize(Uint8List bytes) {
  const signature = [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A];
  for (var i = 0; i < 8; i++) {
    if (bytes[i] != signature[i]) throw const FormatException('not a PNG');
  }
  final d = ByteData.sublistView(bytes);
  return (d.getUint32(16), d.getUint32(20));
}
