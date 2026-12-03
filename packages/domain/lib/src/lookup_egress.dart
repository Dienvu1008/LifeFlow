// P07 T1 (ADR-0107; LF-INV-DICT-004, data-classification.md §2): what a lookup
// or a translation may send to a provider. The text to look up or translate
// takes the class of where it was read. It is the same matrix as the assistant's
// (`aiEgressOf`): on the device the request is about that text by its nature,
// so Confidential goes; on the network Confidential needs the person's consent
// for this one request, Restricted never goes, and a provider that is off gets
// nothing.
import 'ai.dart';
import 'data_classification.dart';

/// Where a provider runs.
enum LookupSite {
  /// A package or a model on this device.
  device,

  /// A service on the network, with the person's own key.
  online,
}

/// What text of [sourceClass] may do toward a provider at [site].
/// [providerEnabled]: the person turned that online provider on (off by default).
AiEgress lookupEgressOf(DataClassification sourceClass, LookupSite site, {required bool providerEnabled}) =>
    aiEgressOf(
      sourceClass,
      site == LookupSite.device ? AiEngineSite.device : AiEngineSite.cloud,
      AiEgressPolicy(cloudEnabled: providerEnabled, scopeIncludesConfidential: true),
    );

/// Whether the text may be sent: allowed, or needing consent and consented.
bool lookupMaySend(DataClassification sourceClass, LookupSite site, {required bool providerEnabled, required bool consented}) =>
    switch (lookupEgressOf(sourceClass, site, providerEnabled: providerEnabled)) {
      AiEgress.allow => true,
      AiEgress.needsConsent => consented,
      AiEgress.deny => false,
    };