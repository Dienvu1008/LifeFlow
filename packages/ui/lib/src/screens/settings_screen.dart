import '../nav_arrange.dart' show showNavArrange;
import '../assistant/assistant_settings.dart';
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:foundation/foundation.dart';
import '../widgets/readable_width.dart';
import '../widgets/two_columns.dart';
import '../widgets/colour_picker.dart';

import '../shell.dart' show shellMenuButton;
import '../providers.dart';
import '../schedule_text.dart';
import '../task_actions.dart' show reportResult;
import 'sync_screen.dart' show SyncSettingsTile;

import '../l10n.dart';
import '../languages.dart';
import '../theme/lifeflow_theme.dart' show fontFamilyOf;

/// P03 UX U1: the app's brightness (ADR-0045).
class _AppearanceSettings extends ConsumerWidget {
  const _AppearanceSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(themePreferenceProvider).valueOrNull ?? ThemePreference.system;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Text(context.l10n.appearance, style: Theme.of(context).textTheme.titleSmall),
      ),
      Padding(
        padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
        child: SegmentedButton<ThemePreference>(
          key: Key('theme-preference'),
          showSelectedIcon: false,
          segments: [
            ButtonSegment(value: ThemePreference.system, label: Text(context.l10n.system), icon: Icon(Icons.brightness_auto_outlined)),
            ButtonSegment(value: ThemePreference.light, label: Text(context.l10n.light), icon: Icon(Icons.light_mode_outlined)),
            ButtonSegment(value: ThemePreference.dark, label: Text(context.l10n.dark), icon: Icon(Icons.dark_mode_outlined)),
          ],
          selected: {current},
          onSelectionChanged: (s) async {
            await ref.read(settingsServiceProvider).setThemePreference(s.first);
            ref.invalidate(themePreferenceProvider);
          },
        ),
      ),
      const _LanguageTile(),
      // UX26 (ADR-0142): the navigation's order and what it shows, here.
      ListTile(
        key: const Key('settings-nav-arrange'),
        leading: const Icon(Icons.swap_vert),
        title: Text(context.l10n.navArrange),
        subtitle: Text(context.l10n.navArrangeSetting),
        onTap: () => showNavArrange(context),
      ),
      const _LookSettings(),
    ]);
  }
}

/// P06h (ADR-0103): the app's language.
class _LanguageTile extends ConsumerWidget {
  const _LanguageTile();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final code = ref.watch(appLanguageProvider);
    return ListTile(
      key: const Key('settings-language'),
      leading: const Icon(Icons.language),
      title: Text(l.language),
      subtitle: Text(languageNameOf(code) ?? l.languageSystem),
      onTap: () => showLanguagePicker(context),
    );
  }
}

/// P03 UX U6 (U-D13, ADR-0050): what is kept for a period of a measured task
/// completed by hand. A profile setting (exported, later synced), not a
/// device one.
class _ResultSettings extends ConsumerWidget {
  const _ResultSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = ref.watch(manualResultsProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(
        title: Text(l.resultsTitle, style: Theme.of(context).textTheme.titleSmall),
        subtitle: Text(l.resultsHint),
      ),
      current.when(
        loading: () => const SizedBox.shrink(),
        error: (e, _) => ListTile(title: Text(l.resultsCouldNotLoad)),
        data: (v) => RadioGroup<ManualResults>(
          groupValue: v,
          onChanged: (n) async {
            if (n == null || n == v) return;
            await reportResult(context, ref.read(habitServiceProvider).setManualResults(n));
            ref.invalidate(manualResultsProvider);
          },
          child: Column(children: [
            RadioListTile<ManualResults>(
                key: const Key('results-target'),
                value: ManualResults.target,
                title: Text(l.resultsTarget),
                subtitle: Text(l.resultsTargetHint)),
            RadioListTile<ManualResults>(
                key: const Key('results-tick'),
                value: ManualResults.tick,
                title: Text(l.resultsTick),
                subtitle: Text(l.resultsTickHint)),
          ]),
        ),
      ),
    ]);
  }
}
/// Dogfooding O1/O3 (ADR-0051): drag handles, font and text size.
class _LookSettings extends ConsumerWidget {
  const _LookSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final look = ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings();
    Future<void> save(AppearanceSettings s) async {
      await ref.read(settingsServiceProvider).setAppearance(s);
      ref.invalidate(appearanceProvider);
    }

