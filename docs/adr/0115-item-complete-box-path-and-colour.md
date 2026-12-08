# ADR-0115: Task items show their parents and the level-1 colour; the complete box can be hidden (UX4)
- Status: Accepted (UX4, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0046](0046-lists-colours-and-order-keys.md) (colours), [ADR-0047](0047-overview-screen.md) (the Overview tree), the plan [ux4-ux9-plan.md](../roadmap/ux4-ux9-plan.md)

## Context
The owner (2026-12-05), as the first of six steps (UX4–UX9):
- tasks of level 2, 3 and 4 should have the colour of their level-1 task;
- on the Timeline and in the Calendar, a subtask's item should carry the titles of all its parents, for example "Learn ML / Gradient descent / Several variables";
- the "mark as completed" box takes room on items. It should be possible to hide it, and then the item's options menu offers it.

Every task had its own colour, and items showed the task's title only.

## Decision
1. **The lineage** (`ui/task_tree.dart`): `lineageOf(byId, id)` lists the task and its parents, the level-1 task first. It stops at a parent that is not loaded (trashed, or in another space) and at a cycle. `ancestorTitlesOf` gives the parents' titles. `tasksByIdProvider` indexes the loaded tasks.
2. **Colour** (`shownColorIndexOf`): a subtask always shows its level-1 task's colour.
   - It applies to the Overview row's bar, the Timeline's bar and day marks, the Calendar's blocks and chips, and the task page.
   - A subtask's own stored colour is kept but not shown. If the subtask becomes a level-1 task again, its own colour shows again.
   - A subtask's menu has no "Colour…" entry. Its page shows "Same as {level-1 task}", and a tap opens that task, where the colour is chosen.
   - Only the display changes; nothing in the store changes.
3. **The parents' titles on items.**
   - **Timeline and Calendar sheet item** (`TaskOccurrenceTile`): a small line above the title with the parents' titles joined by " / ", at most two lines.
   - **Calendar day and week block:** the same line when the block is at least 44 px tall. The time then needs 58 px.
   - **Week chip:** the line between the time and the title.
   - **Screen readers** hear the whole path on blocks and chips.
   - A level-1 task has no such line. The month view keeps titles only, because it has no room.
4. **The complete box** (`AppearanceSettings.completeButton`, a device setting, key `ui.items.completeButton`, on by default):
   - The setting is under Settings > Appearance, "Complete box on items".
   - Off: Timeline and Calendar task items have no box. Their options menu starts with "Mark as completed" or "Mark as not completed", which does what the box did: one time of a repeating task, or the whole one-off task with the subtasks question.
   - A task completed automatically (from measurements) has neither the box nor the entry.
   - A stored value other than `false` shows the box.
   - The Overview rows and the task page keep their boxes.
5. **Strings:** five new messages in 14 languages.

## Consequences
- A subtask's colour can no longer be chosen. Its own colour from before stays stored, unseen, until it becomes a level-1 task again.
- Items of deep subtasks are taller by one small line on the Timeline.
- The small status mark on Calendar blocks stays; it is not a button.

## Tests
- `ui/ux4_items_test.dart` (13 tests):
  - the lineage, parents' titles and colour: four levels, a missing parent, a cycle, an unknown id;
  - the Timeline: the path above the title and the level-1 colour; a level-1 task without a path; the box by default, with no menu entry; the box hidden, so the menu marks the task completed (a one-off) and not completed (one time of a repeating task);
  - the Calendar: a day block's path and the full label; the sheet's item with its path;
  - colour: the Overview bars (level 2 and level 4 take the level-1 colour); no Colour entry for a subtask, but one for a level-1 task; the subtask's page names whose colour it has and opens that task;
  - the switch in Settings.
- `infrastructure/overview_test.dart`: the setting's default, stored, back, and a bad value.

Mutation results are in the commit.
