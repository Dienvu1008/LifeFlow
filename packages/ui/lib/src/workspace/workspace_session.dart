// WS3 (ADR-0125): what the workspace keeps between starts, and the keys it
// answers.
//
// The layout (each pane's tabs and the one shown, the focused pane, the
// widths, the sidebar) is kept on this device for each profile, a moment
// after it changes. At start, and when another profile is chosen, that
// profile's layout comes back: its pages are made again from their keys.
//
// Keys (Cmd instead of Ctrl on macOS): Ctrl+W closes the shown tab,
// Ctrl+Tab and Ctrl+Shift+Tab go to the next and the previous tab, Ctrl+\
// opens the shown tab to the side, Ctrl+P finds a tab, a screen, a task, an
// event, a document or a goal to open.
import 'dart:async';

import 'package:application/application.dart' show SettingsService;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../documents/document_page.dart' show documentPageTab, openDocumentPage;
import '../l10n.dart';
import '../providers.dart';
import '../screens/event_editor.dart' show eventPageTab, openEventEditor;
import '../screens/goals_screen.dart' show goalPageTab, openGoalPage;
import '../screens/task_page.dart' show openTaskPage, taskPageTab;
import '../screens/time_page.dart' show timePageTabOf;
import 'workspace.dart';

/// A page's tab made again from its key; null when it cannot be (a PDF
/// opened from a search, an unknown kind).
PageTab? restorePageTab(String key) {
  final colon = key.indexOf(':');
  if (colon <= 0 || colon == key.length - 1) return null;
  final id = key.substring(colon + 1);
  return switch (key.substring(0, colon)) {
    'task' => taskPageTab(id),
    'doc' => documentPageTab(id),
    'goal' => goalPageTab(id),
    'event' => eventPageTab(id),
    'time' || 'etime' => timePageTabOf(key),
    _ => null,
  };
}

/// How long the layout stays unchanged before it is written.
const layoutSaveDelay = Duration(milliseconds: 400);

/// Keeps the workspace's layout and answers its keys, around the shell.
class WorkspaceSession extends ConsumerStatefulWidget {
  const WorkspaceSession({super.key, required this.screens, required this.screenLabel, required this.child});

  /// The number of the router's screens.
  final int screens;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;
  final Widget child;

  @override
  ConsumerState<WorkspaceSession> createState() => _WorkspaceSessionState();
}

class _WorkspaceSessionState extends ConsumerState<WorkspaceSession> {
  SettingsService? _settings;

  /// The profile whose layout is shown, and whether it was read already
  /// (nothing is written before, so a slow read never loses it).
  String? _profile;
  bool _loaded = false;

  /// The layout to write, after [layoutSaveDelay].
  Timer? _timer;
  String? _pending;

