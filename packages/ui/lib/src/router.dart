import 'package:application/application.dart' show AppearanceSettings, ThemePreference;
import 'package:flutter/foundation.dart' show LicenseEntryWithLineBreaks, LicenseRegistry;
import 'package:sketch_flutter/sketch_flutter.dart' show registerSketchFontLicenses;
import 'package:flutter/services.dart' show rootBundle;
import 'assistant/assistant_settings.dart';
import 'assistant/chat_view.dart' show AssistantScreen;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_quill/flutter_quill.dart' show FlutterQuillLocalizations;

import 'documents/documents_screen.dart';
import 'documents/sketch_localizations.dart' show sketchLocalizationsDelegate;
import 'widgets/day_colours.dart';

import 'l10n.dart';
import 'languages.dart' show resolveAppLocale;
import 'package:intl/intl.dart' show Intl;
import 'theme/lifeflow_theme.dart';

import 'providers.dart';
import 'screens/calendar_screen.dart';
import 'screens/focus_page.dart';
import 'screens/focus_stats.dart';
import 'screens/goals_screen.dart';
import 'screens/profiles_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/shelf_screens.dart';
import 'screens/spaces_ui.dart';
import 'screens/sync_screen.dart';
import 'screens/tasks_screen.dart';
import 'paintings.dart';
import 'nav_arrange.dart' show showNavArrange;
import 'nav_layout.dart' show navBranchesOf, navLayoutProvider;
import 'shell.dart';
import 'workspace/workspace_session.dart';

/// One route table for every layout class (ui-ux-architecture.md §3). The
/// shell (drawer vs rail) differs; the routes do not.
/// P03 UX U6 (ADR-0050): Overview, Timeline, Calendar, Habits, Goals,
/// Settings, then Profiles (reached from the profile in the drawer or rail).
/// Anything else (for example "/" or an OS-delivered link such as an OAuth
/// callback) goes to the Overview, so the app never replaces itself with a
/// "Page Not Found" screen. The old "/tasks" (P01–P03 links and the shell's
/// first location until U6) is the Overview.
const _knownRoots = ['/overview', '/timeline', '/calendar', '/documents', '/assistant', '/habits', '/goals', '/focus', '/archive', '/trash', '/settings', '/profiles'];

String? _redirectUnknown(GoRouterState state) {
  final path = state.uri.path;
  final known = _knownRoots.any((root) => path == root || path.startsWith('$root/'));
  return known ? null : '/overview';
}
/// The shell's screens, one per branch, in the destinations' order. WS2
/// (ADR-0124): a pane of the workspace makes its own copy of one.
const shellScreens = <(String, Widget)>[
  ('/overview', OverviewScreen()),
  ('/timeline', TimelineScreen()),
  ('/calendar', CalendarScreen()),
  ('/documents', DocumentsScreen()),
  ('/assistant', AssistantScreen()),
  ('/habits', HabitsScreen()),
  ('/goals', GoalsScreen()),
  ('/focus', FocusStatsScreen()),
  ('/archive', ArchiveScreen()),
  ('/trash', TrashScreen()),
  ('/settings', SettingsScreen()),
  ('/profiles', ProfilesScreen()),
];

GoRouter createRouter({String initialLocation = '/overview'}) => GoRouter(
      initialLocation: initialLocation,
      redirect: (context, state) => _redirectUnknown(state),
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, shell) => Consumer(
            // WS3 (ADR-0125): the workspace's layout kept, and its keys.
            builder: (context, ref, _) => WorkspaceSession(
              screens: shellScreens.length,
              screenLabel: screenLabelOf,
              child: AdaptiveScaffold(
              selectedIndex: shell.currentIndex,
              // UX26 (ADR-0142): the navigation as arranged on this device.
              branches: navBranchesOf(ref.watch(navLayoutProvider)),
              onArrange: () => showNavArrange(context),
              onSelected: (i) =>
                  shell.goBranch(i, initialLocation: i == shell.currentIndex),
              notice: ref.watch(storageNoticeProvider),
              profile: ref.watch(activeProfileProvider).valueOrNull,
              // AUTH4 (ADR-0114): a painting of Ninh Binh, new at each start.
              painting: ref.watch(headerPaintingProvider),
              // P04 T5 (D9): the sync status under the profile.
              syncLine: syncLineOf(context, ref.watch(syncStatusProvider).valueOrNull),
              // P04b T13: shared spaces.
              drawerSpaces: ref.watch(spaceServiceProvider) == null ? null : (close) => DrawerSpaces(onDone: close),
              railSpaces: ref.watch(spaceServiceProvider) == null ? null : const RailSpaces(),
              spaceBar: const SpaceBar(),
              // P03 T6b (D1, D4): the focus bar on every screen, and the
              // question about a session found at start.
              focusBar: const FocusBar(),
              // WS1 (ADR-0123): the workspace on wide windows (on unless turned off).
              workspace: ref.watch(appearanceProvider).valueOrNull?.workspace ?? true,
              // WS2 (ADR-0124): a pane's own copy of a screen.
              screenOf: (branch) => shellScreens[branch].$2,
              body: FocusLaunchPrompt(child: shell),
              ),
            ),
          ),
          branches: [
            for (final (path, screen) in shellScreens)
              StatefulShellBranch(routes: [
                GoRoute(
                  path: path,
                  builder: (context, state) => screen,
                  // P04 T5: Settings → Sync.
                  routes: path == '/settings'
                      ? [
                          GoRoute(path: 'sync', builder: (context, state) => const SyncScreen()),
                          // P06 T7: Settings → Assistant.
                          GoRoute(path: 'assistant', builder: (context, state) => const AssistantSettingsScreen()),
                        ]
                      : const [],
                ),
              ]),
          ],
        ),
      ],
    );
