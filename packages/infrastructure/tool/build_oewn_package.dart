// P07 T2 (ADR-0108): builds the Open English WordNet package from the WN-LMF
// file of a release. A development tool: the app only reads the result.
//
//   dart run tool/build_oewn_package.dart --in english-wordnet-2025-plus.xml.gz \
//        --out oewn-2025plus-en.lfdict --version 2025+
//
// The input is the file of https://en-word.net/static/ (.xml or .xml.gz). The
// output's SHA-256 and size are what the app's pinned list holds.
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';

// The notice the licenses ask to keep on every copy of the data: Open English
// WordNet's own license (CC BY 4.0), and Princeton WordNet's, whose terms apply
// to the underlying data and must appear on ALL copies (WNDB_License.txt of the
// Open English WordNet repository).
const _notice = '''
Open English WordNet {VERSION}
Copyright (c) 2019-present, The Open English WordNet Team.
Licensed under the Creative Commons Attribution 4.0 International License:
https://creativecommons.org/licenses/by/4.0/
Source: https://github.com/globalwordnet/english-wordnet
Changes: the entries were read from the WN-LMF file of the release and written
into an indexed package for lookup, with the synonyms taken from the lemmas of
each synset; nothing was added or edited by hand.

This work is derived from the Princeton University WordNet database. The
original Princeton WordNet license terms apply to the underlying data:

This software and database is being provided to you, the LICENSEE, by
the Open English Wordnet team under the Creative Commons Attribution 4.0
International License (CC-BY 4.0).

Open English Wordnet 2023 Copyright 2023 by the Open English Wordnet team.

Permission to use, copy, modify and distribute this software and
database and its documentation for any purpose and without fee or
royalty is hereby granted, provided that you agree to comply with
the following copyright notice and statements, including the disclaimer,
and that the same appear on ALL copies of the software, database and
documentation, including modifications that you make for internal
use or for distribution.

WordNet 3.1 Copyright 2011 by Princeton University.  All rights reserved.

THIS SOFTWARE AND DATABASE IS PROVIDED "AS IS" AND PRINCETON
UNIVERSITY MAKES NO REPRESENTATIONS OR WARRANTIES, EXPRESS OR
IMPLIED.  BY WAY OF EXAMPLE, BUT NOT LIMITATION, PRINCETON
UNIVERSITY MAKES NO REPRESENTATIONS OR WARRANTIES OF MERCHANT-
ABILITY OR FITNESS FOR ANY PARTICULAR PURPOSE OR THAT THE USE
OF THE LICENSED SOFTWARE, DATABASE OR DOCUMENTATION WILL NOT
INFRINGE ANY THIRD PARTY PATENTS, COPYRIGHTS, TRADEMARKS OR
OTHER RIGHTS.

The name of Princeton University or Princeton may not be used in
advertising or publicity pertaining to distribution of the software
and/or database.  Title to copyright in this software, database and
any associated documentation shall at all times remain with
Princeton University and LICENSEE agrees to preserve same.
''';

Future<void> main(List<String> args) async {
  String? input, output, version;
  for (var i = 0; i + 1 < args.length; i += 2) {
    switch (args[i]) {
      case '--in':
        input = args[i + 1];
      case '--out':
        output = args[i + 1];
      case '--version':
        version = args[i + 1];
    }
  }
  if (input == null || output == null || version == null) {
    stderr.writeln('usage: dart run tool/build_oewn_package.dart --in FILE.xml[.gz] --out FILE.lfdict --version 2025+');
    exit(64);
  }
  Stream<List<int>> bytes = File(input).openRead();
  if (input.endsWith('.gz')) bytes = gzip.decoder.bind(bytes);
  final out = File(output);
  if (out.existsSync()) out.deleteSync();
  final watch = Stopwatch()..start();
  final meta = await buildWordNetPackage(
    xml: bytes,
    outPath: output,
    meta: DictionaryPackageMeta(
      id: 'oewn',
      name: 'Open English WordNet',
      language: LanguageCode.en,
      source: LexicalSource(
        name: 'Open English WordNet',
        license: 'CC BY 4.0',
        attribution: 'Open English WordNet $version (CC BY 4.0), based on Princeton WordNet 3.1',
        version: version,
        url: 'https://github.com/globalwordnet/english-wordnet',
      ),
      notice: _notice.replaceAll('{VERSION}', version),
    ),
  );
  final size = out.lengthSync();
  final sha = sha256.convert(out.readAsBytesSync());
  stdout.writeln('built ${meta.entries} entries, ${meta.forms} forms in ${watch.elapsed.inSeconds} s');
  stdout.writeln('file   $output');
  stdout.writeln('size   $size bytes (${(size / (1 << 20)).toStringAsFixed(1)} MB)');
  stdout.writeln('sha256 $sha');
}
