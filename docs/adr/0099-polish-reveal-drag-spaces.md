# ADR-0099: Three small changes to how the app feels (P06d)
- Status: Accepted (P06d, 2026-11-04; the owner's request before the device check)
- Date: 2026-11-04
- Deciders: the owner; implementation
- Related: [ADR-0048](0048-timeline.md) (the Timeline's calendar), [ADR-0049](0049-calendar-time-grid.md) (the grid), [ADR-0065](0065-sharing-ui-and-member-names.md) (the spaces in the drawer), [ADR-0051](0051-dogfooding-pass-1.md) (dragging rows)
## Context
Three things the owner noticed while using the app: the month calendar of the Timeline appeared and vanished at once; items could not be moved on the day and week grid except by editing them; the spaces took room in the drawer all the time.
## Decision
1. **The Timeline's calendar slides.** It opens from the top edge downwards and closes back up, over 220 ms with a fade, using one widget (`AnimatedReveal`) that the drawer also uses. While closed it is not built. With the system's "reduce motion" setting it changes at once. A change of the calendar's own format (month, two weeks, week) already animated and is unchanged.
2. **Drag a block to reschedule it, in the day and the week view.**
   - A mouse drags at once; touch needs a long press, so scrolling the grid still works. A tap still opens the block.
   - While dragging, an outline with the time shows where the top of the block lands, to the nearest quarter of an hour, in the column under the pointer (so a block can change day in the week view). Near the top or bottom edge the grid scrolls by itself. A drop on the folded night hours, or where it started, does nothing.
   - The drop is a shift on the device's wall clock. **Every point of the item (start, end, deadline) moves by the same amount in its own zone**, so the length, the zone and a date-only deadline stay.
   - **What it changes:**
     - a time with no repeat: the task's schedule or the event is rewritten (for an event through its details, keeping title, place, calendar and repeat);
     - one time of a repeat: only that time is moved (as "Move this time…"), with its new hours;
     - an extra time (ADR-0095): the extra time; one time of a repeating extra time (ADR-0097): that time.
   - **What cannot be dragged:** all-day items (not in the grid), done tasks, cancelled events, and a time of a repeating task that has no start. A refusal by the command (a viewer in a shared space, a conflict of versions) is shown as for any action, and nothing else changes.
   - No new commands: the drop calls the commands the menus already use.
3. **The spaces in the drawer collapse.** The line reads "Space: <the space shown>" (Personal, or the shared space's name) with a button that collapses and expands the list (the whole line works too); the list slides as in 1. It is open at first and keeps its state while the app runs (not across restarts: it is not a setting yet). The rail on a wide screen already has the spaces as a menu and is unchanged.
## Consequences
- A moved one-off time keeps no history of where it was; the person moves it back (there is no undo of a drop yet). A moved time of a repeat can be undone from its menu ("Undo the change to this time").
- A block over several days moves by its start: dragging its second day's part moves it by that part.
- Dropping a task into another zone's wall clock is not offered: the shift is on the wall clock, so an item in another zone keeps its zone.
