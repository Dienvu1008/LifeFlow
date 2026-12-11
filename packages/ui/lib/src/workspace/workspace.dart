// WS1 (ADR-0123), WS2 (ADR-0124): the workspace of a wide window (840 or
// more): a sidebar and panes of tabs. A tab is a screen (Overview, Timeline,
// Calendar, ...) or a page (a task, one time of it, an event, a document, a
// goal, a PDF), which would open over everything on a phone.
//
// The first pane shows the router's screen (its branch): its screen tabs
// follow the router. The other panes make their own copy of a screen. Each
// page tab has its own navigator: what the page opens inside it stays in the
// tab, and its pop closes the tab. Panes stand side by side from a window of
// 1100 (at most 3 on a computer, 2 on a tablet); narrower, the active pane
// alone shows, and the others come back when it is wide again.
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HardwareKeyboard;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';

/// A tab of the workspace.
sealed class WorkspaceTab {
  const WorkspaceTab();

  /// Identity within a pane: the same thing opened twice is the same tab.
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

  /// The same page again, for another pane (its own state and navigator).
  PageTab copy() => PageTab(key: key, title: title, icon: icon, builder: builder, liveTitle: liveTitle);
}

/// A pane: its tabs and the one shown.
class WorkspacePane {
  const WorkspacePane({required this.id, this.tabs = const [], this.active});
  final int id;
  final List<WorkspaceTab> tabs;
  final String? active;

  WorkspaceTab? get activeTab => tabs.where((t) => t.key == active).firstOrNull;
  int indexOf(String key) => tabs.indexWhere((t) => t.key == key);
  WorkspacePane copyWith({List<WorkspaceTab>? tabs, String? active}) =>
      WorkspacePane(id: id, tabs: tabs ?? this.tabs, active: active ?? this.active);
}

class WorkspaceState {
  const WorkspaceState({this.panes = const [WorkspacePane(id: 0)], this.activePane = 0, this.sizes = const [1]});
  final List<WorkspacePane> panes;

  /// The pane that has the focus: where a page opens.
  final int activePane;

  /// Each pane's share of the width (they add up to 1).
  final List<double> sizes;

  WorkspacePane get pane => panes[activePane];

  /// The active pane's tabs and its tab shown (WS1's single pane).
  List<WorkspaceTab> get tabs => pane.tabs;
  String? get active => pane.active;
  WorkspaceTab? get activeTab => pane.activeTab;
}

/// At most this many panes on a computer, and on a tablet or a phone.
const maxPanesDesktop = 3;
const maxPanesTouch = 2;

/// The most panes on [platform]: a tablet or a phone has fewer.
int maxPanesFor(TargetPlatform platform) => switch (platform) {
      TargetPlatform.android || TargetPlatform.iOS || TargetPlatform.fuchsia => maxPanesTouch,
      _ => maxPanesDesktop,
    };

/// WS4 (ADR-0126): a tablet or a phone (fingers, not a mouse).
bool isTouchPlatform(TargetPlatform platform) => maxPanesFor(platform) == maxPanesTouch;

/// The height of a pane's tab bar: taller for a finger.
double tabBarHeightFor(TargetPlatform platform) => isTouchPlatform(platform) ? 48 : 40;

/// The width of the border between panes, and of the sidebar's edge: wider
/// for a finger.
double edgeWidthFor(TargetPlatform platform) => isTouchPlatform(platform) ? 16 : 6;

/// [label] with its key, as "Close (Ctrl+W)" ("⌘W" on a Mac); just
/// [label] on a tablet or a phone.
String withShortcut(BuildContext context, String label, String key) => switch (Theme.of(context).platform) {
      TargetPlatform.macOS => '$label (⌘$key)',
      final p when isTouchPlatform(p) => label,
      _ => '$label (Ctrl+$key)',
    };

/// Panes side by side from this window width.
const splitBreakpoint = 1100.0;

/// A pane is never narrower than this share of the panes' width.
const minPaneShare = 0.2;

class WorkspaceController extends StateNotifier<WorkspaceState> {
  WorkspaceController() : super(const WorkspaceState());

  int _nextId = 1;

  /// The largest number of panes (set by the shell from the platform).
  int maxPanes = maxPanesDesktop;

  void _set({List<WorkspacePane>? panes, int? activePane, List<double>? sizes}) {
    state = WorkspaceState(
      panes: panes ?? state.panes,
      activePane: activePane ?? state.activePane,
      sizes: sizes ?? state.sizes,
    );
  }

  void _setPane(int i, WorkspacePane p, {bool focus = true}) =>
      _set(panes: [...state.panes]..[i] = p, activePane: focus ? i : null);

