# ADR-0143: The add sheet above the keyboard on a phone (UX27)
- Status: Accepted (UX27, 2026-12-14; the owner's report of the same day)
- Date: 2026-12-14
- Deciders: the owner; implementation
- Related: [ADR-0139](0139-add-sheet.md) (UX23, the add sheet), [ADR-0138](0138-small-fixes-ux22.md) (UX22, the picker sheet)
## Context
On a phone, New task or New event opened the add sheet with the keyboard up. The bar with "Open the full page" and "Add" then covered the title field, so a title could not be typed.

The cause: the sheet was pushed on a tab's own navigator. That navigator sits in the shell's body, which already shrinks for the keyboard. The sheet then made room for the keyboard a second time, from the inset it still saw. On a 740 px phone with a 300 px keyboard, the fields had 92 px left: less than the heading and the bar need, so the bar was drawn over the title.
## Decision
1. The add sheet and the picker sheet (Schedule a task / an event here, Pin a document here) open on the root navigator. The keyboard is then made room for once, by the sheet.
2. `sheetMaxHeight`: with the keyboard up, a sheet takes all the room above it; with the keyboard down, 90 % of the screen. The sheet itself stays clear of the status bar and its handle.
3. No change on wide windows: a sheet already covered the shell there.
## Tests
- `ui/add_sheet_keyboard_test.dart` (4): phones of 740 and 640 px with keyboards of 300 and 320 px; 740 and 600 px with a 330 px keyboard and text at 130 %. For a task and then an event: nothing overflows, the title can be tapped and typed in, the bar is under it, Add is above the keyboard and the title is under the status bar.
- Mutations: the root navigator and the full room with the keyboard up are both caught. A cap that also took off the status bar and the handle changed nothing (the sheet keeps clear of them itself) and was removed.