    String fontName(AppFont f) => switch (f) {
          AppFont.system => l.apFontSystem,
          AppFont.inter => 'Inter',
          AppFont.notoSans => 'Noto Sans',
          AppFont.beVietnamPro => 'Be Vietnam Pro',
        };
    final percent = (look.textScale * 100).round();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(title: Text(l.apDragHandles), subtitle: Text(l.apDragHandlesHint)),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: SegmentedButton<DragHandles>(
          key: const Key('drag-handles'),
          showSelectedIcon: false,
          segments: [
            ButtonSegment(value: DragHandles.auto, label: Text(l.apAuto)),
            ButtonSegment(value: DragHandles.always, label: Text(l.apAlways)),
            ButtonSegment(value: DragHandles.never, label: Text(l.apNever)),
          ],
          selected: {look.dragHandles},
          onSelectionChanged: (s) => save(look.copyWith(dragHandles: s.first)),
        ),
      ),
      // UX4 (ADR-0115)
      SwitchListTile(
        key: const Key('complete-button'),
        title: Text(l.apCompleteButton),
        subtitle: Text(l.apCompleteButtonHint),
        value: look.completeButton,
        onChanged: (v) => save(look.copyWith(completeButton: v)),
      ),
      // UX13 (ADR-0129): how the items' cards show their colour.
      ListTile(title: Text(l.apCardStyle), subtitle: Text(l.apCardStyleHint)),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: SegmentedButton<CardStyle>(
          key: const Key('card-style'),
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
                value: CardStyle.sideBar, label: Text(l.apCardSideBar), icon: const Icon(Icons.view_sidebar_outlined)),
            ButtonSegment(value: CardStyle.filled, label: Text(l.apCardFilled), icon: const Icon(Icons.rectangle)),
          ],
          selected: {look.cardStyle},
          onSelectionChanged: (s) => save(look.copyWith(cardStyle: s.first)),
        ),
      ),
      // WS1 (ADR-0123): the workspace on wide windows.
      SwitchListTile(
        key: const Key('appearance-workspace'),
        title: Text(l.apWorkspace),
        subtitle: Text(l.apWorkspaceHint),
        value: look.workspace,
        onChanged: (v) => save(look.copyWith(workspace: v)),
      ),
      ListTile(
        title: Text(l.apFont),
        // P06h: bounded, so a long name in another language cannot take the whole tile.
        trailing: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 160),
          child: DropdownButton<AppFont>(
            key: const Key('app-font'),
            isExpanded: true,
            value: look.font,
            onChanged: (f) => f == null ? null : save(look.copyWith(font: f)),
            items: [
              for (final f in AppFont.values)
                DropdownMenuItem(
                  value: f,
                  child: Text(fontName(f), overflow: TextOverflow.ellipsis, style: TextStyle(fontFamily: fontFamilyOf(f))),
                ),
            ],
          ),
        ),
      ),
      ListTile(
        title: Text(l.apTextSize),
        subtitle: Text(l.apTextSizeHint),
        trailing: Text(l.apTextSizeValue(percent), key: const Key('text-size-value')),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Slider(
          key: const Key('text-size'),
          min: AppearanceSettings.textScaleRange.min,
          max: AppearanceSettings.textScaleRange.max,
          divisions: 14, // 5 % steps
          value: look.textScale,
          label: l.apTextSizeValue(percent),
          semanticFormatterCallback: (v) => l.apTextSizeValue((v * 100).round()),
          onChanged: (v) => save(look.copyWith(textScale: (v * 20).round() / 20)),
        ),
      ),
    ]);
  }
}
/// Moving a task with subtasks to the trash: what happens to them.
class _TaskSettings extends ConsumerWidget {
  const _TaskSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final policy = ref.watch(subtaskTrashPolicyProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
            child: Text(context.l10n.tasks, style: Theme.of(context).textTheme.titleSmall),
          ),
          ListTile(
            title: Text(context.l10n.movingATaskWithSubtasksTo),
            subtitle: Text(context.l10n.keptSubtasksMoveUpOneLevel),
          ),
          policy.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(16),
              child: LinearProgressIndicator(),
            ),
            error: (_, __) => ListTile(
                title: Text(context.l10n.thisSettingCouldNotBeLoaded)),
            data: (current) => RadioGroup<SubtaskTrashPolicy>(
              groupValue: current,
              onChanged: (p) async {
                if (p == null) return;
                await ref.read(settingsServiceProvider).setSubtaskTrashPolicy(p);
                ref.invalidate(subtaskTrashPolicyProvider);
              },
              child: Column(
                children: [
                  RadioListTile<SubtaskTrashPolicy>(
                    key: Key('trash-policy-ask'),
                    value: SubtaskTrashPolicy.ask,
                    title: Text(context.l10n.askEveryTime),
                  ),
                  RadioListTile<SubtaskTrashPolicy>(
                    key: Key('trash-policy-with'),
                    value: SubtaskTrashPolicy.withSubtasks,
                    title: Text(context.l10n.moveTheSubtasksToTheTrash),
                  ),
                  RadioListTile<SubtaskTrashPolicy>(
                    key: Key('trash-policy-keep'),
                    value: SubtaskTrashPolicy.keepSubtasks,
                    title: Text(context.l10n.keepTheSubtasks),
                  ),
                ],
              ),
            ),
          ),
    ]);
  }
}

