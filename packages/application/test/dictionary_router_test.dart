// P07 T2 (ADR-0108; D4, LF-INV-DICT-004): the router asks the person's providers
// in their order and sends nothing the egress rule forbids: not to an online
// provider that is off, not Confidential text without consent, never Restricted
// text to a service. Another provider can be swapped in without a change here.
import 'package:application/application.dart';
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:test/test.dart';

LexicalSource src(String n) => LexicalSource(name: n, license: 'CC BY 4.0', attribution: n);

LexicalEntry entry(String word, String from) =>
    LexicalEntry(headword: word, language: LanguageCode.en, senses: [Sense(definition: 'a $word')], source: src(from));

class Fake implements DictionaryProvider {
  Fake(this.id, this.site, {this.words = const {}, this.fails = false, this.languages = const {'en'}});
  @override
  final String id;
  @override
  final LookupSite site;
  final Map<String, String> words;
  final bool fails;
  final Set<String> languages;
  final asked = <String>[];
  @override
  String get name => id;
  @override
  bool serves(LanguageCode language) => languages.contains(language.value);
  @override
  Future<List<LexicalEntry>> lookup(LookupQuery query) async {
    asked.add(query.text);
    if (fails) throw StateError('no connection');
    final hit = words[query.text];
    return hit == null ? const [] : [entry(query.text, id)];
  }
}

LookupQuery q(String text, [DataClassification c = DataClassification.personal, LanguageCode l = LanguageCode.en]) =>
    LookupQuery(text: text, language: l, sourceClass: c);

