# ADR-0131: The Calendar's dots in their items' colours (UX15)
- Status: Accepted (UX15, 2026-12-08; the owner's request)
- Date: 2026-12-08
- Deciders: the owner; implementation
- Related: [ADR-0115](0115-item-complete-box-path-and-colour.md) (UX4, a subtask's colour), [ADR-0130](0130-day-colours.md) (UX14)
## Context
The owner (2026-12-08): the small dots that stand for tasks and events in the Calendar's month and year views did not have the colours chosen for them. In a narrow month (a phone) the dots were "•" characters in the theme's primary colour, and in the year view each day with items had one primary dot. The week and day views, and the Timeline's month calendar, already used each item's colour.
## Decision
1. **The month view, narrow** (where the titles do not fit): one dot per item, **in the item's own colour**, at most three, then a "+".
2. **The year view**: a day's dots in **its items' colours, each colour once**, at most three, then a "+".
3. **The colour of an item** is the one the week view's blocks use: a task's own colour (a subtask: its level-1 task's); an event's own colour, else its calendar's. A task without a colour keeps the theme's tertiary colour, and an event without a colour or calendar the primary.
4. The wide month view keeps the titles (no dots).
5. No new strings, no new dependency.
## Tests
- `ui/calendar_dots_test.dart` (5): each colour once and in order; the narrow month's dots (a subtask in its task's colour, an event's colour, not the primary); more than three items; the year's dots (each colour once, a day without items); the dots widget's limit.
Mutation results are in the commit.
