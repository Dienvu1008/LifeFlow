# ADR-0119: What differs per time: notes, place, checklist and subtasks in three layers (UX8)
- Status: Accepted (UX8, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0117](0117-task-checklists.md) (UX6, a checklist per time), [ADR-0116](0116-place-links-documents.md) (places), [ADR-0097](0097-repeating-extra-times.md) (repeating extra times), the plan [ux4-ux9-plan.md](../roadmap/ux4-ux9-plan.md)

## Context
The owner (2026-12-05), point 3 of the UX request: the notes and checklist, the location and the subtasks can differ in a given time. His examples:
- room D-505 changed to E-404 on 05/12 from 9 to 11;
- a weekly English class with different subtasks on Tuesday and Thursday;
- different shopping lists on Tuesday and Thursday.

Answer to Q4: three layers, each over the one before: **(a) the task; (b) each "time": its own rule, or each extra time, for all its occurrences; (c) one occurrence.**

UX6 already gave one occurrence a checklist of its own (layer c, checklist only).

## Decision
1. **The layers.** A value of one time is read from the layer closest to it that sets it:
   - (c) **this time**: the row of that time (`time_checklists`, UX6), keyed as its done tick (`task:<id>@<date>`, `extra:<extraId>@<date>`, `extra:<extraId>`);
   - (b) **this repeat**: a new record kind `seriesVariation` (table `series_variations`), one row for the task's own rule (`series:task:<taskId>`) and one for each repeating extra time (`series:extra:<extraId>`);
   - (a) **the task** itself.
   A one-time extra time is its only time: it has layer (c) but no (b).
2. **What can differ:**
   - **notes**: text; `''` set at a layer means "no notes for these times";
   - **place**: as a task's (UX5). Removing it at a layer gives back the one before;
   - **checklist**: a repeat's own list is the list its times start from and tick; a time's own list (UX6) is over it. Ticks are always of one time;
   - **subtasks**: which of the task's own (direct) subtasks belong to these times, a list of ids; none set = all. A subtask removed later simply drops out.
   Null at a layer always means "as the layer before". Files, links and events do not vary per time.
3. **The page.** Opened from a time of a repeating task, or of an extra time, the task's page shows a bar, **"Changes apply to"**, with these choices:
   - **"Every time"**: the task, edited as before;
   - **"This repeat"**: every time of this rule or extra time;
   - **"Only {date}"**: this time. This is the first choice, as UX6's checklist was. A change made from a time stays with that time unless the person chooses otherwise.
   Each section (notes, checklist, location, subtasks) shows what the chosen layer has and says where it comes from ("As the task has it", "As every time of this repeat has it", "Changed here"). "Remove this change" gives back the one before. "Choose the subtasks…" picks the subtasks of that layer; the list then shows only those.
   The bar replaces UX6's "Change the list for every time" and "Back to this time's list".
4. **Items.** Timeline and Calendar items of a repeating task show the place of their time, else of their repeat (`AgendaItem.place`), and "Open in map" opens it. Refresh follows the two tables.
5. **Commands** (task commands; the task's version moves): `setTimeField` (layer, `notes`, `place` or `subtasks`, value) and `setTimeItems` with a layer. The store checks:
   - the date is a time of the repeat or extra time, and a repeat exists for layer (b);
   - the notes length (as a task's), the place's rules, and that subtask ids are the task's own live subtasks, once each, at most 100;
   - that something changes.
   Changing one field of a row keeps the others (a tick keeps the notes of that time).
6. **Sync.** Both kinds are shared with a space with their task and are Confidential. Fields merge one by one. **Notes changed on both sides go to "Changes to review"**, as a task's notes do. A repeat's list merges line by line (UX6), and an empty own list stays its own.
7. **Where it goes.** Removing an extra time tombstones its repeat's row and its times' rows, with their content blanked. Purging the task does the same for all of them. A move to a shared space takes them along.
8. **Store version 25.** The upgrade adds three columns to `time_checklists` and the new table. An export of version 24 reads with none. Exported and pulled rows are capped, and a repeat's row must be keyed to its task and extra time. A device on an older build says "update needed".
9. **Strings:** 16 new messages in 14 languages; 4 of UX6 were removed.

## Alternatives
- **One table for both layers**: the two rows have different keys and fields (ticks only for one time). Two kinds keep each simple.
- **"Every time" first in the bar**: safer for the task's notes, but it would change UX6's approved behaviour (a change from a time is for that time). Kept as the owner approved in UX6; the bar shows it plainly.
- **Varying events too**: an event's one time can already take its own title and place (P02). Notes and subtasks do not exist on events.

## Consequences
- Subtasks chosen per time only filter what the page shows; ticking a subtask for one time and showing the subtree on items is UX9.
- Timeline items do not mark that a time has its own notes or list.

## Tests
- `infrastructure/time_variations_test.dart` (11):
  - notes in three layers, '' as none, back to the layer before;
  - refusals (nothing to change, the task layer, too long, no repeat for a one-time extra time, not a date of the rule);
  - the place on agenda items (one time, a repeat, the task's);
  - subtasks (a repeat's, one time's empty, refused ids);
  - a repeat's checklist ticked per time, seen unticked from the repeat; a tick keeps a time's other fields;
  - removing an extra time and purging;
  - a move to a shared space; export (and one of schema 24), refused rows; merge (notes to review, lists line by line).
- `ui/time_variations_flow_test.dart` (8): the bar and its first choice; notes for one time and removed, for a repeat; the place D-505 to E-404; the subtasks of a repeat; a repeat's checklist; a one-time extra time; a one-off task; the Timeline item's place.
- `ui/checklist_flow_test.dart`: the list for every time through the bar.

Mutation results are in the commit.
