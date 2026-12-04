// P07 T2 (ADR-0108): a dictionary package built from a WordNet file and read
// offline.
//   builder   one row per lemma and part of speech; senses with their
//             definitions, examples and synonyms; pronunciations; written forms;
//             a sense without a definition and an entry without a sense are left out
//   lookup    exact, in any case and spacing; NFC or NFD; without the punctuation
//             at the ends; by another written form; by a regular English inflection
//   source    every entry names its source, license and version (LF-INV-DICT-002)
//   file      one that is not a package, or of another format, is refused
import 'dart:convert';
import 'dart:io';
import 'package:application/application.dart';
import 'package:crypto/crypto.dart';
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:test/test.dart';

const lmf = '''<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE LexicalResource SYSTEM "http://globalwordnet.github.io/schemas/WN-LMF-1.3.dtd">
<LexicalResource xmlns:dc="https://globalwordnet.github.io/schemas/dc/">
  <Lexicon id="oewn" label="Open English Wordnet" language="en" email="x@y" license="https://creativecommons.org/licenses/by/4.0" version="2025+" url="https://github.com/globalwordnet/english-wordnet">
    <LexicalEntry id="oewn-bank-n">
      <Lemma writtenForm="bank" partOfSpeech="n"/>
      <Pronunciation variety="US">bæŋk</Pronunciation>
      <Pronunciation variety="GB">baŋk</Pronunciation>
      <Sense id="s1" synset="oewn-1-n"/>
      <Sense id="s2" synset="oewn-2-n"/>
      <Sense id="s3" synset="oewn-missing-n"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-bank-v">
      <Lemma writtenForm="bank" partOfSpeech="v"/>
      <Sense id="s4" synset="oewn-3-v"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-depository-n">
      <Lemma writtenForm="depository financial institution" partOfSpeech="n"/>
      <Sense id="s5" synset="oewn-1-n"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-banking-n">
      <Lemma writtenForm="banking company" partOfSpeech="n"/>
      <Sense id="s6" synset="oewn-1-n"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-go-v">
      <Lemma writtenForm="go" partOfSpeech="v"/>
      <Form writtenForm="went"/>
      <Form writtenForm="gone"/>
      <Form writtenForm="GO"/>
      <Sense id="s7" synset="oewn-4-v"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-aardwolf-n">
      <Lemma writtenForm="aardwolf" partOfSpeech="n"/>
      <Form writtenForm="aardwolves"/>
      <Sense id="s8" synset="oewn-5-n"/>
    </LexicalEntry>
    <LexicalEntry id="oewn--ap-hood-n">
      <Lemma writtenForm="&apos;hood" partOfSpeech="n"/>
      <Sense id="s9" synset="oewn-6-n"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-ice_cream-n">
      <Lemma writtenForm="ice cream" partOfSpeech="n"/>
      <Sense id="s10" synset="oewn-7-n"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-try-v">
      <Lemma writtenForm="try" partOfSpeech="v"/>
      <Sense id="s11" synset="oewn-8-v"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-run-v">
      <Lemma writtenForm="run" partOfSpeech="v"/>
      <Sense id="s12" synset="oewn-9-v"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-make-v">
      <Lemma writtenForm="make" partOfSpeech="v"/>
      <Sense id="s13" synset="oewn-10-v"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-bare-a">
      <Lemma writtenForm="nodef" partOfSpeech="a"/>
      <Sense id="s14" synset="oewn-nodef-a"/>
    </LexicalEntry>
    <LexicalEntry id="oewn-emptyform-n">
      <Lemma writtenForm="  " partOfSpeech="n"/>
      <Sense id="s15" synset="oewn-1-n"/>
    </LexicalEntry>
    <Synset id="oewn-1-n" ili="i1" members="oewn-bank-n oewn-depository-n oewn-banking-n" partOfSpeech="n" lexfile="noun.group">
      <Definition>a financial institution that accepts deposits</Definition>
      <Example>she works at a bank</Example>
      <Example>he went to the bank</Example>
    </Synset>
    <Synset id="oewn-2-n" members="oewn-bank-n" partOfSpeech="n">
      <Definition>sloping land beside a body of water</Definition>
    </Synset>
    <Synset id="oewn-3-v" members="oewn-bank-v" partOfSpeech="v"><Definition>tip laterally</Definition></Synset>
    <Synset id="oewn-4-v" members="oewn-go-v" partOfSpeech="v"><Definition>change location</Definition></Synset>
    <Synset id="oewn-5-n" members="oewn-aardwolf-n" partOfSpeech="n"><Definition>a hyena-like mammal</Definition></Synset>
    <Synset id="oewn-6-n" members="oewn--ap-hood-n" partOfSpeech="n"><Definition>a neighbourhood</Definition></Synset>
    <Synset id="oewn-7-n" members="oewn-ice_cream-n" partOfSpeech="n"><Definition>a frozen dessert</Definition></Synset>
    <Synset id="oewn-8-v" members="oewn-try-v" partOfSpeech="v"><Definition>make an attempt</Definition></Synset>
    <Synset id="oewn-9-v" members="oewn-run-v" partOfSpeech="v"><Definition>move fast on foot</Definition></Synset>
    <Synset id="oewn-10-v" members="oewn-make-v" partOfSpeech="v"><Definition>create</Definition></Synset>
    <Synset id="oewn-nodef-a" members="oewn-bare-a" partOfSpeech="a"></Synset>
  </Lexicon>
</LexicalResource>
''';

