# ADR-0162: A sketch takes links and pins (S5-5a)
- Status: Accepted (S5-5, 2026-12-19; the S5-0 plan: "full integration: search, links, pins; spaces if approved", spaces not approved)
- Date: 2026-12-19
- Deciders: the owner; implementation
- Related: [ADR-0150](0150-sketches-in-documents.md) (sketches in Documents), [ADR-0157](0157-sketch-rows-sync.md) (a sketch syncs and stays personal), [ADR-0141](0141-document-pins.md) (pins)
## Context
S5-2 refused links and pins on a sketch. They are synced records, and a sketch then stayed on its device, so a link or a pin would have reached another device without its sketch. Since S5-4 a sketch syncs with its files, so that reason is gone. Search by title, `[[` links to a sketch and backlinks already worked (a sketch is an entry in Documents).
## Decision
1. **Links and pins as for any document.** The document handler no longer refuses `link`, `unlink`, `pin`, `movePin` and `unpin` on a sketch. The sketch's page menu has "Backlinks and linked items" and "Link to a task or goal…"; Calendar's "Pin a document" pins a sketch as any document.
2. **Still personal.** A sketch never moves into a space (ADR-0157). Its page menu and its menu in the Documents list no longer offer "Move to a space…", which the move would refuse. A folder or document that holds a sketch still offers it; that move is refused with the reason, as before.
3. **Still out of the assistant.** The assistant reads named records and search results only, never links or pins, and it already skips a sketch in both (ADR-0157).
## Tests
- `infrastructure/sketch_documents_test.dart`:
  - the "personal" test now links and unlinks a task, and pins, moves and unpins the sketch; the entry stays a sketch with its drawing;
  - +1: found by its title in search; offered after `[[`; a `[[link]]` to it shows its title and is a backlink.
- `infrastructure/sketch_sync_test.dart` (+1): a sketch's link and pin reach the other device, with the drawing.
- `ui/sketch_documents_test.dart`:
  - the history test now finds the links entries in the sketch's menu (it had looked for a label that no longer exists, so its "not there" passed for the wrong reason);
  - +1: with a shared space to move to, a text document's menu offers "Move to a space…"; the sketch's list menu and page menu do not.
- Full suite: infrastructure 983, ui 1062, app 73; FF-ARCH all OK. The sync server is not touched.
- **Mutations:** 6, run one at a time, all killed.
## Not yet
- S5-5b: Windows and Android release builds and the cross-platform regression. S5-5c: the device checks (rows 228 to 273, Part H's keyboard checks) and the performance budget on the Note10+, both with the owner.
- This stage's device checks are rows 269 to 273.
