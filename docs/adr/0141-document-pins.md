# ADR-0141: Pinning a document to a time (UX25)
- Status: Accepted (UX25, 2026-12-14; the owner's list of 2026-12-12, item 8, and his choices)
- Date: 2026-12-14
- Deciders: the owner; implementation
- Related: [ADR-0067](0067-document-store-and-exact-search.md) (documents and their links), [ADR-0133](0133-time-selection-on-the-grid.md) (UX17, spans on the grid), [ADR-0134](0134-timeline-time-grid.md) (UX18), [ADR-0140](0140-schedule-on-grid.md) (UX24)
## Context
The owner plans when to read and work through documents, and wanted to put a document on the time grid, in the day and week views. His choices:
- pins also show in the Timeline's list;
- a document can be pinned again at another time; there is no repeat ("only to make it easy to plan reading and handling documents as it comes");
- pins sync. The app is not on a store yet and he updates every device, so a new record kind and a schema bump are fine.
## Decision
1. **A new synced record kind, `documentPin`** (table `document_pins`, store and record schema 28):
   - Columns: the document, a day, a start and an end time, and a zone. A pin is always timed and within one day of its zone, and its end is after its start.
   - It belongs to its document (its required reference). It is Personal, as an extra time is, and is shared with a space as the document is.
   - Indexes on (workspace, day) and on the document. The upgrade from 27 creates the table; a file of schema 27 reads with no pins.
2. **Commands** on the document, as its links are: `pin` (a new pin id), `movePin` and `unpin`.
   - Each one moves the document's version and writes the pin's outbox row.
   - Refused: a span that is not timed on one day of one zone, an end not after its start, an unknown zone, a document in the trash, another document's pin, a pin id already used, a move to the same span.
   - The same check reads a pin from a file (`pinRowsError`), so a file cannot hold a pin no command could write.
3. **Where pins go:**
   - A document in the trash, or archived and hidden, has its pins kept but not shown. They come back with it.
   - Deleting the document for good tombstones its pins.
   - A move to a space takes its live pins along.
   - An export keeps them.
4. **The Calendar's range** gets `pins` (`DocumentPinItem`), with the document's title and the times on the device's clock. A pin never takes part in overlaps. The range's stream also follows `document_pins` and `documents`.
5. **On the grids** (the Calendar's day and week views, the Timeline's grid):
   - A pin is a block in one colour of its own (the theme's secondary) with a pin mark.
   - A tap chooses it, with its sheet beside the grid: "Open the document" and "Remove the pin". Its edges then change its start and end.
   - A drag moves it, as other blocks move.
   - In the month view it is listed as other items are.
   - In UX24's editor grid it is one of the faded "other planned" blocks.
6. **The grid's +** on a chosen span has "Pin a document here". It opens the picker sheet (UX22) with every document and its parents' titles; the one picked is pinned to the span.
7. **The Timeline's list** has a row per pin: its time on the left, then "To read, 20:00–21:00". A tap opens the document; its X removes the pin.
8. **Strings:** 6 new messages in 14 languages. No new dependency.
## Tests
- `infrastructure/document_pins_test.dart` (9):
  - made, moved and removed, with versions and outbox rows;
  - each refusal, including a pin id used twice;
  - the range on the device's clock, without trashed or archived documents;
  - the stream, after a command and after a sync-like write;
  - purge, a move to a space, export, a v27 file and bad rows;
  - the record kind.
- `ui/document_pins_flow_test.dart` (7):
  - pinning from the +, with the parents in the picker;
  - the block at the device's time, its sheet (remove, open);
  - a failed remove that is reported;
  - a drag and an edge;
  - the week view;
  - the Timeline's list;
  - each pin once when the Timeline's windows are merged.
- Migration and export guards: the upgrade from v27, the export's table list, the rewind of the test store.
Mutation results are in the commit.
