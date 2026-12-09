// UX8 (ADR-0119): what differs per time, on a task's page opened from one
// time. A bar chooses what a change applies to: every time (the task), every
// time of this repeat (its rule, or one repeating extra time), only this
// time. Each section shows what that layer has and where it comes from; a
// change is made at that layer; "Remove this change" gives back the one before.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../providers.dart';
import '../schedule_text.dart' show formatDate;
import '../task_actions.dart' show reportResult;
import 'place_links.dart';

/// What a change applies to, for [time].
class TimeLayerBar extends ConsumerWidget {
  const TimeLayerBar({super.key, required this.time, required this.layer, required this.onChanged, this.everyTime = true});
  final ChecklistTime time;

  /// UX10 (ADR-0121): false on a time's page, where every time is changed
  /// on the item's own page.
  final bool everyTime;
  final TimeLayer layer;
  final ValueChanged<TimeLayer> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final today = ref.watch(todayProvider)();
    final date = time.originalDate;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l.tvScope, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 4),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SegmentedButton<TimeLayer>(
            key: const Key('tv-bar'),
            showSelectedIcon: false,
            segments: [
              if (everyTime) ButtonSegment(value: TimeLayer.task, label: Text(l.tvEveryTime, key: const Key('tv-task'))),
              if (time.hasSeries)
                ButtonSegment(value: TimeLayer.series, label: Text(l.tvThisRepeat, key: const Key('tv-series'))),
              ButtonSegment(
                value: TimeLayer.occurrence,
                label: Text(date == null ? l.tvOnlyThisTime : l.tvOnlyDate(formatDate(date, today: today)),
                    key: const Key('tv-occurrence')),
              ),
            ],
            selected: {layer},
            onSelectionChanged: (s) => onChanged(s.single),
          ),
        ),
      ]),
    );
  }
}

/// Where a value shown at [layer] comes from, and "Remove this change" when
/// it was set at [layer].
class TimeSourceLine extends StatelessWidget {
  const TimeSourceLine({super.key, required this.from, required this.layer, required this.onClear, required this.field});
  final TimeLayer from;
  final TimeLayer layer;
  final Future<void> Function() onClear;
  final String field;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final here = from == layer;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
      child: Row(children: [
        Expanded(
          child: Text(
            here ? l.tvSetHere : (from == TimeLayer.series ? l.tvFromRepeat : l.tvFromTask),
            key: ValueKey('tv-from-$field'),
            style: theme.textTheme.bodySmall?.copyWith(color: here ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant),
          ),
        ),
        if (here) TextButton(key: ValueKey('tv-clear-$field'), onPressed: onClear, child: Text(l.tvClear)),
      ]),
    );
  }
}

/// The notes of [time] at [layer]: what it has (from that layer or the one
/// before), changed for that layer only. Empty notes saved here mean none
/// for these times.
class TimeNotesField extends ConsumerStatefulWidget {
  const TimeNotesField({super.key, required this.time, required this.layer, required this.notes});
  final ChecklistTime time;
  final TimeLayer layer;
  final TimeValue<String?> notes;

  @override
  ConsumerState<TimeNotesField> createState() => _TimeNotesFieldState();
}

class _TimeNotesFieldState extends ConsumerState<TimeNotesField> {
  late final _c = TextEditingController(text: widget.notes.value ?? '');
  final _focus = FocusNode();
  late String _shown = widget.notes.value ?? '';

  @override
  void initState() {
    super.initState();
    _c.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(TimeNotesField old) {
    super.didUpdateWidget(old);
    final now = widget.notes.value ?? '';
    // Changed elsewhere, or the change removed: shown unless being edited
    // here with words not saved yet (another layer always shows its own).
    if (now != _shown && (_c.text == _shown || old.layer != widget.layer)) {
      _shown = now;
      _c.text = now;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  bool get _dirty => _c.text.trim() != _shown.trim();

  Future<void> _save() async {
    if (!_dirty) return;
    final r = await reportResult(context, ref.read(taskChecklistsProvider).setNotes(widget.time, widget.layer, _c.text.trim()));
    if (r is CommandOk && mounted) setState(() => _shown = _c.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: TextField(
          key: const Key('tv-notes'),
          controller: _c,
          focusNode: _focus,
          minLines: 2,
          maxLines: 12,
          maxLength: 20000,
          buildCounter: (_, {required currentLength, required isFocused, maxLength}) => null,
          textCapitalization: TextCapitalization.sentences,
          decoration: InputDecoration(hintText: l.tpNotesHint, border: const OutlineInputBorder()),
        ),
      ),
      if (_dirty)
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: FilledButton(key: const Key('tv-save-notes'), onPressed: _save, child: Text(l.tpSaveNotes)),
          ),
        ),
      TimeSourceLine(
        field: 'notes',
        from: widget.notes.from,
        layer: widget.layer,
        onClear: () => reportResult(context, ref.read(taskChecklistsProvider).setNotes(widget.time, widget.layer, null)),
      ),
    ]);
  }
}

