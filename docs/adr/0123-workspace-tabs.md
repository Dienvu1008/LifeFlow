# ADR-0123: The workspace of a wide window: a sidebar and tabs (WS1)
- Status: Accepted (WS1, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0121](0121-time-sheets-and-pages.md) (UX10, a time's page), [ADR-0018](0018-dependency-license-policy.md) (no new dependency)

## Context
The owner (2026-12-05): on Windows and Android tablets the app showed what a phone shows, wasting the room, and pages opened over everything. He asked for something like AppFlowy, Notion, VS Code and Kiro: tabs, and parts that can be resized and chosen.

His choices:
1. A sidebar and several panes with tabs.
2. Screens such as the Timeline and the Calendar are tabs too.
3. The workspace from a width of 840; panes side by side from about 1100.
4. The layout is remembered.
5. The order WS1 (sidebar and tabs), WS2 (panes side by side), WS3 (remembered, keyboard), WS4 (wide layouts of each screen). Separate OS windows come later.

Before WS1: a drawer below 600, a rail from 600, an extended rail from 840. The content was one column; task, time, event, document, goal and PDF pages were pushed over everything (`Navigator.push`, 16 places).

## Decision
1. **When**: a window of 840 or more (`LayoutClass.expanded`) with the new device setting **"Workspace on wide windows"** on (Settings > Appearance, key `ui.workspace`, on by default). Below 840, or with the setting off, nothing changes.
2. **The sidebar** is the extended rail:
   - its right edge is dragged to change its width (200 to 400, double click: 256);
   - the first button of the tab bar folds it to icons and back;
   - the painted header follows its width.
3. **The tabs** (`workspace/workspace.dart`) are in a bar over the content, which scrolls sideways when there are many.
   - **A screen tab** is one of the router's screens (Overview, Timeline, Calendar, Documents, …, Settings, Profiles). Choosing a destination in the sidebar shows its tab, made if needed, after the active one. The screens keep their state (the router's branches).
   - **A page tab** is what was pushed over everything: a task's page, a time's page (UX10), an existing event's editor, a document, a goal, a PDF. A new event's editor stays over everything until it is saved.
   - The same thing opened twice is the same tab (by key: `task:<id>`, `time:<task>@<date>#<extra>`, `event:<id>`, `doc:<id>`, …).
   - Tasks', documents' and goals' tabs follow their titles.
   - A tap shows a tab; its cross or a middle click closes it; the tab on its left is then shown. The last screen tab cannot be closed.
4. **Each page tab has its own navigator.** What the page opens inside it (a document's history) stays in the tab. **The page's own pop closes its tab**: saved, archived, trashed. A page tab keeps its state while another tab is shown.
5. **Opening a page** goes through `openWorkspacePage`: a tab when the workspace is shown (`workspaceActiveProvider`, set by the shell), else pushed as before. The future completes when the tab closes, as a pushed route's does. The openers keep their names and arguments (`openTaskPage`, `openTaskTimePage`, `openEventTimePage`, `openEventEditor`, `openDocumentPage`, `openGoalPage`, `openPdfPage`).
6. **Sheets** (UX10) stay: a tap on a Timeline or Calendar item shows its sheet, and "Details of this time" opens the time's tab.
7. **No new dependency**: the tab bar and the resize handle are the app's own (ADR-0018).
8. **Strings**: 2 new messages in 14 languages.

## Consequences
- Page tabs are kept while the window is wide; made narrow, the screens show as before and the page tabs come back when it is wide again.
- The layout is not remembered yet (WS3), and there is one pane (WS2).
- Dialogs, the schedule and extra time editors, the habit page and the focus page still open over everything.

## Tests
- `ui/workspace_test.dart` (10): the controller (after the active tab, not doubled, closing shows the left one, the last screen stays, a page's tab says when it closed); screen tabs from the sidebar, shown and closed; a task as a tab, the Overview kept, the same task once, the page's trash closes its tab; a tab follows its task's title, and the sidebar's current screen shows again from a page tab; a middle click; a time's sheet then its page as a tab, and the whole task from it; the sidebar resized and folded; a narrow window; the setting.
- `app/app_integration_test.dart`: with the real store, a task as a tab, renamed, the Overview kept, trashed.
- The existing UI and integration tests run with the workspace off (`FakeWorld.look`), as most run at a width of 1000.

Mutation results are in the commit.
