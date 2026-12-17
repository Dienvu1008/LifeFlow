// Self-test of the FF-ARCH-07 rules (run: dart run tools/fitness/ff_arch_07_test.dart).
// Each case must give the expected verdict; any mismatch exits 1.
import 'dart:io';

import 'ff_arch_07_licenses.dart';

/// Whether [f] throws a [FormatException].
bool try_(void Function() f) {
  try {
    f();
    return false;
  } on FormatException {
    return true;
  }
}

void main() {
  var failed = 0;
  void expect(String name, List<String> problems, {required bool pass, String? mentions}) {
    final ok = problems.isEmpty == pass && (mentions == null || problems.any((p) => p.contains(mentions)));
    if (!ok) {
      failed++;
      stderr.writeln('FAIL $name: $problems');
    } else {
      print('ok   $name');
    }
  }

  const desugar = 'gradle:com.android.tools:desugar_jdk_libs';
  final notices = exceptions.values.first.notices.toSet();
  bool all(String p) => notices.contains(p);
  bool none(String p) => false;

  expect('accepted licenses pass',
      check(shipped: {'pub:a': '1.0.0', 'pub:b': '2.0.0'}, inventory: [Entry('pub:a', '1.0.0', 'MIT'), Entry('pub:b', '2.0.0', 'BSD-3-Clause')], exists: none),
      pass: true);
  expect('a package missing from the inventory fails',
      check(shipped: {'pub:a': '1.0.0', 'pub:new': '0.1.0'}, inventory: [Entry('pub:a', '1.0.0', 'MIT')], exists: none),
      pass: false, mentions: 'pub:new');
  expect('an upgrade without review fails',
      check(shipped: {'pub:a': '1.1.0'}, inventory: [Entry('pub:a', '1.0.0', 'MIT')], exists: none),
      pass: false, mentions: 'review');
  expect('AGPL fails',
      check(shipped: {'pub:x': '1.0.0'}, inventory: [Entry('pub:x', '1.0.0', 'AGPL-3.0-only')], exists: none),
      pass: false, mentions: 'not accepted');
  expect('plain GPL fails',
      check(shipped: {'pub:x': '1.0.0'}, inventory: [Entry('pub:x', '1.0.0', 'GPL-2.0-only')], exists: none),
      pass: false, mentions: 'not accepted');
  expect('the exception is only for its own package',
      check(shipped: {'pub:x': '1.0.0'}, inventory: [Entry('pub:x', '1.0.0', 'GPL-2.0-only WITH Classpath-exception-2.0')], exists: all),
      pass: false, mentions: 'not granted');
  expect('the exception needs its notice files',
      check(shipped: {desugar: '2.1.4'}, inventory: [Entry(desugar, '2.1.4', 'GPL-2.0-only WITH Classpath-exception-2.0')], exists: none),
      pass: false, mentions: 'notice file missing');
  expect('the exception with its notices passes',
      check(shipped: {desugar: '2.1.4'}, inventory: [Entry(desugar, '2.1.4', 'GPL-2.0-only WITH Classpath-exception-2.0')], exists: all),
      pass: true);
  const pdfiumSource = 'pdfium_dart 0.4.3\nrelease chromium/8125\n'
      'notice pdfium.txt aa\nnotice freetype.txt bb\nnotice libjpeg_turbo.ijg cc\nnotice libpng.txt dd\n'
      'notice zlib.txt ee\nnotice icu.txt ff\nnotice agg23.txt 11\nnotice abseil.txt 22\n';
  bool any(String p) => true;
  expect('no pdfium_dart, no PDFium notices needed', pdfiumNoticeProblems(locked: null, source: null, exists: none), pass: true);
  expect('the PDFium notices of the locked version pass',
      pdfiumNoticeProblems(locked: '0.4.3', source: pdfiumSource, exists: any), pass: true);
  expect('pdfium_dart without the PDFium notices fails',
      pdfiumNoticeProblems(locked: '0.4.3', source: null, exists: any), pass: false, mentions: 'SOURCE is missing');
  expect('PDFium notices of another pdfium_dart fail',
      pdfiumNoticeProblems(locked: '0.5.0', source: pdfiumSource, exists: any), pass: false, mentions: 'read the licenses');
  expect('a listed PDFium notice file missing fails',
      pdfiumNoticeProblems(locked: '0.4.3', source: pdfiumSource, exists: (p) => !p.endsWith('abseil.txt')),
      pass: false, mentions: 'abseil.txt');
  expect('SOURCE without the FreeType notice fails',
      pdfiumNoticeProblems(locked: '0.4.3', source: pdfiumSource.replaceAll('notice freetype.txt bb\n', ''), exists: any),
      pass: false, mentions: 'freetype.txt');
  // P06 T4 (ADR-0084): the llama.cpp runtime's notices.
  final llamaSource = 'llamadart 0.20.6\nrelease v1.0.0-4\n'
      '${[for (final n in llamacppRequiredNotices) 'notice $n aa'].join('\n')}\n';
  expect('no llamadart, no llama.cpp notices needed', llamacppNoticeProblems(locked: null, source: null, exists: none),
      pass: true);
  expect('the llama.cpp notices of the locked version pass',
      llamacppNoticeProblems(locked: '0.20.6', source: llamaSource, exists: any), pass: true);
  expect('llamadart without the notices fails',
      llamacppNoticeProblems(locked: '0.20.6', source: null, exists: any), pass: false, mentions: 'SOURCE is missing');
  expect('notices of another llamadart fail',
      llamacppNoticeProblems(locked: '0.21.0', source: llamaSource, exists: any), pass: false, mentions: 'read the licenses');
  expect('a listed notice file missing fails',
      llamacppNoticeProblems(locked: '0.20.6', source: llamaSource, exists: (p) => !p.endsWith('miniaudio.txt')),
      pass: false, mentions: 'miniaudio.txt');
  expect('SOURCE without the llama.cpp notice fails',
      llamacppNoticeProblems(locked: '0.20.6', source: llamaSource.replaceAll('notice llama.cpp.txt aa\n', ''), exists: any),
      pass: false, mentions: 'llama.cpp.txt');
  // S5-1 (ADR-0149): fonts, ADR-0018 rule 11.
  expect('sha256 known answers', [
    if (sha256Hex(const []) != 'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855') 'empty',
    if (sha256Hex('abc'.codeUnits) != 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad') 'abc',
    if (sha256Hex('abcdbcdecdefdefgefghfghighijhijkijkljklmklmnlmnomnopnopq'.codeUnits) !=
        '248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1')
      'two blocks',
    if (sha256Hex(List.filled(1000000, 0x61)) != 'cdc76e5c9914fb9281a1c7e284d73e67f1809a48a497200e046d39ccc7112cd0') 'a million a',
  ], pass: true);
  const sha1 = '1111111111111111111111111111111111111111111111111111111111111111';
  const sha2 = '2222222222222222222222222222222222222222222222222222222222222222';
  FontFile font(String sha, {bool ofl = true}) => FontFile(owner: 'p', asset: 'fonts/F/F-400.ttf', sha256: sha, oflDeclared: ofl);
  FontEntry listed(String sha, [String license = 'OFL-1.1']) => FontEntry(sha, 'p:fonts/F/F-400.ttf', license);
  expect('a listed font with its OFL.txt passes', fontProblems(found: [font(sha1)], listed: [listed(sha1)]), pass: true);
  expect('no fonts, none listed passes', fontProblems(found: [], listed: []), pass: true);
  expect('a font not listed fails', fontProblems(found: [font(sha1), font(sha2)], listed: [listed(sha1)]), pass: false, mentions: sha2);
  expect('a changed font file (another hash) fails', fontProblems(found: [font(sha2)], listed: [listed(sha1)]), pass: false, mentions: 'not in');
  expect('a font under another license fails',
      fontProblems(found: [font(sha1)], listed: [listed(sha1, 'MIT')]), pass: false, mentions: 'only OFL-1.1');
  expect('a listed font without its OFL.txt declared fails',
      fontProblems(found: [font(sha1, ofl: false)], listed: [listed(sha1)]), pass: false, mentions: 'OFL.txt');
  expect('a listed font no pubspec declares fails (the list stays true)',
      fontProblems(found: [font(sha1)], listed: [listed(sha1), listed(sha2)]), pass: false, mentions: 'no pubspec declares');
  const pubspecFonts = '''
flutter:
  assets:
    - fonts/Inter/OFL.txt
    - assets/paintings/
  fonts:
    - family: Inter
      fonts:
        - asset: fonts/Inter/Inter-400.ttf
          weight: 400
    - family: Other
      fonts:
        - asset: fonts/Other/Other.otf
    # - asset: fonts/Commented/C.ttf
''';
  expect('declared fonts and their OFL.txt', [
    if (declaredFonts(pubspecFonts).map((f) => (f.asset, f.oflDeclared)).toList().toString() !=
        '[(fonts/Inter/Inter-400.ttf, true), (fonts/Other/Other.otf, false)]')
      declaredFonts(pubspecFonts).toString(),
  ], pass: true);
  expect('a font line of the inventory is read; a bad one is refused', [
    if (readFontInventory('font $sha1 p:fonts/F/F-400.ttf OFL-1.1\npub:a 1.0.0 MIT\n').single.sha256 != sha1) 'read',
    if (readInventory('font $sha1 p:fonts/F/F-400.ttf OFL-1.1\npub:a 1.0.0 MIT\n').single.key != 'pub:a') 'the package list skips font lines',
    try_(() => readFontInventory('font abc p:x OFL-1.1')) ? '' : 'a short hash was accepted',
    try_(() => readFontInventory('font $sha1 p:x')) ? '' : 'a line without a license was accepted',
    try_(() => readFontInventory('font $sha1 p:x OFL-1.1 extra')) ? '' : 'a line with more was accepted',
  ].where((s) => s.isNotEmpty).toList(), pass: true);
  expect('package directories: path, git and hosted', [
    if (packageDirs('''
packages:
  ui:
    dependency: "direct main"
    description:
      path: "../../packages/ui"
      relative: true
    source: path
    version: "0.0.1"
  sketch_flutter:
    dependency: "direct main"
    description:
      path: "packages/sketch_flutter"
      ref: abc123
      resolved-ref: abc123def
      url: "https://github.com/Dienvu1008/Sketch.git"
    source: git
    version: "0.1.0"
  drift:
    dependency: "direct main"
    description:
      name: drift
      url: "https://pub.dev"
    source: hosted
    version: "2.35.3"
sdks:
  dart: ">=3.9.0 <4.0.0"
''', lockDir: 'L', cache: 'C').map((k, v) => MapEntry(k, v.replaceAll('\\', '/'))).toString() !=
        '{ui: L/../../packages/ui, sketch_flutter: C/git/Sketch-abc123def/packages/sketch_flutter, drift: C/hosted/pub.dev/drift-2.35.3}')
      'wrong',
  ], pass: true);
  expect('lock parsing skips path and sdk packages', [
    if (lockedPackages('''
packages:
  drift:
    dependency: "direct main"
    description:
      name: drift
    source: hosted
    version: "2.35.3"
  ui:
    dependency: "direct main"
    description:
      path: "../../packages/ui"
    source: path
    version: "0.0.1"
  flutter:
    dependency: "direct main"
    description: flutter
    source: sdk
    version: "0.0.0"
sdks:
  dart: ">=3.9.0 <4.0.0"
''').toString() != '{pub:drift: 2.35.3}')
      'parsed wrong',
  ], pass: true);
  expect('gradle parsing', [
    if (gradleLibraries('dependencies {\n    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")\n}').toString() !=
        '{gradle:com.android.tools:desugar_jdk_libs: 2.1.4}')
      'parsed wrong',
  ], pass: true);
  expect('license guesses', [
    if (guessLicense('Permission is hereby granted, free of charge, to any person') != 'MIT') 'MIT',
    if (guessLicense('Redistribution and use in source and binary forms ... Neither the name of') != 'BSD-3-Clause') 'BSD-3',
    if (guessLicense('Redistribution and use in source and binary forms, with or without') != 'BSD-2-Clause') 'BSD-2',
    if (guessLicense('Apache License\nVersion 2.0, January 2004') != 'Apache-2.0') 'Apache',
    if (guessLicense('GNU AFFERO GENERAL PUBLIC LICENSE') != null) 'AGPL must not be guessed as accepted',
  ], pass: true);

  if (failed > 0) {
    stderr.writeln('FF-ARCH-07 self-test: $failed failed');
    exit(1);
  }
  print('FF-ARCH-07 self-test OK');
}
