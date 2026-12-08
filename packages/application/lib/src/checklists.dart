// UX6 (ADR-0117): a task's checklist, and the checklist of each time of a
// repeating task (or of an extra time): the task's list ticked for that time,
// or a list of its own (changed for that time, or copied from an earlier
// time).
import 'package:domain/domain.dart' show ChecklistItem;
import 'package:foundation/foundation.dart';

import 'command.dart';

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
  const ChecklistTime.ofRule(this.taskId, LocalDate this.originalDate) : extraId = null;
  const ChecklistTime.ofExtra(this.taskId, String this.extraId, {this.originalDate});
  final String taskId;
  final String? extraId;
  final LocalDate? originalDate;

  @override
  bool operator ==(Object other) =>
      other is ChecklistTime && other.taskId == taskId && other.extraId == extraId && other.originalDate == originalDate;

  @override
  int get hashCode => Object.hash(taskId, extraId, originalDate);

  @override
  String toString() => 'ChecklistTime($taskId${extraId == null ? '' : '#$extraId'}@$originalDate)';
}

/// The checklist of one time: the lines with this time's ticks.
class TimeChecklist {
  const TimeChecklist({required this.items, required this.own});
  final List<ChecklistItem> items;

  /// This time has a list of its own; false: the task's list, ticked here.
  final bool own;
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
  /// (the ticks of the lines both have are kept).
  Future<CommandResult> setOwn(ChecklistTime time, List<ChecklistItem>? items);

  /// The lists of the task's other times that had their own, the latest
  /// first (at most [limit]).
  Future<List<EarlierChecklist>> earlier(String taskId, {ChecklistTime? except, int limit = 20});
}
