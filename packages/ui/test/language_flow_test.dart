// P06h (ADR-0103): changing the app's language.
//   picker     System language and the 14 languages, the current one marked
//   effect     the choice changes the app at once and is kept on the device
//   system     follows the device's language; Norwegian is Bokmål; unknown is English
//   entries    the Settings row and the options menu of every screen
//   fit        long words in a narrow window with large text do not overflow
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' show FlutterQuillLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart' show ProviderContainer;
import 'package:flutter_test/flutter_test.dart';
import 'package:foundation/foundation.dart';
import 'package:ui/src/l10n/app_localizations.dart';
import 'package:ui/src/providers.dart';
import 'package:ui/src/router.dart' show QuillLocalizationsFallback;
import 'package:ui/src/schedule_text.dart';
import 'fake_world.dart';

FakeWorld world({String? language}) {
  final w = FakeWorld(tasks: {'A': []}, profiles: [profile('A', 'Dien')], activeId: 'A');
  w.appLanguageValue = language;
  return w;
}

AppLocalizations of(String code) => lookupAppLocalizations(Locale(code));

Future<void> pumpApp(WidgetTester tester, FakeWorld w,
    {String route = '/overview', String? initial, Size size = const Size(1000, 1200), double textScale = 1}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  addTearDown(w.dispose);
  await tester.pumpWidget(appWith(w, extra: [
    initialRouteProvider.overrideWithValue(route),
    initialLanguageProvider.overrideWithValue(initial),
  ]));
  await tester.pumpAndSettle();
}

Future<void> openPicker(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('settings-language')));
  await tester.pumpAndSettle();
}

Finder title(String text) => find.descendant(of: find.byType(AppBar), matching: find.text(text));

