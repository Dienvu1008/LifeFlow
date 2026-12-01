// P06h (ADR-0103): the languages the app offers, in the owner's order. Each
// is written in its own language, so a person who cannot read the current
// one can still find theirs.
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'l10n.dart';
import 'providers.dart';

/// One language of the picker: its ARB code and its own name.
class AppLanguage {
  const AppLanguage(this.code, this.name);
  final String code;
  final String name;
}

const appLanguages = <AppLanguage>[
  AppLanguage('en', 'English'),
  AppLanguage('fr', 'Français'),
  AppLanguage('de', 'Deutsch'),
  AppLanguage('zh', '中文（简体）'),
  AppLanguage('ja', '日本語'),
  AppLanguage('ko', '한국어'),
  AppLanguage('vi', 'Tiếng Việt'),
  AppLanguage('th', 'ไทย'),
  AppLanguage('es', 'Español'),
  AppLanguage('pt', 'Português'),
  AppLanguage('nb', 'Norsk bokmål'),
  AppLanguage('sv', 'Svenska'),
  AppLanguage('fi', 'Suomi'),
  AppLanguage('ru', 'Русский'),
];

/// The own name of the language [code] (null for the device's language).
String? languageNameOf(String? code) => appLanguages.where((l) => l.code == code).firstOrNull?.name;

/// Picks the supported locale for the device's [locales]: Norwegian (`no`,
/// `nn`) shows Bokmål, anything unknown shows English.
Locale resolveAppLocale(List<Locale>? locales, Iterable<Locale> supported) {
  final codes = {for (final s in supported) s.languageCode};
  for (final l in locales ?? const <Locale>[]) {
    final code = switch (l.languageCode) {
      'no' || 'nn' => 'nb',
      final c => c,
    };
    if (codes.contains(code)) return Locale(code);
  }
  return const Locale('en');
}

/// The language dialog, opened from Settings and from the options menu.
Future<void> showLanguagePicker(BuildContext context) => showDialog<void>(
      context: context,
      builder: (_) => const _LanguageDialog(),
    );

class _LanguageDialog extends ConsumerWidget {
  const _LanguageDialog();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = ref.watch(appLanguageProvider);
    Future<void> choose(String? code) async {
      await ref.read(appLanguageProvider.notifier).set(code);
      if (context.mounted) Navigator.of(context).pop();
    }

    Widget row(Key key, String title, String? subtitle, String? code) => ListTile(
          key: key,
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle),
          selected: current == code,
          trailing: current == code ? const Icon(Icons.check) : null,
          onTap: () => choose(code),
        );

    return AlertDialog(
      title: Text(l.languageChoose),
      contentPadding: const EdgeInsets.only(top: 12),
      content: SizedBox(
        width: 360,
        child: ListView(
          shrinkWrap: true,
          children: [
            row(const Key('lang-system'), l.languageSystem, l.languageSystemHint, null),
            for (final lang in appLanguages) row(Key('lang-${lang.code}'), lang.name, null, lang.code),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 8),
              child: Text(l.languageNote, style: Theme.of(context).textTheme.bodySmall),
            ),
          ],
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l.close))],
    );
  }
}