/// A part of Settings: its name in the list of a wide pane, and what it has.
typedef SettingsSection = ({String key, String label, IconData icon, List<Widget> body});

/// The parts of Settings, in order.
List<SettingsSection> settingsSections(BuildContext context) {
  final l = context.l10n;
  return [
    (key: 'appearance', label: l.appearance, icon: Icons.palette_outlined, body: const [_AppearanceSettings()]),
    (key: 'tasks', label: l.tasks, icon: Icons.task_alt, body: const [SizedBox(height: 16), _TaskSettings()]),
    (key: 'calendar', label: l.calendar, icon: Icons.calendar_month_outlined, body: const [SizedBox(height: 16), _CalendarSettings(), _DayColourSettings()]),
    // UX20 (ADR-0136): the documents' own settings.
    (key: 'documents', label: l.navDocuments, icon: Icons.description_outlined, body: const [SizedBox(height: 8), _DocumentSettings()]),
    (key: 'results', label: l.stResults, icon: Icons.straighten_outlined, body: const [SizedBox(height: 8), _ResultSettings()]),
    (key: 'reminders', label: l.reminders, icon: Icons.notifications_outlined, body: const [SizedBox(height: 16), _ReminderSettings()]),
    // P04 T5 (D9): Settings → Sync; P06 T7: Settings → Assistant (where the
    // app has one).
    (key: 'sync', label: l.stSyncAssistant, icon: Icons.sync, body: const [SyncSettingsTile(), AssistantSettingsTile()]),
    (
      key: 'about',
      label: l.about,
      icon: Icons.info_outline,
      body: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(l.about, style: Theme.of(context).textTheme.titleSmall),
        ),
        ListTile(
          key: const Key('open-source-licenses'),
          leading: const Icon(Icons.description_outlined),
          title: Text(l.openSourceLicenses),
          subtitle: Text(l.theLicensesOfTheSoftwareLifeflow),
          onTap: () => showLicensePage(context: context, applicationName: 'LifeFlow'),
        ),
      ],
    ),
  ];
}

/// App settings of this device. WS4b (ADR-0127): in a wide pane, the list of
/// its parts on the left and the chosen part on the right; one list
/// otherwise.
class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _shown = 'appearance';

  @override
  Widget build(BuildContext context) {
    final sections = settingsSections(context);
    return Scaffold(
      appBar: AppBar(leading: shellMenuButton(context), title: Text(context.l10n.settings)),
      body: LayoutBuilder(builder: (context, box) {
        if (box.maxWidth < twoColumnsMinWidth) {
          return ReadableWidth(
            child: ListView(children: [
              for (final (i, s) in sections.indexed) ...[
                if (i > 0) const Divider(height: 32),
                ...s.body,
              ],
              const SizedBox(height: 24),
            ]),
          );
        }
        final shown = sections.where((s) => s.key == _shown).firstOrNull ?? sections.first;
        return ReadableWidth(
          maxWidth: twoColumnsMaxWidth,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(
              width: 260,
              child: ListView(key: const Key('settings-sections'), padding: const EdgeInsets.symmetric(vertical: 8), children: [
                for (final s in sections)
                  ListTile(
                    key: ValueKey('settings-section-${s.key}'),
                    leading: Icon(s.icon),
                    title: Text(s.label),
                    selected: s.key == shown.key,
                    shape: const StadiumBorder(),
                    onTap: () => setState(() => _shown = s.key),
                  ),
              ]),
            ),
            VerticalDivider(width: 1, color: Theme.of(context).dividerColor),
            Expanded(
              child: ListView(
                key: ValueKey('settings-part-${shown.key}'),
                children: [...shown.body, const SizedBox(height: 24)],
              ),
            ),
          ]),
        );
      }),
    );
  }
}

