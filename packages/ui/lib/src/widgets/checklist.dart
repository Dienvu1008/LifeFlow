// UX6 (ADR-0117): a task's checklist on its page, under the notes. A
// one-off task is ticked in its list; a repeating task (and an extra time)
// is ticked for each time: opened from a time on the Timeline or the
// Calendar, the page shows that time's list, which follows the task's list
// until it is changed for that time, or copied from an earlier time.
import 'dart:math';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../providers.dart';
import '../schedule_text.dart' show formatDate;
import '../task_actions.dart' show reportResult, showMessage;

final _random = Random();

/// A new line's id: unique within its list.
String newChecklistItemId() =>
    '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}${_random.nextInt(1 << 30).toRadixString(36)}';

enum _ClAction { copyEarlier, useTaskList }

/// The checklist section of [task]'s page. [time]: the page was opened from
/// that time. [repeats]: the task repeats, so its own list is edited for
/// every time and not ticked. UX8 (ADR-0119): [layer] is what the page
/// changes (the task, every time of this repeat, this time), and [list] that
/// layer's list of [time] (null: not read yet).
class ChecklistSection extends ConsumerStatefulWidget {
  const ChecklistSection({
    super.key,
    required this.task,
    required this.repeats,
    this.time,
    this.layer = TimeLayer.task,
    this.list,
  });
  final TaskView task;
  final bool repeats;
  final ChecklistTime? time;
  final TimeLayer layer;
  final TimeChecklist? list;

  @override
  ConsumerState<ChecklistSection> createState() => _ChecklistSectionState();
}

class _ChecklistSectionState extends ConsumerState<ChecklistSection> {
  Future<void> _setTaskList(List<ChecklistItem> items) =>
      reportResult(context, ref.read(taskServiceProvider).setChecklist(widget.task.id, items));

  Future<void> _setOwn(List<ChecklistItem>? items) =>
      reportResult(context, ref.read(taskChecklistsProvider).setOwn(widget.time!, items, layer: widget.layer));

  Future<void> _copyEarlier() async {
    final l = context.l10n;
    final time = widget.time!;
    final earlier = await ref.read(taskChecklistsProvider).earlier(widget.task.id, except: time);
    if (!mounted) return;
    if (earlier.isEmpty) {
      showMessage(context, l.clNoEarlier);
      return;
    }
    final today = ref.read(todayProvider)();
    final picked = await showDialog<EarlierChecklist>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(l.clEarlierTitle),
        children: [
          for (final (i, e) in earlier.indexed)
            SimpleDialogOption(
              key: ValueKey('cl-earlier-$i'),
              onPressed: () => Navigator.pop(ctx, e),
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.time.originalDate == null ? l.clAnotherTime : formatDate(e.time.originalDate!, today: today)),
                subtitle: Text(
                  [l.clItemsCount(e.items.length), e.items.take(3).map((x) => x.text).join(', ')].join(' · '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
        ],
      ),
    );
    if (picked == null || !mounted) return;
    await _setOwn([for (final i in picked.items) ChecklistItem(newChecklistItemId(), i.text)]);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final time = widget.time;
    if (time == null || widget.layer == TimeLayer.task) {
      // The task's list: ticked here for a one-off task; for a repeating one,
      // the list every time starts from.
      final ticks = !widget.repeats && time == null;
      return _ChecklistBody(
        title: l.clSection,
        items: widget.task.checklist,
        ticks: ticks,
        note: widget.repeats ? l.clPerTimeHint : null,
        actions: const [],
        onAction: (_) async {},
        onChanged: _setTaskList,
        onTick: (id, done) =>
            _setTaskList([for (final i in widget.task.checklist) i.id == id ? i.copyWith(done: done) : i]),
      );
    }
    final v = widget.list;
    if (v == null) return const SizedBox.shrink();
    if (widget.layer == TimeLayer.series) {
      // Every time of this repeat: its list, not ticked here.
      final own = v.from == TimeLayer.series;
      return _ChecklistBody(
        title: l.clSection,
        items: v.items,
        ticks: false,
        note: own ? l.clRepeatOwnNote : l.clRepeatFollowNote,
        actions: [if (own) _ClAction.useTaskList],
        onAction: (_) => _setOwn(null),
        onChanged: _setOwn,
        onTick: (_, __) async {},
      );
    }
    final today = ref.watch(todayProvider)();
    final date = time.originalDate;
    return _ChecklistBody(
      title: date == null ? l.clForThisTime : l.clForDate(formatDate(date, today: today)),
      items: v.items,
      ticks: true,
      note: switch (v.from) {
        TimeLayer.occurrence => v.items.isEmpty ? l.clEmptyOwn : l.clOwnNote,
        TimeLayer.series => l.clFollowRepeatNote,
        TimeLayer.task => l.clFollowNote,
      },
      actions: [_ClAction.copyEarlier, if (v.own) _ClAction.useTaskList],
      onAction: (a) async {
        switch (a) {
          case _ClAction.copyEarlier:
            await _copyEarlier();
          case _ClAction.useTaskList:
            await _setOwn(null);
        }
      },
      // A change made here is for this time only.
      onChanged: _setOwn,
      // UX10 (ADR-0121): the one time of a task that does not repeat ticks the
      // task's list (while it follows it): its ticks are the task's.
      onTick: (id, done) => !time.ownTicks && !v.own
          ? _setTaskList([for (final i in widget.task.checklist) i.id == id ? i.copyWith(done: done) : i])
          : reportResult(context, ref.read(taskChecklistsProvider).tick(time, id, done: done)),
    );
  }
}

