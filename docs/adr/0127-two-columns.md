# ADR-0127: Two columns in wide panes (WS4b)
- Status: Accepted (WS4b, 2026-12-07; the owner's choices in ADR-0126)
- Date: 2026-12-07
- Deciders: the owner; implementation
- Related: [ADR-0126](0126-wide-panes-and-touch.md) (WS4a, readable widths), [ADR-0018](0018-dependency-license-policy.md) (no new dependency)
## Context
WS4a kept lists, forms and pages at a readable width of 840 in the middle of a wide pane. On a pane of 1100 or more that leaves wide margins, and a task's page is long: its notes and subtasks, then its plan, place, links, files and documents. The owner chose two columns where there is room, in this order: a task's and a time's page; Settings; Goals as a grid (ADR-0126, choice 2). The Timeline stays a list in the middle (choice 3).
## Decision
1. **Two columns** (`widgets/two_columns.dart`, `TwoColumns`) from a pane of **1080** (`twoColumnsMinWidth`), together no wider than **1240**, in the middle. The left column takes three fifths, the right two fifths, each scrolling on its own. Narrower: one list at the readable width, the left column's parts first.
   - Both groups keep their state when the pane changes between one and two columns (a note being typed, a checklist being edited).
2. **A task's page**: on the left its title, list or parent, assignee, colour, notes, checklist and subtasks; on the right its place, plan (schedule, extra times, habit and target, focus, goals), links, files and documents. In one column, the subtasks now come before the place and the plan.
3. **A time's page** (a task's time, an event's time): on the left the time, its notes and checklist and (a task's) subtasks; on the right its place and the changes of this time (an event's), links, files and documents.
4. **Settings**: from 1080, the list of its parts on the left (Appearance, Tasks, Calendar, Measured tasks, Reminders, Sync and assistant, About) and the chosen part alone on the right. Appearance is shown first; the choice is not kept between starts. Narrower: one long list as before.
5. **Goals**: from a pane of **900**, the active and archived goals are cards in a grid (at most 400 wide, so 2 or 3 side by side), each with its kind, state, date and progress; a card opens its goal. The trash stays a list.
6. **No new dependency** (ADR-0018). **Strings**: 2 new messages in 14 languages (the short names "Measured tasks" and "Sync and assistant").
## Consequences
- Two panes side by side are each narrower than 1080, so each shows one column.
- A test of a wide window that looks for a task page's list finds two scroll views instead; the existing tests run at a width of 1000 and see one column.
## Tests
- `ui/two_columns_test.dart` (8): the widget (side by side and the width, one list when narrow, what is typed kept); a task's page in a wide pane (which parts on which side) and in a narrow one; a time's page; Settings in a wide pane (parts, choosing one, a setting changed there) and a narrow one; Goals as a grid of cards that open the goal, and a list when narrow.
- `ui/wide_layout_test.dart`: a task's page under the two columns' width keeps the readable width.
Mutation results are in the commit.