/// Owner decisions D1–D3: query limits, month-end rule and first day of the
/// week. The rule and the week start are only defaults for NEW repeats; each
/// repeat keeps its own.
class _CalendarSettings extends ConsumerWidget {
  const _CalendarSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(planningSettingsProvider);
    Future<void> save(PlanningSettings s) async {
      await ref.read(settingsServiceProvider).setPlanningSettings(s);
      ref.invalidate(planningSettingsProvider);
      // Today/Upcoming re-query with the new limits.
      ref.invalidate(todayAgendaProvider);
      ref.invalidate(upcomingAgendaProvider);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Text(context.l10n.calendar, style: Theme.of(context).textTheme.titleSmall),
        ),
        settings.when(
          loading: () => const Padding(
            padding: EdgeInsets.all(16),
            child: LinearProgressIndicator(),
          ),
          error: (_, __) =>
              ListTile(title: Text(context.l10n.theseSettingsCouldNotBeLoaded)),
          data: (s) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(title: Text(context.l10n.weekStartsOn)),
              RadioGroup<Weekday>(
                groupValue: s.firstDayOfWeek,
                onChanged: (d) => d == null ? null : save(s.copyWith(firstDayOfWeek: d)),
                child: Column(children: [
                  RadioListTile<Weekday>(
                      key: Key('week-start-monday'),
                      value: Weekday.monday,
                      title: Text(context.l10n.monday)),
                  RadioListTile<Weekday>(
                      key: Key('week-start-sunday'),
                      value: Weekday.sunday,
                      title: Text(context.l10n.sunday)),
                ]),
              ),
              // P03 UX U5 (U-D5): one hidden range of night hours.
              ListTile(
                title: Text(context.l10n.calNightHours),
                subtitle: Text(context.l10n.calNightHoursHint),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: Wrap(spacing: 8, runSpacing: 8, children: [
                  for (final (key, from) in const [('night-from', true), ('night-to', false)])
                    OutlinedButton(
                      key: Key(key),
                      onPressed: () async {
                        final m = from ? s.hiddenFrom : s.hiddenTo;
                        final picked = await showTimePicker(
                            context: context, initialTime: TimeOfDay(hour: (m ~/ 60) % 24, minute: m % 60));
                        if (picked == null) return;
                        final v = picked.hour * 60 + picked.minute;
                        await save(from ? s.copyWith(hiddenFrom: v) : s.copyWith(hiddenTo: v));
                      },
                      child: Text(() {
                        final m = from ? s.hiddenFrom : s.hiddenTo;
                        final hhmm = '${(m ~/ 60 % 24).toString().padLeft(2, '0')}:${(m % 60).toString().padLeft(2, '0')}';
                        return from ? context.l10n.calNightFrom(hhmm) : context.l10n.calNightTo(hhmm);
                      }()),
                    ),
                ]),
              ),
              ListTile(
                title: Text(context.l10n.newMonthlyRepeatsInAMonth),
                subtitle: Text(context.l10n.forExampleThe31stInApril),
              ),
              RadioGroup<MonthEndChoice>(
                groupValue: s.defaultMonthEnd,
                onChanged: (m) => m == null ? null : save(s.copyWith(defaultMonthEnd: m)),
                child: Column(children: [
                  RadioListTile<MonthEndChoice>(
                      key: Key('month-end-skip'),
                      value: MonthEndChoice.skip,
                      title: Text(context.l10n.skipThatMonth)),
                  RadioListTile<MonthEndChoice>(
                      key: Key('month-end-lastDay'),
                      value: MonthEndChoice.lastDay,
                      title: Text(context.l10n.useTheLastDayOfThe)),
                ]),
              ),
              ListTile(
                key: const Key('max-occurrences'),
                title: Text(context.l10n.mostItemsInOneView),
                subtitle: Text(context.l10n.settingMaxOccurrences(s.maxOccurrences)),
                trailing: const Icon(Icons.edit),
                onTap: () async {
                  final r = PlanningSettings.occurrencesRange;
                  final v = await _askNumber(context,
                      title: context.l10n.mostItemsInOneView, initial: s.maxOccurrences, min: r.min, max: r.max);
                  if (v != null) await save(s.copyWith(maxOccurrences: v));
                },
              ),
              ListTile(
                key: const Key('max-window'),
                title: Text(context.l10n.longestRangeInDays),
                subtitle: Text(context.l10n.settingMaxWindowDays(s.maxWindowDays)),
                trailing: const Icon(Icons.edit),
                onTap: () async {
                  final r = PlanningSettings.windowDaysRange;
                  final v = await _askNumber(context,
                      title: context.l10n.longestRangeInDays, initial: s.maxWindowDays, min: r.min, max: r.max);
                  if (v != null) await save(s.copyWith(maxWindowDays: v));
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// UX14 (ADR-0130): Saturday's and Sunday's colours in the calendars, and the
/// Timeline's day headers' colour; each its own (one colour for both days:
/// the other day's is offered first).
class _DayColourSettings extends ConsumerWidget {
  const _DayColourSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final look = ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings();
    final d = look.dayColours;
    Future<void> save(DayColours next) async {
      await ref.read(settingsServiceProvider).setAppearance(look.copyWith(dayColours: next));
      ref.invalidate(appearanceProvider);
    }

    Future<void> pick(String title, int? current, int? other, DayColours Function(int? v) next) async {
      final r = await showColourPicker(context,
          title: title, initial: current == null ? null : Color(current), extra: [if (other != null) Color(other)]);
      if (r == null) return;
      await save(next(r.colour?.toARGB32()));
    }

    Widget tile(String key, String title, String? hint, int? value, VoidCallback onTap) => ListTile(
          key: Key(key),
          title: Text(title),
          subtitle: Text(hint ?? (value == null ? l.calColourNone : hexOf(Color(value)))),
          trailing: Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: value == null ? null : Color(value),
              shape: BoxShape.circle,
              border: Border.all(color: Theme.of(context).dividerColor),
            ),
            child: value == null ? const Icon(Icons.block, size: 16) : null,
          ),
          onTap: onTap,
        );

    return Column(key: const Key('day-colours'), crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(title: Text(l.calColours, style: Theme.of(context).textTheme.titleSmall), subtitle: Text(l.calColoursHint)),
      tile('colour-saturday', l.calSaturday, null, d.saturday,
          () => pick(l.calSaturday, d.saturday, d.sunday, (v) => DayColours(saturday: v, sunday: d.sunday, dayHeader: d.dayHeader))),
      tile('colour-sunday', l.calSunday, null, d.sunday,
          () => pick(l.calSunday, d.sunday, d.saturday, (v) => DayColours(saturday: d.saturday, sunday: v, dayHeader: d.dayHeader))),
      tile('colour-day-header', l.calDayHeaders, d.dayHeader == null ? l.calDayHeadersHint : null, d.dayHeader,
          () => pick(l.calDayHeaders, d.dayHeader, null, (v) => DayColours(saturday: d.saturday, sunday: d.sunday, dayHeader: v))),
    ]);
  }
}
/// P02 T7: what the device allows for reminders, and how to change it.
class _ReminderSettings extends ConsumerWidget {
  const _ReminderSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(reminderStatusProvider);
    return Column(
      key: const Key('reminder-settings'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Text(context.l10n.reminders, style: Theme.of(context).textTheme.titleSmall),
        ),
        status.when(
          loading: () => const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
          error: (_, __) => ListTile(title: Text(context.l10n.theReminderStatusCouldNotBe)),
          data: (s) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!s.supported)
                ListTile(
                  leading: Icon(Icons.notifications_off_outlined),
                  title: Text(context.l10n.thisDeviceDoesNotShowReminders),
                )
              else if (!s.allowed && !s.canAsk)
                ListTile(
                  key: Key('reminders-off-in-system'),
                  leading: Icon(Icons.notifications_off_outlined),
                  title: Text(context.l10n.notificationsAreOffForLifeflow),
                  subtitle: Text(context.l10n.turnLifeflowOnInYourSystem),
                )
              else if (!s.allowed)
                ListTile(
                  leading: const Icon(Icons.notifications_off_outlined),
                  title: Text(context.l10n.notificationsAreOffForLifeflow),
                  subtitle: Text(context.l10n.remindersWillNotShowUntilYou),
                  trailing: FilledButton(
                    key: const Key('reminders-allow'),
                    onPressed: () async {
                      await ref.read(reminderSchedulerProvider).requestPermission();
                      ref.invalidate(reminderStatusProvider);
                    },
                    child: Text(context.l10n.allow),
                  ),
                )
              else
                ListTile(
                  leading: Icon(Icons.notifications_active_outlined),
                  title: Text(context.l10n.remindersAreOn),
                ),
              if (s.supported && s.exactAllowed == false)
                ListTile(
                  leading: const Icon(Icons.timer_outlined),
                  title: Text(context.l10n.remindersMayArriveAFewMinutes),
                  subtitle: Text(context.l10n.allowExactRemindersToGetThem),
                  trailing: OutlinedButton(
                    key: const Key('reminders-exact'),
                    onPressed: () async {
                      await ref.read(reminderSchedulerProvider).requestExact();
                      ref.invalidate(reminderStatusProvider);
                    },
                    child: Text(context.l10n.allow),
                  ),
                ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Text(
            'LifeFlow sets up the reminders of the next $reminderHorizonDays days each time it runs, '
            'so open it at least once every $reminderHorizonDays days. '
            'All-day items remind at $allDayReminderTimeText. '
            'Only the open profile reminds.',
            key: const Key('reminder-info'),
          ),
        ),
      ],
    );
  }
}

