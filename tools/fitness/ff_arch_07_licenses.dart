// FF-ARCH-07: license scan (ADR-0018, ADR-0035, risk R-LICENSE-SCAN).
//
// Every package the app ships (apps/lifeflow_app/pubspec.lock, hosted and git
// sources) and every Android library declared in the app's Gradle file must be
// listed in tools/fitness/license_inventory.txt with its exact version and an
// SPDX license id. The scan fails when:
//   - a locked package or Gradle library is missing, or listed with another
//     version (an upgrade must be reviewed);
//   - a listed license is not accepted by ADR-0018;
//   - a recorded exception (ADR-0035) is used by another package, or its
//     notice files are missing from the app;
//   - pdfium_dart is shipped and the notices of the PDFium binary it
//     downloads are missing, or are from another pdfium_dart version
//     (ADR-0075).
//
// Run: dart run tools/fitness/ff_arch_07_licenses.dart
//      dart run tools/fitness/ff_arch_07_licenses.dart --detect
// --detect only suggests inventory lines for missing packages, from the
// LICENSE files in the local pub cache. A human reviews them before adding.
//      dart run tools/fitness/ff_arch_07_licenses.dart --fonts
// --fonts prints the font files the shipped pubspecs declare, as inventory
// lines (ADR-0018 rule 11); a human reviews them before adding.
import 'dart:io';

const lockFile = 'apps/lifeflow_app/pubspec.lock';
const gradleFile = 'apps/lifeflow_app/android/app/build.gradle.kts';
const inventoryFile = 'tools/fitness/license_inventory.txt';

/// ADR-0018 rule 2 (exactly; anything else needs a decision first).
const accepted = {'MIT', 'Apache-2.0', 'BSD-2-Clause', 'BSD-3-Clause', 'MPL-2.0'};

/// ADR-0035: exceptions, each only for the named entry, with the notice files
/// the app must ship.
const exceptions = {
  'GPL-2.0-only WITH Classpath-exception-2.0': (
    only: {'gradle:com.android.tools:desugar_jdk_libs'},
    notices: [
      'apps/lifeflow_app/assets/licenses/desugar_jdk_libs/LICENSE',
      'apps/lifeflow_app/assets/licenses/desugar_jdk_libs/ASSEMBLY_EXCEPTION',
      'apps/lifeflow_app/assets/licenses/desugar_jdk_libs/ADDITIONAL_LICENSE_INFO',
    ],
  ),
};

/// ADR-0075: the notices of the PDFium binary that pdfium_dart's build hook
/// downloads (tools/licenses/fetch_pdfium_notices.ps1 writes them, with SOURCE).
const pdfiumNoticeDir = 'apps/lifeflow_app/assets/licenses/pdfium';

/// The notices ADR-0075 names, which SOURCE must list (more may follow a
/// release; fewer means the script or the release changed).
const pdfiumRequiredNotices = {
  'pdfium.txt',
  'freetype.txt',
  'libjpeg_turbo.ijg',
  'libpng.txt',
  'zlib.txt',
  'icu.txt',
  'agg23.txt',
};

/// Problems with the PDFium notices when pdfium_dart [locked] is shipped
/// (null: not shipped, nothing to check). [source] is SOURCE's text or null.
List<String> pdfiumNoticeProblems({
  required String? locked,
  required String? source,
  required bool Function(String path) exists,
}) {
  if (locked == null) return const [];
  if (source == null) {
    return ['pub:pdfium_dart: $pdfiumNoticeDir/SOURCE is missing (run tools/licenses/fetch_pdfium_notices.ps1, ADR-0075)'];
  }
  final problems = <String>[];
  final lines = source.split('\n').map((l) => l.trim()).toList();
  final version = lines.where((l) => l.startsWith('pdfium_dart ')).map((l) => l.substring(12).trim()).firstOrNull;
  if (version != locked) {
    problems.add('pub:pdfium_dart is $locked but the PDFium notices are from pdfium_dart $version '
        '(read the licenses of its release again and re-run the script, ADR-0075)');
  }
  final notices = [
    for (final l in lines)
      if (l.startsWith('notice ')) l.split(RegExp(r'\s+'))[1],
  ];
  for (final n in pdfiumRequiredNotices) {
    if (!notices.contains(n)) problems.add('pub:pdfium_dart: SOURCE does not list the notice $n (ADR-0075)');
  }
  for (final n in notices) {
    if (!exists('$pdfiumNoticeDir/$n')) problems.add('pub:pdfium_dart: notice file missing: $pdfiumNoticeDir/$n (ADR-0075)');
  }
  return problems;
}

