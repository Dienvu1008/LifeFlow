# ADR-0140: Choosing an item's times on the time grid, and its times on its page (UX24)
- Status: Accepted (UX24, 2026-12-14; the owner's list of 2026-12-12, items 5 and 6, and his choices)
- Date: 2026-12-14
- Deciders: the owner; implementation
- Related: [ADR-0133](0133-time-selection-on-the-grid.md) (UX17, spans on the grid), [ADR-0134](0134-timeline-time-grid.md) (UX18, the Timeline's time grid), [ADR-0139](0139-add-sheet.md) (UX23)
## Context
A task's or an event's times were set in fields: a start and an end, and extra times one by one in their own section. Nothing showed what else was planned at that time. The owner asked for:
- a time grid in the editor, to choose several spans, with a switch on the right of When, above Start and End;
- the other planned items shown on that grid, so the free time is visible; any time can still be chosen;
- the first span is the item's own time, the others are its extra times; the same for events;
- a repeating item shows every occurrence, so one occurrence can be moved to a free time;
- on the item's page, its times as a grid or as a list, with a switch, the grid first.
## Decision
1. **The switch** (key `when-grid`) sits on the right of the When title in the task's schedule editor and in the event editor. It swaps Start and End for the grid and back. The deadline stays a field.
2. **Spans** (`span_drafts.dart`):
   - The first span is the item's own time; the others are extra times that do not repeat and fit in one day, sorted by start.
   - An item without its own time shows its extra times only; the first span added becomes its own time.
   - A span ends within its day; an end at midnight is saved as 23:59.
   - A start without an end is shown as one hour.
3. **On the grid** (`SpanPicker`):
   - A tap on a slot adds a span of one hour and chooses it; its dots then change its start and end.
   - Above the grid, one chip per span: a tap chooses it, its delete button removes it.
   - Other planned items are faded blocks (`busy-…`) that cannot be tapped.
   - The item's repeating times and repeating extra times stay blocks in its colour. They can be dragged; a drag moves that one occurrence only, as on the Calendar (`rescheduleEntry`).
   - The grid is endless over the Timeline's windows.
4. **Saving:**
   - Back to the fields or Save: the first span becomes Start and End.
   - The extra times are written after the schedule: removed, then changed, then added. The first failure is shown.
   - Only when the grid was opened are extra times written. Repeating extra times and those over more than one day are never touched.
   - An event's extra times are written only for an event that exists. A new event gets its own time only.
   - In the event editor the Extra times section is hidden while on the grid.
5. **Time zone:** the grid follows this device's clock. When the editor's zone is another one, the switch is off and its tooltip says to set the zone first.
6. **On its page** (`ItemTimesSection`, key `item-times`), at the end of a task's page and of an event's editor:
   - a Grid / List switch, the grid first;
   - the grid shows the item's times only;
   - the list shows its times from today on (the next four Timeline windows); a tap opens that time's page; "Nothing is planned for it yet." when there is none.
7. `TimeGridView` gets `drafts` (spans drawn as frames, the chosen one with dots). Nothing else changes for the Calendar and the Timeline.
8. **Strings:** 10 new messages in 14 languages. No new dependency.
## Tests
- `ui/span_drafts_test.dart` (5): spans of an item, midnight, the save plan (add, change, remove, repeating untouched, an extra time removed elsewhere), no own time, the `used` gate.
- `ui/schedule_on_grid_test.dart` (9):
  - the switch right of When and above Start, the grid instead of the fields, the deadline kept, others faded;
  - a tap: its own time, saved as start and end, nothing else written;
  - its own time and two extra times: one added, one removed, one changed by its dots, in that order;
  - back to the fields;
  - another zone: the switch off;
  - a repeating task: one occurrence dragged alone;
  - the event editor: its own time with the event, then its extra time;
  - its page: the grid first with its times only, the list, a tap that opens a time, nothing planned.
Mutation results are in the commit.