Future<int?> _askNumber(BuildContext context,
        {required String title, required int initial, required int min, required int max}) =>
    showDialog<int>(
      context: context,
      builder: (_) => _NumberDialog(title: title, initial: initial, min: min, max: max),
    );

class _NumberDialog extends StatefulWidget {
  const _NumberDialog({required this.title, required this.initial, required this.min, required this.max});
  final String title;
  final int initial;
  final int min;
  final int max;
  @override
  State<_NumberDialog> createState() => _NumberDialogState();
}

class _NumberDialogState extends State<_NumberDialog> {
  late final _c = TextEditingController(text: '${widget.initial}');
  String? _error;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _submit() {
    final v = int.tryParse(_c.text.trim());
    if (v == null || v < widget.min || v > widget.max) {
      setState(() => _error = 'Enter a number from ${widget.min} to ${widget.max}.');
      return;
    }
    Navigator.pop(context, v);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
        title: Text(widget.title),
        content: TextField(
          key: const Key('number-field'),
          controller: _c,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            helperText: context.l10n.fromMinToMax(widget.min, widget.max),
            errorText: _error,
          ),
          onSubmitted: (_) => _submit(),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(context.l10n.cancel)),
          FilledButton(onPressed: _submit, child: Text(context.l10n.save)),
        ],
      );
}

/// UX20 (ADR-0136): where a linked document's preview shows on this device.
class _DocumentSettings extends ConsumerWidget {
  const _DocumentSettings();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final style = ref.watch(linkPreviewStyleProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ListTile(title: Text(l.stLinkPreview), subtitle: Text(l.stLinkPreviewHint)),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
        child: SegmentedButton<LinkPreviewStyle>(
          key: const Key('link-preview-style'),
          showSelectedIcon: false,
          segments: [
            ButtonSegment(
                value: LinkPreviewStyle.sheet, label: Text(l.stLinkPreviewSheet), icon: const Icon(Icons.vertical_align_bottom)),
            ButtonSegment(
                value: LinkPreviewStyle.popup, label: Text(l.stLinkPreviewPopup), icon: const Icon(Icons.open_in_new_outlined)),
          ],
          selected: {style},
          onSelectionChanged: (s) => ref.read(linkPreviewStyleProvider.notifier).set(s.first),
        ),
      ),
    ]);
  }
}
