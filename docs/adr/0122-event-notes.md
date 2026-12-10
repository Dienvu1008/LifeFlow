# ADR-0122: Notes on events, for every time and for one time (UX11)
- Status: Accepted (UX11, 2026-12-05; the owner's request)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0121](0121-time-sheets-and-pages.md) (UX10, a time's page), [ADR-0119](0119-per-time-variations.md) (UX8), [ADR-0031](0031-events-calendars-conflicts.md) (events)

## Context
In UX10 the owner asked for notes on events, for every time and for one time, in a later step. Tasks have had notes since dogfooding F3 ([ADR-0051](0051-dogfooding-pass-1.md)) and per-time notes since UX8; events had none.

## Decision
1. **The event's notes**: a new column `notes` on events (plain text, at most 20 000 characters, trimmed, empty = none). They are written with the event's create and update commands, and edited in the event's editor under its links.
2. **One time's notes** go in that time's edit (the `edit` occurrence change, P02), next to its title and place: `EditEventOccurrence(notes:)`.
   - `''` means no notes that time; leaving the notes out means the event's.
   - This works for a time of a repeat, the one time of a one-off event (UX10), and a time of a repeating extra time.
   - Each `EventItem` carries the notes of its time (`notes`) and whether they are its own (`ownNotes`).
   - No new table is needed: the change of a time is already one record (an exception), and it syncs as one value.
3. **An edit is the whole change of a time.** The time's page therefore sends its title, its own notes, and its place **only when it differs from the event's**. A change of the notes then keeps the event's map point, which a place by name alone would lose. "Remove this change" on the notes sends the rest. When nothing else differs, the time's change is removed altogether.
4. **The sheet** shows the time's notes (three lines). **The time's page** has a notes field saying where they come from ("As the event has it" or "Changed here"), with "Remove this change".
5. **Sync**: an event's notes changed on both sides go to "Changes to review", as a task's notes do. A time's change merges as one value, with a review, as before.
6. **Purge** blanks the notes; a time's change already loses its patch on purge.
7. **Export**: kept and capped; an export of version 26 reads with none.
8. **Store version 27.** A device on an older build says "update needed".
9. **Strings**: one new message in 14 languages; the rest are the task notes' messages.

## Consequences
- An event's notes do not vary for every time of a repeat (no middle layer, unlike a task's in UX8); each time can have its own.
- Search does not look in event notes yet.

## Tests
- `infrastructure/event_notes_test.dart` (5): an event's notes stored, trimmed, cleared, too long refused; one time's notes over the event's, `''` as none, removed with the change, the time's title and place kept; a one-off event and a time of a repeating extra time; purge, export (and one of v26), too long refused; merge to review.
- `ui/event_notes_flow_test.dart` (4): the sheet shows a time's notes; notes for one time only (the event's place not copied), kept when the place changes, removed; a time with its own notes removed back to the event; the editor's notes.

Mutation results are in the commit.
