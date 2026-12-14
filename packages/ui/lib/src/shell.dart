import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'layout.dart';
import 'l10n.dart';
import 'paintings.dart';
import 'screens/account_card.dart' show providerLabel;
import 'workspace/workspace.dart';

class _Destination {
  const _Destination(this.label, this.icon, this.selectedIcon);
  final String label;
  final IconData icon;
  final IconData selectedIcon;
}

/// P03 UX U6 (ADR-0050): Overview, Timeline, Calendar, (P05a T8, C10)
/// Documents, (P06b W4, ADR-0088) Assistant, Habits, Goals, (UX2) Focus,
/// (P06b W6) Archive, Trash, Settings.
/// Profiles is a branch too, but it is reached from the profile at the top
/// of the drawer or the rail, not from a destination.
List<_Destination> _destinationsOf(BuildContext context) {
  final l = context.l10n;
  return [
    _Destination(l.navOverview, Icons.checklist_outlined, Icons.checklist),
    _Destination(l.navTimeline, Icons.view_timeline_outlined, Icons.view_timeline),
    _Destination(l.navCalendar, Icons.calendar_month_outlined, Icons.calendar_month),
    _Destination(l.navDocuments, Icons.description_outlined, Icons.description),
    _Destination(l.navAssistant, Icons.auto_awesome_outlined, Icons.auto_awesome),
    _Destination(l.navHabits, Icons.track_changes_outlined, Icons.track_changes),
    _Destination(l.navGoals, Icons.flag_outlined, Icons.flag),
    // UX2 (ADR-0109): what was focused.
    _Destination(l.navFocus, Icons.timer_outlined, Icons.timer),
    // P06b W6 (ADR-0094): what is put away, and what was deleted.
    _Destination(l.navArchive, Icons.archive_outlined, Icons.archive),
    _Destination(l.navTrash, Icons.delete_outline, Icons.delete),
    _Destination(l.navSettings, Icons.settings_outlined, Icons.settings),
  ];
}

/// The branch index of Profiles (after the ten destinations).
const profilesIndex = 11;

/// WS1 (ADR-0123): the label and icon of the screen of [branch], for its tab.
ScreenLabel screenLabelOf(BuildContext context, int branch) {
  if (branch == profilesIndex) return (label: context.l10n.navProfiles, icon: Icons.account_circle_outlined);
  final d = _destinationsOf(context);
  final x = d[branch.clamp(0, d.length - 1)];
  return (label: x.label, icon: x.icon);
}
/// Lets a tab's app bar open the shell's navigation drawer. [open] is null
/// when the layout has no drawer (rail layouts).
class ShellMenuScope extends InheritedWidget {
  const ShellMenuScope({super.key, required this.open, required super.child});
  final VoidCallback? open;

  static ShellMenuScope? maybeOf(BuildContext context) => context.dependOnInheritedWidgetOfExactType<ShellMenuScope>();

  @override
  bool updateShouldNotify(ShellMenuScope oldWidget) => (open == null) != (oldWidget.open == null);
}

/// The menu button for a tab's app bar `leading`: only in the compact
/// layout, where the navigation is in a drawer. Null otherwise.
Widget? shellMenuButton(BuildContext context) {
  final open = ShellMenuScope.maybeOf(context)?.open;
  if (open == null) return null;
  return IconButton(
    key: const Key('nav-menu'),
    tooltip: context.l10n.openNavigationMenu,
    icon: const Icon(Icons.menu),
    onPressed: open,
  );
}

/// Adaptive shell driven by window width (ui-ux-architecture.md section 2):
/// compact = a navigation drawer (the whole height stays for the content;
/// the profile is the drawer's header), medium = navigation rail with
/// labels, expanded = extended navigation rail. The same routes serve every
/// class. Pure widget (no router, no providers) so it is testable in
/// isolation.
class AdaptiveScaffold extends StatefulWidget {
  const AdaptiveScaffold({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
    required this.body,
    this.notice,
    this.focusBar,
    this.profile,
    this.syncLine,
    this.drawerSpaces,
    this.workspace = false,
    this.screenOf,
    this.railSpaces,
    this.spaceBar,
    this.painting,
    this.branches,
    this.onArrange,
  });

  /// UX26 (ADR-0142): the destinations shown, by branch, in their order on
  /// this device (null: all, in the app's order). The drawer and the rail
  /// follow it.
  final List<int>? branches;

  /// UX26: arranges the navigation (the drawer's last entry); null: none.
  final VoidCallback? onArrange;

  /// AUTH4 (ADR-0114): the painting behind the drawer's header, and at the
  /// top of the rail when it is wide enough to show its labels. Null: none.
  final NinhBinhPainting? painting;