/// ADR-0084: the notices of the llama.cpp runtime that llamadart's build hook
/// downloads (tools/licenses/fetch_llamacpp_notices.ps1 writes them, with
/// SOURCE).
const llamacppNoticeDir = 'apps/lifeflow_app/assets/licenses/llamacpp';

/// The notices ADR-0084 names: llama.cpp and the code it vendors into the
/// shipped libraries, the runtime's own, and the GPU headers.
const llamacppRequiredNotices = {
  'llama.cpp.txt',
  'llamadart-native.txt',
  'cpp-httplib.txt',
  'nlohmann-json.txt',
  'stb_image.txt',
  'miniaudio.txt',
  'subprocess.h.txt',
  'vulkan-headers.md',
  'spirv-headers.txt',
};

/// Problems with the llama.cpp notices when llamadart [locked] is shipped
/// (null: not shipped). [source] is SOURCE's text or null.
List<String> llamacppNoticeProblems({
  required String? locked,
  required String? source,
  required bool Function(String path) exists,
}) {
  if (locked == null) return const [];
  if (source == null) {
    return ['pub:llamadart: $llamacppNoticeDir/SOURCE is missing (run tools/licenses/fetch_llamacpp_notices.ps1, ADR-0084)'];
  }
  final problems = <String>[];
  final lines = source.split('\n').map((l) => l.trim()).toList();
  final version = lines.where((l) => l.startsWith('llamadart ')).map((l) => l.substring(10).trim()).firstOrNull;
  if (version != locked) {
    problems.add('pub:llamadart is $locked but the llama.cpp notices are from llamadart $version '
        '(read the licenses of its runtime release again and re-run the script, ADR-0084)');
  }
  final notices = [
    for (final l in lines)
      if (l.startsWith('notice ')) l.split(RegExp(r'\s+'))[1],
  ];
  for (final n in llamacppRequiredNotices) {
    if (!notices.contains(n)) problems.add('pub:llamadart: SOURCE does not list the notice $n (ADR-0084)');
  }
  for (final n in notices) {
    if (!exists('$llamacppNoticeDir/$n')) problems.add('pub:llamadart: notice file missing: $llamacppNoticeDir/$n (ADR-0084)');
  }
  return problems;
}

class Entry {
  Entry(this.key, this.version, this.license);
  final String key; // pub:<name> | gradle:<group>:<artifact>
  final String version;
  final String license;
}

/// Hosted and git packages of the lock file: name -> version.
Map<String, String> lockedPackages(String text) {
  final out = <String, String>{};
  String? name;
  String? version;
  String? source;
  void flush() {
    if (name != null && version != null && (source == 'hosted' || source == 'git')) out['pub:$name'] = version;
  }

  for (final line in text.split('\n')) {
    final pkg = RegExp(r'^  ([a-z0-9_]+):\s*$').firstMatch(line);
    if (pkg != null) {
      flush();
      name = pkg[1];
      version = null;
      source = null;
      continue;
    }
    if (line.startsWith('sdks:')) break;
    final v = RegExp(r'^    version: "([^"]+)"').firstMatch(line);
    if (v != null) version = v[1];
    final s = RegExp(r'^    source: (\w+)').firstMatch(line);
    if (s != null) source = s[1];
  }
  flush();
  return out;
}

/// `implementation("g:a:v")`-style Android libraries: key -> version.
Map<String, String> gradleLibraries(String text) => {
      for (final m in RegExp(r'''(?:implementation|api|coreLibraryDesugaring)\(\s*"([^":]+):([^":]+):([^"]+)"\s*\)''')
          .allMatches(text))
        'gradle:${m[1]}:${m[2]}': m[3]!,
    };

