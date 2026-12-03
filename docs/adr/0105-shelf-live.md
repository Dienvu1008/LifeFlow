# ADR-0105: The Archive and the Trash follow the data
- Status: Accepted (P06j, 2026-12-02; found in the owner's device check of P06i)
- Date: 2026-12-02
- Deciders: the owner; implementation
- Related: [ADR-0094](0094-archive-and-trash.md), [ADR-0104](0104-shelf-contents.md)
## Context
The Archive and the Trash read their lists once, when the screen was first shown, and again only after an action made on those screens. The navigation keeps a screen alive once it has been opened. So an item put in the trash from another screen (Overview, Calendar, Documents, a sync) did not appear in the Trash until the app was restarted. The Archive had the same flaw.
## Decision
1. **The lists are streams.** `ShelfQueries.watchArchived()` and `watchTrashed()` send the list, then send it again whenever the task lists, tasks, events or documents tables change, whatever made the change (as the document tree already does). The providers are stream providers.
2. **What is inside an open entry follows too.** Its provider watches the same list, so it reads again when the list changes, and the open entry keeps what it shows meanwhile (no spinner).
3. **The screens no longer refresh by hand.** The calls that invalidated the lists after each action are removed; the store's change is the one signal. The undo of "Archive" needs nothing either.
## Consequences
- An item trashed or archived anywhere shows at once in a Trash or Archive that was opened before, also while it is on screen; one restored or deleted for good elsewhere goes at once.
- While these screens are open (kept by the navigation after the first visit) every change to those four tables reads the two lists again (two scans of the four tables). Sizes seen so far make this unnoticeable; if a very large profile makes it slow, the lists can be read only while the screen is the one shown, or limited by a debounce.