/// The place of [time] at [layer].
class TimePlaceTile extends ConsumerWidget {
  const TimePlaceTile({super.key, required this.time, required this.layer, required this.place});
  final ChecklistTime time;
  final TimeLayer layer;
  final TimeValue<PlaceInput?> place;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final times = ref.read(taskChecklistsProvider);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      PlaceTile(
        place: place.value,
        onEdit: () async {
          final r = await showDialog<(PlaceInput?,)>(context: context, builder: (_) => PlaceDialog(initial: place.value));
          if (r == null || !context.mounted) return;
          // "Remove" in the dialog: back to the place before this layer.
          await reportResult(context, times.setPlace(time, layer, r.$1));
        },
      ),
      TimeSourceLine(
        field: 'place',
        from: place.from,
        layer: layer,
        onClear: () => reportResult(context, times.setPlace(time, layer, null)),
      ),
    ]);
  }
}

/// Chooses the subtasks of [time] at [layer] among [all] (the task's own).
class TimeSubtasksControl extends ConsumerWidget {
  const TimeSubtasksControl({super.key, required this.time, required this.layer, required this.chosen, required this.all});
  final ChecklistTime time;
  final TimeLayer layer;
  final TimeValue<List<String>?> chosen;
  final List<TaskView> all;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final times = ref.read(taskChecklistsProvider);
    final ids = chosen.value;
    final shown = ids == null ? all.length : all.where((s) => ids.contains(s.id)).length;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Row(children: [
          TextButton.icon(
            key: const Key('tv-choose-subtasks'),
            icon: const Icon(Icons.checklist_rtl),
            label: Text(l.tvChooseSubtasks),
            onPressed: all.isEmpty
                ? null
                : () async {
                    final picked = await showDialog<List<String>>(
                      context: context,
                      builder: (_) => _SubtaskPicker(all: all, chosen: ids ?? [for (final s in all) s.id]),
                    );
                    if (picked == null || !context.mounted) return;
                    await reportResult(context, times.setSubtasks(time, layer, picked));
                  },
          ),
          const Spacer(),
          Text(ids == null ? l.tvAllSubtasks : l.tvSomeSubtasks(shown, all.length),
              key: const Key('tv-subtasks-count'), style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(width: 8),
        ]),
      ),
      TimeSourceLine(
        field: 'subtasks',
        from: ids == null ? TimeLayer.task : chosen.from,
        layer: layer,
        onClear: () => reportResult(context, times.setSubtasks(time, layer, null)),
      ),
    ]);
  }
}

class _SubtaskPicker extends StatefulWidget {
  const _SubtaskPicker({required this.all, required this.chosen});
  final List<TaskView> all;
  final List<String> chosen;

  @override
  State<_SubtaskPicker> createState() => _SubtaskPickerState();
}

class _SubtaskPickerState extends State<_SubtaskPicker> {
  late final _on = {...widget.chosen};

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      title: Text(l.tvSubtasksTitle),
      content: SizedBox(
        width: 400,
        child: ListView(shrinkWrap: true, children: [
          for (final s in widget.all)
            CheckboxListTile(
              key: ValueKey('tv-sub-${s.id}'),
              value: _on.contains(s.id),
              title: Text(s.title),
              onChanged: (v) => setState(() => v == true ? _on.add(s.id) : _on.remove(s.id)),
            ),
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(
          key: const Key('tv-subtasks-save'),
          // In the task's order.
          onPressed: () => Navigator.pop(context, [for (final s in widget.all) if (_on.contains(s.id)) s.id]),
          child: Text(l.save),
        ),
      ],
    );
  }
}