  /// P04b T13: the spaces in the drawer (given a way to close it), under the
  /// profile in the rail, and the bar of a shown shared space.
  final Widget Function(VoidCallback close)? drawerSpaces;

  /// WS1 (ADR-0123): on a wide window, the workspace (a sidebar and tabs).
  final bool workspace;

  /// WS2 (ADR-0124): a screen of its own, for a pane other than the first.
  final Widget Function(int branch)? screenOf;
  final Widget? railSpaces;
  final Widget? spaceBar;

  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final Widget body;

  /// Startup at-rest encryption notice (ADR-0021); shown above the content.
  final StorageNotice? notice;

  /// Shown under the content, above the navigation (P03 D4).
  final Widget? focusBar;

  /// The active profile, shown in the drawer's header.
  final ProfileView? profile;

  /// P04 T5 (D9): the sync status under the profile; null when sync is off.
  final String? syncLine;

  @override
  State<AdaptiveScaffold> createState() => _AdaptiveScaffoldState();
}

/// AUTH4: the painted header's width in the extended rail (its default
/// width, 256, less the padding).
const railHeaderWidth = 240.0;

class _AdaptiveScaffoldState extends State<AdaptiveScaffold> {
  final _scaffold = GlobalKey<ScaffoldState>();

  void _go(int index) {
    _scaffold.currentState?.closeDrawer();
    widget.onSelected(index);
  }

  /// The branches shown, in order.
  List<int> get _shown => widget.branches ?? [for (var i = 0; i < profilesIndex; i++) i];

  /// The place of the selected branch among [_shown], or null.
  int? _place(int branch) {
    final i = _shown.indexOf(branch);
    return i < 0 ? null : i;
  }

  @override
  Widget build(BuildContext context) {
    final notice = widget.notice;
    final selectedIndex = widget.selectedIndex;
    final onSelected = widget.onSelected;
    final focusBar = widget.focusBar;
    return LayoutBuilder(builder: (context, constraints) {
      final layout = layoutClassFor(constraints.maxWidth);
      final showBanner = notice?.needsAttention ?? false;
      final compact = layout == LayoutClass.compact;
      // WS1 (ADR-0123): a wide window holds the workspace.
      final ws = layout == LayoutClass.expanded && widget.workspace;
      // WS2: a destination is the first pane's (the router's) screen.
      void select(int i) {
        onSelected(i);
        if (ws) ProviderScope.containerOf(context, listen: false).read(workspaceProvider.notifier).showScreen(i, pane: 0);
      }
      final content = ShellMenuScope(
        open: compact ? () => _scaffold.currentState?.openDrawer() : null,
        child: Column(
          children: [
            if (showBanner)
              SafeArea(bottom: false, child: StorageBanner(notice: notice!)),
            if (widget.spaceBar != null)
              MediaQuery.removePadding(context: context, removeTop: showBanner, child: widget.spaceBar!),
            Expanded(
              // The banner already absorbed the status-bar inset.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: showBanner,
                child: WorkspaceArea(
                  enabled: ws,
                  body: widget.body,
                  branch: selectedIndex,
                  onScreen: onSelected,
                  screenLabel: screenLabelOf,
                  screenOf: widget.screenOf,
                  split: constraints.maxWidth >= splitBreakpoint,
                ),
              ),
            ),
            if (focusBar != null) focusBar,
          ],
        ),
      );

      if (compact) {
        final all = _destinationsOf(context);
        final shown = _shown;
        final destinations = [for (final b in shown) all[b]];
        return Scaffold(
          key: _scaffold,
          body: content,
          drawer: NavigationDrawer(
            key: const Key('nav-drawer'),
            selectedIndex: _place(selectedIndex),
            onDestinationSelected: (i) => _go(shown[i]),
            children: [
              DrawerProfileHeader(
                profile: widget.profile,
                syncLine: widget.syncLine,
                selected: selectedIndex == profilesIndex,
                painting: widget.painting,
                onTap: () => _go(profilesIndex),
              ),
              const SizedBox(height: 12),
              if (widget.drawerSpaces != null) widget.drawerSpaces!(() => _scaffold.currentState?.closeDrawer()),
              for (final d in destinations)
                NavigationDrawerDestination(
                  icon: Icon(d.icon),
                  selectedIcon: Icon(d.selectedIcon),
                  label: Text(d.label),
                ),
              if (widget.onArrange != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton.icon(
                      key: const Key('nav-arrange'),
                      icon: const Icon(Icons.swap_vert),
                      label: Text(context.l10n.navArrange),
                      onPressed: () {
                        _scaffold.currentState?.closeDrawer();
                        widget.onArrange!();
                      },
                    ),
                  ),
                ),
            ],
          ),
        );
      }

      final all = _destinationsOf(context);
      final shown = _shown;
      final destinations = [for (final b in shown) all[b]];
      return Consumer(builder: (context, ref, _) {
      // WS1: the sidebar can be folded to icons, and its width changed.
      final folded = ws && ref.watch(sidebarFoldedProvider);
      final width = ws ? ref.watch(sidebarWidthProvider) : defaultSidebarWidth;
      final extended = layout == LayoutClass.expanded && !folded;
      return Scaffold(
        body: Row(
          children: [
            SafeArea(
              child: NavigationRail(
                key: const Key('nav-rail'),
                minExtendedWidth: width,
                selectedIndex: _place(selectedIndex),
                onDestinationSelected: (i) => select(shown[i]),
                // The profile on top, as in the drawer (opens Profiles).
                leading: Column(mainAxisSize: MainAxisSize.min, children: [
                  // AUTH4 (ADR-0114): the wide rail (labels shown) gets the
                  // painted header; the narrow one keeps the round button.
                  if (extended && widget.painting != null)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
                      child: SizedBox(
                        width: width - 16,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: DrawerProfileHeader(
                            profile: widget.profile,
                            syncLine: widget.syncLine,
                            selected: selectedIndex == profilesIndex,
                            painting: widget.painting,
                            tapKey: const Key('rail-profile'),
                            topInset: false,
                            onTap: () => select(profilesIndex),
                          ),
                        ),
                      ),
                    )
                  else
                  RailProfileButton(
                    profile: widget.profile,
                    syncLine: widget.syncLine,
                    selected: selectedIndex == profilesIndex,
                    onTap: () => select(profilesIndex),
                  ),
                  if (widget.railSpaces != null) widget.railSpaces!,
                ]),
                // P06b W6: ten destinations do not fit a short window.
                scrollable: true,
                extended: extended,
                labelType:
                    extended ? NavigationRailLabelType.none : NavigationRailLabelType.all,
                destinations: [
                  for (final d in destinations)
                    NavigationRailDestination(
                      icon: Icon(d.icon),
                      selectedIcon: Icon(d.selectedIcon),
                      label: Text(d.label),
                    ),
                ],
              ),
            ),
            if (ws && !folded) const SidebarResizeHandle() else const VerticalDivider(width: 1),
            Expanded(child: content),
          ],
        ),
      );
      });
    });
  }
}

