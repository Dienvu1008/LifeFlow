# ADR-0121: A time's sheet and a time's page (UX10)
- Status: Accepted (UX10, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0119](0119-per-time-variations.md) (UX8, three layers), [ADR-0120](0120-tree-times-and-subtask-lock.md) (UX9), [ADR-0117](0117-task-checklists.md) (UX6)

## Context
The owner (2026-12-05): a tap on a Timeline item opened the whole task or event, not what it is in the time it was planned for. The detail of that time should show, and from it the whole task or event. In the Calendar, an item's bottom sheet led to the whole item too.

His answers:
1. The time's page changes "only this time" (first) or "this repeat". Every time is changed on the item's own page, so that page no longer has the bar.
2. An item that happens once opens its time's page too. A change there is a change of that time only; the item itself is changed on its own page.
3. Notes on events: yes, in a later step.
4. The time's page opens full screen, as the task's page does.
5. The Timeline too shows a bottom sheet first, as the Calendar does, so looking needs no change of screen.

## Decision
1. **The sheet** (`TimeSheetBody`), from a tap on a Timeline item or a Calendar block or chip. It shows:
   - the item's row, with its box and its menu, as in the list;
   - for a task, this time's notes (three lines) and its checklist's progress;
   - **"Details of this time"** and **"See the whole task"** (or event).
   A tap on the row in the sheet opens the time's page too.
2. **A task's time page** (`TaskTimePage`):
   - its parents' titles, its title, when ("Today · 09:00–11:00 · Repeats"), the box of this time, and the item's menu;
   - "Changes apply to: This repeat / Only {date}" (no "Every time");
   - its notes, checklist, place and subtasks (folded open, ticked for this time, taken off it), as UX8 and UX9 have them;
   - the task's links, files and documents, to open only;
   - **"See the whole task"**.
3. **An event's time page** (`EventTimePage`):
   - its title for this time, when, the item's menu, and its place (with the map);
   - "Rename this time", "Change the place of this time", "Undo the changes to this time";
   - "For this time only; the event is called …" when renamed;
   - the event's links, files and documents, to open only;
   - **"See the whole event"** (the editor).
   An edit sends the title and the place of this time together, so one does not clear the other.
4. **The task's own page** no longer takes a time: it is what the task is for every time.
5. **An item that happens once has its one time:**
   - A task that does not repeat: its time row is keyed by its date (`task:<id>@<date>`), with no repeat layer (`ChecklistTime.ofRule(…, repeats: false)`). Its notes, place, own checklist lines and subtasks for that time are kept there; the task's are not changed.
   - **Its ticks stay the task's:** its box completes the task, a subtask's box completes the subtask, and the checklist is ticked in the task's list while it follows it. It has no other time to keep them apart from (`ChecklistTime.ownTicks`).
   - An event that does not repeat takes an edit of its one time (its title and place). The time kernel now applies an edit to the one time of a one-off series. A skip, a cancel or a move of it is refused: that changes the event itself.
   - The store accepts the one date of a schedule that does not repeat for these changes only (`ScheduleRows.occurrence(oneOff: true)`), and no other date.
   - A one-time extra time of an event is changed as an extra time, so its page has no rename.
6. **No store change:** the rows are of existing kinds. An older build ignores what it does not show: an edit of a one-off event, or the row of a one-off task's time.
7. **Strings:** 13 new messages in 14 languages.

## Consequences
- Looking at a time is one tap, and closing it a swipe down; changing it is a second tap.
- Done boxes in an open sheet show the state at the time the sheet opened, as before in the Calendar.
- On Windows the time's page opens full screen; a side panel can come later.

## Tests
- `time_kernel/recurrence_test.dart`: a one-off item takes an edit of its one time; a skip, cancel or move does not apply; only its own date.
- `infrastructure/time_pages_test.dart` (5): a one-off task's time with its own notes and place (the task keeps its own; shown on its item); its one time shows the task's ticks; only on its date, no repeat layer, none without a schedule; a one-off event renamed and moved to another room for its one time, then back; a skip, cancel or move of it, or another date, refused.
- `ui/time_pages_flow_test.dart` (7): the Timeline sheet (item, notes, progress, the ways on; its row opens the page); a task's time page (when, its box, notes for this time, the task's links read only, the whole task); a task that does not repeat (no bar, its notes for that time, its ticks the task's); the whole task from the sheet; an event renamed and moved for one time and undone; a one-off event's time and the whole event; the Calendar's sheet.
- UX6, UX8 and UX9 tests open a time through its sheet; "Every time" goes through the task's own page.

Mutation results are in the commit.
