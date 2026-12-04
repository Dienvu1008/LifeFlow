// P07 T2 (ADR-0108; dictionary-translation.md §2.2, p07-plan.md D4): looking a
// word up. A provider answers for a language, from a package on this device or
// from a service on the network. A router tries the person's providers in
// their order (the device first) and asks, for every one, what the text may do
// there (LF-INV-DICT-004): nothing is sent to a provider that is off, to a
// service without consent for Confidential text, or ever for Restricted text.
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'ai_engine.dart' show AiCancel;

/// What is looked up, and where the text was read.
class LookupQuery {
  LookupQuery({required String text, required this.language, this.sourceClass = DataClassification.personal})
      : text = text.trim() {
    if (this.text.isEmpty) throw ArgumentError.value(text, 'text', 'nothing to look up');
  }

  final String text;
  final LanguageCode language;

  /// The class of the text's source: a selection from a Confidential document is
  /// Confidential (the egress rule asks this).
  final DataClassification sourceClass;
}

/// One source of entries: a package on the device, or a service.
abstract interface class DictionaryProvider {
  /// Stable: `package:oewn`, `online:wordsapi`…
  String get id;

  /// What the person is told: "Open English WordNet".
  String get name;
  LookupSite get site;

  /// Whether it has anything to say about [language].
  bool serves(LanguageCode language);

  /// The entries for the text, none when it does not know it. Throws when it
  /// cannot answer (no connection, a bad key): the router goes on to the next.
  Future<List<LexicalEntry>> lookup(LookupQuery query);
}

/// What became of one provider in a lookup.
enum AttemptStatus {
  /// It answered with entries.
  answered,

  /// It was asked and does not know the text.
  noEntry,

  /// An online provider the person has not turned on: nothing was sent.
  off,

  /// The egress rule forbids it (Restricted text toward a service): nothing was sent.
  denied,

  /// The text is Confidential and the provider is a service: it waits for the
  /// person's consent for this request. Nothing was sent.
  needsConsent,

  /// It could not answer.
  failed,

  /// It has nothing for the language.
  notForLanguage,
}

class ProviderAttempt {
  const ProviderAttempt(this.providerId, this.status, {this.error});

  final String providerId;
  final AttemptStatus status;
  final String? error;
}

class LookupOutcome {
  const LookupOutcome({required this.entries, required this.attempts, this.answeredBy});

  final List<LexicalEntry> entries;
  final List<ProviderAttempt> attempts;

  /// The provider whose entries these are.
  final String? answeredBy;

  /// The providers that wait for the person's consent to this request.
  List<String> get waitingForConsent => [
        for (final a in attempts)
          if (a.status == AttemptStatus.needsConsent) a.providerId
      ];

  bool get found => entries.isNotEmpty;
}

/// Tries the providers in order and stops at the first that answers.
class DictionaryRouter {
  DictionaryRouter({required this.providers, this.enabledOnline = const {}});

  /// In the person's order.
  final List<DictionaryProvider> providers;

  /// The ids of the online providers the person turned on (off by default).
  final Set<String> enabledOnline;

  /// [consented]: the ids of the providers the person agreed to send this one
  /// request to (the consent sheet shows what would be sent).
  Future<LookupOutcome> lookup(LookupQuery query, {Set<String> consented = const {}}) async {
    final attempts = <ProviderAttempt>[];
    for (final p in providers) {
      if (!p.serves(query.language)) {
        attempts.add(ProviderAttempt(p.id, AttemptStatus.notForLanguage));
        continue;
      }
      final online = p.site == LookupSite.online;
      final on = !online || enabledOnline.contains(p.id);
      switch (lookupEgressOf(query.sourceClass, p.site, providerEnabled: on)) {
        case AiEgress.deny:
          attempts.add(ProviderAttempt(p.id, on ? AttemptStatus.denied : AttemptStatus.off));
          continue;
        case AiEgress.needsConsent when !consented.contains(p.id):
          attempts.add(ProviderAttempt(p.id, AttemptStatus.needsConsent));
          continue;
        case AiEgress.needsConsent:
        case AiEgress.allow:
          break;
      }
      try {
        final entries = await p.lookup(query);
        if (entries.isNotEmpty) {
          attempts.add(ProviderAttempt(p.id, AttemptStatus.answered));
          return LookupOutcome(entries: entries, attempts: attempts, answeredBy: p.id);
        }
        attempts.add(ProviderAttempt(p.id, AttemptStatus.noEntry));
      } on Object catch (e) {
        attempts.add(ProviderAttempt(p.id, AttemptStatus.failed, error: '$e'));
      }
    }
    return LookupOutcome(entries: const [], attempts: attempts);
  }
}

// ---- the packages on this device ---------------------------------------------

/// A dictionary package of the pinned list: what it is, where to get it and
/// how to know it is the right file.
class DictionaryPackageInfo {
  const DictionaryPackageInfo({
    required this.id,
    required this.name,
    required this.language,
    required this.fileName,
    required this.url,
    required this.sizeBytes,
    required this.sha256,
    required this.license,
    required this.attribution,
    required this.version,
  });

  final String id;
  final String name;
  final LanguageCode language;
  final String fileName;
  final String url;
  final int sizeBytes;
  final String sha256;

  /// "CC BY 4.0".
  final String license;

  /// The one-line notice shown with every entry.
  final String attribution;
  final String version;
}

class InstalledDictionary {
  const InstalledDictionary({
    required this.id,
    required this.name,
    required this.language,
    required this.path,
    required this.sizeBytes,
    required this.sha256,
    required this.license,
    required this.version,
  });

  final String id;
  final String name;
  final LanguageCode language;
  final String path;
  final int sizeBytes;
  final String sha256;
  final String license;
  final String version;
}

enum DictionaryFailureKind { unknownPackage, insecureUrl, busy, network, cancelled, hashMismatch, unreadable }

class DictionaryFailure implements Exception {
  const DictionaryFailure(this.kind, [this.detail]);

  final DictionaryFailureKind kind;
  final String? detail;

  @override
  String toString() => 'DictionaryFailure(${kind.name}${detail == null ? '' : ': $detail'})';
}

/// The dictionary packages of this device (not of a profile: one copy for
/// everyone), downloaded after the person agrees, never bundled.
abstract interface class DictionaryPackages {
  /// The pinned list.
  List<DictionaryPackageInfo> catalog();

  Future<List<InstalledDictionary>> installed();

  /// Downloads and checks the package [id]; kept only if its size and SHA-256
  /// are the pinned ones. A stopped download is resumed by the next try.
  Future<InstalledDictionary> download(String id, {void Function(int received, int total)? onProgress, AiCancel? cancel});

  Future<void> delete(String id);
}