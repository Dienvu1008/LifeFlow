// P07 T1 (ADR-0107): language primitives shared by Dictionary, Translation and
// Vocabulary (dictionary-translation.md: they share only these).

/// A language by its ISO 639 code, as a lower-case primary subtag: `en`, `vi`,
/// `fil`. A region or script after it (`en-US`, `pt_BR`, `zh-Hant`) is dropped.
class LanguageCode {
  const LanguageCode._(this.value);

  /// Parses [text]; throws [FormatException] when it is not a language code.
  factory LanguageCode.parse(String text) {
    final primary = text.trim().toLowerCase().split(RegExp('[-_]')).first;
    if (!RegExp(r'^[a-z]{2,3}$').hasMatch(primary)) {
      throw FormatException('not a language code', text);
    }
    return LanguageCode._(primary);
  }

  /// [parse], or null when [text] is not a language code.
  static LanguageCode? tryParse(String? text) {
    if (text == null) return null;
    try {
      return LanguageCode.parse(text);
    } on FormatException {
      return null;
    }
  }

  static const en = LanguageCode._('en');
  static const vi = LanguageCode._('vi');

  final String value;

  @override
  bool operator ==(Object other) => other is LanguageCode && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// A direction of lookup or translation: from [source] to [target], which differ.
class LanguagePair {
  LanguagePair(this.source, this.target) {
    if (source == target) throw ArgumentError.value(target, 'target', 'must differ from the source language');
  }

  final LanguageCode source;
  final LanguageCode target;

  /// The other direction.
  LanguagePair get reversed => LanguagePair(target, source);

  /// `en>vi`: a stable key for a package or a setting.
  String get key => '${source.value}>${target.value}';

  @override
  bool operator ==(Object other) => other is LanguagePair && other.source == source && other.target == target;

  @override
  int get hashCode => Object.hash(source, target);

  @override
  String toString() => key;
}