# ADR-0109: Focus statistics, a Focus destination, and the focus page centred (UX2)
- Status: Accepted (UX2, 2026-12-04; the owner's request)
- Date: 2026-12-04
- Deciders: the owner; implementation
- Related: [ADR-0038](0038-focus-commands-and-recovery.md) (focus sessions and their execution records), [ADR-0042](0042-focus-ui-bar-notification-recovery.md) (the focus page and bar), [ADR-0050](0050-navigation-habits-and-manual-results.md) (the destinations), [ADR-0103](0103-app-language.md) (strings in 14 languages)
## Context
The owner (2026-12-04):
- the focus page is not in the middle of the screen when it opens;
- there is no place to see focus statistics, for tasks or for focus without a task: he wants a button of its own in the navigation drawer;
- a task's own focus statistics should show on the task's page.
The data was there: a session saved when it ends leaves one execution record (`session:<id>`, its start, end and the time focused without the pauses, LF-INV-EXEC-004). Nothing read it back.
## Decision
1. **What counts.** The execution records that came from a focus session (`sessionId` set), of the personal space (sessions are personal, P04b B2), not in the trash. A session ended without saving, cancelled, running or paused does not count. The time is the time focused, without pauses.
2. **The day of a session** is the day it started, in this device's time (`DriftFocusQueries(dayOf:)`, injectable for tests).
3. **The summary is pure (`application`):** `FocusStatsView.of(entries, today, titles)`: today; the last 7 days (today and the 6 before); all time; each of the last 14 days, the oldest first, a day without focus at zero; by task, the most focused first (then the most recent, then by id), with one row for focus without a task. `TaskFocusView.of(entries)`: in all, the average, the first and last day, the 10 newest sessions. A task deleted for good still counts, as "A deleted task"; a task in the trash keeps its title.
4. **Live.** `FocusQueries.watchStats(today)` and `watchTaskFocus(taskId)` send again whenever the execution records or the tasks change (a session saved, a task renamed), as the Archive and the Trash do (ADR-0105).
5. **A Focus destination**, after Goals, in the drawer and the rail (`/focus`): the three totals as cards (side by side when there is room, else one under the other), the last 14 days as bars (today in the strong colour; each bar says its day and time to a screen reader), and the tasks by time with a bar of the most focused, the number of sessions and the last day. A tap on a task opens its page. A button in the app bar starts a session (without a task); with nothing counted the screen says so and offers the same.
6. **On a task's page**, under the plan: "1 h 50 min · 2 sessions", the average and the last day; opened, the recent sessions with their day, start and end, and time. With none: "No focus has been counted on this task yet."
7. **The focus page** puts its content in the middle of the screen, across and down, at most 560 pixels wide; a window too short scrolls.
8. **Strings.** 21 new messages, in the 14 languages (ADR-0103's policy).
## Consequences
- The destinations are now eleven; their indexes after Goals moved by one (Archive 8, Trash 9, Settings 10, Profiles 11).
- The statistics are read from every counted session each time something changes: a scan of the execution records of the personal space. A person with thousands of sessions may want a cache later; not now.
- Statistics count only saved sessions; the "Don't save" choice at the end leaves no trace, as before.
## Tests
`application/focus_stats_test.dart` (7: the periods and their edges, the 14 days, by task and the order, a deleted task, a task's view); `infrastructure/focus_stats_store_test.dart` (5, on the real store: saved, not saved, cancelled and running; pauses left out; titles of trashed and purged tasks; a task's view; live updates; the day in two zones); `ui/focus_stats_flow_test.dart` (9: the destination in the rail and the drawer, empty, the totals, the bars, the order by task, a tap opens the task, live after a session is saved, a phone with large text, the task page with and without focus, the focus page in the middle). Mutation results are in the commit.