final routerProvider = Provider<GoRouter>((ref) {
  final router = createRouter(initialLocation: ref.watch(initialRouteProvider));
  ref.onDispose(router.dispose);
  return router;
});

/// P06h (ADR-0103): the editor's strings (flutter_quill) come in fewer
/// languages than the app (no Norwegian Bokmål, for one). Where the editor
/// has none, it shows English instead of failing.
class QuillLocalizationsFallback extends LocalizationsDelegate<FlutterQuillLocalizations> {
  const QuillLocalizationsFallback();
  @override
  bool isSupported(Locale locale) => true;
  @override
  Future<FlutterQuillLocalizations> load(Locale locale) {
    final d = FlutterQuillLocalizations.delegate;
    return d.load(d.isSupported(locale) ? locale : const Locale('en'));
  }
  @override
  bool shouldReload(QuillLocalizationsFallback old) => false;
}

/// Root widget. Ports are injected by the composition root through
/// ProviderScope overrides (see providers.dart).
class LifeFlowApp extends ConsumerWidget {
  const LifeFlowApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // P03 UX U1 (ADR-0045): one theme module; the brightness follows the
    // device setting (System by default, also while it loads).
    final preference = ref.watch(themePreferenceProvider).valueOrNull ?? ThemePreference.system;
    final look = ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings();
    _registerFontLicenses;
    final language = ref.watch(appLanguageProvider);
    return MaterialApp.router(
      title: 'LifeFlow',
      routerConfig: ref.watch(routerProvider),
      // P06h (ADR-0103, amends U-D11): the chosen language, else the device's.
      locale: language == null ? null : Locale(language),
      localeListResolutionCallback: resolveAppLocale,
      // P05a T8: the editor's own strings (flutter_quill).
      localizationsDelegates: [...AppLocalizations.localizationsDelegates, const QuillLocalizationsFallback(), sketchLocalizationsDelegate],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: lifeFlowTheme(Brightness.light, font: look.font),
      darkTheme: lifeFlowTheme(Brightness.dark, font: look.font),
      // Dogfooding O3: the app's text size multiplies the system's.
      builder: (context, child) {
        // Dates and weekday names follow the app's language.
        Intl.defaultLocale = Localizations.localeOf(context).toLanguageTag();
        final mq = MediaQuery.of(context);
        // UX14 (ADR-0130): the days' colours for every screen.
        final scoped = DayColoursScope(colours: look.dayColours, child: child!);
        if (look.textScale == 1.0) return scoped;
        return MediaQuery(
          data: mq.copyWith(textScaler: TextScaler.linear(mq.textScaler.scale(14) / 14 * look.textScale)),
          child: scoped,
        );
      },
      themeMode: switch (preference) {
        ThemePreference.system => ThemeMode.system,
        ThemePreference.light => ThemeMode.light,
        ThemePreference.dark => ThemeMode.dark,
      },
    );
  }
}

/// The bundled fonts' licenses (SIL OFL 1.1) on the licenses page, added
/// once (dogfooding O3, ADR-0051).
final Object _registerFontLicenses = () {
  for (final (family, name) in const [('Inter', 'Inter'), ('NotoSans', 'Noto Sans'), ('BeVietnamPro', 'Be Vietnam Pro')]) {
    LicenseRegistry.addLicense(() async* {
      yield LicenseEntryWithLineBreaks(['$name (font)'], await rootBundle.loadString('packages/ui/fonts/$family/OFL.txt'));
    });
  }
  // S5-1 (ADR-0149): the Noto Sans files that sketch_flutter bundles (OFL-1.1).
  registerSketchFontLicenses();
  // AUTH4 (ADR-0114): the photos the header paintings are made from.
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(const [paintingsLicenseName], paintingCredits());
  });
  return true;
}();