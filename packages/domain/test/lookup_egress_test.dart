// P07 T1 (ADR-0107): a lookup or a translation obeys the same egress matrix as
// the assistant (LF-INV-DICT-004).
import 'package:domain/domain.dart';
import 'package:test/test.dart';

void main() {
  const conf = DataClassification.confidential;
  const pers = DataClassification.personal;
  const rest = DataClassification.restricted;

  test('on the device the text is the request, so Confidential goes; Restricted needs consent', () {
    expect(lookupEgressOf(pers, LookupSite.device, providerEnabled: true), AiEgress.allow);
    expect(lookupEgressOf(conf, LookupSite.device, providerEnabled: true), AiEgress.allow);
    expect(lookupEgressOf(rest, LookupSite.device, providerEnabled: true), AiEgress.needsConsent);
  });

  test('an online provider that is off gets nothing', () {
    for (final c in DataClassification.values) {
      expect(lookupEgressOf(c, LookupSite.online, providerEnabled: false), AiEgress.deny, reason: c.name);
    }
  });

  test('online, Personal goes, Confidential needs consent, Restricted never', () {
    expect(lookupEgressOf(pers, LookupSite.online, providerEnabled: true), AiEgress.allow);
    expect(lookupEgressOf(conf, LookupSite.online, providerEnabled: true), AiEgress.needsConsent);
    expect(lookupEgressOf(rest, LookupSite.online, providerEnabled: true), AiEgress.deny);
  });

  test('maySend folds consent in', () {
    expect(lookupMaySend(conf, LookupSite.online, providerEnabled: true, consented: false), isFalse);
    expect(lookupMaySend(conf, LookupSite.online, providerEnabled: true, consented: true), isTrue);
    expect(lookupMaySend(rest, LookupSite.online, providerEnabled: true, consented: true), isFalse);
    expect(lookupMaySend(conf, LookupSite.device, providerEnabled: false, consented: false), isTrue);
  });
}