List<Entry> readInventory(String text) => [
      for (final raw in text.split('\n'))
        if (raw.trim().isNotEmpty && !raw.trimLeft().startsWith('#') && !raw.trimLeft().startsWith('font '))
          () {
            // <key> <version> <license...>   (license may contain spaces)
            final parts = raw.trim().split(RegExp(r'\s+'));
            if (parts.length < 3) throw FormatException('bad inventory line: $raw');
            return Entry(parts[0], parts[1], parts.sublist(2).join(' '));
          }(),
    ];

/// Problems found (empty = pass).
List<String> check({
  required Map<String, String> shipped,
  required List<Entry> inventory,
  required bool Function(String path) exists,
}) {
  final problems = <String>[];
  final byKey = {for (final e in inventory) e.key: e};
  for (final MapEntry(:key, value: version) in shipped.entries) {
    final e = byKey[key];
    if (e == null) {
      problems.add('$key $version is not in $inventoryFile (record its license first, ADR-0018 rule 6)');
    } else if (e.version != version) {
      problems.add('$key is $version but the inventory says ${e.version} (review the license of the new version)');
    }
  }
  for (final e in inventory) {
    if (accepted.contains(e.license)) continue;
    final x = exceptions[e.license];
    if (x == null) {
      problems.add('${e.key}: license "${e.license}" is not accepted by ADR-0018');
    } else if (!x.only.contains(e.key)) {
      problems.add('${e.key}: the exception "${e.license}" (ADR-0035) is not granted to this package');
    } else if (shipped.containsKey(e.key)) {
      for (final n in x.notices) {
        if (!exists(n)) problems.add('${e.key}: notice file missing: $n (ADR-0035)');
      }
    }
  }
  return problems;
}

// ---------------------------------------------------------------- fonts
// ADR-0018 rule 11 (ADR-0149): font files under the SIL Open Font License 1.1,
// only the files listed in the inventory by their SHA-256, each with its
// OFL.txt declared as an asset in the same pubspec, next to the font.

/// What the inventory says of a font file.
class FontEntry {
  FontEntry(this.sha256, this.label, this.license);
  final String sha256; // 64 lowercase hex
  final String label; // for people: owner and asset
  final String license;
}

/// A font file a pubspec declares, found on disk.
class FontFile {
  FontFile({required this.owner, required this.asset, required this.sha256, required this.oflDeclared});
  final String owner; // the package (or app) whose pubspec declares it
  final String asset; // as declared
  final String sha256;

  /// `OFL.txt` next to the font is declared as an asset by the same pubspec.
  final bool oflDeclared;
}

/// The only license a font may have (rule 11).
const fontLicense = 'OFL-1.1';

/// `font <sha256> <label> <license>` lines of the inventory.
List<FontEntry> readFontInventory(String text) => [
      for (final raw in text.split('\n'))
        if (raw.trim().startsWith('font '))
          () {
            final parts = raw.trim().split(RegExp(r'\s+'));
            if (parts.length != 4 || !RegExp(r'^[0-9a-f]{64}$').hasMatch(parts[1])) throw FormatException('bad font line: $raw');
            return FontEntry(parts[1], parts[2], parts[3]);
          }(),
    ];

/// Problems with the fonts [found] against the [listed] ones (empty = pass).
List<String> fontProblems({required List<FontFile> found, required List<FontEntry> listed}) {
  final problems = <String>[];
  final bySha = {for (final e in listed) e.sha256: e};
  for (final f in found) {
    final e = bySha[f.sha256];
    if (e == null) {
      problems.add('font ${f.owner}:${f.asset} (sha256 ${f.sha256}) is not in $inventoryFile (ADR-0018 rule 11 lists every font)');
    } else if (e.license != fontLicense) {
      problems.add('font ${f.owner}:${f.asset}: license "${e.license}" is not accepted for fonts (only $fontLicense, rule 11)');
    } else if (!f.oflDeclared) {
      problems.add('font ${f.owner}:${f.asset}: OFL.txt next to it is not declared as an asset of ${f.owner} (rule 11)');
    }
  }
  final present = {for (final f in found) f.sha256};
  for (final e in listed) {
    if (!present.contains(e.sha256)) problems.add('font ${e.label} is listed in $inventoryFile but no pubspec declares it any more');
  }
  return problems;
}