  /// Puts [tab] in pane [pi] after its active tab, or shows it when the pane
  /// has it.
  void _openIn(int pi, WorkspaceTab tab) {
    final p = state.panes[pi];
    if (p.indexOf(tab.key) >= 0) {
      _setPane(pi, p.copyWith(active: tab.key));
      return;
    }
    final at = p.active == null ? p.tabs.length : p.indexOf(p.active!) + 1;
    final tabs = [...p.tabs]..insert(at.clamp(0, p.tabs.length), tab);
    _setPane(pi, p.copyWith(tabs: tabs, active: tab.key));
  }

  /// Shows the screen [branch] in the active pane (or in [pane]); returns the
  /// pane it is in (the router follows the first one).
  int showScreen(int branch, {int? pane}) {
    final pi = pane ?? state.activePane;
    _openIn(pi, ScreenTab(branch));
    return pi;
  }

  /// Opens [tab] in the active pane. When a pane has the same page already,
  /// that one is shown and [tab] is not used. [toSide]: in the pane on the
  /// right (made when there is room), as its own copy.
  PageTab openPage(PageTab tab, {bool toSide = false}) {
    if (toSide) {
      final pi = _sidePane();
      final there = state.panes[pi].tabs.where((t) => t.key == tab.key).firstOrNull;
      if (there is PageTab) {
        _setPane(pi, state.panes[pi].copyWith(active: tab.key));
        return there;
      }
      _openIn(pi, tab);
      return tab;
    }
    for (final (pi, p) in state.panes.indexed) {
      final t = p.tabs.where((t) => t.key == tab.key).firstOrNull;
      if (t is PageTab) {
        _setPane(pi, p.copyWith(active: tab.key));
        return t;
      }
    }
    _openIn(state.activePane, tab);
    return tab;
  }

  /// The pane to the right of the active one, made if there is room; else
  /// the active one's neighbour on the left.
  int _sidePane() {
    final next = state.activePane + 1;
    if (next < state.panes.length) return next;
    if (state.panes.length < maxPanes) return _addPane();
    return state.activePane > 0 ? state.activePane - 1 : state.activePane;
  }

  /// Adds an empty pane on the right, sharing the room evenly; its index.
  int _addPane() {
    final n = state.panes.length + 1;
    _set(
      panes: [...state.panes, WorkspacePane(id: _nextId++)],
      sizes: List.filled(n, 1 / n),
    );
    return n - 1;
  }

  void activate(String key, {int? pane}) {
    final pi = pane ?? state.activePane;
    final p = state.panes[pi];
    if (p.indexOf(key) >= 0) _setPane(pi, p.copyWith(active: key));
  }

  /// Gives the focus to pane [pi] (a click in it).
  void focusPane(int pi) {
    if (pi != state.activePane && pi < state.panes.length) _set(activePane: pi);
  }

  /// [tab] can be closed (or moved out of [pane]): a page always, a screen
  /// unless it is the first pane's last screen (the router's).
  bool canClose(WorkspaceTab tab, {int? pane}) {
    final pi = pane ?? state.activePane;
    if (tab is PageTab || pi != 0) return true;
    return state.panes[0].tabs.whereType<ScreenTab>().length > 1;
  }

  /// Takes [key] out of pane [pi]; a pane other than the first goes when
  /// it is empty. The tab on its left becomes active.
  WorkspaceTab? _take(int pi, String key) {
    final p = state.panes[pi];
    final i = p.indexOf(key);
    if (i < 0) return null;
    final tab = p.tabs[i];
    final tabs = [...p.tabs]..removeAt(i);
    if (tabs.isEmpty && pi > 0) {
      final panes = [...state.panes]..removeAt(pi);
      final sizes = [...state.sizes]..removeAt(pi);
      final sum = sizes.fold<double>(0, (a, b) => a + b);
      _set(
        panes: panes,
        sizes: [for (final s in sizes) s / sum],
        activePane: state.activePane >= pi ? (state.activePane - 1).clamp(0, panes.length - 1) : state.activePane,
      );
      return tab;
    }
    final active = p.active == key ? tabs[(i - 1).clamp(0, tabs.length - 1)].key : p.active;
    _setPane(pi, p.copyWith(tabs: tabs, active: active), focus: false);
    return tab;
  }

  /// Closes [key] in the active pane (or [pane]).
  void close(String key, {int? pane}) {
    final pi = pane ?? state.activePane;
    final t = state.panes[pi].tabs.where((t) => t.key == key).firstOrNull;
    if (t == null || !canClose(t, pane: pi)) return;
    _take(pi, key);
    if (t is PageTab && !t._closed.isCompleted) t._closed.complete();
  }

