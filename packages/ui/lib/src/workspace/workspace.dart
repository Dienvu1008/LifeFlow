// WS1 (ADR-0123): the workspace of a wide window (840 or more): a sidebar
// and tabs. A tab is a screen (Overview, Timeline, Calendar, ...: a branch of
// the router) or a page (a task, one time of it, an event, a document, a
// goal, a PDF), which would open over everything on a phone. Each page tab
// has its own navigator: what the page opens inside it stays in the tab,
// and its pop closes the tab.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A tab of the workspace.
sealed class WorkspaceTab {
  const WorkspaceTab();

  /// Identity: the same thing opened twice is the same tab.
  String get key;
}

/// A screen: the router's branch [branch].
class ScreenTab extends WorkspaceTab {
  const ScreenTab(this.branch);
  final int branch;

  @override
  String get key => 'screen:$branch';
}

/// A page, as it would be pushed over everything on a phone.
class PageTab extends WorkspaceTab {
  PageTab({required this.key, required this.title, required this.icon, required this.builder, this.liveTitle});

  @override
  final String key;

  /// The title when it was opened; [liveTitle] follows the item when given.
  final String title;
  final IconData icon;
  final WidgetBuilder builder;
  final String? Function(WidgetRef ref)? liveTitle;

  /// Completes when the tab is closed (as a pushed page's route does).
  final Completer<void> _closed = Completer<void>();
  Future<void> get closed => _closed.future;
  final navigatorKey = GlobalKey<NavigatorState>();
}

class WorkspaceState {
  const WorkspaceState({this.tabs = const [], this.active});
  final List<WorkspaceTab> tabs;
  final String? active;

  WorkspaceTab? get activeTab => tabs.where((t) => t.key == active).firstOrNull;
}

class WorkspaceController extends StateNotifier<WorkspaceState> {
  WorkspaceController() : super(const WorkspaceState());

  int _indexOf(String key) => state.tabs.indexWhere((t) => t.key == key);

  /// Puts [tab] after the active one, or makes it active when it is open.
  void _open(WorkspaceTab tab) {
    if (_indexOf(tab.key) >= 0) {
      state = WorkspaceState(tabs: state.tabs, active: tab.key);
      return;
    }
    final at = state.active == null ? state.tabs.length : _indexOf(state.active!) + 1;
    final tabs = [...state.tabs]..insert(at.clamp(0, state.tabs.length), tab);
    state = WorkspaceState(tabs: tabs, active: tab.key);
  }

  /// Shows the screen [branch] (its tab, made if needed).
  void showScreen(int branch) => _open(ScreenTab(branch));

  /// Opens [tab]; when the same page is open already, that one is shown and
  /// [tab] is not used.
  PageTab openPage(PageTab tab) {
    final i = _indexOf(tab.key);
    if (i >= 0 && state.tabs[i] is PageTab) {
      state = WorkspaceState(tabs: state.tabs, active: tab.key);
      return state.tabs[i] as PageTab;
    }
    _open(tab);
    return tab;
  }

  void activate(String key) {
    if (_indexOf(key) >= 0) state = WorkspaceState(tabs: state.tabs, active: key);
  }

  /// [tab] can be closed: a page always, a screen unless it is the last one.
  bool canClose(WorkspaceTab tab) => tab is PageTab || state.tabs.whereType<ScreenTab>().length > 1;

  /// Closes [key]; the last screen tab stays. The tab on its left becomes
  /// active (else the one on its right) when it was the active one.
  void close(String key) {
    final i = _indexOf(key);
    if (i < 0 || !canClose(state.tabs[i])) return;
    final tab = state.tabs[i];
    final tabs = [...state.tabs]..removeAt(i);
    final active = state.active == key ? tabs[(i - 1).clamp(0, tabs.length - 1)].key : state.active;
    state = WorkspaceState(tabs: tabs, active: active);
    if (tab is PageTab && !tab._closed.isCompleted) tab._closed.complete();
  }

  /// Closes every page tab of [keyPrefix] (an item that is gone).
  void closeWhere(bool Function(WorkspaceTab tab) test) {
    for (final t in [...state.tabs]) {
      if (test(t)) close(t.key);
    }
  }
}

final workspaceProvider = StateNotifierProvider<WorkspaceController, WorkspaceState>((ref) => WorkspaceController());

/// The workspace is shown (a wide window, and the setting on). Set by the
/// shell; pages read it to open as tabs.
final workspaceActiveProvider = StateProvider<bool>((ref) => false);

