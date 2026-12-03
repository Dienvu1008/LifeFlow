// P07 T1 (ADR-0107): saved words. A saved word owns its data and takes the
// class of the sentence it was read in (LF-INV-VOCAB-001/002, D7).
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

final today = LocalDate(2026, 12, 3);

void main() {
  test('a word typed by hand is Personal; its text is required', () {
    final w = SavedVocabulary(id: 'w1', text: ' đi ', language: LanguageCode.vi, savedOn: today);
    expect(w.text, 'đi');
    expect(w.classification, DataClassification.personal);
    expect(() => SavedVocabulary(id: 'w', text: '  ', language: LanguageCode.vi, savedOn: today), throwsArgumentError);
  });

  test('the class follows the sentence it was read in (D7)', () {
    expect(vocabularyClassOf(null), DataClassification.personal);
    expect(vocabularyClassOf(DataClassification.public), DataClassification.personal);
    expect(vocabularyClassOf(DataClassification.personal), DataClassification.personal);
    expect(vocabularyClassOf(DataClassification.confidential), DataClassification.confidential);
    expect(vocabularyClassOf(DataClassification.restricted), DataClassification.restricted);
    final w = SavedVocabulary(
        id: 'w2', text: 'tax', language: LanguageCode.en, savedOn: today, captureContext: 'the tax is due', contextClass: DataClassification.confidential);
    expect(w.classification, DataClassification.confidential);
  });

  test('a captured sentence must say its class; a Restricted sentence is not kept', () {
    expect(
        () => SavedVocabulary(id: 'w', text: 'x', language: LanguageCode.en, savedOn: today, captureContext: 'a line'),
        throwsArgumentError);
    expect(captureContextAllowed(DataClassification.confidential), isTrue);
    expect(captureContextAllowed(DataClassification.restricted), isFalse);
    expect(captureContextAllowed(null), isTrue);
  });

  test('a saved word keeps a snapshot so a removed package changes nothing', () {
    final snap = LexicalSnapshot(
        ref: const LexicalRef(source: 'oewn', language: LanguageCode.en, headword: 'bank'),
        definition: 'a financial institution',
        source: LexicalSource(name: 'Open English WordNet', license: 'CC BY 4.0', attribution: 'OEWN'));
    final w = SavedVocabulary(id: 'w3', text: 'bank', language: LanguageCode.en, savedOn: today, snapshot: snap, meaning: 'ngân hàng (machine)', note: 'my note');
    expect(w.snapshot!.definition, 'a financial institution');
    expect(w.meaning, 'ngân hàng (machine)');
    expect(w.note, 'my note');
  });

  test('a collection needs a name', () {
    expect(VocabularyCollection(id: 'c1', name: ' English B2 ').name, 'English B2');
    expect(() => VocabularyCollection(id: 'c', name: '  '), throwsArgumentError);
  });
}