  /// Closes every tab of every pane that [test] picks.
  void closeWhere(bool Function(WorkspaceTab tab) test) {
    for (var pi = state.panes.length - 1; pi >= 0; pi--) {
      if (pi >= state.panes.length) continue;
      for (final t in [...state.panes[pi].tabs]) {
        if (test(t)) close(t.key, pane: pi);
      }
    }
  }

  /// Moves [key] from pane [from] to pane [to] (made on the right when [to]
  /// is the number of panes and there is room), before the tab [before] or
  /// at the end. A tab already in [to] is shown instead.
  void move(String key, {required int from, required int to, String? before}) {
    if (from >= state.panes.length) return;
    final t = state.panes[from].tabs.where((t) => t.key == key).firstOrNull;
    if (t == null) return;
    if (from == to) {
      final p = state.panes[from];
      final tabs = [...p.tabs]..remove(t);
      final at = before == null ? tabs.length : tabs.indexWhere((x) => x.key == before);
      tabs.insert(at < 0 ? tabs.length : at, t);
      _setPane(from, p.copyWith(tabs: tabs, active: key));
      return;
    }
    if (!canClose(t, pane: from)) return;
    var target = to;
    if (target >= state.panes.length) {
      if (state.panes.length >= maxPanes) return;
      target = _addPane();
    }
    final targetId = state.panes[target].id;
    if (state.panes[target].indexOf(key) >= 0) {
      _setPane(target, state.panes[target].copyWith(active: key));
      return;
    }
    _take(from, key);
    final ti = state.panes.indexWhere((p) => p.id == targetId);
    final p = state.panes[ti];
    final tabs = [...p.tabs];
    final at = before == null ? tabs.length : tabs.indexWhere((x) => x.key == before);
    tabs.insert(at < 0 ? tabs.length : at, t);
    _setPane(ti, p.copyWith(tabs: tabs, active: key));
  }

  /// Opens [key] of pane [from] in the pane on its right too (a page as its
  /// own copy; a screen as another view of it).
  void openToSide(String key, {required int from}) {
    final t = state.panes[from].tabs.where((t) => t.key == key).firstOrNull;
    if (t == null) return;
    _set(activePane: from);
    final pi = _sidePane();
    if (pi == from) return;
    _openIn(pi, t is PageTab ? t.copy() : t);
  }

  /// The border between pane [i] and pane [i + 1] moved by [delta] of the
  /// panes' width.
  void resize(int i, double delta) {
    if (i < 0 || i + 1 >= state.sizes.length) return;
    final s = [...state.sizes];
    final pair = s[i] + s[i + 1];
    final left = (s[i] + delta).clamp(minPaneShare, pair - minPaneShare);
    s[i] = left;
    s[i + 1] = pair - left;
    _set(sizes: s);
  }

  /// Every pane the same width again.
  void evenSizes() => _set(sizes: List.filled(state.panes.length, 1 / state.panes.length));

  /// WS3 (ADR-0125): puts [next] in place of everything (a layout remembered, or another
  /// profile's). The pages that are not in it are closed.
  void restore(WorkspaceState next) {
    final kept = {for (final p in next.panes) ...p.tabs};
    for (final p in state.panes) {
      for (final t in p.tabs) {
        if (t is PageTab && !kept.contains(t) && !t._closed.isCompleted) t._closed.complete();
      }
    }
    _nextId = next.panes.fold<int>(0, (m, p) => p.id >= m ? p.id + 1 : m);
    state = next;
  }

  /// WS3: the next tab of the focused pane ([by] -1: the one before), round.
  void cycle(int by) {
    final p = state.pane;
    if (p.tabs.length < 2) return;
    final i = p.active == null ? 0 : p.indexOf(p.active!);
    final n = p.tabs.length;
    activate(p.tabs[((i + by) % n + n) % n].key);
  }

  /// WS3: closes the focused pane's shown tab (when it can be closed).
  void closeActive() {
    final t = state.activeTab;
    if (t != null) close(t.key);
  }
}

/// WS3 (ADR-0125): the layout as kept on the device: each pane's tabs (by
/// key) and the one shown, the focused pane, the widths, and the sidebar.
String encodeLayout(WorkspaceState s, {required double sidebarWidth, required bool sidebarFolded}) => jsonEncode({
      'v': 1,
      'panes': [
        for (final p in s.panes) {'tabs': [for (final t in p.tabs) t.key], 'active': p.active},
      ],
      'pane': s.activePane,
      'sizes': s.sizes,
      'sidebar': sidebarWidth,
      'folded': sidebarFolded,
    });