/// The top of the navigation drawer: the active profile, with its picture
/// (initials until profiles have a photo), its name and how it is signed in.
/// A tap opens Profiles (switch, sign in, manage).
class DrawerProfileHeader extends StatelessWidget {
  const DrawerProfileHeader({
    super.key,
    required this.profile,
    required this.onTap,
    this.selected = false,
    this.syncLine,
    this.painting,
    this.tapKey = const Key('drawer-profile'),
    this.topInset = true,
  });
  final ProfileView? profile;
  final String? syncLine;
  final VoidCallback onTap;
  final bool selected;

  /// AUTH4 (ADR-0114): the painting behind the header; null = the plain
  /// colour.
  final NinhBinhPainting? painting;

  /// The key of the tap target ('rail-profile' when it heads the rail).
  final Key tapKey;

  /// Pads for the status bar (the drawer); the rail is in a SafeArea already.
  final bool topInset;

  static String initialsOf(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (words.isEmpty) return '?';
    final first = words.first.characters.first;
    final second = words.length > 1 ? words.last.characters.first : '';
    return (first + second).toUpperCase();
  }

  static String statusOf(ProfileView p) {
    if (!p.isBound) return 'Guest · on this device';
    final provider = providerLabel(p.provider) ?? p.provider ?? 'an account';
    return p.isSignedOut ? 'Signed out of $provider' : 'Signed in with $provider';
  }

