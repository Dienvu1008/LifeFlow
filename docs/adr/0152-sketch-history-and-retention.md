# ADR-0152: The history of a sketch, its retention, and the 1 GB restore limit (S5-3b)
- Status: Accepted (S5-3, 2026-12-16; the owner's contract §5 and his choice of 1 GB)
- Date: 2026-12-16
- Deciders: the owner; implementation
- Related: [ADR-0150](0150-sketches-in-documents.md) (sketches: every save is a revision), [ADR-0151](0151-restore-keeps-files-first.md) (the restore order), [ADR-0069](0069-document-sync.md) (a document's history and conflicts)
## Context
S5-2 wrote a revision for every save and showed none: a sketch saved every 2 seconds of drawing would grow without end, and a person could not go back. The contract (§5) says what is kept: the current revision never pruned; saves made on purpose, restores and conflict copies kept indefinitely; autosaves by default the latest 20 and none older than 30 days, trimmed only after a newer revision is committed, never data a retained revision names. The policy is a value that can change.
## Decision
1. **What is trimmed.** Of a sketch's revisions, only **autosaves**, and never the newest revision (the current drawing's own). Of the rest the latest `keep` stay (default **20**) and none older than `maxAge` (default **30 days**); the others are pruned.
2. **How.** A command, `PruneSketchHistory` (`SketchCommandHandler`, op `prune`), through the gateway like every command:
   - It takes the policy as its payload (`keep` at least 1, `maxAgeDays` at least 1) and computes what to prune itself (`SketchCommandHandler.prunable`, pure, tested). Nothing to prune is refused.
   - A pruned revision is deleted for good, as a purged document's are: its file reference is blanked and it is tombstoned (one outbox row each, kept local like the rest). **Its file** is freed only if no other row names it: the sweep keeps the files that retained revisions and the current drawing name, and takes the others after a day.
   - Never refused to a sketch in the trash by luck: a sketch in the trash cannot be pruned.
3. **When.** After a save is committed (never before), the service looks whether anything is past the policy and, if so, sends the command. A failure there never fails a save; the history is only longer. The policy is `SketchRetention(keepAutosaves, maxAge)`, a constructor value of the service.
4. **The page.** The sketch's menu has **History** (and no link entries: a sketch takes none). The history lists every revision, newest first, with its number, why (saved, saved automatically, restored), when and from which device. A tap shows that drawing as it was (no input) with **Restore this version**, which makes it the sketch again as a **new** revision: nothing is overwritten. What is shown is saved first, so the history holds it. A restore reopens the editor on the restored drawing. A sketch in the trash can be looked at, not restored; a revision that is damaged or from a newer Sketch is said and not opened.
5. **The restore limit** (`maxExportFileBytes`) is **1 GB**, the same on Android and Windows (it was 256 MB). The archive is still held in memory: a phone with a file near the limit may run out of memory, which is not measured. Reading and writing the `.zip` on disk as a stream, for a larger limit, is to come.
## Tests
- `infrastructure/sketch_documents_test.dart` (+5): `prunable` (the newest and the non-autosaves are never pruned; the latest few; the age; deleted ones not counted); saves trim it (24 autosaves and a save: 20 autosaves stay, 4 are blank and deleted, 4 files are swept, the drawing is intact, 4 outbox rows); a retention of 3 and 10 days with a clock that moves; a direct prune is not trusted.
- `infrastructure/atomic_set_test.dart` (+3 rows, FF-ARCH-06): two autosaves and the prune, each with its whole atomic set.
- `infrastructure/export_archive_test.dart` (+1): the limits.
- `ui/sketch_documents_test.dart` (+3): the menu and the list, newest first with why; a revision shown as it was and restored as a new version, the editor back on it; a damaged revision; the trash.
- **Mutations:** 15. 13 killed, 3 of them after stronger tests (the policy's age passed on; the restore button's rule in the trash; the date of the retention test). 2 are equivalent: the history page's `!d.isTrashed` (a page in the trash is already read only).
## Not yet
- A **setting** for the retention (a value of the service for now, with the contract's defaults) and **names for checkpoints** (a save on purpose is kept, but cannot be named).
- The **streaming `.zip`** that would let the limit be 2 GB, and a warning above 100 MB.
- Images, the card's drawing, the exports of a sketch (S5-3 next).
- Device checks, rows 236–239.