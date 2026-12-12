# ADR-0133: Choosing a span of time on the Calendar's day and week grid (UX17)
- Status: Accepted (UX17, 2026-12-12; the owner's request and choices of 2026-12-09)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [ADR-0132](0132-timeline-labels-card-and-docs-dial.md) (UX16, the shared speed dial), [ADR-0121](0121-time-sheets-and-pages.md) (UX10, a time's sheet)
## Context
The owner asked for the day and week grid to work like Google Calendar's:
1. A tap on an empty slot shows a small frame with a dot at its top and bottom. Dragging a dot makes the span longer or shorter.
2. At the same time a speed dial (as in the Overview) offers New event, New task, Schedule a task here and Schedule an event here. Its X lets go of the dial and the frame. "New all-day event" goes from the slot.
3. A tap on an item shows its sheet and a frame around the item. Dragging the frame's dots changes the item's start and end.
4. Long-press drag and drop of items stays as it is.
His choices: a new frame lasts 1 hour, in steps of 15 minutes; a new task from the frame gets both its start and end; the item's sheet does not block the grid; stretching one time of a repeat changes that time only.
## Decision
1. **The selection** is one state for the screen (`calendarSelectionProvider`: a day, a start and an end, and the item when it is one). A tap on an empty slot sets it to an hour from that slot. Paging or changing the view clears it, and so does the dial's X or any choice in the dial.
2. **The frame** is drawn in its day's column with its times ("14:30–15:30") and two dots (28 px to touch). A dot moves its edge in 15-minute steps, stays inside the day and never leaves less than 15 minutes.
3. **The dial** is UX16's `SpeedDial`, shown open while a new span is chosen, above the view switcher. New event and New task take the span's start and end (the event editor got an `endTime`). Schedule a task here and Schedule an event here use the span the same way. The slot's bottom sheet and its all-day choice are gone.
4. **An item tapped on the grid** opens its time's sheet as a persistent (non-modal) bottom sheet, so the grid still answers: a tap on a slot closes the sheet and starts a new span. Inside a time's sheet, `closeTimeSheet` closes it in its own way (`TimeSheetScope`) instead of popping a route.
5. **Its frame's dots** change the item's times (`retimeEntry`) when it can be dragged and starts and ends on the same day; otherwise the frame shows without dots. A one-off task or event gets a new start and end. One time of a repeating task or event, or an extra time, is moved for that time only, with its own length.
6. **No schema change.** The length of one moved time rides in the move exception's existing `patch` JSON as `{"minutes": N}` (at most 7 days; it needs a time). `recordSchemaVersion` stays 27. Earlier, a new column (schema 28) was thought necessary; it was rejected because an older build that rewrites the whole row would drop it while syncing. An older build ignores the patch of a move and shows the series' length for that time.
7. **A fix on the way:** dragging a one-off event dropped its place, links, files and notes. Every change of an event's times now copies all of its fields (`eventAt`).
8. No new dependency and no new strings (the dial reuses the slot sheet's labels).
## Tests
- `ui/time_selection_test.dart` (16): the frame and the four choices (no all-day); the dots growing, shrinking and never under 15 minutes; a new task and a new event taking the span; the X; paging; an item's sheet beside the grid with its frame; a one-off event's end dragged with its place, links and notes kept; one time of a repeating event, of a repeating task and of a repeating extra time of each; an event into the next day and a done task framed without dots; Details of this time from the sheet, which does not come back.
- `time_kernel/recurrence_test.dart`, `infrastructure/task_scheduling_test.dart`, `events_calendar_test.dart`, `extra_repeat_test.dart`: a moved time with its own length, written and read back, and bad lengths refused.
- The Calendar's flow tests were updated for the frame and the dial.
Mutation results are in the commit.
