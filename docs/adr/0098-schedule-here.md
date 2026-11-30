# ADR-0098: "Schedule a task here" and "Schedule an event here" on the Calendar
- Status: Accepted (P06c E4, 2026-11-04; the owner's answers Q5 and the request for events, [p06c-plan.md](../roadmap/p06c-plan.md))
- Date: 2026-11-04
- Deciders: the owner; implementation
- Related: [ADR-0095](0095-extra-times.md), [ADR-0097](0097-repeating-extra-times.md), [ADR-0049](0049-calendar-time-grid.md) (the tapped slot)
## Context
Tapping an empty slot of the day or week grid offered "Schedule a task here", which listed only open tasks without a schedule. The owner wants any task, already scheduled or done, and also an event.
## Decision
1. **"Schedule a task here…" lists every task** of the shown space: its title, what it has (its schedule, or "Not scheduled"), and a filter on the title. A done task is struck through and says "Done · scheduling it opens it again".
2. **What picking does:**
   - a task with no schedule gets a schedule that starts at the slot (as before);
   - a task with a schedule gets **another time** (ADR-0095) of one hour from the slot (to 23:59 at the latest), in the device zone; its own schedule is untouched;
   - a done task is **opened again first** (`TaskService.reopen`); if that fails nothing else is done and the reason is shown. The command that adds the time does not reopen it (ADR-0095).
3. **"Schedule an event here…"** lists the live events (not in the trash, not archived), with their schedule. Picking one gives it another time of one hour from the slot. A cancelled event is listed but cannot be picked: it says "un-cancel it first" (the person un-cancels it from its menu). Events always have a schedule, so they always get another time.
4. **No new commands.** The two steps for a done task are two commands, not one: a failure of the second leaves the task open and unscheduled, which is what the person can see and repeat.
## Consequences
- The old empty-state text ("Every open task already has a schedule.") is no longer used.
- A task that is a subtask, or in a shared space the person can only view, is listed like any other; a refusal from the command is shown as for every other action.
