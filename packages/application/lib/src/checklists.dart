// UX6 (ADR-0117): a task's checklist, and the checklist of each time of a
// repeating task (or of an extra time): the task's list ticked for that time,
// or a list of its own (changed for that time, or copied from an earlier
// time).
import 'package:domain/domain.dart' show ChecklistItem;
import 'package:foundation/foundation.dart';

import 'command.dart';
import 'places.dart';

export 'package:domain/domain.dart'
    show
        ChecklistItem,
        checklistProblem,
        decodeChecklist,
        encodeChecklist,
        maxChecklistIdLength,
        maxChecklistItemLength,
        maxChecklistItems,
        normalizeChecklist;

/// One time of a task with its own ticks: an occurrence of the task's
/// repeat ([extraId] null), one of a repeating extra time, or a one-time
/// extra time ([originalDate] null).
class ChecklistTime {
  /// The time of the task's own schedule on [originalDate]. UX10 (ADR-0121):
  /// [repeats] false: the one time of a task that does not repeat.
  const ChecklistTime.ofRule(this.taskId, LocalDate this.originalDate, {this.repeats = true}) : extraId = null;
  const ChecklistTime.ofExtra(this.taskId, String this.extraId, {this.originalDate}) : repeats = originalDate != null;

  /// Its schedule repeats (a repeat of the task, or a repeating extra time).
  final bool repeats;
  final String taskId;
  final String? extraId;
  final LocalDate? originalDate;

  /// UX8 (ADR-0119): this time belongs to a repeat (the task's rule, or a
  /// repeating extra time) whose every time can share a variation. A
  /// one-time extra time is its own and only time.
  bool get hasSeries => originalDate != null && repeats;

  /// UX10: its ticks (checklist, subtasks, done) are its own; false for the
  /// one time of a task that does not repeat, whose ticks are the task's.
  bool get ownTicks => extraId != null || repeats;

  @override
  bool operator ==(Object other) =>
      other is ChecklistTime && other.taskId == taskId && other.extraId == extraId && other.originalDate == originalDate;

  @override
  int get hashCode => Object.hash(taskId, extraId, originalDate);

  @override
  String toString() => 'ChecklistTime($taskId${extraId == null ? '' : '#$extraId'}@$originalDate)';
}

/// UX8 (ADR-0119): where a value of one time comes from, each layer over the
/// one before: the task, every time of its repeat (its rule or one repeating
/// extra time), this one time.
enum TimeLayer { task, series, occurrence }

/// A value of one time and the layer it comes from.
class TimeValue<T> {
  const TimeValue(this.value, this.from);
  final T value;
  final TimeLayer from;
}

/// The checklist of one time: the lines with this time's ticks.
class TimeChecklist {
  const TimeChecklist({required this.items, required this.from});
  final List<ChecklistItem> items;

  /// UX8: whose list it is (the task's, the repeat's, this time's own).
  final TimeLayer from;

  /// This time has a list of its own; false: the task's (or the repeat's)
  /// list, ticked here.
  bool get own => from == TimeLayer.occurrence;
}

/// UX8 (ADR-0119): what one time has, as seen from a layer: notes ('' =
/// none), the place, the subtasks (their ids; null = all of them) and the
/// checklist.
class TimeDetails {
  const TimeDetails({
    required this.notes,
    required this.place,
    required this.subtasks,
    required this.checklist,
    this.doneSubtasks = const {},
  });
  final TimeValue<String?> notes;
  final TimeValue<PlaceInput?> place;
  final TimeValue<List<String>?> subtasks;
  final TimeChecklist checklist;

  /// UX9 (ADR-0120): the subtasks (at any level) ticked for this one time.
  final Set<String> doneSubtasks;
}

/// The list of an earlier (or another) time, to copy.
class EarlierChecklist {
  const EarlierChecklist({required this.time, required this.items});
  final ChecklistTime time;
  final List<ChecklistItem> items;
}

/// Read and change the checklists of a task's times, in the ACTIVE profile.
/// The task's own list is changed with `TaskService.setChecklist`.
abstract interface class TaskChecklists {
  /// The checklist of [time], following the task's list and this time's row.
  Stream<TimeChecklist> watch(ChecklistTime time);

  /// Ticks or unticks the line [itemId] for [time] only.
  Future<CommandResult> tick(ChecklistTime time, String itemId, {required bool done});

  /// Gives [time] a list of its own; null: it follows the task's list again
  /// (the ticks of the lines both have are kept). UX8: [layer] series gives
  /// every time of its repeat the list (no ticks there).
  Future<CommandResult> setOwn(ChecklistTime time, List<ChecklistItem>? items, {TimeLayer layer = TimeLayer.occurrence});

  /// UX8 (ADR-0119): what [time] has, as seen from [at] (series: what every
  /// time of its repeat has; this time's own changes are left out).
  Stream<TimeDetails> watchDetails(ChecklistTime time, {TimeLayer at = TimeLayer.occurrence});

  /// UX8: the notes of [time] at [layer] (series or occurrence); '' = none
  /// there; null = as the layer before.
  Future<CommandResult> setNotes(ChecklistTime time, TimeLayer layer, String? notes);

  /// UX8: the place at [layer]; null = as the layer before.
  Future<CommandResult> setPlace(ChecklistTime time, TimeLayer layer, PlaceInput? place);

  /// UX8: the subtasks (ids of the task's own subtasks) at [layer]; null =
  /// as the layer before.
  Future<CommandResult> setSubtasks(ChecklistTime time, TimeLayer layer, List<String>? subtaskIds);

  /// UX9 (ADR-0120): ticks the subtask [subtaskId] (one below the task, at any
  /// level) for [time] only; the subtask stays open.
  Future<CommandResult> tickSubtask(ChecklistTime time, String subtaskId, {required bool done});

  /// The lists of the task's other times that had their own, the latest
  /// first (at most [limit]).
  Future<List<EarlierChecklist>> earlier(String taskId, {ChecklistTime? except, int limit = 20});
}
