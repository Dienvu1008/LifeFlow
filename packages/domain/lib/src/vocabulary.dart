// P07 T1 (ADR-0107; vocabulary-learning.md §2, §4): the person's saved words.
// A saved word owns its text, its sentence, its note and its progress; it only
// *points* at a dictionary entry and keeps a copy of what it needs to be read
// without the package, so a package updated or removed changes nothing of it
// (LF-INV-VOCAB-002). Looking a word up saves nothing: a word is saved by an
// explicit act (LF-INV-VOCAB-001).
import 'package:foundation/foundation.dart';
import 'data_classification.dart';
import 'lexicon.dart';

/// A named set of saved words ("English B2", "Guitar terms").
class VocabularyCollection {
  VocabularyCollection({required this.id, required String name}) : name = name.trim() {
    if (this.name.isEmpty) throw ArgumentError.value(name, 'name', 'a collection needs a name');
  }

  final String id;
  final String name;
}

/// What a saved word keeps of the entry it was saved from, so that it can be
/// read when the package is gone.
class LexicalSnapshot {
  LexicalSnapshot({required this.ref, required this.definition, required this.source}) {
    if (definition.trim().isEmpty) throw ArgumentError.value(definition, 'definition', 'must not be empty');
  }

  /// The entry it came from.
  final LexicalRef ref;

  /// The sense the person chose.
  final String definition;
  final LexicalSource source;
}

/// A word or phrase the person chose to keep. [meaning] is the person's own
/// words (or a translation they accepted and may edit), never dictionary data.
class SavedVocabulary {
  SavedVocabulary({
    required this.id,
    required String text,
    required this.language,
    required this.savedOn,
    this.captureContext,
    this.contextClass,
    this.snapshot,
    this.meaning,
    this.note,
    this.collectionIds = const {},
  }) : text = text.trim() {
    if (this.text.isEmpty) throw ArgumentError.value(text, 'text', 'a saved word needs its text');
    if (captureContext != null && captureContext!.trim().isEmpty) {
      throw ArgumentError.value(captureContext, 'captureContext', 'null, or a sentence');
    }
    if (captureContext != null && contextClass == null) {
      throw ArgumentError('a captured sentence says the class of where it was read');
    }
  }

  final String id;
  final String text;
  final LanguageCode language;
  final LocalDate savedOn;

  /// The sentence it was read in.
  final String? captureContext;

  /// The class of the document or file the sentence is from.
  final DataClassification? contextClass;
  final LexicalSnapshot? snapshot;
  final String? meaning;
  final String? note;
  final Set<String> collectionIds;

  /// The class of this saved word: Personal, or the class of the sentence it
  /// holds when that is more sensitive (the class follows the source).
  DataClassification get classification => vocabularyClassOf(contextClass);
}

/// What a saved word is, given the class of where its sentence was read: typed
/// by hand (no source) is Personal; a sentence from a Confidential document
/// makes the word Confidential. Never below Personal.
DataClassification vocabularyClassOf(DataClassification? sourceClass) => switch (sourceClass) {
      null || DataClassification.public || DataClassification.personal => DataClassification.personal,
      DataClassification.confidential => DataClassification.confidential,
      DataClassification.restricted => DataClassification.restricted,
    };

/// Whether the sentence a word was read in may be kept with it. A sentence
/// from a Restricted source is not kept (the word would become Restricted and
/// would never sync); the word itself may still be saved.
bool captureContextAllowed(DataClassification? sourceClass) => sourceClass != DataClassification.restricted;