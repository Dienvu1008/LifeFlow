// UX26 (ADR-0142): arranging the navigation on this device: drag a
// destination by its handle to another place, untick one to hide it. Each
// change is kept at once; "As at first" puts back the app's own order.
import 'dart:math' as math;

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'l10n.dart';
import 'nav_layout.dart';
import 'shell.dart' show screenLabelOf;

Future<void> showNavArrange(BuildContext context) =>
    showDialog<void>(context: context, builder: (_) => const NavArrangeDialog());

class NavArrangeDialog extends ConsumerWidget {
  const NavArrangeDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final layout = ref.watch(navLayoutProvider);
    final order = navOrderOf(layout);
    void set(NavLayout next) => ref.read(navLayoutProvider.notifier).set(next);
    final height = math.min(64.0 * order.length, MediaQuery.sizeOf(context).height * 0.6);
    return AlertDialog(
      key: const Key('nav-arrange-dialog'),
      title: Text(l.navArrangeTitle),
      contentPadding: const EdgeInsets.fromLTRB(8, 12, 8, 0),
      content: SizedBox(
        width: 380,
        height: height,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Text(l.navArrangeHint, style: Theme.of(context).textTheme.bodySmall),
          ),
          Expanded(
            child: ReorderableListView(
              key: const Key('nav-arrange-list'),
              buildDefaultDragHandles: false,
              onReorderItem: (from, to) => set(navMoved(layout, from, to)),
              children: [
                for (var i = 0; i < order.length; i++)
                  () {
                    final b = order[i];
                    final s = screenLabelOf(context, b);
                    final always = b == settingsBranch;
                    return ListTile(
                      key: ValueKey('nav-item-${navKeys[b]}'),
                      leading: ReorderableDragStartListener(
                        index: i,
                        child: Tooltip(
                          message: l.navArrangeDrag(s.label),
                          child: Icon(Icons.drag_indicator, key: ValueKey('nav-drag-${navKeys[b]}')),
                        ),
                      ),
                      title: Row(children: [
                        Icon(s.icon, size: 20),
                        const SizedBox(width: 12),
                        Expanded(child: Text(s.label)),
                      ]),
                      subtitle: always ? Text(l.navArrangeAlways) : null,
                      trailing: Checkbox(
                        key: ValueKey('nav-shown-${navKeys[b]}'),
                        value: !navHidden(layout, b),
                        onChanged: always ? null : (v) => set(navShown(layout, b, v ?? true)),
                      ),
                    );
                  }(),
              ],
            ),
          ),
        ]),
      ),
      actions: [
        TextButton(
          key: const Key('nav-arrange-reset'),
          onPressed: layout.isDefault ? null : () => set(const NavLayout()),
          child: Text(l.navArrangeReset),
        ),
        FilledButton(
          key: const Key('nav-arrange-done'),
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l.navArrangeDone),
        ),
      ],
    );
  }
}
