# ADR-0125: The workspace remembers its layout, and answers keys (WS3)
- Status: Accepted (WS3, 2026-12-06; the owner's choices in ADR-0123)
- Date: 2026-12-06
- Deciders: the owner; implementation
- Related: [ADR-0123](0123-workspace-tabs.md) (WS1, sidebar and tabs), [ADR-0124](0124-split-panes.md) (WS2, panes), [ADR-0018](0018-dependency-license-policy.md) (no new dependency)
## Context
The owner chose that the layout is remembered (ADR-0123, choice 4). Before WS3, every start showed the Overview alone in one pane, and the sidebar at its default width. WS3 also adds the keyboard shortcuts of editors such as VS Code, which the plan put in the same step.
## Decision
1. **What is kept**: each pane's tabs (by key) and the tab it shows, the focused pane, the panes' widths, and the sidebar's width and whether it is folded.
2. **Where**: a device setting (`SettingsService.workspaceLayout`, key `ui.workspace.layout.<profile>`), **one per profile**, because page tabs name that profile's tasks, events, documents and goals. It is not profile data: never synced or exported.
3. **When**: written 400 ms after the last change (a drag of the border writes once), and at once when the profile changes or the app's shell closes. Nothing is written before the profile's layout has been read, so a slow read never loses it.
4. **Coming back**: at start, and when another profile is chosen, that profile's layout is read.
   - **Screens** come back as they were. The router follows the first pane's shown screen.
   - **Pages are made again from their keys**:
     - `task:`, `doc:` and `goal:` by their id;
     - `event:`: the editor loads in its tab;
     - `time:` and `etime:`: the time is looked for in the calendar within 31 days of its date (it may have been moved).
     A page whose item is gone says so in its tab. **A PDF tab is not kept**: its key does not hold the file.
   - What cannot be read is left out:
     - an unknown or unreadable tab, a screen that does not exist, a tab twice in a pane;
     - an emptied pane, panes over this device's most (2 on a tablet);
     - widths that do not add up, or that leave a pane under a fifth (all even then);
     - a sidebar width outside 200 to 400 (kept inside).
     The first pane always has a screen.
   - Another profile with nothing kept starts with its Overview alone; the other profile's pages close.
   - In the app, choosing another profile rebuilds every provider for its store (SR-03). The workspace is then made again, and reads the new profile's layout as at a start.
5. **Keys** (Cmd instead of Ctrl on macOS), when the workspace is shown and no dialog, menu or page over everything is open:
   - **Ctrl+W** closes the focused pane's shown tab (not the first pane's last screen).
   - **Ctrl+Tab** and **Ctrl+Shift+Tab** show the next and the previous tab of the focused pane, round.
   - **Ctrl+\\** opens the shown tab to the side (as the split button).
   - **Ctrl+P** opens a search box at the top: with nothing typed, the open tabs and the screens; typed, also the tasks, events, documents and goals whose title matches, without Vietnamese marks ("viec" finds "Việc"). Up and down choose, Enter opens (an open tab is shown in its pane; a screen in the first pane), Escape closes. At most 50 lines.
6. **A tab without a title** (a page made again before its item is read, or whose item is gone) shows "…". A time's tab made again shows its day until its task is read.
7. **No new dependency**: the keys go through Flutter's `HardwareKeyboard`; the search box is the app's own (ADR-0018).
8. **Strings**: 3 new messages in 14 languages.
## Consequences
- The router follows the first pane through one listener (a tab shown, closed, moved, or a layout restored), instead of a call after each action (WS2).
- A window that starts narrower than 840 and is made wide later keeps the screen shown then: it becomes the first pane's tab, beside the tabs restored.
- `openWorkspaceTab` opens a tab made by its page's file (`taskPageTab`, `documentPageTab`, `goalPageTab`, `eventPageTab`, `timePageTab`). Opening and restoring make the same key.
- The layout of a deleted profile stays in the device's settings (a few hundred bytes).
- The shortcut keys are not shown in the app yet; WS4 can show them in tooltips.
## Tests
- `ui/workspace_memory_test.dart` (15):
  - the layout: written and read back; what cannot be read left out; widths made even, and unreadable text; pages made again from their keys, not a PDF; restoring closes the pages left out; Ctrl+Tab round and Ctrl+W on the controller; folding marks;
  - the widgets: written a moment after a change for the active profile; at start, panes, pages, the router's screen, widths and the sidebar come back; a slow read, with nothing written over the kept layout before it; a time from the calendar, a time and an event gone; another profile has its own layout and the one left is kept; Ctrl+Tab, Ctrl+W and Ctrl+\\; Ctrl+P (open tabs and screens, arrows and Enter, items without marks, nothing matching, Ctrl+W ignored under it, Escape); the workspace off, with no keys and nothing written.
- `infrastructure/overview_test.dart`: the layout is a device setting, one per profile; null forgets it.
- `app/app_integration_test.dart`: with the real store, a task's tab on the side comes back when the app starts again.
Mutation results are in the commit.
