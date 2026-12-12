# ADR-0134: The Timeline as a time grid ("Lưới thời gian") (UX18)
- Status: Accepted (UX18, 2026-12-12; the owner's request and choices of 2026-12-09)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [ADR-0133](0133-time-selection-on-the-grid.md) (UX17, spans on the grid), [ADR-0048](0048-timeline.md) (the Timeline), [ADR-0102](0102-documents-grid.md) (a layout kept on the device)
## Context
The owner asked for an endless week-view-like timeline:
1. The hours 0–23 down the left, the days and dates across the top ("Sat 12, Sun 13…").
2. The corner shows the month and year ("Dec 2026"), and the next month pushes it out while scrolling sideways.
3. Zooming on the hour bar changes only the height of the hours; zooming in the grid makes the days wider.
4. A way to skip the days without items.
5. Items and spans behave as on the Calendar's week view.
6. At first the day fills the screen's height, with about three days across.

His choices: the name "Lưới thời gian" (time grid); a list/grid switch in the Timeline's app bar, kept on the device; the all-day row under the dates; skipping empty days as a toggle in the menu.
## Decision
1. **The switch.** The Timeline's app bar has one button between the list and the time grid. It sits after Today and previous/next, and like them it moves into the menu when the bar has no room (UX1). The choice is a device setting (`ui.timeline.layout`, `list` by default). In the grid, the menu has "Skip days without items" / "Show every day", also a device setting (`ui.timeline.skipEmptyDays`). Both use `DeviceChoice`, which keeps a choice made before the stored one is read.
2. **The grid is the Calendar's grid.** `TimeGridView` takes an `EndlessDays`: the days before and after the anchor, and what to do near either end. With it, the grid scrolls sideways through a `CustomScrollView` centred on the anchor, so days loaded before it do not move what is in view. The day bar and the all-day row follow the grid's sideways scroll, and a drag on them scrolls it. The Calendar's day and week views are unchanged.
3. **Data.** The grid loads the Timeline's 21-day windows around the anchor (the same ranges as the list, so they are shared), one more window when the view is within two screens of an end, up to the list's limit. The windows are merged into one range, each item and overlap once (`mergeRanges`).
4. **At first:** the anchor (today, or the day chosen in the month calendar or by Today) is the first column; three columns across; the 24 hours fill the height. 00:00 is labelled too.
5. **The corner** says the month and year of the first day in view. When the next month's first day comes within the corner's width, it pushes the label out and its own comes in beside it. The app bar's month and its Today button follow the days in view.
6. **Zoom.** A pinch on the hour bar, or Ctrl+wheel over it, changes the hours' height. It is never less than the height that fits the day; above it, the hours scroll. A pinch or Ctrl+wheel in the grid changes how many days are across (1 to 14) and keeps the first day in view. While pinching, nothing scrolls. The grid's scrolling leaves Ctrl+wheel to the zoom. Zoom is kept while the app runs, as in the Calendar, and is not stored.
7. **Items and spans as on the Calendar (UX17):** the same blocks and all-day chips; a tap on a block shows its sheet beside the grid and its frame, whose dots change its times; a tap on an empty slot shows a frame and the + with the four choices; a long press drags a block to another time or day, and the grid scrolls near its edges. The Timeline's span is its own (`timelineSelectionProvider`), so the Calendar's frame and + do not appear because of it. A date opens that day in the Calendar.
8. **Skipping days** leaves only the days with items, plus today and the anchor, which always show.
9. **Not in the grid:** the list's overdue group (overdue tasks have no time today) and the night fold (the owner asked for 0–23).
10. **Strings:** 4 new messages in 14 languages. No new dependency.
## Tests
- `ui/timeline_grid_test.dart` (24):
  - the switch and its device setting; opening as a grid; the menu toggle only in the grid; a choice made before the stored one arrives;
  - three days and 24 hours at first, 00:00 to 23:00; the whole width on a wide screen; a phone width;
  - the corner's month pushed by December, and the app bar following; Today, also after the Timeline is built again;
  - days before the anchor, and more windows either way; a drag on the dates scrolls the days; the all-day row under the dates, scrolling with them;
  - a date opening the Calendar's day;
  - a span with its +, and a new task taking it; the Calendar without that span; a span let go when the days start again;
  - an event's sheet and frame, and its end dragged; a long-press drag to the next day; a held block scrolling the days near the edge;
  - skipping days and back;
  - zoom: a pinch on the hours (taller, then scrolling, never shorter than the height or taller than 160 px an hour, the hours kept while earlier days load); a pinch in the grid (one day across at most, the first day kept); Ctrl+wheel over the hours and over the days (the hours do not scroll).
- `ui/timeline_model_test.dart`: merging windows and the days shown.
- `infrastructure/overview_test.dart`: the two device settings, their defaults and a bad value.
Mutation results are in the commit.
