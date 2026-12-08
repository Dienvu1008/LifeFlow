import 'package:application/application.dart';

/// One visible row of the task list: the task, its indentation depth (0 for a
/// root) and whether any direct child is still open (drives the choice between
/// "complete with subtasks" and "complete only this", OQ-R3).
class TaskRow {
  const TaskRow(this.task, this.depth, this.hasOpenChildren,
      [this.subtaskCount = 0]);
  final TaskView task;
  final int depth;
  final bool hasOpenChildren;

  /// All visible subtasks below this task, at any depth (asked about before
  /// moving the task to the trash).
  final int subtaskCount;
}

/// Orders a flat task list into depth-first tree order, keeping the incoming
/// (creation) order among siblings. A task whose parent is not in the list
/// (for example the parent was trashed) is shown as a root so nothing vanishes
/// silently. Cycle-safe: each task is emitted at most once.
List<TaskRow> orderTree(List<TaskView> tasks) {
  final ids = {for (final t in tasks) t.id};
  final children = <String, List<TaskView>>{};
  final roots = <TaskView>[];
  for (final t in tasks) {
    final p = t.parentId;
    if (p == null || !ids.contains(p)) {
      roots.add(t);
    } else {
      children.putIfAbsent(p, () => []).add(t);
    }
  }

  final out = <TaskRow>[];
  final seen = <String>{};
  void visit(TaskView t, int depth) {
    if (!seen.add(t.id)) return;
    final kids = children[t.id] ?? const <TaskView>[];
    final at = out.length;
    out.add(TaskRow(t, depth, kids.any((c) => !c.isDone)));
    for (final c in kids) {
      visit(c, depth + 1);
    }
    // Everything emitted after this row, inside its visit, is its subtree.
    out[at] = TaskRow(t, depth, out[at].hasOpenChildren, out.length - at - 1);
  }

  for (final r in roots) {
    visit(r, 0);
  }
  // Defensive: cycles are prevented at write time (LF-INV-TASK-003), but if
  // bad data ever reaches the UI, show the unreachable tasks as roots rather
  // than hiding them.
  for (final t in tasks) {
    visit(t, 0);
  }
  return out;
}

/// UX4 (ADR-0115): the task and its parents, the level-1 task first and the
/// task itself last. Stops at a parent that is not in [byId] (trashed, or of
/// another space) and at a cycle. Empty when [id] is unknown.
List<TaskView> lineageOf(Map<String, TaskView> byId, String id) {
  final out = <TaskView>[];
  final seen = <String>{};
  String? at = id;
  while (at != null && seen.add(at)) {
    final t = byId[at];
    if (t == null) break;
    out.add(t);
    at = t.parentId;
  }
  return out.reversed.toList();
}

/// UX4 (ADR-0115): the parents' titles of [id], the level-1 task first; empty
/// for a level-1 task.
List<String> ancestorTitlesOf(Map<String, TaskView> byId, String id) {
  final line = lineageOf(byId, id);
  if (line.length < 2) return const [];
  return [for (final t in line.take(line.length - 1)) t.title];
}

/// UX4 (ADR-0115, the owner's choice): a task of level 2, 3 or 4 always has
/// the colour of its level-1 task; its own colour is kept but not shown.
int? shownColorIndexOf(Map<String, TaskView> byId, String id) {
  final line = lineageOf(byId, id);
  return line.isEmpty ? null : line.first.colorIndex;
}

/// UX9 (ADR-0120): [parentId] or a task above it locks its subtasks, so
/// nothing moves among them (a cycle or a missing task stops the walk).
bool isLockedUnder(Map<String, TaskView> byId, String? parentId) {
  final seen = <String>{};
  var at = parentId;
  while (at != null && seen.add(at)) {
    final t = byId[at];
    if (t == null) return false;
    if (t.lockSubtasks) return true;
    at = t.parentId;
  }
  return false;
}

/// UX9: the row of [id] keeps its place (a task above it locks its subtasks).
bool isLockedRow(Map<String, TaskView> byId, String id) => isLockedUnder(byId, byId[id]?.parentId);

/// UX9: a subtask shown under a time of [rootId], and its level below it (1 =
/// a direct subtask).
typedef SubtreeRow = ({TaskView task, int depth});

/// UX9 (ADR-0120): the subtasks a time of [rootId] carries, depth first in
/// their order: of the direct ones, only [chosen] (null = all, ADR-0119); a
/// subtask with its own schedule is its own item (with its parents' titles),
/// so it is left out with what is below it.
List<SubtreeRow> subtreeOf(Iterable<TaskView> tasks, String rootId, {List<String>? chosen}) {
  final children = <String, List<TaskView>>{};
  for (final t in tasks) {
    final p = t.parentId;
    if (p != null) children.putIfAbsent(p, () => []).add(t);
  }
  for (final l in children.values) {
    l.sort((a, b) {
      final c = a.orderKey.compareTo(b.orderKey);
      return c != 0 ? c : a.id.compareTo(b.id);
    });
  }
  final out = <SubtreeRow>[];
  final seen = <String>{rootId};
  void visit(String id, int depth) {
    for (final c in children[id] ?? const <TaskView>[]) {
      if (!seen.add(c.id) || c.schedule != null) continue;
      if (depth == 1 && chosen != null && !chosen.contains(c.id)) continue;
      out.add((task: c, depth: depth));
      visit(c.id, depth + 1);
    }
  }
  visit(rootId, 1);
  return out;
}