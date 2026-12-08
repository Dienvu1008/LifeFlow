# ADR-0117: A checklist on a task, ticked for each time, copied from an earlier time (UX6)
- Status: Accepted (UX6, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0116](0116-place-links-documents.md) (UX5), [ADR-0097](0097-repeating-extra-times.md) (ticks of one time), [ADR-0051](0051-dogfooding-pass-1.md) (notes), [ADR-0063](0063-space-sync.md) (shared spaces), the plan [ux4-ux9-plan.md](../roadmap/ux4-ux9-plan.md)

## Context
The owner (2026-12-05), point 2 of the UX request: a checklist in a task's notes, for example a "shopping" task with milk, bread and so on. Answer to Q3: for a repeating task the ticks are per time, and **a checklist from an earlier time can be used again**, "most of last week's list, with a few changes for this time".

UX8 will let notes, the checklist, the place and the subtasks differ per time in three layers (the task, each "time" with its rule, one occurrence). This step covers the first and the last layer for the checklist only.

Before UX6, checklists existed only in documents, and the task page could not know which time it was opened from.

## Decision
1. **The task's list**: a new JSON column `checklist` on tasks, `[{id, text, done}]`.
   - Each line has an id, so two devices' changes to different lines both stay.
   - Rules (`domain/checklist.dart`): at most 100 lines; each line one line of text, at most 300 characters, not blank; ids unique, at most 40 characters. Lines are trimmed.
   - **A one-off task is ticked in its list** (`done`).
2. **The list of one time** (a new record kind `timeChecklist`, table `time_checklists`): for an occurrence of a repeating task, one of a repeating extra time, or a one-time extra time.
   - Its id is the id of that time's done tick: `task:<taskId>@<date>`, `extra:<extraId>@<date>`, or `extra:<extraId>`.
   - **By default a time follows the task's list**, with its own ticks (`ticked`, the ticked line ids). A line added to the task's list shows on every time that follows it, unticked.
   - **A change made from a time is for that time only.** The first change copies the task's list, with this time's ticks, into the time's own list (`items`). An empty own list is allowed ("nothing this time").
   - **"Use the task's list again"** drops the own list. The ticks of the lines both lists have stay.
   - **"Copy the list of an earlier time…"** lists the other times that have a list of their own, the latest first (at most 20). The chosen one is copied unticked, and the person changes it from there.
   - **"Change the list for every time"** edits the task's list from a time's page.
   - The commands (`setTimeTick`, `setTimeItems`) are task commands: the task's version moves. The store checks that the date is a real time of the repeat or of the extra time, that a ticked line is on the list, and that a tick changes something.
3. **The page.** The checklist is under the notes, above the location.
   - Opened from a time on the Timeline or the Calendar (`openTaskPage(…, time:)`), it is "Checklist for Tue 10 Nov" with that time's ticks and a note: the task's list, or a list of its own.
   - Opened from the Overview, a repeating task's list is the one every time starts from. It shows without boxes, with "Ticked for each time…".
   - A line: tap to change it, × to remove it. A field at the bottom adds lines one after another, and Enter keeps the focus there for the next line.
4. **Sync.**
   - A task's `checklist` and a time's `items` merge **line by line**, from the last common copy. Lines added on either side stay. A line removed on one side goes unless the other side changed it. A line changed on both sides takes, per field (text, tick), the side that changed it, and the newer side when both did. The order is the newer side's, with the other side's new lines after their neighbour. Nothing goes to "Changes to review", because nothing is lost.
   - A time's `ticked` merges id by id: ticked on either side since then stays; unticked on either side goes.
   - The kind is shared with a space with its task (moves with it) and is Confidential (a task's text, as its notes).
5. **Where it goes.** Removing an extra time tombstones its times' lists. Deleting the task for good blanks its list and tombstones its times' lists, with their text removed.
6. **Store version 23** (`currentSchemaVersion`, `recordSchemaVersion`). The upgrade adds the column and the table. An export of version 22 reads with no checklists. A device on an older build says "update needed" for rows from this one. Exported and pulled rows are capped (`maxStoredChecklistLength` 70 000 characters, `maxStoredTickedLength`) and a time's list must be keyed to its task and time.
7. **Strings:** 26 new messages in 14 languages.

## Alternatives
- **A checklist inside the notes text** ("- [ ] milk"): ticks per time would need a copy of the notes per time, and a merge of two devices' notes would pick one whole text. Rejected.
- **A snapshot of the list per time from the start**: a line added to the task's list would not reach the times already ticked, including future ones ticked early. Rejected: a time follows the task's list until it is changed for that time.
- **Copy from another task** (a new "Shopping" task each week): not asked for; it can come later.

## Consequences
- Times do not show their progress on the Timeline or Calendar items yet.
- Lines cannot be reordered yet (new lines go to the end).
- Per-time notes, places and subtasks are UX8; the middle layer (a list per rule or per extra time, for all its times) is UX8 too.

## Tests
- `infrastructure/checklists_test.dart` (18 tests):
  - the task's list: stored, trimmed, cleared; a damaged stored list reads leniently; the rules; the handler refuses payloads that are not checklists;
  - one time: follows the task's list and is ticked alone; a line added later shows; only real lines, real times and real changes; its own list (also empty), back to the task's list with the shared ticks; earlier lists, the latest first;
  - extra times: a one-time and a repeating one; removing one takes its lists;
  - purge; export (and one of schema 22), refused rows; a move to a shared space; the kind's class and references;
  - merge: line by line, ticks one by one, inside a record.
- `ui/checklist_flow_test.dart` (11 tests): which items have per-time ticks; a one-off task's list under the notes (add, tick, change, remove, a blank line); a repeating task without a time; ticked for one time; changed for one time and back; copy from an earlier time and change it; no earlier list; change for every time from a time and back; a one-time extra time; a one-off task from the Timeline.

Mutation results are in the commit.
