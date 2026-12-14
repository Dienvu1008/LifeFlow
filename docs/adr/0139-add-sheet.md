# ADR-0139: One sheet to add a task or an event (UX23)
- Status: Accepted (UX23, 2026-12-12; the owner's list of 2026-12-12, item 4, and his choices)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [ADR-0133](0133-time-selection-on-the-grid.md) (UX17, New task/event from a span), [ADR-0138](0138-small-fixes-ux22.md) (UX22)
## Context
Adding was not the same for both kinds. A new task asked only for its title in a dialog; a new event opened a full page with every field. The owner asked for one sheet from the bottom with the fields of a task and an event. Adding something would then feel different from opening its page to edit it. His choices:
- the sheet has the title, when (start and end, or all day), repeat, a task's due date, place and notes;
- list, colour, calendar, files and checklist stay on the item's page;
- a Task | Event switch at the top keeps what was typed;
- "Open the full page" for the rest.
## Decision
1. **Where the sheet is used:**
   - the Overview's New task and New event;
   - a list's Add task and Add event (in that list);
   - a task's Add subtask, in the Overview and on its page (a task only, with no switch);
   - the Calendar's and the Time grid's New task and New event on a chosen span, with its start and end.
   A new habit keeps its own dialog.
2. **The sheet:**
   - The title is focused, with the keyboard up.
   - When: start and end; a task's due date.
   - Repeat, place (name, details, map point) and notes. Everything is on the device's clock.
   - Without times, an event is all day, with the editor's note that all-day events never overlap.
3. **The switch** keeps the title, the times, the repeat, the place and the notes. An event needs a start: one without gets today (or the span's day) at 09:00 for an hour. An event has no due date, and its start cannot be removed.
4. **Add:**
   - A task is created first; then its schedule (when there is a date or a repeat), notes and place are set. If one of those fails, the task stays and the message says what was not saved.
   - An event is made in one command, with its place, notes, repeat and list.
   - A missing title or start, a bad repeat or an unreadable map point is said in the sheet, and nothing is made.
5. **Open the full page** adds the item as Add does, then opens its own page: the task's page, or the event's editor on the event just made, where list, colour, calendar, zone, files, checklist and reminders are.
6. **Editing is unchanged:** an item that exists opens its page. Inside the sheet the event fields keep the editor's keys, so the editor's tests still read the same.
7. On a phone the switch goes under the title and "Open the full page" shrinks beside Add. The first version overflowed by 30 px at 400 wide.
8. **Strings:** 12 new messages in 14 languages. No new dependency.
## Tests
- `ui/add_sheet_test.dart` (11):
  - the fields and the focused title;
  - a task with notes and a place, and no schedule without a date;
  - a task from a span with its start and end;
  - the switch keeping what was typed, and the event made;
  - New event in no list;
  - a list's Add task and Add event in that list;
  - no title;
  - the full page of a task and of an event;
  - a subtask without the switch;
  - a phone with a large font.
- Older UI and app tests that added through the dialog or the full page now go through the sheet; those of the editor's files, place, links and reminders go through "Open the full page".
Mutation results are in the commit.
