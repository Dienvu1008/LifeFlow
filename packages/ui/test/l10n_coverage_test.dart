// P06h (ADR-0103): every translation file is complete and well formed, the
// generated localizations offer all 14 languages, and the checker catches the
// mistakes it exists for.
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/l10n/app_localizations.dart' show AppLocalizations, lookupAppLocalizations;
import 'package:ui/ui.dart' show appLanguages, resolveAppLocale;
import '../../../tools/l10n/arb_check.dart';

const codes = ['fr', 'de', 'zh', 'ja', 'ko', 'vi', 'th', 'es', 'pt', 'nb', 'sv', 'fi', 'ru'];

void main() {
  final template = readArb('lib/l10n/app_en.arb');

  test('the picker offers the 14 languages the app supports, in the owner\'s order', () {
    expect([for (final l in appLanguages) l.code], ['en', 'fr', 'de', 'zh', 'ja', 'ko', 'vi', 'th', 'es', 'pt', 'nb', 'sv', 'fi', 'ru']);
    expect({for (final l in AppLocalizations.supportedLocales) l.languageCode}, {for (final l in appLanguages) l.code});
    expect({for (final l in appLanguages) l.name}.length, 14);
  });

  for (final code in codes) {
    test('$code: the translation has every key, its placeholders and no stray text', () {
      final file = File('lib/l10n/app_$code.arb');
      expect(file.existsSync(), isTrue);
      expect(checkTranslation(template: template, translation: readArb(file.path), locale: code), isEmpty);
    });

    test('$code: the generated localizations load and format a message with arguments', () {
      final l = lookupAppLocalizations(Locale(code));
      expect(l.settings, isNotEmpty);
      expect(l.apTextSizeValue(120), contains('120'));
      expect(l.ttsNoVoiceFor('XYZ'), contains('XYZ'));
      expect({l.ttsLanguage('vi'), l.ttsLanguage('en'), l.ttsLanguage('other')}.length, 3, reason: 'every branch of the select');
      expect(l.languageNote, isNotEmpty);
    });
  }

  test('the checker names a missing key, an extra key, a lost placeholder, a lost plural form and a lost fixed word', () {
    final base = {
      '@@locale': 'en',
      'hello': 'Hello {name}',
      '@hello': {'placeholders': {'name': {'type': 'String'}}},
      'app': 'LifeFlow notes',
      'count': '{n, plural, one{1 task} other{{n} tasks}}',
      '@count': {'placeholders': {'n': {'type': 'int'}}},
    };
    Map<String, Object?> tr(Map<String, Object?> m) => {'@@locale': 'de', ...m};
    final ok = tr({'hello': 'Hallo {name}', 'app': 'LifeFlow Notizen', 'count': '{n, plural, one{1 Aufgabe} other{{n} Aufgaben}}'});
    expect(checkTranslation(template: base, translation: ok, locale: 'de'), isEmpty);
    List<String> bad(Map<String, Object?> m) => checkTranslation(template: base, translation: tr(m), locale: 'de');
    expect(bad({...ok}..remove('app')), isNotEmpty, reason: 'missing key');
    expect(bad({...ok, 'extra': 'x'}), isNotEmpty, reason: 'extra key');
    expect(bad({...ok, 'hello': 'Hallo'}), isNotEmpty, reason: 'lost placeholder');
    expect(bad({...ok, 'hello': 'Hallo {nom}'}), isNotEmpty, reason: 'renamed placeholder');
    expect(bad({...ok, 'count': '{n, plural, one{1 Aufgabe}}'}), isNotEmpty, reason: 'no other form');
    expect(bad({...ok, 'app': 'Notizen'}), isNotEmpty, reason: 'LifeFlow lost');
    expect(checkTranslation(template: base, translation: {...ok, '@@locale': 'fr'}, locale: 'de'), isNotEmpty, reason: 'wrong locale');
    expect(checkTranslation(template: base, translation: {...ok, '@hello': {}}, locale: 'de'), isNotEmpty, reason: 'metadata');
  });

  test('the argument parser reads names, plurals, selects and nesting', () {
    expect(argumentsOf('Hello {name}'), {'name'});
    expect(argumentsOf('{n, plural, one{1 task} other{{n} tasks}}'), {'n'});
    expect(argumentsOf('{k, select, a{{x} one} other{two}}'), {'k', 'x'});
    expect(argumentsOf('plain'), isEmpty);
    expect(argumentsOf('broken {name'), isNull, reason: 'an open brace');
  });

  test('a device language picks its supported language: Norwegian is Bokmål, unknown is English', () {
    final supported = AppLocalizations.supportedLocales;
    Locale r(List<Locale>? l) => resolveAppLocale(l, supported);
    expect(r([const Locale('de', 'AT')]), const Locale('de'));
    expect(r([const Locale('no')]), const Locale('nb'));
    expect(r([const Locale('nn', 'NO')]), const Locale('nb'));
    expect(r([const Locale('nb', 'NO')]), const Locale('nb'));
    expect(r([const Locale('xx'), const Locale('ja')]), const Locale('ja'), reason: 'the next preferred one');
    expect(r([const Locale('xx')]), const Locale('en'));
    expect(r(null), const Locale('en'));
    expect(r([]), const Locale('en'));
  });
}