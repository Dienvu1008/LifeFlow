# UX device check: the improvements after P06

The owner's check, on Windows and Android, of the improvements made after P06 (one step or a few per change). The agent first runs what a headless suite can and marks it in the Result column (`auto`, `auto + anh`), as in [p06-device-check.md](p06-device-check.md); the owner checks the rest.

| # | Where | Step | Expected | Result |
|---|---|---|---|---|
| | | **UX1: app bars, the date first (ADR-0108)** | | |
| 1 | Both | Calendar, Day view on today | The bar starts with the date, for example "Fri 04 Dec" (no year); then, as room allows, Go to today, Previous and Next, the Timeline, the assistant, the night hours and the zoom buttons | **auto (appbar_flow_test: the order and the titles) + anh: how it looks** |
| 2 | Both | Go to a day of next year (or last year) | The year shows too: "Sun 03 Jan 2027" | **auto (appbar_flow_test: another year) + anh** |
| 3 | Both | Week, Month and Year views | "30 Nov – 06 Dec"; "December"; "2026"; across the new year a week names both years | **auto (calendar_layout_test, appbar_flow_test) + anh** |
| 4 | Android | The phone, Day view, then the biggest text size | The date is never cut; Previous and Next are both on the bar or both in the options menu; whatever is not on the bar is in the menu and works from there | **auto (appbar_flow_test: 11 widths and large text) + anh: on the phone** |
| 5 | Windows | Make the window narrower step by step | The buttons leave the bar from the least important (zoom, night, assistant, Timeline, then the pair, then Today) and appear in the menu; the date stays whole | **auto (appbar_flow_test) + anh: the feel while resizing** |
| 6 | Both | Timeline: open and close the month calendar several times; turn its page; go back to today | The month name does not move; Previous and Next come after Go to today (when Today shows), not on both sides of the month | **auto (appbar_flow_test: positions) + anh** |
| 7 | Android | Timeline on the phone with the calendar open | The month name first; the arrows as a pair on the bar or in the menu | **auto + anh** |