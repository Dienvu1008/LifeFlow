# ADR-0104: The Archive and the Trash show what is inside an entry
- Status: Accepted (P06i, 2026-12-02; found in the owner's device check, step 79)
- Date: 2026-12-02
- Deciders: the owner; implementation
- Related: [ADR-0094](0094-archive-and-trash.md) (the Archive and the Trash), [ADR-0102](0102-documents-grid.md)
## Context
The Archive and the Trash list the top of what went away. What went with an item (a list's tasks and events, a task's subtasks, a document's subdocuments) was only counted ("and 3 more"), not shown. On the owner's devices that left two gaps:
- there was no way to see what a list, a task or a document holds once it is archived or trashed;
- step 79 (archive a parent document, then unarchive only one subdocument) could not be tried, because the subdocument was not on the screen to act on.
The commands already handled the case (unarchive and restore of one item whose parent or list is away put it at the top); only the screens and the listing were missing.
## Decision
1. **An entry that holds others opens.** A button (tooltip "What is inside") and a tap on the row show what went with it, below it, one level of indent per depth. Closed, nothing is read. The same in the Archive and in the Trash.
2. **What is shown is what went with it**: the items with the same moment (archived at, or trashed at) as the entry, in the order of their own screens (the order the person gave), tasks before events in a list. What was archived or trashed on its own before is not shown, and not counted; in the Trash, what was deleted for good is not there.
3. **One of them can come back on its own.** In the Archive each has Unarchive; in the Trash each has Restore. It takes with it what went with it (a subdocument its own subdocuments), and it lands at the top: a task or subtask with no parent and no list, an event in no list, a subdocument at the top of the tree. The entry keeps the rest.
4. **No Delete forever and no Move to trash on what is inside.** Those stay on the entry: what went together is deleted together. A viewer of a shared space sees what is inside and has no buttons.
5. **The port.** `ShelfQueries.contentsOf(kind, id, trash:)` returns `ShelfEntry` rows with a `depth` (1 and more). A new message `shelfInside` in the 14 languages.
## Consequences
- The step 79 case, and the same for lists and tasks, can be done from the Archive and the Trash, with no change to the commands or the data.
- Opening an entry reads its contents once (a query per entry opened); the lists themselves are as before.
- Bringing one item back leaves its former parent without it: if the parent is later unarchived or restored, it does not bring that item again (it is already live).
- Not done: moving an item back under its former parent from here (it comes back at the top; "Move under…" is on its own screen).