/// WS1: the width of the sidebar, and whether it is folded to icons.
final sidebarWidthProvider = StateProvider<double>((ref) => defaultSidebarWidth);
final sidebarFoldedProvider = StateProvider<bool>((ref) => false);

const defaultSidebarWidth = 256.0;
const minSidebarWidth = 200.0;
const maxSidebarWidth = 400.0;

/// Opens a page: a tab in the workspace, else pushed over everything (a
/// phone, a narrow window, or the workspace turned off). The future
/// completes when the page (or its tab) is closed.
Future<void> openWorkspacePage(
  BuildContext context, {
  required String key,
  required String title,
  required IconData icon,
  required WidgetBuilder builder,
  String? Function(WidgetRef ref)? liveTitle,
  bool fullscreenDialog = true,
}) {
  final container = ProviderScope.containerOf(context, listen: false);
  if (container.read(workspaceActiveProvider)) {
    return container
        .read(workspaceProvider.notifier)
        .openPage(PageTab(key: key, title: title, icon: icon, builder: builder, liveTitle: liveTitle))
        .closed;
  }
  return Navigator.of(context, rootNavigator: true)
      .push(MaterialPageRoute<void>(fullscreenDialog: fullscreenDialog, builder: builder));
}

/// The label and icon of a screen tab.
typedef ScreenLabel = ({String label, IconData icon});

/// The workspace's content: the tab bar over the active tab. [body] is the
/// router's (the screens); each page tab keeps its own state while another
/// is shown.
class WorkspaceArea extends ConsumerStatefulWidget {
  const WorkspaceArea({
    super.key,
    required this.enabled,
    required this.body,
    required this.branch,
    required this.onScreen,
    required this.screenLabel,
  });

  /// Off: [body] alone (a phone, a narrow window, the setting off).
  final bool enabled;
  final Widget body;

  /// The router's current branch, and how to change it.
  final int branch;
  final ValueChanged<int> onScreen;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;

  @override
  ConsumerState<WorkspaceArea> createState() => _WorkspaceAreaState();
}

class _WorkspaceAreaState extends ConsumerState<WorkspaceArea> {
  final _bodyKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(WorkspaceArea old) {
    super.didUpdateWidget(old);
    // The router moved (a destination, a link): its screen's tab shows.
    if (old.branch != widget.branch || old.enabled != widget.enabled) _sync();
  }

  /// The workspace was on (so the shared flag must be turned off again).
  bool _wasEnabled = false;

  void _sync() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Off and never on: nothing to tell (the shell also runs without the
      // app's providers in its own tests).
      if (!widget.enabled && !_wasEnabled) return;
      _wasEnabled = widget.enabled;
      ref.read(workspaceActiveProvider.notifier).state = widget.enabled;
      // The router's screen (at start, or moved by a link) is shown.
      if (widget.enabled) ref.read(workspaceProvider.notifier).showScreen(widget.branch);
    });
  }

  void _select(WorkspaceTab tab) {
    ref.read(workspaceProvider.notifier).activate(tab.key);
    if (tab is ScreenTab && tab.branch != widget.branch) widget.onScreen(tab.branch);
  }

  void _close(WorkspaceTab tab) {
    final ctl = ref.read(workspaceProvider.notifier);
    ctl.close(tab.key);
    final now = ref.read(workspaceProvider).activeTab;
    if (now is ScreenTab && now.branch != widget.branch) widget.onScreen(now.branch);
  }

  @override
  Widget build(BuildContext context) {
    final body = KeyedSubtree(key: _bodyKey, child: widget.body);
    if (!widget.enabled) return body;
    final ws = ref.watch(workspaceProvider);
    final pages = [for (final t in ws.tabs) if (t is PageTab) t];
    final active = ws.activeTab;
    final index = active is PageTab ? pages.indexOf(active) + 1 : 0;
    return Column(children: [
      WorkspaceTabBar(
        tabs: ws.tabs,
        active: ws.active,
        screenLabel: widget.screenLabel,
        onSelect: _select,
        onClose: _close,
      ),
      const Divider(height: 1),
      Expanded(
        key: const ValueKey('ws-content'),
        child: IndexedStack(index: index, children: [
          body,
          for (final p in pages)
            KeyedSubtree(
              key: ValueKey('ws-page-${p.key}'),
              child: HeroControllerScope.none(
                child: Navigator(
                  key: p.navigatorKey,
                  pages: [MaterialPage<void>(key: ValueKey(p.key), child: Builder(builder: p.builder))],
                  // The page's own pop (saved, archived, deleted, closed)
                  // closes its tab.
                  onDidRemovePage: (_) => _close(p),
                ),
              ),
            ),
        ]),
      ),
    ]);
  }
}

