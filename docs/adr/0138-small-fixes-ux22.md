# ADR-0138: New task on the Overview's +, a tap on a link, the picker as a sheet, day and week fitting the height (UX22)
- Status: Accepted (UX22, 2026-12-12; the owner's list of 2026-12-12, items 1, 2, 3 and 7)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [ADR-0136](0136-link-preview-style.md) (UX20, the preview), [ADR-0133](0133-time-selection-on-the-grid.md) (UX17, Schedule here), [ADR-0134](0134-timeline-time-grid.md) (UX18, a grid fitting the height)
## Context
The owner asked for four small changes:
1. The Overview's + said "Add task" beside "New list" and "New event".
2. A tap on a `[[…]]` link in a document showed neither the sheet nor the popup (UX20); it put the caret there, and on Android brought up the keyboard. The cause: while a document is edited, flutter_quill opens a link only on Ctrl+click on a desktop and on a long press on a phone. The earlier tests called the link handler directly, so they never tapped.
3. "Schedule a task/an event here" opened a dialog whose search field took the focus, so the keyboard came up and left room for only a few items.
4. The day and week views opened at a fixed 48 px an hour. He wants them to open with the hours reaching the bottom of the screen, and zoom from there.
## Decision
1. **The Overview's +** says "New task" (the Calendar's message). The list's own menu keeps "Add task" and "Add event" as a pair.
2. **A plain tap on a `[[…]]` link** shows its preview, as the sheet or the popup chosen in Settings (UX20). This uses Quill's custom recognizer for links of our scheme only; a web link still puts the caret there.
   - The editor lets go of the focus: no caret, no keyboard, also after the preview closes. On Android, the editor's own tap would take the focus back, and the preview closing would give it back.
3. **The picker is a sheet from the bottom**, three quarters of the height, most of it for the list.
   - The search is a button to the right of the title ("Schedule which task?").
   - The field, and the keyboard with it, appear only when that button is tapped; tapping it again closes the search.
4. **Day and week open fitting the height.**
   - The hours shown (the folded night as its band) fill the grid down to the bottom of the screen, behind the view switcher, with nothing to scroll.
   - Zooming (buttons, Ctrl+wheel, pinch) goes up from there and never below it. Zoomed, the hours scroll, with room under the last one.
   - Each time the day or week view is newly shown (from month or year, or switching between them), it fits again. Paging days keeps the zoom.
   - Widget tests of the zoomed grid open it at 48 px an hour (`calendarOpeningHourHeightProvider`); the app opens it fitted.
5. No new strings, no new dependency.
## Tests
- `ui/ux22_test.dart` (5): New task on the +; week (wide) and day (phone) fitting the height with nothing to scroll, and the last hour ending at the grid's bottom; zoom in scrolls, zoom out stops at the fit, and a newly shown view fits again; the whole day with the night shown.
- `ui/link_preview_test.dart`: a real tap on a `[[link]]` on Windows and Android shows the preview, without keeping or getting back the focus; a tap on a web link copies nothing.
- `ui/calendar_grid_flow_test.dart`: the picker as a sheet, the search beside the title, the field only after it is tapped, the list most of the height; zoom out stopping at the fit.
Mutation results are in the commit.