  /// The least height with a painting, so enough of it shows.
  static const paintedMinHeight = 172.0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final p = profile;
    final name = p == null ? 'Profile' : p.shownName;
    final email = p?.email;
    final art = painting;
    // On a painting the text is white over the darkening scrim.
    final fg = art == null ? scheme.onPrimaryContainer : Colors.white;
    final shadow = art == null ? null : const [Shadow(blurRadius: 4, color: Color(0x99000000))];
    final Widget body = SafeArea(
      top: topInset,
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 20, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            ProfileAvatar(
              profile: p,
              name: name,
              radius: 32,
              background: scheme.primary,
              foreground: scheme.onPrimary,
              textStyle: text.headlineSmall?.copyWith(color: scheme.onPrimary),
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.titleMedium?.copyWith(color: fg, shadows: shadow)),
                  // AUTH3 (ADR-0113): the account's email under its name.
                  if (email != null)
                    Text(email,
                        key: const Key('drawer-email'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodyMedium?.copyWith(color: fg, shadows: shadow)),
                  if (p != null)
                    Text(statusOf(p),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: text.bodySmall?.copyWith(color: fg, shadows: shadow)),
                  if (syncLine != null)
                    Row(key: const Key('drawer-sync-line'), children: [
                      Icon(Icons.sync, size: 14, color: fg),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(syncLine!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: text.bodySmall?.copyWith(color: fg, shadows: shadow)),
                      ),
                    ]),
                ]),
              ),
              Icon(Icons.chevron_right, color: fg),
            ]),
          ],
        ),
      ),
    );
    final dark = Theme.of(context).brightness == Brightness.dark;
    Widget tappable = InkWell(onTap: onTap, child: body);
    if (art != null) {
      tappable = Ink(
        key: Key('painting-${art.file}'),
        decoration: paintingDecoration(art, dark: dark),
        child: Ink(
          decoration: paintingScrim,
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: paintedMinHeight, minWidth: double.infinity),
                child: body),
          ),
        ),
      );
    }
    return Semantics(
      container: true,
      button: true,
      selected: selected,
      label: p == null
          ? context.l10n.drawerProfileLabel(name)
          : context.l10n.drawerProfileLabelWithStatus(
              name, [if (email != null) email, statusOf(p), if (syncLine != null) syncLine].join(', ')),
      excludeSemantics: true,
      child: Material(
        key: tapKey,
        color: art == null ? scheme.primaryContainer : Colors.transparent,
        child: tappable,
      ),
    );
  }
}

/// AUTH3 (ADR-0113): the account's picture, or the initials of [name] when
/// it has none or the bytes do not decode.
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    required this.profile,
    required this.name,
    required this.radius,
    required this.background,
    required this.foreground,
    this.textStyle,
  });
  final ProfileView? profile;
  final String name;
  final double radius;
  final Color background;
  final Color foreground;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final bytes = profile?.avatar;
    final px = (radius * 2 * MediaQuery.devicePixelRatioOf(context)).round();
    return CircleAvatar(
      radius: radius,
      backgroundColor: background,
      foregroundColor: foreground,
      // Decoded at the shown size; a broken picture falls back to the initials.
      foregroundImage: bytes == null ? null : ResizeImage(MemoryImage(bytes), width: px, height: px),
      onForegroundImageError: bytes == null ? null : (_, __) {},
      child: Text(DrawerProfileHeader.initialsOf(name), style: textStyle),
    );
  }
}

/// The profile at the top of the rail: its picture or initials; a tap opens
/// Profiles.
class RailProfileButton extends StatelessWidget {
  const RailProfileButton({super.key, required this.profile, required this.onTap, this.selected = false, this.syncLine});
  final ProfileView? profile;
  final String? syncLine;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final p = profile;
    final name = p == null ? context.l10n.navProfiles : p.shownName;
    final label = p == null
        ? context.l10n.drawerProfileLabel(name)
        : context.l10n.drawerProfileLabelWithStatus(name, [
            if (p.email != null) p.email!,
            DrawerProfileHeader.statusOf(p),
            if (syncLine != null) syncLine,
          ].join(', '));
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Tooltip(
        message: label,
        child: Semantics(
          button: true,
          selected: selected,
          label: label,
          excludeSemantics: true,
          child: InkResponse(
            key: const Key('rail-profile'),
            onTap: onTap,
            radius: 28,
            child: ProfileAvatar(
              profile: p,
              name: name,
              radius: 20,
              background: selected ? scheme.primary : scheme.primaryContainer,
              foreground: selected ? scheme.onPrimary : scheme.onPrimaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}

/// Non-silent at-rest encryption warning (ADR-0021, SR-01a). The sanctioned
/// Windows-MVP exception is styled as a caution; an unexpected unencrypted
/// state is styled as an error.
class StorageBanner extends StatelessWidget {
  const StorageBanner({super.key, required this.notice});
  final StorageNotice notice;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tracked = notice.trackedException;
    final background = tracked ? scheme.tertiaryContainer : scheme.errorContainer;
    final foreground =
        tracked ? scheme.onTertiaryContainer : scheme.onErrorContainer;
    final message = notice.message ?? '';
    return Semantics(
      container: true,
      liveRegion: true,
      label: context.l10n.storageWarningMessage(message),
      child: Material(
        key: const Key('storage-banner'),
        color: background,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                  child: Icon(Icons.warning_amber_rounded, color: foreground)),
              const SizedBox(width: 12),
              Expanded(
                child: ExcludeSemantics(
                  child: Text(message, style: TextStyle(color: foreground)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
