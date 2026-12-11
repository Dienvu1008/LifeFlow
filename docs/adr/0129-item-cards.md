# ADR-0129: Items in cards, in two styles; the Overview's complete box (UX13)
- Status: Accepted (UX13, 2026-12-08; the owner's request and choices)
- Date: 2026-12-08
- Deciders: the owner; implementation
- Related: [ADR-0115](0115-item-complete-box-path-and-colour.md) (UX4, colours and the box), [ADR-0128](0128-device-time-and-open-sheets.md) (UX12, Timeline rows)
## Context
The owner (2026-12-08) asked for the items of the Overview and the Timeline in cards, as in his earlier app my_time_manager, so that what belongs together reads as one thing: a level-1 task with its subtasks in one card. That app offers two card styles, a filled card and a coloured side bar. He wants both, and a way to hide the Overview's complete box as on the Timeline and in the Calendar. His choices:
1. A list is a large card that holds its tasks' and events' cards.
2. The side bar is the default; an item without a colour is neutral. A filled card's text must stay easy to read.
3. One setting for the complete box in the Overview, on the Timeline and in the Calendar.
## Decision
1. **Cards in the Overview** (`widgets/item_card.dart`, `overview_tree.dart` `cardPlaces`):
   - A list is a large card around its header and its items.
   - In it, each level-1 item is a card: a task with all its subtasks (indented inside the card), or an event.
   - An item in no list is a card of its own on the screen's background. The "Not in a list" header is not in a card.
   - The Overview stays a list of rows, so that each row can still be dragged. Each row draws its part of the cards: the top corners on a card's first row, the bottom corners on its last, the gaps between items' cards in the list card's colour.
2. **Cards in the Timeline**: each time is a card (its subtasks inside, as before), beside its time column.
3. **Two styles** (Settings > Appearance > Cards, device setting `ui.cardStyle`, default the side bar):
   - **Side bar**: a plain card (the theme's `surfaceContainerHighest`) with a 4 px bar of the item's colour at its side. A list's large card is lighter (`surfaceContainerLow`), with the list's colour at its side. Without a colour, the bar is neutral (`outlineVariant`).
   - **Filled**: the card is the container tone of the item's colour (Material's tonal palette from the colour), and its text and icons are the tone made to be read on it (`onPrimaryContainer`); secondary lines are a softer form of that tone. A list's large card is a light surface tone of the list's colour. Without a colour, the card is the theme's neutral container and its text the theme's.
   - The palette's 12 colours were checked in light and dark: the text on every filled card has a contrast of 4.5:1 or more (WCAG AA for body text).
4. **The complete box** in the Overview follows the same setting as the Timeline's and the Calendar's ("Complete box on items"). Hidden, a task's menu offers "Mark as completed" or "Mark as not completed". A task completed from its measurements still has no box to tick.
5. **No new dependency**. **Strings**: 4 new messages in 14 languages; the box setting's hint names the Overview too.
## Consequences
- The colour bar of UX4 and UX12 is now the card's (`ItemCardPiece`); the row's own bar is gone where it is in a card.
- The cards are drawn by a `Material`, so a row's ink shows on its card.
- The Calendar's day lists keep their rows (not asked for).
## Tests
- `ui/cards_test.dart` (10): where each row is in the cards (a list, its items, a subtask, an empty list, items in no list); the Overview's cards (a list's card around its items', a task and its subtask in one card with the level-1 colour, an event's card, an item in no list, the subtask indented in the card); the side bar and its neutral bar; filled with its tone and the text's tone; every palette colour readable (light and dark); the Timeline's cards; the style chosen in Settings; the box hidden and the menu's entry, and none when it shows.
- `infrastructure/overview_test.dart`: the card style is a device setting.
- Updated: `overview_flow_test`, `timeline_flow_test`, `ux4_items_test` (the colour is the card's).
Mutation results are in the commit.
