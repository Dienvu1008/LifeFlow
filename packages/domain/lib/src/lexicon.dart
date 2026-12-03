// P07 T1 (ADR-0107; dictionary-translation.md §2, §3): what a dictionary entry
// is, and what a translation is. They are two models. An entry always names
// its source and license (LF-INV-DICT-002); a translation is machine text and
// can never become an entry (LF-INV-DICT-003).
import 'package:foundation/foundation.dart';

/// Where a piece of text comes from.
enum SourceKind {
  /// A published dataset with a license (a dictionary package).
  dataset,

  /// A machine: a translation engine or an AI model. Never dictionary data.
  machine,
}

/// The origin of a lexical entry, kept with it so that every place that shows
/// it can show where it is from (attribution is a duty of the licenses).
class LexicalSource {
  LexicalSource({
    required this.name,
    required this.license,
    required this.attribution,
    this.kind = SourceKind.dataset,
    this.version,
    this.url,
  }) {
    for (final (field, value) in [('name', name), ('license', license), ('attribution', attribution)]) {
      if (value.trim().isEmpty) throw ArgumentError.value(value, field, 'a source must say its $field');
    }
  }

  /// "Open English WordNet".
  final String name;

  /// "CC BY 4.0".
  final String license;

  /// The notice the license asks for, shown with the data.
  final String attribution;
  final SourceKind kind;
  final String? version;
  final String? url;

  /// One line for under a definition: "Open English WordNet · CC BY 4.0".
  String get line => '$name · $license';
}

class Pronunciation {
  Pronunciation({this.ipa, this.arpabet, this.variant}) {
    if ((ipa ?? '').trim().isEmpty && (arpabet ?? '').trim().isEmpty) {
      throw ArgumentError('a pronunciation needs an IPA or an ARPAbet transcription');
    }
  }

  final String? ipa;
  final String? arpabet;

  /// `us`, `uk`…
  final String? variant;
}

class Sense {
  Sense({required this.definition, this.examples = const [], this.synonyms = const []}) {
    if (definition.trim().isEmpty) throw ArgumentError.value(definition, 'definition', 'a sense needs a definition');
  }

  final String definition;
  final List<String> examples;
  final List<String> synonyms;
}

/// What a dictionary says about one headword in one language: read-mostly data
/// from a provider, never edited by the person and never made by a machine.
class LexicalEntry {
  LexicalEntry({
    required this.headword,
    required this.language,
    required this.senses,
    required this.source,
    this.partOfSpeech,
    this.pronunciations = const [],
  }) {
    if (headword.trim().isEmpty) throw ArgumentError.value(headword, 'headword', 'must not be empty');
    if (senses.isEmpty) throw ArgumentError.value(senses, 'senses', 'an entry needs at least one sense');
    // LF-INV-DICT-003: a machine's text is shown as such, never as an entry.
    if (source.kind == SourceKind.machine) {
      throw ArgumentError.value(source.name, 'source', 'machine text is not dictionary data');
    }
  }

  final String headword;
  final LanguageCode language;
  final List<Sense> senses;
  final LexicalSource source;
  final String? partOfSpeech;
  final List<Pronunciation> pronunciations;
}

/// The provider's identity of an entry, for a saved word to point at: the
/// package, the language and the headword. Not an id of the person's data.
class LexicalRef {
  const LexicalRef({required this.source, required this.language, required this.headword});

  final String source;
  final LanguageCode language;
  final String headword;

  @override
  bool operator ==(Object other) =>
      other is LexicalRef && other.source == source && other.language == language && other.headword == headword;

  @override
  int get hashCode => Object.hash(source, language, headword);
}

/// Where a translation was made.
enum TranslationSite {
  /// A model or a program on this device.
  device,

  /// A service on the network, with the person's own key.
  online,
}

/// The text a machine made from another text. It is never authoritative and it
/// keeps what made it, so that a screen can say so (LF-INV-DICT-003).
class TranslationResult {
  TranslationResult({
    required this.sourceText,
    required this.pair,
    required this.targetText,
    required this.provider,
    required this.site,
  }) {
    if (provider.trim().isEmpty) throw ArgumentError.value(provider, 'provider', 'a translation names what made it');
  }

  final String sourceText;
  final LanguagePair pair;
  final String targetText;

  /// "opus-mt", "google-translate-v2", "qwen3.5-2b"…
  final String provider;
  final TranslationSite site;

  /// Always false: a translation is not a dictionary's word.
  bool get isAuthoritative => false;

}