/// The font files [pubspec] declares (`asset: <path>.ttf|otf|ttc`), with
/// whether each one's `OFL.txt` is declared in `assets:`.
List<({String asset, bool oflDeclared})> declaredFonts(String pubspec) {
  final lines = pubspec.split('\n');
  final assets = {
    for (final l in lines)
      if (RegExp(r'^\s*-\s+[^\s:]+\s*(#.*)?$').hasMatch(l)) RegExp(r'^\s*-\s+([^\s:]+)').firstMatch(l)![1]!,
  };
  return [
    for (final l in lines)
      if (RegExp(r'''^\s*-?\s*asset:\s*['"]?([^\s'"]+\.(?:ttf|otf|ttc))''', caseSensitive: false).firstMatch(l) case final m?)
        (
          asset: m[1]!,
          oflDeclared: assets.contains('${m[1]!.contains('/') ? m[1]!.substring(0, m[1]!.lastIndexOf('/') + 1) : ''}OFL.txt'),
        ),
  ];
}

/// SHA-256 of [data], lower-case hex (the scan runs with no packages).
String sha256Hex(List<int> data) {
  const k = <int>[
    0x428a2f98, 0x71374491, 0xb5c0fbcf, 0xe9b5dba5, 0x3956c25b, 0x59f111f1, 0x923f82a4, 0xab1c5ed5, 0xd807aa98, 0x12835b01,
    0x243185be, 0x550c7dc3, 0x72be5d74, 0x80deb1fe, 0x9bdc06a7, 0xc19bf174, 0xe49b69c1, 0xefbe4786, 0x0fc19dc6, 0x240ca1cc,
    0x2de92c6f, 0x4a7484aa, 0x5cb0a9dc, 0x76f988da, 0x983e5152, 0xa831c66d, 0xb00327c8, 0xbf597fc7, 0xc6e00bf3, 0xd5a79147,
    0x06ca6351, 0x14292967, 0x27b70a85, 0x2e1b2138, 0x4d2c6dfc, 0x53380d13, 0x650a7354, 0x766a0abb, 0x81c2c92e, 0x92722c85,
    0xa2bfe8a1, 0xa81a664b, 0xc24b8b70, 0xc76c51a3, 0xd192e819, 0xd6990624, 0xf40e3585, 0x106aa070, 0x19a4c116, 0x1e376c08,
    0x2748774c, 0x34b0bcb5, 0x391c0cb3, 0x4ed8aa4a, 0x5b9cca4f, 0x682e6ff3, 0x748f82ee, 0x78a5636f, 0x84c87814, 0x8cc70208,
    0x90befffa, 0xa4506ceb, 0xbef9a3f7, 0xc67178f2,
  ];
  final h = <int>[0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19];
  const m32 = 0xffffffff;
  int rotr(int x, int n) => ((x >> n) | (x << (32 - n))) & m32;
  final bits = data.length * 8;
  final padded = [...data, 0x80];
  while (padded.length % 64 != 56) {
    padded.add(0);
  }
  for (var i = 7; i >= 0; i--) {
    padded.add((bits >> (i * 8)) & 0xff);
  }
  final w = List<int>.filled(64, 0);
  for (var off = 0; off < padded.length; off += 64) {
    for (var i = 0; i < 16; i++) {
      w[i] = (padded[off + i * 4] << 24) | (padded[off + i * 4 + 1] << 16) | (padded[off + i * 4 + 2] << 8) | padded[off + i * 4 + 3];
    }
    for (var i = 16; i < 64; i++) {
      final s0 = rotr(w[i - 15], 7) ^ rotr(w[i - 15], 18) ^ (w[i - 15] >> 3);
      final s1 = rotr(w[i - 2], 17) ^ rotr(w[i - 2], 19) ^ (w[i - 2] >> 10);
      w[i] = (w[i - 16] + s0 + w[i - 7] + s1) & m32;
    }
    var a = h[0], b = h[1], c = h[2], d = h[3], e = h[4], f = h[5], g = h[6], hh = h[7];
    for (var i = 0; i < 64; i++) {
      final s1 = rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25);
      final ch = (e & f) ^ ((~e & m32) & g);
      final t1 = (hh + s1 + ch + k[i] + w[i]) & m32;
      final s0 = rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22);
      final maj = (a & b) ^ (a & c) ^ (b & c);
      final t2 = (s0 + maj) & m32;
      hh = g;
      g = f;
      f = e;
      e = (d + t1) & m32;
      d = c;
      c = b;
      b = a;
      a = (t1 + t2) & m32;
    }
    h[0] = (h[0] + a) & m32;
    h[1] = (h[1] + b) & m32;
    h[2] = (h[2] + c) & m32;
    h[3] = (h[3] + d) & m32;
    h[4] = (h[4] + e) & m32;
    h[5] = (h[5] + f) & m32;
    h[6] = (h[6] + g) & m32;
    h[7] = (h[7] + hh) & m32;
  }
  return [for (final x in h) x.toRadixString(16).padLeft(8, '0')].join();
}

