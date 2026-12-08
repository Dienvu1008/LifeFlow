# ADR-0120: A time carries its task's subtree; subtasks ticked per time; the subtask lock (UX9)
- Status: Accepted (UX9, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0119](0119-per-time-variations.md) (UX8, subtasks per time), [ADR-0115](0115-item-complete-box-path-and-colour.md) (UX4, parents' titles), [ADR-0047](0047-overview-screen.md) (the Overview), the plan [ux4-ux9-plan.md](../roadmap/ux4-ux9-plan.md)

## Context
The owner (2026-12-05), point 4 of the UX request, about the four-level task tree:
- a scheduled parent carries its subtree;
- a scheduled child shows its ancestors' path;
- no overlap;
- a per-task lock on dragging its subtasks in the Overview.

Answers to Q5 and Q7: the inheritance is shown inside the item; a child ticked within a repeating time counts for that time only; the lock was accepted. How dragging changes a task's level, the owner will study later.

UX4 already shows the parents' titles on a scheduled subtask's item, and UX8 lets each time choose its direct subtasks.

## Decision
1. **The item carries the subtree** (`ItemSubtree` on Timeline and Calendar items).
   - The item shows its subtasks at every level, in their order, folded to "1 of 3 subtasks"; a tap unfolds them, indented by level.
   - Of the direct subtasks, only those the time has (UX8: its own choice, else its repeat's, else all).
   - **A subtask with its own schedule is left out, with everything below it.** It is its own item, with its parents' titles (UX4). No time shows twice, and nothing overlaps.
2. **Ticked for one time.**
   - On an item of a repeat (or of an extra time), a subtask's box ticks it **for that time only** (`done_subtasks` on the time's row). The subtask itself stays open, and the other times are not ticked.
   - On a one-off task's item, the box completes or reopens the subtask itself, as in the Overview.
   - The task's page opened from a time, at "Only this time", ticks its subtasks for that time too.
   - The store accepts only a live task below the task (at most four levels), never at the repeat layer, and only a change.
3. **Taken off one time.** On an item of a repeat, a direct subtask has a button that takes it off that time. This is the UX8 choice of the time's subtasks, minus that one; the others stay, including those with their own schedule.
4. **The subtask lock** (`tasks.lock_subtasks`, synced). A locked task's subtasks, at every level below it, keep their place in the Overview:
   - they have no drag handle and no long-press drag;
   - their menus have no move entries;
   - a drop or a move that would put anything among them is refused (`lockedOut`).
   The locked task itself still moves, with its subtree. Adding a subtask stays possible. It is set from the task's menu in the Overview ("Lock the subtasks" / "Unlock the subtasks", for a task with subtasks) and by a switch on the task's page.
5. **Items carry what their time has** (`AgendaItem.subtaskIds`, `doneSubtasks`), read with the UX8 place in one query per window.
6. **Records of older builds.** A task record from before v26 has no lock: it reads as unlocked (`taskOfJson`; an export of version 25 is back-filled). **A field that one side's record does not have is kept from the other side in a merge**, because a record of an older build did not change a field it does not know. Before this, an edit from an older build cleared a newer field (UX5's place and links, UX7's files, UX8's variations). This applies to every kind merged field by field.
7. **Sync.** A time's ticked subtasks merge one by one, as its checklist ticks. The lock merges as a field.
8. **Where it goes.** Purging the task and removing an extra time blank the ticks with the time's row.
9. **Store version 26.** A device on an older build says "update needed".
10. **Strings:** 6 new messages in 14 languages.

## Alternatives
- **Extra items for subtasks under a scheduled parent**: they would overlap the parent's item. Rejected: the parent's item holds them.
- **Locking only the direct subtasks**: a level-3 task could then still be dragged out of a locked level-1 task's branch. Rejected: the lock covers the whole subtree below the task.
- **Ticking a subtask on a repeating time completes the subtask**: it would be done for every later time. Rejected (Q5).

## Consequences
- A subtask ticked for one time does not count towards the subtask's own habit or goal.
- Folding is remembered while the app runs, not after a restart.
- Changing a task's level by dragging is unchanged; the owner will study it later.

## Tests
- `infrastructure/tree_times_test.dart` (7): ticks at any level for one time only, shown on the items, the subtask stays open, untick; refused ids, a trashed subtask, the repeat layer, and a repeat's choice reaching every item; purge, export (and one of schema 25), too long; the lock (stored, only a change, exported, a pulled record of schema 25 unlocked); merge of a field an older build lacks, and of the ticks.
- `ui/tree_times_flow_test.dart` (8): the subtree folded and unfolded, by level, without the scheduled subtask; ticked for one time and a direct subtask taken off it; the time's choice; a one-off task's item; the task page from a time; the lock in the Overview (no handle, no move entries, unlock) and from the menu and the page switch; `lockedOut`.

Mutation results are in the commit.
