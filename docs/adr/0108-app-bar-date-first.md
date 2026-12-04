# ADR-0108: App bars give their room to the date first (UX1)
- Status: Accepted (UX1, 2026-12-04; the owner's request)
- Date: 2026-12-04
- Deciders: the owner; implementation
- Related: [ADR-0089](0089-app-bar-options-and-one-search.md) (every main screen ends with one options menu), [ADR-0051](0051-dogfooding-pass-1.md) (the Timeline bar and the sliding title), [ADR-0099](0099-polish-reveal-drag-spaces.md)
- Note: the paused P07 T2 branch (`p07/t2-packages`) mentions an "ADR-0108" in its comments; that number is taken here, and T2 takes the next free number when P07 resumes.
## Context
The owner's request (2026-12-04):
- **Calendar.** The bar must show the date of what is on the screen first ("Fri 04 Dec" in the day view; the year too when it is another year), then, if there is room, Go to today, Previous, Next and the rest. What does not fit goes into the options menu. Previous and Next show as a pair or not at all. The same in the week, month and year views.
- **Timeline.** Previous and Next were on both sides of the month button and appeared and disappeared with the calendar, so the month moved left and right each time it opened or closed. They must come after Go to today.
Before, the Calendar's title was "Tue 10 Nov 2026" and its buttons were fixed in the `actions` of the bar, so on a phone the title was cut first.
## Decision
1. **One shared bar content, `BarTitleActions` (widgets/bar_actions.dart).** It fills the bar's title slot: the title on the left, taking the width it needs (measured with the bar's text style and the text scale); then the buttons that fit in the width left; then the options menu, which is always there and holds the buttons that did not fit, before its own entries (Search, Language, and the screen's own).
2. **Groups and priority (`fitGroups`).** Buttons come in groups; a group shows whole or goes into the menu whole (Previous and Next, Zoom out and Zoom in). Groups are taken by priority; the first one that does not fit is left out **with every group of a lower priority**, so a more important button is never in the menu while a less important one is on the bar. The order on the bar is the order of the list, not the priority.
3. **The Calendar.** Title, then Go to today (1), Previous and Next (2), Open the Timeline (3), the assistant (4), in the day and week views the night hours (5) and the zoom pair (6). The menu keeps "Manage calendars".
4. **The title of a view.** Day: "Fri 04 Dec"; week: "30 Nov – 06 Dec", or "09 – 15 Nov"; month: "December"; year: "2026". The year is added when the period is not in the current year ("Sun 03 Jan 2027", "February 2027"); a week across the new year names both years. The day of the month has two digits, as the owner wrote it. Names come from `intl` in the language of the app (ADR-0103).
5. **The Timeline.** The month button is the title and keeps its place: Go to today (1) and, with the calendar open, Previous and Next (2) come after it, then the menu. Opening or closing the calendar, turning its page, or Today appearing and going, does not move the title. Today stays as before: closed, only while today is out of sight; open, only on a page without today.
## Consequences
- The bar's buttons can be anywhere between the title and the menu; their positions depend on the width. Tests find them by key, and check the rule at many widths rather than one layout.
- The bar is measured each frame (one text layout of a short string), as the sliding title already did.
- Another screen can use `BarTitleActions` when its bar is crowded; the others keep their plain `actions`.
## Tests
`appbar_flow_test.dart` (14): `fitGroups` (room for everything; by priority, each whole; a pair is never one button; no less important button stays when a more important one goes; no room); the Calendar at 11 widths from 1400 to 300 pixels (the date whole, the pairs whole, the priority rule, what is gone is in the menu and what is on the bar is not), a menu entry that works, the titles of every view and of another year, a phone with large text; the Timeline (the month does not move when the calendar opens, turns a page or closes, or when Today comes and goes; the order title, Today, Previous, Next, menu; narrow widths; the arrows from the menu). The title strings of the older Calendar tests were updated.