/// The tabs, in a row that scrolls sideways; a tap shows one, the cross or
/// a middle click closes it. A fold button heads it (the sidebar).
class WorkspaceTabBar extends ConsumerWidget {
  const WorkspaceTabBar({
    super.key,
    required this.tabs,
    required this.active,
    required this.screenLabel,
    required this.onSelect,
    required this.onClose,
  });
  final List<WorkspaceTab> tabs;
  final String? active;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;
  final ValueChanged<WorkspaceTab> onSelect;
  final ValueChanged<WorkspaceTab> onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final folded = ref.watch(sidebarFoldedProvider);
    return Material(
      color: theme.colorScheme.surfaceContainerLow,
      child: SizedBox(
        height: 40,
        child: Row(children: [
          IconButton(
            key: const Key('ws-fold'),
            tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
            icon: Icon(folded ? Icons.menu : Icons.menu_open),
            onPressed: () => ref.read(sidebarFoldedProvider.notifier).state = !folded,
          ),
          Expanded(
            child: ListView(
              key: const Key('ws-tabs'),
              scrollDirection: Axis.horizontal,
              children: [
                for (final t in tabs)
                  _Tab(
                    tab: t,
                    active: t.key == active,
                    closable: ref.read(workspaceProvider.notifier).canClose(t),
                    screenLabel: screenLabel,
                    onSelect: () => onSelect(t),
                    onClose: () => onClose(t),
                  ),
              ],
            ),
          ),
        ]),
      ),
    );
  }
}

class _Tab extends ConsumerWidget {
  const _Tab({
    required this.tab,
    required this.active,
    required this.closable,
    required this.screenLabel,
    required this.onSelect,
    required this.onClose,
  });
  final WorkspaceTab tab;
  final bool active;
  final bool closable;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;
  final VoidCallback onSelect;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final t = tab;
    final (String label, IconData icon) = switch (t) {
      ScreenTab(:final branch) => (screenLabel(context, branch).label, screenLabel(context, branch).icon),
      PageTab() => (t.liveTitle?.call(ref) ?? t.title, t.icon),
    };
    final colour = active ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant;
    return Listener(
      // A middle click closes it, as in a browser.
      onPointerDown: (e) {
        if (e.buttons == 4 && closable) onClose();
      },
      child: Tooltip(
        message: label,
        waitDuration: const Duration(milliseconds: 600),
        child: InkWell(
          key: ValueKey('ws-tab-${t.key}'),
          onTap: onSelect,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 220),
            padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
            decoration: BoxDecoration(
              color: active ? theme.colorScheme.surface : null,
              border: Border(bottom: BorderSide(color: active ? theme.colorScheme.primary : Colors.transparent, width: 2)),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(icon, size: 16, color: colour),
              const SizedBox(width: 6),
              Flexible(
                child: Text(label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(color: active ? theme.colorScheme.onSurface : colour)),
              ),
              if (closable)
                IconButton(
                  key: ValueKey('ws-close-${t.key}'),
                  tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  visualDensity: VisualDensity.compact,
                  iconSize: 16,
                  icon: const Icon(Icons.close),
                  onPressed: onClose,
                )
              else
                const SizedBox(width: 8),
            ]),
          ),
        ),
      ),
    );
  }
}

/// The sidebar's edge: dragged, it changes the sidebar's width.
class SidebarResizeHandle extends ConsumerWidget {
  const SidebarResizeHandle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => MouseRegion(
        cursor: SystemMouseCursors.resizeColumn,
        child: GestureDetector(
          key: const Key('ws-sidebar-edge'),
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: (d) {
            final w = ref.read(sidebarWidthProvider) + d.delta.dx;
            ref.read(sidebarWidthProvider.notifier).state = w.clamp(minSidebarWidth, maxSidebarWidth);
          },
          onDoubleTap: () => ref.read(sidebarWidthProvider.notifier).state = defaultSidebarWidth,
          child: SizedBox(width: 6, child: Center(child: VerticalDivider(width: 1, color: Theme.of(context).dividerColor))),
        ),
      );
}
