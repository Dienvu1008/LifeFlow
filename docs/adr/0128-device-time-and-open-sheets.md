# ADR-0128: The device's clock in lists, rows that fit, open sheets, subtasks first (UX12)
- Status: Accepted (UX12, 2026-12-08; the owner's request and choices)
- Date: 2026-12-08
- Deciders: the owner; implementation
- Related: [ADR-0115](0115-item-complete-box-path-and-colour.md) (UX4), [ADR-0120](0120-tree-times-and-subtask-lock.md) (UX9), [ADR-0121](0121-time-sheets-and-pages.md) (UX10), [ADR-0127](0127-two-columns.md) (WS4b)
## Context
The owner (2026-12-08, with a screenshot of a phone-width window):
- Timeline items sometimes ran over the next day's header, in narrow windows and on phones.
- Times in the Timeline and the Overview showed their zone ("09:00 (Asia/Ho_Chi_Minh)"); he wants the device's time there, the zone only where an item is looked at.
- The spaces in the navigation drawer should start closed.
- A time's sheet should show its checklist and subtasks at once.
- On a task's page and a time's page, the subtasks should come right under the name.
He chose: the sheet shows a zone only when the item's zone is not the device's (2026-12-08, answer 2). Cards, their two styles and the Overview's box are UX13; weekend colours are UX14.
Two causes were found:
1. **A Timeline row was squeezed.** Its time column, colour bar and tile sat in an `IntrinsicHeight`. The tile's intrinsic height left out part of what it shows (a subtask's path, "Repeats", the subtasks' line), so the tile was given less than it needed and painted over the next header. A test reproduces it: a subtask's "Repeats" 24 px below its row, at 360 and at 1000 wide.
2. **The zone named, though the clock agreed.** A zone is shown when its name differs from the device's. A Windows set to Vietnam may report Asia/Bangkok (ICU's zone for "SE Asia Standard Time"), and some Android phones the old name Asia/Saigon. Items made as Asia/Ho_Chi_Minh then showed their zone, at the same time. The long label wrapped over four lines in the 64 px column.
## Decision
1. **Timeline rows** have the height of their tile: no `IntrinsicHeight`. The colour bar is the tile's start edge (`BorderDirectional`), the time on one line. A subtask count wraps instead of overflowing.
2. **The device's clock, without a zone**, in the Timeline (tasks and events, start and end), the Calendar's lists and the Overview's rows. The Time Kernel's device times are used (`deviceStart`, `deviceEnd`). The Overview's schedules are put on the device's clock by a new port method, `ZoneCatalog.inZone` (Time Kernel; summer time included). A repeat in another zone reads at its first time's hour on the device.
3. **Where an item is looked at** (a time's sheet, a time's page): the device's time, and **the item's own time and zone only when that zone shows another time**: "15:00 (09:00 Europe/Berlin)". A zone with only another name (Asia/Bangkok, Asia/Saigon) shows the same time, so nothing is added. The task's page and the editors keep the schedule as it was set, with its zone.
4. **The drawer's spaces** start closed; opened, they stay open while the app runs.
5. **A time's sheet** shows every checklist item, ticked there for that time, and its subtasks open (without the fold).
6. **Subtasks right under the name**: on a task's page under its title (before its list, colour and notes); on a time's page under the time (before its notes and checklist).
7. **No new dependency**, **no new strings**.
## Consequences
- A time's date in the Timeline is still its own day (where it is grouped); its hour is the device's. A time abroad past midnight on the device reads as "00:00" on its own day; its sheet tells the rest.
- A schedule in another zone that changes its summer time on another date than the device's zone can read an hour off in the Overview for part of the year (its first time is used).
## Tests
- `ui/timeline_rows_test.dart` (3): at 360 and 1000 wide, a row with a path, a repeat and subtasks stays inside its row and above the next day (fails with the old layout); the device's time, without a zone.
- `ui/ux12_test.dart` (8): the time text (device's, own when it differs, another name of the same time, a date only); the Overview without a zone; a time's sheet with the own time, every checklist item (ticked there) and the subtasks open; a time in the device's zone without one; a time's page; subtasks under the name on a task's page and a time's page; the spaces closed.
- `infrastructure/overview_test.dart`: `inZone` (winter and summer, past midnight, the same zone, a date, an unknown zone).
- Updated: `schedule_flow_test` (the Overview's foreign zone now on the device's clock), `spaces_flow_test` (opens the spaces, closed at first), `task_page_flow_test`, `timeline_flow_test` and `ux4_items_test` (the colour bar is the tile's edge).
Mutation results are in the commit.