DictionaryPackageMeta meta({LanguageCode? language}) => DictionaryPackageMeta(
      id: 'oewn',
      name: 'Open English WordNet',
      language: language ?? LanguageCode.en,
      source: LexicalSource(
          name: 'Open English WordNet',
          license: 'CC BY 4.0',
          attribution: 'Open English WordNet 2025+ (CC BY 4.0), based on Princeton WordNet 3.1',
          version: '2025+',
          url: 'https://github.com/globalwordnet/english-wordnet'),
      notice: 'The notices the licenses ask to keep.',
    );

LookupQuery q(String text, [LanguageCode? l]) => LookupQuery(text: text, language: l ?? LanguageCode.en);

void main() {
  late Directory dir;
  late String path;
  late SqliteDictionaryProvider p;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('lifeflow_dict_');
    path = '${dir.path}/oewn.lfdict';
    await buildWordNetPackage(xml: Stream.value(utf8.encode(lmf)), outPath: path, meta: meta());
    p = SqliteDictionaryProvider.open(path);
  });
  tearDown(() {
    p.close();
    dir.deleteSync(recursive: true);
  });

  group('the builder', () {
    test('the manifest carries the source, the license, the version and the notice, with counts', () {
      final m = readPackageMeta(path);
      expect((m.id, m.name, m.language), ('oewn', 'Open English WordNet', LanguageCode.en));
      expect((m.source.license, m.source.version, m.source.url), ('CC BY 4.0', '2025+', 'https://github.com/globalwordnet/english-wordnet'));
      expect(m.source.attribution, contains('Princeton WordNet'));
      expect(m.notice, 'The notices the licenses ask to keep.');
      // bank n, bank v, depository, banking company, go, aardwolf, 'hood, ice cream, try, run, make
      expect(m.entries, 11);
      expect(m.forms, 3, reason: 'went, gone, aardwolves (GO is the lemma)');
    });

    test('an entry has one row per part of speech, noun first, with its senses in the file order', () async {
      final r = await p.lookup(q('bank'));
      expect([for (final e in r) e.partOfSpeech], ['noun', 'verb']);
      final noun = r.first;
      expect([for (final s in noun.senses) s.definition], ['a financial institution that accepts deposits', 'sloping land beside a body of water'],
          reason: 'the sense with no synset is left out');
      expect(noun.senses.first.examples, ['she works at a bank', 'he went to the bank']);
      expect(r.last.senses.single.definition, 'tip laterally');
    });

    test('the synonyms are the other lemmas of the synset, not the word itself', () async {
      final noun = (await p.lookup(q('bank'))).first;
      expect(noun.senses.first.synonyms, ['depository financial institution', 'banking company']);
      expect(noun.senses.last.synonyms, isEmpty);
    });

    test('pronunciations come with their variety; every entry names its source (LF-INV-DICT-002)', () async {
      final noun = (await p.lookup(q('bank'))).first;
      expect([for (final x in noun.pronunciations) (x.ipa, x.variant)], [('bæŋk', 'us'), ('baŋk', 'gb')]);
      for (final e in [...await p.lookup(q('bank')), ...await p.lookup(q('go'))]) {
        expect(e.source.line, 'Open English WordNet · CC BY 4.0');
        expect(e.source.version, '2025+');
        expect(e.language, LanguageCode.en);
      }
    });

    test('a sense without a definition, an entry without a sense and an empty lemma are left out', () async {
      expect(await p.lookup(q('nodef')), isEmpty);
      expect((await p.lookup(q('bank'))).length, 2);
    });

    test('the same file gives the same package, byte for byte', () async {
      final again = '${dir.path}/again.lfdict';
      await buildWordNetPackage(xml: Stream.value(utf8.encode(lmf)), outPath: again, meta: meta());
      expect(sha256.convert(File(again).readAsBytesSync()), sha256.convert(File(path).readAsBytesSync()));
    });

    test('a file read in pieces gives the same package as one read at once', () async {
      final bytes = utf8.encode(lmf);
      final pieces = Stream.fromIterable([for (var i = 0; i < bytes.length; i += 37) bytes.sublist(i, i + 37 > bytes.length ? bytes.length : i + 37)]);
      final other = '${dir.path}/pieces.lfdict';
      await buildWordNetPackage(xml: pieces, outPath: other, meta: meta());
      expect(sha256.convert(File(other).readAsBytesSync()), sha256.convert(File(path).readAsBytesSync()));
    });
  });

  group('lookup', () {
    test('in any case, with any spacing, and a multi-word headword', () async {
      for (final text in ['Bank', 'BANK', '  bank ', 'bank']) {
        expect((await p.lookup(q(text))).first.headword, 'bank', reason: text);
      }
      expect((await p.lookup(q('Ice   CREAM'))).single.headword, 'ice cream');
    });

    test('an apostrophe as the word has it, straight or typographic', () async {
      expect((await p.lookup(q("'hood"))).single.headword, "'hood");
      expect((await p.lookup(q('\u2019hood'))).single.headword, "'hood");
    });

    test('without the punctuation at its ends, as a selection brings it', () async {
      expect((await p.lookup(q('bank,'))).first.headword, 'bank');
      expect((await p.lookup(q('"bank."'))).first.headword, 'bank');
      expect((await p.lookup(q('(ice cream)'))).single.headword, 'ice cream');
    });

    test('another written form of a word finds the word', () async {
      expect((await p.lookup(q('went'))).single.headword, 'go');
      expect((await p.lookup(q('Aardwolves'))).single.headword, 'aardwolf');
    });

    test('a regular inflection finds the base word', () async {
      expect((await p.lookup(q('banks'))).first.headword, 'bank');
      expect((await p.lookup(q('banked'))).first.headword, 'bank');
      expect((await p.lookup(q('banking'))).first.headword, 'bank', reason: 'the entry "banking company" is not "banking"');
      expect((await p.lookup(q('tried'))).single.headword, 'try');
      expect((await p.lookup(q('running'))).single.headword, 'run');
      expect((await p.lookup(q('making'))).single.headword, 'make');
      expect((await p.lookup(q('tries'))).single.headword, 'try');
    });

    test('a word that is there as written is not taken for an inflection', () async {
      expect((await p.lookup(q('go'))).single.headword, 'go');
    });

    test('an unknown word, and a word of another language, give nothing', () async {
      expect(await p.lookup(q('blorp')), isEmpty);
      expect(await p.lookup(q('bank', LanguageCode.vi)), isEmpty);
      expect(p.serves(LanguageCode.en), isTrue);
      expect(p.serves(LanguageCode.vi), isFalse);
      expect((p.id, p.site, p.name), ('package:oewn', LookupSite.device, 'Open English WordNet'));
    });

    test('NFC or NFD, the Vietnamese word is found (a package of another language)', () async {
      final viPath = '${dir.path}/vi.lfdict';
      final w = DictionaryPackageWriter(viPath, meta(language: LanguageCode.vi));
      w.add(PackageEntry(headword: 'điện thoại', partOfSpeech: 'noun', senses: [Sense(definition: 'máy dùng để nói chuyện từ xa')]));
      w.close();
      final vi = SqliteDictionaryProvider.open(viPath);
      addTearDown(vi.close);
      const composed = 'điện thoại';
      final decomposed = 'đie\u0302\u0323n thoa\u0323i';
      expect(composed == decomposed, isFalse);
      expect((await vi.lookup(q(composed, LanguageCode.vi))).single.headword, 'điện thoại');
      expect((await vi.lookup(q(decomposed, LanguageCode.vi))).single.headword, 'điện thoại');
      expect(await vi.lookup(q('dien thoai', LanguageCode.vi)), isEmpty, reason: 'the exact spelling (LF-INV-SEARCH-001)');
    });

    test('works through the router, offline first, with the package as a provider', () async {
      final o = await DictionaryRouter(providers: [p]).lookup(q('went'));
      expect(o.answeredBy, 'package:oewn');
      expect(o.entries.single.senses.single.definition, 'change location');
    });
  });

  group('the file', () {
    test('a file that is not a package is refused', () {
      final bad = File('${dir.path}/bad.lfdict')..writeAsBytesSync([for (var i = 0; i < 2000; i++) i % 251]);
      expect(() => SqliteDictionaryProvider.open(bad.path), throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.unreadable)));
      expect(() => readPackageMeta('${dir.path}/missing.lfdict'), throwsA(isA<DictionaryFailure>()));
    });

    test('a SQLite file that is not a package, or of another format, is refused', () {
      final other = '${dir.path}/other.db';
      final db = sqlite3.open(other)..execute('CREATE TABLE t(x)');
      db.close();
      expect(() => readPackageMeta(other), throwsA(isA<DictionaryFailure>()));
      final future = '${dir.path}/future.lfdict';
      File(path).copySync(future);
      final f = sqlite3.open(future)..execute("UPDATE meta SET value = '99' WHERE key = 'format'");
      f.close();
      expect(() => readPackageMeta(future), throwsA(isA<DictionaryFailure>().having((e) => e.detail, 'detail', contains('99'))));
    });

    test('the app opens it for reading only', () {
      final ro = sqlite3.open(path, mode: OpenMode.readOnly);
      addTearDown(ro.close);
      expect(() => ro.execute('DELETE FROM entries'), throwsA(isA<SqliteException>()));
    });
  });

  group('English base forms', () {
    test('plurals, past forms, -ing forms and comparatives, most likely first', () {
      expect(englishBaseForms('banks'), contains('bank'));
      expect(englishBaseForms('boxes'), containsAllInOrder(['box', 'boxe']));
      expect(englishBaseForms('cities'), contains('city'));
      expect(englishBaseForms('walked'), contains('walk'));
      expect(englishBaseForms('liked'), contains('like'));
      expect(englishBaseForms('stopped'), contains('stop'));
      expect(englishBaseForms('tried'), contains('try'));
      expect(englishBaseForms('walking'), contains('walk'));
      expect(englishBaseForms('making'), contains('make'));
      expect(englishBaseForms('running'), contains('run'));
      expect(englishBaseForms('bigger'), contains('big'));
      expect(englishBaseForms('biggest'), contains('big'));
      expect(englishBaseForms('happier'), contains('happy'));
      expect(englishBaseForms('happiest'), contains('happy'));
      expect(englishBaseForms('nicer'), contains('nice'));
    });

    test('short words and words that end in ss are left alone; the word itself is never its own base', () {
      expect(englishBaseForms('class'), isNot(contains('clas')));
      expect(englishBaseForms('glass'), isNot(contains('glas')));
      expect(englishBaseForms('is'), isEmpty);
      expect(englishBaseForms('go'), isEmpty);
      for (final w in ['banks', 'walked', 'running']) {
        expect(englishBaseForms(w), isNot(contains(w)));
      }
    });
  });
}