/// Where each locked package is on disk: name -> directory. Path packages
/// are relative to the lock file's directory; git ones are in the pub
/// cache at the resolved commit; hosted ones at their version.
Map<String, String> packageDirs(String lockText, {required String lockDir, required String cache}) {
  final sep = Platform.pathSeparator;
  final out = <String, String>{};
  String? name;
  String? source;
  String? path;
  String? ref;
  String? url;
  String? version;
  void flush() {
    if (name == null) return;
    switch (source) {
      case 'path':
        if (path != null) out[name] = '$lockDir$sep${path.replaceAll('/', sep)}';
      case 'git':
        if (ref != null && url != null) {
          final repo = url.split('/').last.replaceAll('.git', '');
          out[name] = '$cache${sep}git$sep$repo-$ref${path == null || path == '.' ? '' : '$sep${path.replaceAll('/', sep)}'}';
        }
      case 'hosted':
        if (version != null) out[name] = '$cache${sep}hosted${sep}pub.dev$sep$name-$version';
    }
  }

  for (final line in lockText.split('\n')) {
    final pkg = RegExp(r'^  ([a-z0-9_]+):\s*$').firstMatch(line);
    if (pkg != null) {
      flush();
      name = pkg[1];
      source = path = ref = url = version = null;
      continue;
    }
    if (line.startsWith('sdks:')) break;
    String? val(String key, {int indent = 6}) => RegExp('^ {$indent}$key: "?([^"\\r]+)"?\\s*\$').firstMatch(line)?[1]?.trim();
    source = RegExp(r'^    source: (\w+)').firstMatch(line)?[1] ?? source;
    version = RegExp(r'^    version: "([^"]+)"').firstMatch(line)?[1] ?? version;
    path = val('path') ?? path;
    ref = val('resolved-ref') ?? ref;
    url = val('url') ?? url;
  }
  flush();
  return out;
}

/// Every font the shipped pubspecs declare: the app's, `ui`'s and each
/// locked package's, read from disk.
List<FontFile> fontsOnDisk({required Map<String, String> dirs}) {
  final sep = Platform.pathSeparator;
  final out = <FontFile>[];
  for (final MapEntry(key: owner, value: dir) in dirs.entries) {
    final pubspec = File('$dir${sep}pubspec.yaml');
    if (!pubspec.existsSync()) continue;
    for (final f in declaredFonts(pubspec.readAsStringSync())) {
      final file = File('$dir$sep${f.asset.replaceAll('/', sep)}');
      if (!file.existsSync()) continue;
      out.add(FontFile(owner: owner, asset: f.asset, sha256: sha256Hex(file.readAsBytesSync()), oflDeclared: f.oflDeclared));
    }
  }
  return out;
}

