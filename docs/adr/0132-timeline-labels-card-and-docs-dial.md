# ADR-0132: Quieter Timeline items, its calendar in a card, the Documents' speed dial (UX16)
- Status: Accepted (UX16, 2026-12-09; the owner's request and choices)
- Date: 2026-12-09
- Deciders: the owner; implementation
- Related: [ADR-0121](0121-time-sheets-and-pages.md) (UX10, a time's sheet), [ADR-0129](0129-item-cards.md) (UX13, cards)
## Context
The owner (2026-12-09) asked for six changes and agreed to five steps (UX16 to UX20). UX16 is the small, data-free part:
1. Take "Repeats", "Moved" and "Another time" off the Timeline's items.
2. Put the Timeline's month calendar in a card when it shows.
3. Make the Documents' + a speed dial like the Overview's (it opened a sheet), with new kinds to come: mind map, flowchart, sketch, flashcards. Those say they are on the way.
He agreed to keep the deadline ("Due …") and an overdue item's "Planned …" on the Timeline. The labels stay in a time's sheet and page and in the Calendar's lists.
## Decision
1. **Timeline items** no longer show "Repeats", "Another time" or "Moved" (`TaskOccurrenceTile.showMarks: false` in the Timeline). Their time's sheet still does, and so do the Calendar's lists and the time's page. The Timeline's event rows never showed them.
2. **The Timeline's month calendar** is a rounded card (12, as the items' cards) with a margin, in the theme's `surfaceContainerLow`.
3. **A shared speed dial** (`widgets/speed_dial.dart`, `SpeedDial`): the + opens labelled buttons above it and becomes an X that closes them; a choice closes them too. It can follow an outside state (for UX17's Calendar grid). The Overview's + uses it, unchanged for the person (the same buttons and keys).
4. **The Documents' +** is that dial, from the + upwards: New document, Add a PDF, New mind map, New flowchart, New sketch, New flashcards. The last four show "… coming in a later version." Add a PDF still makes a document holding the PDF until UX19.
5. **Strings**: 5 new messages in 14 languages. No new dependency.
## Tests
- `ui/ux16_test.dart` (4): the Timeline's items without the three labels, its sheet with them; the calendar in a rounded card; the Documents' dial (its buttons, New document nearest the +, the X); a kind to come says so and the dial closes.
- The Overview's and Documents' existing tests run unchanged through the dial.
Mutation results are in the commit.
