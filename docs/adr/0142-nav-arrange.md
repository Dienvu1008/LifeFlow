# ADR-0142: Arranging the navigation on this device (UX26)
- Status: Accepted (UX26, 2026-12-14; the owner's list of 2026-12-12, item 9, and his choices)
- Date: 2026-12-14
- Deciders: the owner; implementation
- Related: [ADR-0050](0050-navigation-habits-and-manual-results.md) (P03 UX U6, the drawer and the rail), [ADR-0123](0123-workspace-tabs.md) (WS1, the workspace's sidebar)
## Context
The navigation had eleven destinations in a fixed order. The owner asked to reorder them by drag and drop. His choices:
- the order is a setting of each device;
- destinations can also be hidden;
- on wide screens the rail follows the same order.
## Decision
1. **A device setting** `NavLayout(order, hidden)`, by the destinations' keys (overview, timeline, calendar, documents, assistant, habits, goals, focus, archive, trash, settings). `SettingsService.navLayout` / `setNavLayout` store it as JSON under `ui.nav.layout`.
   - The app's own arrangement stores nothing.
   - Anything unreadable falls back to the app's own arrangement. Only names of at most 32 characters are kept, each once.
   - It does not sync and is not part of a profile's export.
2. **The order** (`nav_layout.dart`):
   - The destinations named in the setting come first, in that order.
   - The others follow in the app's order, so a destination added by a later build shows up.
   - A key this build does not know is left out.
   - Settings is never hidden, since that is where the menu is arranged again.
3. **The drawer and the rail** (`AdaptiveScaffold.branches`) show the destinations in that order without the hidden ones. A tap goes to that destination's branch, and the selected mark follows its place. A hidden destination's screen can still be open (a tab, a link); nothing is selected then. Profiles stays at the top.
4. **Arranging** (`NavArrangeDialog`):
   - It opens from the drawer's last entry, "Arrange the menu", and from Settings → Appearance.
   - Drag a destination by its handle to move it; untick it to hide it. Settings' box cannot be unticked.
   - Each change is kept at once. "As at first" puts back the app's own arrangement; "Done" closes the dialog.
5. **Strings:** 8 new messages in 14 languages. No new dependency.
## Tests
- `ui/nav_arrange_test.dart` (5):
  - the order rules and the moves;
  - the drawer from a stored layout, a tap and the selected place;
  - arranging from the drawer: hide, drag, As at first;
  - a wide window's rail and arranging from Settings.
- `infrastructure/overview_test.dart`: the setting's round trip, the empty value for the app's own, and unreadable or odd values.
Mutation results are in the commit.
