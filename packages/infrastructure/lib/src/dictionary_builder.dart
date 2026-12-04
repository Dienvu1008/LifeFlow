// P07 T2 (ADR-0108): builds a dictionary package from a WordNet in the WN-LMF
// format (Open English WordNet, the Global WordNet Association's format). A
// build tool, run by a person on a development machine; the app never builds.
//   entries    one row per lemma and part of speech, in the order of the file's
//              senses (the order the WordNet gives them)
//   senses     the synset's definition and examples; the synonyms are the other
//              lemmas of the synset
//   forms      the written forms of an entry other than its lemma
//   skipped    a sense without a definition; an entry without a sense
// The same input gives the same rows in the same order.
import 'dart:convert';
import 'package:domain/domain.dart';
import 'package:xml/xml_events.dart';
import 'package:xml/xml.dart';
import 'dictionary_package.dart';

class _Entry {
  _Entry(this.id, this.lemma, this.pos, this.pronunciations, this.forms, this.synsets);

  final String id;
  final String lemma;
  final String pos;
  final List<Pronunciation> pronunciations;
  final List<String> forms;
  final List<String> synsets;
}

class _Synset {
  _Synset(this.definition, this.examples, this.members);

  final String definition;
  final List<String> examples;
  final List<String> members;
}

const _posName = {
  'n': 'noun',
  'v': 'verb',
  'a': 'adjective',
  's': 'adjective',
  'r': 'adverb',
  'c': 'conjunction',
  'p': 'adposition',
  'x': 'other',
  'u': 'unknown',
};

const _posRank = {'noun': 0, 'verb': 1, 'adjective': 2, 'adverb': 3};

/// Builds the package at [outPath] from the WN-LMF text in [xml] (UTF-8 bytes).
/// Returns the manifest with its counts.
Future<DictionaryPackageMeta> buildWordNetPackage({
  required Stream<List<int>> xml,
  required String outPath,
  required DictionaryPackageMeta meta,
}) async {
  final entries = <_Entry>[];
  final synsets = <String, _Synset>{};
  final lemmaOf = <String, String>{};
  final nodes = utf8.decoder
      .bind(xml)
      .toXmlEvents()
      .selectSubtreeEvents((e) => e.localName == 'LexicalEntry' || e.localName == 'Synset')
      .toXmlNodes()
      .flatten();
  await for (final node in nodes) {
    if (node is! XmlElement) continue;
    if (node.name.local == 'LexicalEntry') {
      final lemma = node.getElement('Lemma');
      if (lemma == null) continue;
      final id = node.getAttribute('id') ?? '';
      final written = lemma.getAttribute('writtenForm') ?? '';
      if (written.trim().isEmpty) continue;
      lemmaOf[id] = written;
      entries.add(_Entry(
        id,
        written,
        _posName[lemma.getAttribute('partOfSpeech')] ?? 'unknown',
        [
          for (final p in node.findElements('Pronunciation'))
            if (p.innerText.trim().isNotEmpty) Pronunciation(ipa: p.innerText.trim(), variant: p.getAttribute('variety')?.toLowerCase())
        ],
        [
          for (final f in node.findElements('Form'))
            if ((f.getAttribute('writtenForm') ?? '').trim().isNotEmpty) f.getAttribute('writtenForm')!
        ],
        [for (final s in node.findElements('Sense')) if (s.getAttribute('synset') != null) s.getAttribute('synset')!],
      ));
    } else {
      final id = node.getAttribute('id');
      if (id == null) continue;
      final def = node.getElement('Definition')?.innerText.trim() ?? '';
      synsets[id] = _Synset(
        def,
        [for (final e in node.findElements('Example')) if (e.innerText.trim().isNotEmpty) e.innerText.trim()],
        (node.getAttribute('members') ?? '').split(RegExp(r'\s+')).where((m) => m.isNotEmpty).toList(),
      );
    }
  }

  final rows = <PackageEntry>[];
  for (final e in entries) {
    final senses = <Sense>[];
    for (final sid in e.synsets) {
      final s = synsets[sid];
      if (s == null || s.definition.isEmpty) continue;
      final own = lookupKey(e.lemma);
      final seen = <String>{};
      final synonyms = [
        for (final m in s.members)
          if (lemmaOf[m] != null && lookupKey(lemmaOf[m]!) != own && seen.add(lookupKey(lemmaOf[m]!))) lemmaOf[m]!
      ];
      senses.add(Sense(definition: s.definition, examples: s.examples, synonyms: synonyms));
    }
    if (senses.isEmpty) continue;
    rows.add(PackageEntry(headword: e.lemma, partOfSpeech: e.pos, senses: senses, pronunciations: e.pronunciations, forms: e.forms));
  }
  // A fixed order: by key, then noun, verb, adjective, adverb, then as in the file.
  final order = {for (final (i, r) in rows.indexed) r: i};
  rows.sort((a, b) {
    final k = lookupKey(a.headword).compareTo(lookupKey(b.headword));
    if (k != 0) return k;
    final p = (_posRank[a.partOfSpeech] ?? 9).compareTo(_posRank[b.partOfSpeech] ?? 9);
    return p != 0 ? p : order[a]!.compareTo(order[b]!);
  });

  final writer = DictionaryPackageWriter(outPath, meta);
  for (final r in rows) {
    writer.add(r);
  }
  writer.close();
  return readPackageMeta(outPath);
}