/// A layout read back: [screens] is the number of the router's screens,
/// [page] makes a page's tab again from its key (null: it cannot, as a PDF
/// from a search). What cannot be read is left out; null when nothing can.
({WorkspaceState state, double sidebarWidth, bool sidebarFolded})? decodeLayout(
  String text, {
  required int screens,
  required PageTab? Function(String key) page,
  int maxPanes = maxPanesDesktop,
}) {
  final Object? data;
  try {
    data = jsonDecode(text);
  } on FormatException {
    return null;
  }
  if (data is! Map || data['v'] != 1 || data['panes'] is! List) return null;
  final panes = <WorkspacePane>[];
  final kept = <int>[];
  final sizes = data['sizes'] is List ? data['sizes'] as List : const [];
  for (final (i, raw) in (data['panes'] as List).indexed) {
    if (raw is! Map || raw['tabs'] is! List) continue;
    final tabs = <WorkspaceTab>[];
    for (final k in raw['tabs'] as List) {
      if (k is! String || tabs.any((t) => t.key == k)) continue;
      final WorkspaceTab? t;
      if (k.startsWith('screen:')) {
        final b = int.tryParse(k.substring(7));
        t = b != null && b >= 0 && b < screens ? ScreenTab(b) : null;
      } else {
        t = page(k);
      }
      if (t != null) tabs.add(t);
    }
    final first = panes.isEmpty;
    // The first pane is the router's: it always has a screen.
    if (first && !tabs.any((t) => t is ScreenTab)) tabs.insert(0, const ScreenTab(0));
    if (tabs.isEmpty) continue;
    final a = raw['active'];
    panes.add(WorkspacePane(id: panes.length, tabs: tabs, active: tabs.any((t) => t.key == a) ? a as String : tabs.first.key));
    kept.add(i);
    if (panes.length == maxPanes) break;
  }
  if (panes.isEmpty) return null;
  // The widths of the panes kept, each a fifth at least, adding up to 1.
  var w = [
    for (final i in kept) i < sizes.length && sizes[i] is num ? (sizes[i] as num).toDouble() : double.nan,
  ];
  if (w.any((x) => !x.isFinite || x <= 0)) w = List.filled(panes.length, 1.0);
  final sum = w.fold<double>(0, (a, b) => a + b);
  w = [for (final x in w) x / sum];
  if (panes.length > 1 && w.any((x) => x < minPaneShare - 1e-9)) w = List.filled(panes.length, 1 / panes.length);
  final focused = data['pane'] is int ? kept.indexOf(data['pane'] as int).clamp(0, panes.length - 1) : 0;
  final sidebar = data['sidebar'] is num ? (data['sidebar'] as num).toDouble() : defaultSidebarWidth;
  return (
    state: WorkspaceState(panes: panes, activePane: focused, sizes: w),
    sidebarWidth: sidebar.isFinite ? sidebar.clamp(minSidebarWidth, maxSidebarWidth) : defaultSidebarWidth,
    sidebarFolded: data['folded'] == true,
  );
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
/// phone, a narrow window, or the workspace turned off). WS2: with Ctrl (or
/// Cmd) held, in the pane on the side. The future completes when the page
/// (or its tab) is closed.
Future<void> openWorkspacePage(
  BuildContext context, {
  required String key,
  required String title,
  required IconData icon,
  required WidgetBuilder builder,
  String? Function(WidgetRef ref)? liveTitle,
  bool fullscreenDialog = true,
}) {
  return openWorkspaceTab(context, PageTab(key: key, title: title, icon: icon, builder: builder, liveTitle: liveTitle),
      fullscreenDialog: fullscreenDialog);
}

/// [openWorkspacePage] with the tab made already (WS3: the same tab is made
/// again from its key when a layout is restored).
Future<void> openWorkspaceTab(BuildContext context, PageTab tab, {bool fullscreenDialog = true}) {
  final container = ProviderScope.containerOf(context, listen: false);
  if (container.read(workspaceActiveProvider)) {
    final keys = HardwareKeyboard.instance;
    return container
        .read(workspaceProvider.notifier)
        .openPage(tab, toSide: keys.isControlPressed || keys.isMetaPressed)
        .closed;
  }
  return Navigator.of(context, rootNavigator: true)
      .push(MaterialPageRoute<void>(fullscreenDialog: fullscreenDialog, builder: tab.builder));
}

/// The label and icon of a screen tab.
typedef ScreenLabel = ({String label, IconData icon});

/// A tab dragged between tabs or panes.
class WorkspaceDrag {
  const WorkspaceDrag(this.pane, this.key);
  final int pane;
  final String key;
}

/// The workspace's content: its panes side by side (each a tab bar over its
/// active tab). [body] is the router's (the first pane's screens).
class WorkspaceArea extends ConsumerStatefulWidget {
  const WorkspaceArea({
    super.key,
    required this.enabled,
    required this.body,
    required this.branch,
    required this.onScreen,
    required this.screenLabel,
    this.screenOf,
    this.split = false,
  });

  /// Off: [body] alone (a phone, a narrow window, the setting off).
  final bool enabled;
  final Widget body;

  /// The router's current branch, and how to change it.
  final int branch;
  final ValueChanged<int> onScreen;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;

  /// WS2: a screen of its own for a pane other than the first.
  final Widget Function(int branch)? screenOf;

  /// WS2: panes side by side (a window of [splitBreakpoint] or more).
  final bool split;

  @override
  ConsumerState<WorkspaceArea> createState() => _WorkspaceAreaState();
}

class _WorkspaceAreaState extends ConsumerState<WorkspaceArea> {
  final _bodyKey = GlobalKey();

  /// The workspace was on (so the shared flag must be turned off again).
  bool _wasEnabled = false;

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

  void _sync() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // Off and never on: nothing to tell (the shell also runs without the
      // app's providers in its own tests).
      if (!widget.enabled && !_wasEnabled) return;
      _wasEnabled = widget.enabled;
      ref.read(workspaceActiveProvider.notifier).state = widget.enabled;
      // The router's screen (at start, or moved by a link) is the first pane's.
      // WS3: a layout restored later leads instead (the router follows it).
      if (widget.enabled) {
        final first = ref.read(workspaceProvider).panes[0].activeTab;
        if (first is! ScreenTab || first.branch != widget.branch) {
          ref.read(workspaceProvider.notifier).showScreen(widget.branch, pane: 0);
        }
      }
    });
  }

  /// The router follows the first pane's screen (a tab shown, closed or
  /// moved; a layout restored).
  void _follow() {
    if (!mounted || !widget.enabled) return;
    final first = ref.read(workspaceProvider).panes[0].activeTab;
    if (first is ScreenTab && first.branch != widget.branch) widget.onScreen(first.branch);
  }

  void _select(int pane, WorkspaceTab tab) => ref.read(workspaceProvider.notifier).activate(tab.key, pane: pane);

  void _close(int pane, WorkspaceTab tab) => ref.read(workspaceProvider.notifier).close(tab.key, pane: pane);

  void _move(WorkspaceDrag d, int to, {String? before}) =>
      ref.read(workspaceProvider.notifier).move(d.key, from: d.pane, to: to, before: before);

  Widget _page(int pane, PageTab p) => KeyedSubtree(
        key: ValueKey('ws-page-${p.navigatorKey.hashCode}'),
        child: HeroControllerScope.none(
          child: Navigator(
            key: p.navigatorKey,
            pages: [MaterialPage<void>(key: ValueKey(p.key), child: Builder(builder: p.builder))],
            // The page's own pop (saved, archived, deleted, closed) closes
            // its tab.
            onDidRemovePage: (_) {
              final ws = ref.read(workspaceProvider);
              final pi = ws.panes.indexWhere((x) => x.tabs.contains(p));
              if (pi >= 0) _close(pi, p);
            },
          ),
        ),
      );

  Widget _paneContent(int pi, WorkspacePane pane, Widget body) {
    final active = pane.activeTab;
    if (pi == 0) {
      // The router's screens, and this pane's pages.
      final pages = [for (final t in pane.tabs) if (t is PageTab) t];
      final index = active is PageTab ? pages.indexOf(active) + 1 : 0;
      return IndexedStack(index: index, children: [body, for (final p in pages) _page(pi, p)]);
    }
    // Another pane: its own copy of each screen, and its pages.
    final index = active == null ? 0 : pane.indexOf(active.key);
    return IndexedStack(index: index < 0 ? 0 : index, children: [
      for (final t in pane.tabs)
        switch (t) {
          PageTab() => _page(pi, t),
          ScreenTab(:final branch) => KeyedSubtree(
              key: ValueKey('ws-screen-${pane.id}-$branch'),
              child: HeroControllerScope.none(
                child: Navigator(
                  pages: [MaterialPage<void>(child: widget.screenOf?.call(branch) ?? const SizedBox.shrink())],
                  onDidRemovePage: (_) {},
                ),
              ),
            ),
        },
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final body = KeyedSubtree(key: _bodyKey, child: widget.body);
    if (!widget.enabled) return body;
    final ws = ref.watch(workspaceProvider);
    // Whatever changes the first pane's shown tab, the router follows.
    ref.listen(workspaceProvider, (before, now) {
      if (before?.panes[0].activeTab != now.panes[0].activeTab) _follow();
    });
    final ctl = ref.read(workspaceProvider.notifier);
    ctl.maxPanes = maxPanesFor(Theme.of(context).platform);
    final canSplit = widget.split && ws.panes.length < ctl.maxPanes;

    Widget pane(int pi) {
      final p = ws.panes[pi];
      return Listener(
        key: ValueKey('ws-pane-${p.id}'),
        // A click anywhere in a pane gives it the focus.
        onPointerDown: (_) => ctl.focusPane(pi),
        child: Column(children: [
          WorkspaceTabBar(
            pane: pi,
            tabs: p.tabs,
            active: p.active,
            focused: ws.panes.length > 1 && pi == ws.activePane,
            fold: pi == 0,
            canSplit: canSplit,
            screenLabel: widget.screenLabel,
            onSelect: (t) => _select(pi, t),
            onClose: (t) => _close(pi, t),
            onMove: (d, before) => _move(d, pi, before: before),
          ),
          const Divider(height: 1),
          Expanded(
            child: DragTarget<WorkspaceDrag>(
              // A tab dropped on another pane's content goes there.
              onWillAcceptWithDetails: (d) => d.data.pane != pi,
              onAcceptWithDetails: (d) => _move(d.data, pi),
              builder: (context, candidates, _) => Stack(fit: StackFit.expand, children: [
                // WS4 (ADR-0126): what is in a pane measures the pane, not the
                // window (the Calendar's view, a list's readable width).
                LayoutBuilder(
                  builder: (context, box) => MediaQuery(
                    data: MediaQuery.of(context).copyWith(size: box.biggest),
                    child: _paneContent(pi, p, body),
                  ),
                ),
                if (candidates.isNotEmpty)
                  IgnorePointer(child: ColoredBox(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.08))),
              ]),
            ),
          ),
        ]),
      );
    }

    if (!widget.split) {
      if (ws.panes.length == 1) return pane(0);
      // Narrower than the split width: the active pane alone. The others
      // stay built (the router's screens, what was typed), out of sight.
      return Stack(fit: StackFit.expand, children: [
        for (var pi = 0; pi < ws.panes.length; pi++)
          Offstage(key: ValueKey('ws-slot-${ws.panes[pi].id}'), offstage: pi != ws.activePane, child: pane(pi)),
      ]);
    }
    return LayoutBuilder(builder: (context, c) {
      final total = c.maxWidth;
      final edge = edgeWidthFor(Theme.of(context).platform);
      final row = Row(children: [
        for (var pi = 0; pi < ws.panes.length; pi++) ...[
          if (pi > 0) _PaneDivider(index: pi - 1, total: total),
          SizedBox(
            key: ValueKey('ws-slot-${ws.panes[pi].id}'),
            width: (total - edge * (ws.panes.length - 1)) * ws.sizes[pi],
            child: pane(pi),
          ),
        ],
      ]);
      return Stack(fit: StackFit.expand, children: [
        row,
        // A tab dropped on the right edge opens a new pane there (the edge
        // lets clicks through: only a dragged tab lands on it).
        if (canSplit)
          PositionedDirectional(
            end: 0,
            top: 0,
            bottom: 0,
            width: 48,
            child: DragTarget<WorkspaceDrag>(
              onAcceptWithDetails: (d) => _move(d.data, ws.panes.length),
              builder: (context, candidates, _) => SizedBox.expand(
                key: const Key('ws-new-pane'),
                child: candidates.isEmpty
                    ? null
                    : ColoredBox(color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.2)),
              ),
            ),
          ),
      ]);
    });
  }
}