void main() {
  const conf = DataClassification.confidential;
  const rest = DataClassification.restricted;
  final statuses = (LookupOutcome o) => [for (final a in o.attempts) (a.providerId, a.status)];

  test('the first provider that answers wins; the others are not asked', () async {
    final pkg = Fake('package:oewn', LookupSite.device, words: {'bank': 'x'});
    final web = Fake('online:web', LookupSite.online, words: {'bank': 'x'});
    final r = DictionaryRouter(providers: [pkg, web], enabledOnline: {'online:web'});
    final o = await r.lookup(q('bank'));
    expect(o.found, isTrue);
    expect(o.answeredBy, 'package:oewn');
    expect(o.entries.single.source.name, 'package:oewn');
    expect(web.asked, isEmpty);
    expect(statuses(o), [('package:oewn', AttemptStatus.answered)]);
  });

  test('a word the package does not know goes to the next provider the person allowed', () async {
    final pkg = Fake('package:oewn', LookupSite.device);
    final web = Fake('online:web', LookupSite.online, words: {'blorp': 'x'});
    final o = await DictionaryRouter(providers: [pkg, web], enabledOnline: {'online:web'}).lookup(q('blorp'));
    expect(o.answeredBy, 'online:web');
    expect(statuses(o), [('package:oewn', AttemptStatus.noEntry), ('online:web', AttemptStatus.answered)]);
  });

  test('an online provider that is off gets nothing, whatever the text', () async {
    final pkg = Fake('package:oewn', LookupSite.device);
    final web = Fake('online:web', LookupSite.online, words: {'blorp': 'x'});
    for (final c in DataClassification.values) {
      final o = await DictionaryRouter(providers: [pkg, web]).lookup(q('blorp', c), consented: {'online:web', 'package:oewn'});
      expect(o.found, isFalse, reason: c.name);
      expect(o.attempts.last.status, AttemptStatus.off, reason: c.name);
    }
    expect(web.asked, isEmpty);
  });

  test('Confidential text waits for consent before it goes to a service, and goes with it', () async {
    final web = Fake('online:web', LookupSite.online, words: {'tax': 'x'});
    final r = DictionaryRouter(providers: [web], enabledOnline: {'online:web'});
    final waiting = await r.lookup(q('tax', conf));
    expect(waiting.found, isFalse);
    expect(waiting.waitingForConsent, ['online:web']);
    expect(web.asked, isEmpty, reason: 'nothing sent before the person agrees');
    final agreed = await r.lookup(q('tax', conf), consented: {'online:web'});
    expect(agreed.answeredBy, 'online:web');
    expect(web.asked, ['tax']);
    expect(agreed.waitingForConsent, isEmpty);
  });

  test('a consent is for the provider named: another provider is not covered by it', () async {
    final a = Fake('online:a', LookupSite.online, words: {'tax': 'x'});
    final b = Fake('online:b', LookupSite.online, words: {'tax': 'x'});
    final o = await DictionaryRouter(providers: [a, b], enabledOnline: {'online:a', 'online:b'}).lookup(q('tax', conf), consented: {'online:b'});
    expect(o.answeredBy, 'online:b');
    expect(a.asked, isEmpty);
    expect(statuses(o), [('online:a', AttemptStatus.needsConsent), ('online:b', AttemptStatus.answered)]);
  });

  test('Restricted text never goes to a service, consented or not; on the device it needs consent', () async {
    final web = Fake('online:web', LookupSite.online, words: {'dose': 'x'});
    final pkg = Fake('package:oewn', LookupSite.device, words: {'dose': 'x'});
    final r = DictionaryRouter(providers: [web, pkg], enabledOnline: {'online:web'});
    final o = await r.lookup(q('dose', rest), consented: {'online:web'});
    expect(web.asked, isEmpty);
    expect(statuses(o), [('online:web', AttemptStatus.denied), ('package:oewn', AttemptStatus.needsConsent)]);
    final onDevice = await r.lookup(q('dose', rest), consented: {'package:oewn'});
    expect(onDevice.answeredBy, 'package:oewn');
    expect(web.asked, isEmpty);
  });

  test('on the device Confidential text goes at once: the lookup is about it', () async {
    final pkg = Fake('package:oewn', LookupSite.device, words: {'tax': 'x'});
    final o = await DictionaryRouter(providers: [pkg]).lookup(q('tax', conf));
    expect(o.answeredBy, 'package:oewn');
  });

  test('a provider that fails is recorded and the next one answers', () async {
    final web = Fake('online:web', LookupSite.online, fails: true);
    final pkg = Fake('package:oewn', LookupSite.device, words: {'bank': 'x'});
    final o = await DictionaryRouter(providers: [web, pkg], enabledOnline: {'online:web'}).lookup(q('bank'));
    expect(o.answeredBy, 'package:oewn');
    expect(o.attempts.first.status, AttemptStatus.failed);
    expect(o.attempts.first.error, contains('no connection'));
  });

  test('a provider for another language is skipped and not asked', () async {
    final vi = Fake('package:vi', LookupSite.device, words: {'bank': 'x'}, languages: {'vi'});
    final en = Fake('package:oewn', LookupSite.device, words: {'bank': 'x'});
    final o = await DictionaryRouter(providers: [vi, en]).lookup(q('bank'));
    expect(vi.asked, isEmpty);
    expect(statuses(o), [('package:vi', AttemptStatus.notForLanguage), ('package:oewn', AttemptStatus.answered)]);
  });

  test('nothing known anywhere: no entries and every attempt told', () async {
    final o = await DictionaryRouter(providers: [Fake('package:oewn', LookupSite.device)]).lookup(q('zzz'));
    expect(o.found, isFalse);
    expect(o.answeredBy, isNull);
    expect(o.attempts.single.status, AttemptStatus.noEntry);
    expect((await DictionaryRouter(providers: const []).lookup(q('zzz'))).attempts, isEmpty);
  });

  test('the person\'s order is the order: a service listed first is asked first', () async {
    final web = Fake('online:web', LookupSite.online, words: {'bank': 'x'});
    final pkg = Fake('package:oewn', LookupSite.device, words: {'bank': 'x'});
    final o = await DictionaryRouter(providers: [web, pkg], enabledOnline: {'online:web'}).lookup(q('bank'));
    expect(o.answeredBy, 'online:web');
    expect(pkg.asked, isEmpty);
  });

  test('an empty text is no query', () {
    expect(() => LookupQuery(text: '  ', language: LanguageCode.en), throwsArgumentError);
    expect(LookupQuery(text: ' bank ', language: LanguageCode.en).text, 'bank');
  });
}