class _ChecklistBody extends StatefulWidget {
  const _ChecklistBody({
    required this.title,
    required this.items,
    required this.ticks,
    required this.note,
    required this.actions,
    required this.onAction,
    required this.onChanged,
    required this.onTick,
  });
  final String title;
  final List<ChecklistItem> items;
  final bool ticks;
  final String? note;
  final List<_ClAction> actions;
  final Future<void> Function(_ClAction) onAction;
  final Future<void> Function(List<ChecklistItem>) onChanged;
  final Future<void> Function(String id, bool done) onTick;

  @override
  State<_ChecklistBody> createState() => _ChecklistBodyState();
}

class _ChecklistBodyState extends State<_ChecklistBody> {
  final _add = TextEditingController();
  final _addFocus = FocusNode();

  @override
  void dispose() {
    _add.dispose();
    _addFocus.dispose();
    super.dispose();
  }

  Future<void> _addLine() async {
    final text = _add.text.trim();
    if (text.isEmpty) return;
    if (widget.items.length >= maxChecklistItems) {
      showMessage(context, context.l10n.clTooMany(maxChecklistItems));
      return;
    }
    _add.clear();
    await widget.onChanged([...widget.items, ChecklistItem(newChecklistItemId(), text)]);
    if (mounted) _addFocus.requestFocus(); // the next line
  }

  Future<void> _edit(ChecklistItem item) async {
    final text = await showDialog<String>(context: context, builder: (_) => _EditLineDialog(text: item.text));
    if (text == null || text.trim().isEmpty || text.trim() == item.text || !mounted) return;
    await widget.onChanged([for (final i in widget.items) i.id == item.id ? i.copyWith(text: text.trim()) : i]);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final done = widget.items.where((i) => i.done).length;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 20, 4, 0),
        child: Row(children: [
          Expanded(
            child: Semantics(header: true, child: Text(widget.title, key: const Key('cl-title'), style: theme.textTheme.titleSmall)),
          ),
          if (widget.ticks && widget.items.isNotEmpty)
            Text(l.clProgress(done, widget.items.length),
                key: const Key('cl-progress'), style: theme.textTheme.bodySmall),
          if (widget.actions.isNotEmpty)
            PopupMenuButton<_ClAction>(
              key: const Key('cl-menu'),
              tooltip: l.clMenu,
              onSelected: widget.onAction,
              itemBuilder: (_) => [
                for (final a in widget.actions)
                  PopupMenuItem(
                    key: Key('cl-${a.name}'),
                    value: a,
                    child: Text(switch (a) {
                      _ClAction.copyEarlier => l.clCopyEarlier,
                      _ClAction.useTaskList => l.tvClear,
                    }),
                  ),
              ],
            ),
        ]),
      ),
      if (widget.note != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
          child: Text(widget.note!,
              key: const Key('cl-note'),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ),
      for (final i in widget.items)
        ListTile(
          key: ValueKey('cl-item-${i.id}'),
          dense: true,
          leading: widget.ticks
              ? Checkbox(
                  key: ValueKey('cl-tick-${i.id}'),
                  value: i.done,
                  semanticLabel: i.done ? l.clUntick(i.text) : l.clTick(i.text),
                  onChanged: (v) => widget.onTick(i.id, v ?? false),
                )
              : const Icon(Icons.check_box_outline_blank, size: 20),
          title: Text(i.text, style: widget.ticks && i.done ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
          onTap: () => _edit(i),
          trailing: IconButton(
            key: ValueKey('cl-remove-${i.id}'),
            tooltip: l.clRemove(i.text),
            icon: const Icon(Icons.close, size: 18),
            onPressed: () => widget.onChanged([for (final x in widget.items) if (x.id != i.id) x]),
          ),
        ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
        child: Row(children: [
          Expanded(
            child: TextField(
              key: const Key('cl-add'),
              controller: _add,
              focusNode: _addFocus,
              maxLength: maxChecklistItemLength,
              buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(hintText: l.clAddHint, isDense: true),
              onSubmitted: (_) => _addLine(),
            ),
          ),
          IconButton(key: const Key('cl-add-button'), tooltip: l.clAdd, icon: const Icon(Icons.add), onPressed: _addLine),
        ]),
      ),
    ]);
  }
}

/// Changes one line's text; pops the new text (null: cancelled).
class _EditLineDialog extends StatefulWidget {
  const _EditLineDialog({required this.text});
  final String text;

  @override
  State<_EditLineDialog> createState() => _EditLineDialogState();
}

class _EditLineDialogState extends State<_EditLineDialog> {
  late final _c = TextEditingController(text: widget.text);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.clEdit),
      content: TextField(
        key: const Key('cl-edit-text'),
        controller: _c,
        autofocus: true,
        maxLength: maxChecklistItemLength,
        buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
        onSubmitted: (v) => Navigator.pop(context, v),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(key: const Key('cl-edit-save'), onPressed: () => Navigator.pop(context, _c.text), child: Text(l.save)),
      ],
    );
  }
}