/// The border between two panes: dragged, it moves; a double click makes them
/// the same width.
class _PaneDivider extends ConsumerWidget {
  const _PaneDivider({required this.index, required this.total});
  final int index;
  final double total;

  @override
  Widget build(BuildContext context, WidgetRef ref) => MouseRegion(
        cursor: SystemMouseCursors.resizeColumn,
        child: GestureDetector(
          key: ValueKey('ws-divider-$index'),
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: (d) => ref.read(workspaceProvider.notifier).resize(index, d.delta.dx / total),
          onDoubleTap: () => ref.read(workspaceProvider.notifier).evenSizes(),
          child: SizedBox(width: edgeWidthFor(Theme.of(context).platform), child: Center(child: VerticalDivider(width: 1, color: Theme.of(context).dividerColor))),
        ),
      );
}

enum _TabAction { toSide, moveLeft, moveRight, closeOthers, close }

/// The tabs of a pane, in a row that scrolls sideways: a tap shows one, the
/// cross or a middle click closes it, a drag moves it (to another place or
/// pane), a right click (or long press) offers more. The first pane's bar
/// begins with the sidebar's fold button; a split button opens the active
/// tab on the side.
class WorkspaceTabBar extends ConsumerWidget {
  const WorkspaceTabBar({
    super.key,
    this.pane = 0,
    required this.tabs,
    required this.active,
    required this.screenLabel,
    required this.onSelect,
    required this.onClose,
    this.onMove,
    this.focused = false,
    this.fold = true,
    this.canSplit = false,
  });
  final int pane;
  final List<WorkspaceTab> tabs;
  final String? active;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;
  final ValueChanged<WorkspaceTab> onSelect;
  final ValueChanged<WorkspaceTab> onClose;
  final void Function(WorkspaceDrag tab, String? before)? onMove;

