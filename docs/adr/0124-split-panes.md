# ADR-0124: Panes side by side in the workspace (WS2)
- Status: Accepted (WS2, 2026-12-06; the owner's request and choices in ADR-0123)
- Date: 2026-12-06
- Deciders: the owner; implementation
- Related: [ADR-0123](0123-workspace-tabs.md) (WS1, the sidebar and tabs), [ADR-0018](0018-dependency-license-policy.md) (no new dependency)
## Context
WS1 gave a wide window a sidebar and one row of tabs. The owner chose "a sidebar and several panes with tabs", with panes side by side from a window of about 1100 (ADR-0123, choices 1 and 3). WS2 is that second part: two things seen at once, such as a task beside the Timeline, or a document beside the Calendar.
## Decision
1. **Panes** (`WorkspaceState.panes`): each pane has its tabs and its shown tab. One pane has the focus; a click anywhere in a pane gives it the focus, and a page opens in that pane.
   - **At most 3 panes on a computer, 2 on a tablet or phone** (from the theme's platform).
   - **The first pane is the router's**: its screen tabs are the router's branches, as in WS1. Its last screen tab cannot be closed or moved away. Choosing a destination in the sidebar shows it in the first pane, and gives that pane the focus.
   - **Another pane makes its own copy of a screen**, in its own navigator, from the router's list of screens (`shellScreens`, given to the shell as `screenOf`). Two views of the Overview, for example, each scroll on their own.
   - A pane other than the first goes when its last tab is closed or moved away; the others share its width.
2. **Opening to the side**, in the pane on the right of the focused one (made when there is room; at the most, the pane on its left):
   - Ctrl+click (Cmd+click on macOS) on anything that opens a page: a task, a time, an event, a document, a goal;
   - the split button at the end of a pane's tab bar (its shown tab);
   - "Open to the side" in a tab's menu (right click, or a long press).
   A page opened to the side is its own copy, with its own state. Without Ctrl, a page that is already open in some pane is shown there instead of opened again.
3. **The border between two panes** is dragged to change their widths. A pane is never less than a fifth of the panes' width. A double click makes all panes the same width.
4. **Tabs move between panes**:
   - dragged onto another pane's tabs (before the tab it is dropped on), its bar, or its content;
   - dragged onto the right edge (48 px) to make a new pane there, when there is room;
   - from a tab's menu: "Move to the pane on the left" or "Move to the pane on the right", and "Close the other tabs".
   A page tab moved keeps its state (its navigator moves with it).
5. **A window narrower than 1100** (but 840 or more) shows the focused pane alone. The others are kept, out of sight; choosing a destination in the sidebar brings the first pane back, and a wide window shows them all again.
6. **No new dependency**: the panes, the border and the drag of tabs are the app's own widgets (ADR-0018).
7. **Strings**: 4 new messages in 14 languages.
## Consequences
- A screen copied into another pane that goes to another screen through the router changes the first pane's screen: Settings > Sync or Assistant, and a day of the Calendar opening the Timeline. Everything else a copy shows (pages, sheets, its own scrolling and choices) stays in its pane.
- The layout (panes, their tabs and widths) is not remembered yet; that is WS3, with the keyboard shortcuts.
- A pane out of sight in a narrow window is kept as it was; a screen copy is made again when the window changes between narrow and wide.
## Tests
- `ui/workspace_split_test.dart` (12):
  - the controller: a page to the side makes a pane, then the next, then goes to the neighbour; a tablet's two panes; a page to the side is a copy, a screen another view, the same tab not doubled; moving to another pane, to a new pane, an emptied pane going, the router's last screen staying; closing a pane's last tab removes it and the sizes add up; resizing keeps a fifth, and even again;
  - the widgets: Ctrl+click opens a task on the side, and a click in the first pane gives it the focus; the split button and the border (dragged, double-clicked); a tab dragged to the right edge and back; the tab menu (to the side, right, left, close the others); a window under 1100; a tablet's two panes.
- `ui/workspace_test.dart` (10, WS1) with the tab bar's key per pane (`ws-tabs-0`).
Mutation results are in the commit.
