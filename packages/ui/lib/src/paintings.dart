// AUTH4 (ADR-0114): paintings of Ninh Bình behind the navigation header,
// made from photos on Wikimedia Commons (assets/paintings/SOURCES.md). One
// is chosen at random each time the app starts.
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum NinhBinhPainting {
  trangAn('trang_an', 'Tràng An', 'Jakub Hałun', 'CC BY 4.0', 'https://creativecommons.org/licenses/by/4.0/',
      'Trang An Landscape Complex, Ninh Binh Province, Vietnam, 20240202 1433 5283.jpg'),
  tamCoc('tam_coc', 'Tam Cốc', 'Tuấn Mai', 'CC BY 2.0', 'https://creativecommons.org/licenses/by/2.0/',
      'Tam Coc by Tuan Mai "007" (8888350545).jpg'),
  baiDinh('bai_dinh', 'Chùa Bái Đính', 'Felix Nagel', 'CC BY 2.0', 'https://creativecommons.org/licenses/by/2.0/',
      'Bai Dinh Pagoda (36519413585).jpg'),
  hoaLu('hoa_lu', 'Cố đô Hoa Lư', 'lumoplank', 'CC0 1.0', 'https://creativecommons.org/publicdomain/zero/1.0/',
      'Ninh Binh - NinhBinh1659.jpg');

  const NinhBinhPainting(this.file, this.place, this.author, this.licence, this.licenceUrl, this.commonsFile);
  final String file;

  /// The place, written as in Vietnamese (a proper name, not translated).
  final String place;
  final String author;
  final String licence;
  final String licenceUrl;
  final String commonsFile;

  /// The asset, from the ui package.
  AssetImage get image => AssetImage('assets/paintings/$file.jpg', package: 'ui');

  String get commonsUrl => 'https://commons.wikimedia.org/wiki/File:${Uri.encodeComponent(commonsFile.replaceAll(' ', '_'))}';
}

/// The painting of this run of the app: a new one at each start. Tests
/// override it (or set null for none).
final headerPaintingProvider = Provider<NinhBinhPainting?>((ref) => randomPainting());

NinhBinhPainting randomPainting([math.Random? random]) =>
    NinhBinhPainting.values[(random ?? math.Random()).nextInt(NinhBinhPainting.values.length)];

/// The entry's name on the licenses page.
const paintingsLicenseName = 'Ninh Bình paintings (photos from Wikimedia Commons)';

/// The credit lines the licences ask for, with the change made (CC BY:
/// "indicate if changes were made").
String paintingCredits() => [
      'The paintings behind the navigation header are made from photos on Wikimedia Commons: '
          'cropped, turned into paintings (an oil-paint filter, soft ink edges, a paper grain) '
          'and made smaller. The paintings are under the licences of their photos.',
      for (final p in NinhBinhPainting.values)
        '${p.place}: "${p.commonsFile}" by ${p.author}, ${p.licence} (${p.licenceUrl}), ${p.commonsUrl}',
    ].join('\n\n');

/// [painting] covering its box; dimmer in the dark theme. Painted with
/// `Ink` so a tap's ripple shows above it.
BoxDecoration paintingDecoration(NinhBinhPainting painting, {required bool dark}) => BoxDecoration(
      image: DecorationImage(
        image: painting.image,
        fit: BoxFit.cover,
        colorFilter: dark ? ColorFilter.mode(Colors.black.withValues(alpha: 0.25), BlendMode.darken) : null,
        onError: (_, __) {}, // a missing asset leaves the scrim and the text
      ),
    );

/// Darkens towards the bottom, where the text is, so white text stays
/// readable on every painting.
const paintingScrim = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0, 0.35, 1],
    colors: [Color(0x00000000), Color(0x33000000), Color(0xB3000000)],
  ),
);