/// A guess from a LICENSE text, or null.
String? guessLicense(String t) {
  final s = t.toLowerCase();
  if (s.contains('apache license') && s.contains('version 2.0')) return 'Apache-2.0';
  if (s.contains('mozilla public license') && s.contains('2.0')) return 'MPL-2.0';
  if (s.contains('permission is hereby granted, free of charge')) return 'MIT';
  if (s.contains('redistribution and use in source and binary forms')) {
    return s.contains('neither the name') || s.contains('may be used to endorse') ? 'BSD-3-Clause' : 'BSD-2-Clause';
  }
  if (s.contains('this software is provided \'as-is\'') && s.contains('altered source versions')) return 'Zlib';
  if (s.contains('permission to use, copy, modify, and/or distribute this software')) return 'ISC';
  return null;
}

String pubCache() {
  final env = Platform.environment;
  if (env['PUB_CACHE'] != null) return env['PUB_CACHE']!;
  if (Platform.isWindows) return '${env['LOCALAPPDATA']}\\Pub\\Cache';
  return '${env['HOME']}/.pub-cache';
}

void main(List<String> args) {
  final shipped = {
    ...lockedPackages(File(lockFile).readAsStringSync()),
    ...gradleLibraries(File(gradleFile).readAsStringSync()),
  };
  final inventoryText = File(inventoryFile).existsSync() ? File(inventoryFile).readAsStringSync() : '';
  final inventory = readInventory(inventoryText);

  final lockText = File(lockFile).readAsStringSync();
  final dirs = {
    'lifeflow_app': File(lockFile).parent.path,
    ...packageDirs(lockText, lockDir: File(lockFile).parent.path, cache: pubCache()),
  };
  final fonts = fontsOnDisk(dirs: dirs);

  if (args.contains('--fonts')) {
    // Suggests the inventory lines of the fonts found; a human reviews them (rule 11).
    for (final f in fonts) {
      print('font ${f.sha256} ${f.owner}:${f.asset} $fontLicense');
    }
    return;
  }

  if (args.contains('--detect')) {
    final known = {for (final e in inventory) e.key: e.version};
    for (final MapEntry(:key, value: version) in shipped.entries) {
      if (known[key] == version) continue;
      if (!key.startsWith('pub:')) {
        print('$key $version ?  # Gradle: check the license by hand');
        continue;
      }
      final name = key.substring(4);
      final dir = Directory('${pubCache()}${Platform.pathSeparator}hosted${Platform.pathSeparator}pub.dev'
          '${Platform.pathSeparator}$name-$version');
      final lic = ['LICENSE', 'LICENSE.md', 'LICENSE.txt', 'COPYING']
          .map((f) => File('${dir.path}${Platform.pathSeparator}$f'))
          .where((f) => f.existsSync())
          .firstOrNull;
      final guess = lic == null ? null : guessLicense(lic.readAsStringSync());
      print('$key $version ${guess ?? '?'}${guess == null ? '  # no recognised LICENSE: check by hand' : ''}');
    }
    return;
  }

  final sourceFile = File('$pdfiumNoticeDir/SOURCE');
  final problems = [
    ...check(shipped: shipped, inventory: inventory, exists: (p) => File(p).existsSync()),
    ...fontProblems(found: fonts, listed: readFontInventory(inventoryText)),
    ...pdfiumNoticeProblems(
      locked: shipped['pub:pdfium_dart'],
      source: sourceFile.existsSync() ? sourceFile.readAsStringSync() : null,
      exists: (p) => File(p).existsSync(),
    ),
    ...llamacppNoticeProblems(
      locked: shipped['pub:llamadart'],
      source: File('$llamacppNoticeDir/SOURCE').existsSync() ? File('$llamacppNoticeDir/SOURCE').readAsStringSync() : null,
      exists: (p) => File(p).existsSync(),
    ),
  ];
  if (problems.isNotEmpty) {
    stderr.writeln('FF-ARCH-07 FAILED:');
    for (final p in problems) {
      stderr.writeln('  - $p');
    }
    exit(1);
  }
  print('FF-ARCH-07 OK: ${shipped.length} shipped packages and libraries, all with accepted licenses; ${fonts.length} font files, all listed (OFL-1.1)');
}
