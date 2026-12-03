// P07 T1 (ADR-0107): the lexical and translation models. An entry names its
// source; a machine's text is never an entry (LF-INV-DICT-002/003).
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

LexicalSource wordnet() => LexicalSource(
    name: 'Open English WordNet', license: 'CC BY 4.0', attribution: 'Open English WordNet contributors', version: '2025');

void main() {
  test('an entry keeps its source and shows a one-line attribution', () {
    final e = LexicalEntry(
      headword: 'bank',
      language: LanguageCode.en,
      partOfSpeech: 'noun',
      senses: [Sense(definition: 'a financial institution', examples: const ['She works at a bank.'], synonyms: const ['depository'])],
      pronunciations: [Pronunciation(ipa: '/bæŋk/', variant: 'us')],
      source: wordnet(),
    );
    expect(e.source.line, 'Open English WordNet · CC BY 4.0');
    expect(e.senses.single.synonyms, ['depository']);
  });

  test('an entry refuses to be empty or machine-made (LF-INV-DICT-003)', () {
    expect(() => LexicalEntry(headword: ' ', language: LanguageCode.en, senses: [Sense(definition: 'x')], source: wordnet()),
        throwsArgumentError);
    expect(() => LexicalEntry(headword: 'x', language: LanguageCode.en, senses: const [], source: wordnet()), throwsArgumentError);
    final machine = LexicalSource(name: 'opus-mt', license: 'n/a', attribution: 'machine', kind: SourceKind.machine);
    expect(() => LexicalEntry(headword: 'x', language: LanguageCode.en, senses: [Sense(definition: 'y')], source: machine),
        throwsArgumentError);
  });

  test('a source must say its name, license and attribution; a pronunciation needs a transcription', () {
    expect(() => LexicalSource(name: '', license: 'CC0', attribution: 'x'), throwsArgumentError);
    expect(() => LexicalSource(name: 'n', license: ' ', attribution: 'x'), throwsArgumentError);
    expect(() => LexicalSource(name: 'n', license: 'CC0', attribution: ''), throwsArgumentError);
    expect(() => Pronunciation(), throwsArgumentError);
    expect(Pronunciation(arpabet: 'B AE1 NGK').arpabet, isNotNull);
  });

  test('a translation names what made it and is never authoritative (LF-INV-DICT-003)', () {
    final t = TranslationResult(
        sourceText: 'bank',
        pair: LanguagePair(LanguageCode.en, LanguageCode.vi),
        targetText: 'ngân hàng',
        provider: 'google-translate-v2',
        site: TranslationSite.online);
    expect(t.isAuthoritative, isFalse);
    expect(t.pair.key, 'en>vi');
    expect(() => TranslationResult(sourceText: 'a', pair: LanguagePair(LanguageCode.en, LanguageCode.vi), targetText: 'b', provider: ' ', site: TranslationSite.device), throwsArgumentError);
  });

  test('a lexical ref is equal by its parts', () {
    const a = LexicalRef(source: 'oewn', language: LanguageCode.en, headword: 'bank');
    const b = LexicalRef(source: 'oewn', language: LanguageCode.en, headword: 'bank');
    expect(a, b);
    expect({a: 1}[b], 1);
  });
}