  @override
  void initState() {
    super.initState();
    try {
      _settings = ref.read(settingsServiceProvider);
    } on UnimplementedError {
      _settings = null;
    }
    HardwareKeyboard.instance.addHandler(_onKey);
    ref.listenManual(activeProfileProvider, (_, next) => _onProfile(next.valueOrNull?.id), fireImmediately: true);
    ref.listenManual(workspaceProvider, (_, __) => _changed());
    ref.listenManual(sidebarWidthProvider, (_, __) => _changed());
    ref.listenManual(sidebarFoldedProvider, (_, __) => _changed());
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onKey);
    _flush();
    super.dispose();
  }

  Future<void> _onProfile(String? id) async {
    if (id == _profile) return;
    final before = _profile;
    _flush();
    _profile = id;
    _loaded = false;
    if (id == null) return;
    String? text;
    try {
      text = await _settings?.workspaceLayout(id);
    } on Object {
      text = null; // an unreadable layout only loses the layout
    }
    if (!mounted || _profile != id) return;
    final ctl = ref.read(workspaceProvider.notifier);
    final kept = text == null
        ? null
        : decodeLayout(text,
            screens: widget.screens, page: restorePageTab, maxPanes: maxPanesFor(Theme.of(context).platform));
    if (kept != null) {
      ctl.restore(kept.state);
      ref.read(sidebarWidthProvider.notifier).state = kept.sidebarWidth;
      ref.read(sidebarFoldedProvider.notifier).state = kept.sidebarFolded;
    } else if (before != null) {
      // Another profile with nothing kept: its Overview alone.
      ctl.restore(const WorkspaceState(panes: [
        WorkspacePane(id: 0, tabs: [ScreenTab(0)], active: 'screen:0'),
      ]));
    }
    _loaded = true;
  }

  void _changed() {
    if (!_loaded || _profile == null) return;
    _pending = encodeLayout(ref.read(workspaceProvider),
        sidebarWidth: ref.read(sidebarWidthProvider), sidebarFolded: ref.read(sidebarFoldedProvider));
    _timer?.cancel();
    _timer = Timer(layoutSaveDelay, _flush);
  }

  /// Writes the layout waiting, now.
  void _flush() {
    _timer?.cancel();
    _timer = null;
    final text = _pending;
    final id = _profile;
    _pending = null;
    if (text == null || id == null) return;
    _settings?.setWorkspaceLayout(id, text).catchError((Object _) {});
  }

  bool _onKey(KeyEvent e) {
    if (e is! KeyDownEvent || !mounted || !ref.read(workspaceActiveProvider)) return false;
    // Not under a dialog, a menu or a page over everything.
    if (ModalRoute.of(context)?.isCurrent == false) return false;
    final keys = HardwareKeyboard.instance;
    final mac = switch (Theme.of(context).platform) { TargetPlatform.macOS || TargetPlatform.iOS => true, _ => false };
    final primary = (mac ? keys.isMetaPressed : keys.isControlPressed) && !keys.isAltPressed;
    final ctl = ref.read(workspaceProvider.notifier);
    final k = e.logicalKey;
    if (k == LogicalKeyboardKey.tab && keys.isControlPressed) {
      ctl.cycle(keys.isShiftPressed ? -1 : 1);
      return true;
    }
    if (!primary || keys.isShiftPressed) return false;
    if (k == LogicalKeyboardKey.keyW) {
      ctl.closeActive();
      return true;
    }
    if (k == LogicalKeyboardKey.backslash) {
      final ws = ref.read(workspaceProvider);
      if (ws.active != null) ctl.openToSide(ws.active!, from: ws.activePane);
      return true;
    }
    if (k == LogicalKeyboardKey.keyP) {
      unawaited(_quickOpen());
      return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => widget.child;

  Future<void> _quickOpen() async {
    final chosen = await showDialog<QuickOpenEntry>(
      context: context,
      builder: (_) => QuickOpenDialog(screens: widget.screens, screenLabel: widget.screenLabel),
    );
    if (chosen != null && mounted) chosen.open(context, ref);
  }
}

/// Something Ctrl+P finds.
class QuickOpenEntry {
  const QuickOpenEntry({required this.key, required this.label, required this.icon, required this.open, this.isTab = false});

  /// The tab it is, or would be (`screen:1`, `task:<id>`, ...).
  final String key;
  final String label;
  final IconData icon;
  final void Function(BuildContext context, WidgetRef ref) open;

  /// It is open already, as a tab.
  final bool isTab;
}

/// Lowercase, without the marks of Vietnamese and other Latin letters: what
/// Ctrl+P compares ("viec" finds "Việc").
String foldForSearch(String s) {
  final b = StringBuffer();
  for (final r in s.toLowerCase().runes) {
    final c = String.fromCharCode(r);
    b.write(_plain[c] ?? c);
  }
  return b.toString();
}

final Map<String, String> _plain = {
  for (final MapEntry(key: plain, value: marked) in const {
    'a': 'àáạảãâầấậẩẫăằắặẳẵäå',
    'e': 'èéẹẻẽêềếệểễë',
    'i': 'ìíịỉĩïî',
    'o': 'òóọỏõôồốộổỗơờớợởỡöø',
    'u': 'ùúụủũưừứựửữüû',
    'y': 'ỳýỵỷỹÿ',
    'd': 'đ',
    'c': 'ç',
    'n': 'ñ',
  }.entries)
    for (final m in marked.split('')) m: plain,
};

/// The most shown at once.
const quickOpenLimit = 50;

/// Ctrl+P: a field and what matches it. Empty, the open tabs and the
/// screens; typed, also the tasks, events, documents and goals. Up and down
/// choose; Enter opens.
class QuickOpenDialog extends ConsumerStatefulWidget {
  const QuickOpenDialog({super.key, required this.screens, required this.screenLabel});
  final int screens;
  final ScreenLabel Function(BuildContext context, int branch) screenLabel;

  @override
  ConsumerState<QuickOpenDialog> createState() => _QuickOpenDialogState();
}

class _QuickOpenDialogState extends ConsumerState<QuickOpenDialog> {
  final _field = TextEditingController();
  int _at = 0;

  @override
  void initState() {
    super.initState();
    _field.addListener(() => setState(() => _at = 0));
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  List<QuickOpenEntry> _entries(BuildContext context) {
    final ws = ref.watch(workspaceProvider);
    final open = <String>{};
    final out = <QuickOpenEntry>[];
    for (final (pi, p) in ws.panes.indexed) {
      for (final t in p.tabs) {
        open.add(t.key);
        final (label, icon) = switch (t) {
          ScreenTab(:final branch) => (widget.screenLabel(context, branch).label, widget.screenLabel(context, branch).icon),
          PageTab() => (t.liveTitle?.call(ref) ?? t.title, t.icon),
        };
        out.add(QuickOpenEntry(
            key: t.key,
            label: label,
            icon: icon,
            isTab: true,
            open: (_, ref) => ref.read(workspaceProvider.notifier).activate(t.key, pane: pi)));
      }
    }
    for (var b = 0; b < widget.screens; b++) {
      if (open.contains('screen:$b')) continue;
      final s = widget.screenLabel(context, b);
      out.add(QuickOpenEntry(
          key: 'screen:$b',
          label: s.label,
          icon: s.icon,
          open: (_, ref) => ref.read(workspaceProvider.notifier).showScreen(b, pane: 0)));
    }
    final query = foldForSearch(_field.text.trim());
    if (query.isEmpty) return out;
    void item(String key, String title, IconData icon, void Function(BuildContext, WidgetRef) open_) {
      if (!open.contains(key) && title.isNotEmpty) out.add(QuickOpenEntry(key: key, label: title, icon: icon, open: open_));
    }

    for (final t in ref.watch(tasksByIdProvider).values) {
      item('task:${t.id}', t.title, Icons.task_alt, (c, _) => openTaskPage(c, t.id));
    }
    for (final e in ref.watch(overviewEventsProvider).valueOrNull ?? const []) {
      item('event:${e.id}', e.title, Icons.event, (c, ref) => openEventEditor(c, ref, eventId: e.id));
    }
    for (final d in ref.watch(documentTreeProvider).valueOrNull ?? const []) {
      item('doc:${d.id}', d.title, d.isPdf ? Icons.picture_as_pdf_outlined : Icons.description_outlined,
          (c, _) => openDocumentPage(c, d.id));
    }
    for (final g in ref.watch(goalsProvider(false)).valueOrNull ?? const []) {
      item('goal:${g.id}', g.title, Icons.flag_outlined, (c, _) => openGoalPage(c, g.id));
    }
    return [for (final e in out) if (foldForSearch(e.label).contains(query)) e].take(quickOpenLimit).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final entries = _entries(context);
    final at = entries.isEmpty ? 0 : _at.clamp(0, entries.length - 1);
    void choose(QuickOpenEntry e) => Navigator.of(context).pop(e);
    return Dialog(
      key: const Key('ws-quick-open'),
      alignment: Alignment.topCenter,
      insetPadding: const EdgeInsets.only(top: 64, left: 24, right: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560, maxHeight: 480),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: CallbackShortcuts(
              bindings: {
                const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                    setState(() => _at = entries.isEmpty ? 0 : (at + 1) % entries.length),
                const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                    setState(() => _at = entries.isEmpty ? 0 : (at - 1 + entries.length) % entries.length),
              },
              child: TextField(
                key: const Key('ws-quick-open-field'),
                controller: _field,
                autofocus: true,
                decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.wsQuickOpenHint),
                onSubmitted: (_) {
                  if (entries.isNotEmpty) choose(entries[at]);
                },
              ),
            ),
          ),
          if (entries.isEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
              child: Text(l.wsQuickOpenNothing, key: const Key('ws-quick-open-nothing'), style: theme.textTheme.bodyMedium),
            )
          else
            Flexible(
              child: ListView(shrinkWrap: true, children: [
                for (final (i, e) in entries.indexed)
                  ListTile(
                    key: ValueKey('ws-quick-${e.key}'),
                    dense: true,
                    selected: i == at,
                    selectedTileColor: theme.colorScheme.secondaryContainer,
                    leading: Icon(e.icon, size: 20),
                    title: Text(e.label, maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: e.isTab ? Icon(Icons.tab, size: 16, color: theme.colorScheme.onSurfaceVariant) : null,
                    onTap: () => choose(e),
                  ),
              ]),
            ),
        ]),
      ),
    );
  }
}
