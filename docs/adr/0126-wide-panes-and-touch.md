# ADR-0126: Readable widths in wide panes, panes that measure themselves, and room for fingers (WS4a)
- Status: Accepted (WS4a, 2026-12-07; the owner's choices)
- Date: 2026-12-07
- Deciders: the owner; implementation
- Related: [ADR-0123](0123-workspace-tabs.md) (WS1), [ADR-0124](0124-split-panes.md) (WS2), [ADR-0125](0125-workspace-memory-and-keys.md) (WS3), [ADR-0018](0018-dependency-license-policy.md) (no new dependency)
## Context
With the workspace (WS1 to WS3), screens and pages are shown in panes up to some 1400 px wide. Lists, forms and pages stretched across all of it: lines too long to read, fields far from their labels. The Calendar chose its view from the window's width, not its pane's. On an Android tablet the tab bar, its close buttons and the borders were sized for a mouse, and a swipe on the tabs dragged a tab instead of scrolling them.
The owner chose (2026-12-07):
1. Content in the middle at a readable width, as in Notion.
2. Two columns later (WS4b), in this order: a task's and a time's page; Settings; Goals as a grid.
3. The Timeline stays a list, in the middle.
4. On a tablet, a long press drags a tab; let go without moving, it offers the tab's menu.
5. WS4a first (this), then WS4b.
## Decision
1. **A readable width** (`widgets/readable_width.dart`, `ReadableWidth`):
   - lists, forms and pages are no wider than **840**, in the middle of their pane. Narrower panes are used whole.
   - It applies to the Overview, the Timeline, Habits, Goals and a goal's page, a habit's page, Settings, Profiles, Sync, Archive, Trash, a space's page, the Assistant's pages and settings, the documents' list, trash and history, a task's page, a time's pages, and the event, schedule and extra time editors.
   - **A mouse wheel over a margin scrolls what is in the middle**, as on a web page.
   - The tree is the same at every width: making a pane narrower or wider keeps what is typed and the scroll position.
   - Not changed: the Calendar and the documents' grid use the whole pane. A document's text keeps its own reading width of **760** (its editor's `maxContentWidth`), with the toolbar across the pane so that every button shows. The focus statistics (760) and the Assistant's chat (600) keep theirs.
2. **Each pane measures itself**: what a pane shows sees the pane's size as its `MediaQuery` size. The Calendar shows a month in a wide pane and a week in a narrow one, whatever the window's size.
3. **A tablet or a phone** (Android, iOS, Fuchsia):
   - the tab bar is 48 high (40 on a computer), and a tab's close button is full size (48);
   - the border between panes and the sidebar's edge are 16 wide (6 on a computer);
   - **a swipe on the tabs scrolls them**. **A long press picks a tab up** to drag it to another place, pane or the right edge. Let go without moving, it shows the tab's menu. The tab's long-press tooltip is off, so that it does not take the press.
   - A tab dropped on itself does not move (on a computer too).
4. **Tooltips tell the keys on a computer**: "Close (Ctrl+W)" and "Open to the side (Ctrl+\\)"; "⌘" instead of "Ctrl+" on a Mac; just the label on a tablet.
5. **No new dependency** (ADR-0018). **No new strings.**
## Consequences
- A page shown over everything on a computer's wide window (the workspace off) is also at the readable width.
- A widget that sizes itself from `MediaQuery` inside a pane now gets the pane's size. Dialogs, sheets and menus open on the whole window as before.
- WS4b adds two columns where the room allows it (a task's and a time's page, Settings, Goals).
## Tests
- `ui/wide_layout_test.dart` (11):
  - the readable width: 840 in the middle when wide, all of it when narrow; the wheel over either margin scrolls the list, over the list once; what is typed stays across the width;
  - the Overview at 840 in a wide pane, and all of a narrow window; Documents: the list at 840, the grid wider; a task's page at 840;
  - a pane measures itself: the Calendar's month in one wide pane, a week in two narrow ones;
  - a tablet: tab bar 48, close button 48, border and edge 16, no keys in tooltips; a swipe does not drag a tab, a long press let go shows the menu and the tab stays, a long press and a drag make a new pane;
  - a computer: tab bar 40, border 6, tooltips with Ctrl; a Mac with ⌘.
- `ui/workspace_split_test.dart`: the mouse drag of tabs runs as on Windows (the tests' platform is Android otherwise).
Mutation results are in the commit.