  /// This pane has the focus (marked when there are several).
  final bool focused;
  final bool fold;
  final bool canSplit;

  Future<void> _menu(BuildContext context, WidgetRef ref, WorkspaceTab t, Offset at) async {
    final l = context.l10n;
    final ws = ref.read(workspaceProvider);
    final ctl = ref.read(workspaceProvider.notifier);
    final movable = ctl.canClose(t, pane: pane);
    final a = await showMenu<_TabAction>(
      context: context,
      position: RelativeRect.fromLTRB(at.dx, at.dy, at.dx, at.dy),
      items: [
        if (canSplit || ws.panes.length > 1)
          PopupMenuItem(key: const Key('ws-menu-side'), value: _TabAction.toSide, child: Text(l.wsOpenToSide)),
        if (movable && pane > 0)
          PopupMenuItem(key: const Key('ws-menu-left'), value: _TabAction.moveLeft, child: Text(l.wsMoveLeft)),
        if (movable && (pane + 1 < ws.panes.length || canSplit))
          PopupMenuItem(key: const Key('ws-menu-right'), value: _TabAction.moveRight, child: Text(l.wsMoveRight)),
        if (tabs.length > 1)
          PopupMenuItem(key: const Key('ws-menu-others'), value: _TabAction.closeOthers, child: Text(l.wsCloseOthers)),
        if (movable)
          PopupMenuItem(key: const Key('ws-menu-close'), value: _TabAction.close, child: Text(MaterialLocalizations.of(context).closeButtonLabel)),
      ],
    );
    switch (a) {
      case _TabAction.toSide:
        ctl.openToSide(t.key, from: pane);
      case _TabAction.moveLeft:
        ctl.move(t.key, from: pane, to: pane - 1);
      case _TabAction.moveRight:
        ctl.move(t.key, from: pane, to: pane + 1);
      case _TabAction.closeOthers:
        for (final o in [...tabs]) {
          if (o.key != t.key) onClose(o);
        }
      case _TabAction.close:
        onClose(t);
      case null:
        break;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final folded = ref.watch(sidebarFoldedProvider);
    final ctl = ref.read(workspaceProvider.notifier);
    return Material(
      color: focused ? theme.colorScheme.surfaceContainer : theme.colorScheme.surfaceContainerLow,
      child: SizedBox(
        height: tabBarHeightFor(theme.platform),
        child: Row(children: [
          if (fold)
            IconButton(
              key: const Key('ws-fold'),
              tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
              icon: Icon(folded ? Icons.menu : Icons.menu_open),
              onPressed: () => ref.read(sidebarFoldedProvider.notifier).state = !folded,
            ),
          Expanded(
            child: DragTarget<WorkspaceDrag>(
              // Dropped on the bar (not on a tab): at the end of this pane.
              onAcceptWithDetails: (d) => onMove?.call(d.data, null),
              builder: (context, _, __) => ListView(
                key: ValueKey('ws-tabs-$pane'),
                scrollDirection: Axis.horizontal,
                children: [
                  for (final t in tabs)
                    _Tab(
                      pane: pane,
                      tab: t,
                      active: t.key == active,
                      closable: ctl.canClose(t, pane: pane),
                      screenLabel: screenLabel,
                      onSelect: () => onSelect(t),
                      onClose: () => onClose(t),
                      onMenu: (at) => _menu(context, ref, t, at),
                      onDropBefore: onMove == null ? null : (d) => onMove!(d, t.key),
                    ),
                ],
              ),
            ),
          ),
          if (canSplit && active != null)
            IconButton(
              key: ValueKey('ws-split-$pane'),
              tooltip: withShortcut(context, context.l10n.wsOpenToSide, r'\'),
              icon: const Icon(Icons.vertical_split_outlined, size: 20),
              onPressed: () => ctl.openToSide(active!, from: pane),
            ),
        ]),
      ),
    );
  }
}

class _Tab extends ConsumerWidget {
  const _Tab({
    required this.pane,
    required this.tab,
    required this.active,
    required this.closable,
    required this.screenLabel,
    required this.onSelect,
    required this.onClose,
    required this.onMenu,
    required this.onDropBefore,
  });
  final int pane;
  final WorkspaceTab tab;
  final bool active;
  final bool closable;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;
  final VoidCallback onSelect;
  final VoidCallback onClose;
  final ValueChanged<Offset> onMenu;
  final ValueChanged<WorkspaceDrag>? onDropBefore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final t = tab;
    var (String label, IconData icon) = switch (t) {
      ScreenTab(:final branch) => (screenLabel(context, branch).label, screenLabel(context, branch).icon),
      PageTab() => (t.liveTitle?.call(ref) ?? t.title, t.icon),
    };
    // WS3: a page made again whose title is not known (yet, or any more).
    if (label.isEmpty) label = '…';
    // WS4 (ADR-0126): a finger needs more room, and a key is worth telling.
    final touch = isTouchPlatform(theme.platform);
    final colour = active ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant;
    Widget chip({bool dragging = false}) => Container(
          constraints: const BoxConstraints(maxWidth: 220),
          height: tabBarHeightFor(theme.platform),
          padding: const EdgeInsetsDirectional.only(start: 12, end: 4),
          decoration: BoxDecoration(
            color: active || dragging ? theme.colorScheme.surface : null,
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
            if (closable && !dragging)
              IconButton(
                key: ValueKey('ws-close-${t.key}'),
                tooltip: withShortcut(context, MaterialLocalizations.of(context).closeButtonTooltip, 'W'),
                visualDensity: touch ? VisualDensity.standard : VisualDensity.compact,
                iconSize: 16,
                icon: const Icon(Icons.close),
                onPressed: onClose,
              )
            else
              const SizedBox(width: 8),
          ]),
        );
    final body = Listener(
      // A middle click closes it, as in a browser.
      onPointerDown: (e) {
        if (e.buttons == 4 && closable) onClose();
      },
      child: Tooltip(
        message: label,
        waitDuration: const Duration(milliseconds: 600),
        // On a tablet a long press is the drag's (and the menu's).
        triggerMode: touch ? TooltipTriggerMode.manual : null,
        child: InkWell(
          key: ValueKey('ws-tab-${t.key}'),
          onTap: onSelect,
          onSecondaryTapUp: (d) => onMenu(d.globalPosition),
          // On a tablet a long press picks the tab up (below); let go where
          // it was, it offers the menu.
          onLongPress: touch
              ? null
              : () {
                  final box = context.findRenderObject() as RenderBox?;
                  onMenu(box == null ? Offset.zero : box.localToGlobal(box.size.bottomLeft(Offset.zero)));
                },
          child: chip(),
        ),
      ),
    );
    bool self(WorkspaceDrag d) => d.key == t.key && d.pane == pane;
    final data = WorkspaceDrag(pane, t.key);
    final feedback = Material(elevation: 4, borderRadius: BorderRadius.circular(6), child: chip(dragging: true));
    final dimmed = Opacity(opacity: 0.4, child: chip());
    return DragTarget<WorkspaceDrag>(
      // Dropped on itself it does not move (and on a tablet, the menu).
      onAcceptWithDetails: (d) {
        if (!self(d.data)) {
          onDropBefore?.call(d.data);
        } else if (touch) {
          onMenu(d.offset);
        }
      },
      builder: (context, candidates, _) => DecoratedBox(
        decoration: BoxDecoration(
          border: BorderDirectional(
              start: BorderSide(
                  color: candidates.any((c) => c != null && !self(c)) ? theme.colorScheme.primary : Colors.transparent, width: 2)),
        ),
        // WS4: on a tablet a swipe scrolls the tabs; a long press drags one.
        child: touch
            ? LongPressDraggable<WorkspaceDrag>(
                data: data,
                dragAnchorStrategy: pointerDragAnchorStrategy,
                feedback: feedback,
                childWhenDragging: dimmed,
                child: body,
              )
            : Draggable<WorkspaceDrag>(
                data: data,
                dragAnchorStrategy: pointerDragAnchorStrategy,
                feedback: feedback,
                childWhenDragging: dimmed,
                child: body,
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
          child: SizedBox(
              width: edgeWidthFor(Theme.of(context).platform),
              child: Center(child: VerticalDivider(width: 1, color: Theme.of(context).dividerColor))),
        ),
      );
}