void main() {
  testWidgets('the picker offers System language and the 14 languages and marks the one in use', (tester) async {
    await pumpApp(tester, world(), route: '/settings');
    expect(find.byKey(const Key('settings-language')), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('settings-language')), matching: find.text('System language')), findsOneWidget);
    await openPicker(tester);
    expect(find.byKey(const Key('lang-system')), findsOneWidget);
    for (final code in ['en', 'fr', 'de', 'zh', 'ja', 'ko', 'vi', 'th', 'es', 'pt', 'nb', 'sv', 'fi', 'ru']) {
      await tester.ensureVisible(find.byKey(Key('lang-$code')));
      expect(find.byKey(Key('lang-$code')), findsOneWidget, reason: code);
    }
    for (final name in ['English', 'Français', 'Deutsch', '中文（简体）', '日本語', '한국어', 'Tiếng Việt', 'ไทย', 'Español', 'Português', 'Norsk bokmål', 'Svenska', 'Suomi', 'Русский']) {
      expect(find.text(name), findsOneWidget, reason: name);
    }
    expect(find.text(of('en').languageNote), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('lang-system')), matching: find.byIcon(Icons.check)), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget, reason: 'only the current one');
  });

  testWidgets('choosing German changes the app at once, is saved, and shows in the Settings row', (tester) async {
    final w = world();
    await pumpApp(tester, w, route: '/settings');
    expect(title('Settings'), findsOneWidget);
    await openPicker(tester);
    await tester.ensureVisible(find.byKey(const Key('lang-de')));
    await tester.tap(find.byKey(const Key('lang-de')));
    await tester.pumpAndSettle();
    expect(w.calls, contains('settings.language:de'));
    expect(w.appLanguageValue, 'de');
    expect(find.byKey(const Key('lang-de')), findsNothing, reason: 'the dialog closed');
    expect(title(of('de').settings), findsOneWidget);
    expect(title('Settings'), findsNothing);
    expect(find.descendant(of: find.byKey(const Key('settings-language')), matching: find.text('Deutsch')), findsOneWidget);
    expect(find.text(of('de').appearance), findsOneWidget);
    // Back to the device's language.
    await openPicker(tester);
    expect(find.descendant(of: find.byKey(const Key('lang-de')), matching: find.byIcon(Icons.check)), findsOneWidget);
    await tester.tap(find.byKey(const Key('lang-system')));
    await tester.pumpAndSettle();
    expect(w.calls, contains('settings.language:system'));
    expect(w.appLanguageValue, isNull);
    expect(title('Settings'), findsOneWidget);
  });

  testWidgets('the saved language is used when the app starts, and a stored one is read when none was primed', (tester) async {
    await pumpApp(tester, world(language: 'ru'), route: '/settings', initial: 'ru');
    expect(title(of('ru').settings), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, world(language: 'ja'), route: '/settings');
    expect(title(of('ja').settings), findsOneWidget, reason: 'read from the settings service');
  });

  testWidgets('System language follows the device: Norwegian shows Bokmål, an unknown language shows English', (tester) async {
    Future<void> with_(List<Locale> device, String expected) async {
      tester.platformDispatcher.localesTestValue = device;
      await pumpApp(tester, world(), route: '/settings');
      expect(title(of(expected).settings), findsOneWidget, reason: '$device');
      await tester.pumpWidget(const SizedBox());
    }

    await with_([const Locale('fr', 'FR')], 'fr');
    await with_([const Locale('no', 'NO')], 'nb');
    await with_([const Locale('nn', 'NO')], 'nb');
    await with_([const Locale('xx')], 'en');
    await with_([const Locale('xx'), const Locale('sv')], 'sv');
  });

  testWidgets('a chosen language wins over the device language', (tester) async {
    tester.platformDispatcher.localesTestValue = [const Locale('fr', 'FR')];
    await pumpApp(tester, world(language: 'fi'), route: '/settings', initial: 'fi');
    expect(title(of('fi').settings), findsOneWidget);
  });

  testWidgets('every screen has Language in its options menu, after Search, and it opens the same picker', (tester) async {
    final w = world();
    await pumpApp(tester, w);
    await tester.tap(find.byKey(const Key('screen-options')).hitTestable().first);
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('options-search')), findsOneWidget);
    expect(find.byKey(const Key('options-language')), findsOneWidget);
    expect(tester.getTopLeft(find.byKey(const Key('options-language'))).dy, greaterThan(tester.getTopLeft(find.byKey(const Key('options-search'))).dy));
    await tester.tap(find.byKey(const Key('options-language')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('lang-ja')));
    await tester.tap(find.byKey(const Key('lang-ja')));
    await tester.pumpAndSettle();
    expect(w.calls, contains('settings.language:ja'));
    // The menu entry is in the new language, on another screen too.
    await tester.tap(find.byKey(const Key('screen-options')).hitTestable().first);
    await tester.pumpAndSettle();
    expect(find.descendant(of: find.byKey(const Key('options-language')), matching: find.text(of('ja').language)), findsOneWidget);
    expect(find.descendant(of: find.byKey(const Key('options-search')), matching: find.text(of('ja').search)), findsOneWidget);
  });

  testWidgets('the Documents screen opens in every language (the editor has its own strings)', (tester) async {
    for (final code in ['th', 'ja', 'zh', 'ko', 'ru', 'fi', 'nb']) {
      final w = world(language: code);
      await pumpApp(tester, w, route: '/documents', initial: code);
      expect(tester.takeException(), isNull, reason: code);
      expect(find.byType(Scaffold), findsWidgets, reason: code);
      await tester.pumpWidget(const SizedBox());
    }
  });

  test('the editor has strings in every language of the app: its own, or English where it has none', () async {
    const d = QuillLocalizationsFallback();
    for (final code in ['en', 'fr', 'de', 'zh', 'ja', 'ko', 'vi', 'th', 'es', 'pt', 'nb', 'sv', 'fi', 'ru']) {
      expect(d.isSupported(Locale(code)), isTrue, reason: code);
      expect(await d.load(Locale(code)), isA<FlutterQuillLocalizations>(), reason: code);
    }
  });

  test('the stored language is there from the first read (primed), before the settings are read again', () async {
    final w = world(language: 'ru');
    final c = ProviderContainer(overrides: [settingsServiceProvider.overrideWithValue(w), initialLanguageProvider.overrideWithValue('ru')]);
    addTearDown(c.dispose);
    expect(c.read(appLanguageProvider), 'ru', reason: 'no flash of the wrong language');
    final n = ProviderContainer(overrides: [settingsServiceProvider.overrideWithValue(world())]);
    addTearDown(n.dispose);
    expect(n.read(appLanguageProvider), isNull);
    await n.read(appLanguageProvider.notifier).set('sv');
    expect(n.read(appLanguageProvider), 'sv');
    await Future<void>.delayed(Duration.zero);
    expect(n.read(appLanguageProvider), 'sv', reason: 'the read that was started first does not undo the choice');
  });

  testWidgets('weekday names follow the language', (tester) async {
    final mon = Weekday.values.first;
    await pumpApp(tester, world(language: 'de'), route: '/settings', initial: 'de');
    expect(weekdayShort(mon), isNot('Mon'));
    expect(weekdayLong(mon), 'Montag');
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, world(language: 'fr'), route: '/settings', initial: 'fr');
    expect(weekdayLong(mon), 'lundi');
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, world(), route: '/settings', initial: 'en');
    expect(weekdayLong(mon), 'Monday');
  });

  for (final code in ['de', 'ru', 'fi', 'sv']) {
    testWidgets('$code: large text in a narrow window does not overflow in Settings and the picker', (tester) async {
      await pumpApp(tester, world(language: code), route: '/settings', initial: code, size: const Size(360, 740), textScale: 1.6);
      expect(tester.takeException(), isNull);
      await openPicker(tester);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byKey(const Key('lang-system')));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}