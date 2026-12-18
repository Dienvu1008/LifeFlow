# ADR-0157: A sketch's rows sync; conflicts keep both drawings (S5-4a)
- Status: Accepted (S5-4, 2026-12-18; the owner approved the exception to C3 for sketch files and the S5-4 design)
- Date: 2026-12-18
- Deciders: the owner; implementation
- Related: [ADR-0150](0150-sketches-in-documents.md), [ADR-0152](0152-sketch-history-and-retention.md), [ADR-0059](0059-sync-egress-classification.md), [ADR-0069](0069-document-sync.md), [ADR-0072](0072-encrypted-attachments.md) (C3), the S5-0 contract §5 and §6, the S5-4 design (`LifeFlow-audit/s5-notes/S5-4-binary-sync-design.md`)
## Context
Until now a sketch was Restricted: its catalog entry, its content (`sketch`) and its revisions (`sketchRevision`) were marked `local` and never sent. The owner approved binary sync of sketches (an exception to C3 for sketch files and their images), in four stages. This first stage sends the rows; the files (SKCH and images) stay on the device that made them until S5-4b.
## Decision
1. **Classification.** `sketch` and `sketchRevision` are **Confidential**, as a document and its revisions; the rule that made a sketch's document Restricted is removed. Everything sealed end to end (ADR-0052).
2. **Personal, and out of AI, by a rule of its own.** `isSketchRecord(kind, row)` (its content, its revisions, or a document whose body says sketch): a sketch never moves into a shared space ("a sketch stays personal"), and the assistant never reads it, neither named nor found by a search (not even its title). These used to follow from Restricted; now they do not depend on the class.
3. **What was kept here goes.** The personal sync marks its `local` outbox rows of sketches and documents pending again, so a sketch made before this version is sent at the next sync.
4. **Merging.** A sketch's content is one value: which drawing it shows (its file, the file's size and its images, which only make sense together). Changed on both devices, the newer stays whole and the other is a review item; never mixed, never merged (contract §6). A revision is append-only (as a document's): a trimmed one is a delete, and a delete wins.
5. **A conflict copy.** The device that merges writes the drawing that gave way as a **revision with reason `conflict`** (synced). Each side's save is already a revision, but it may be an autosave, which the history trims; a conflict copy is never trimmed (contract §5: kept until resolved), so the drawing and its files stay recoverable. The history shows it as "Conflict". It is numbered as the merged version.
6. **The history never trims the drawing shown.** After a merge the highest-numbered revision can be the conflict copy, not the drawing shown, so `prunable` keeps every revision of the current drawing besides the newest.
7. **Review.** The item names the sketch by its title and says that the newer drawing is shown and the other is in the History as a conflict copy (two drawings are files, not text). "Take the other" makes that drawing the sketch's again, with a revision `restore`; a value that names no file is refused.
8. **A pulled sketch row is checked** as a command writes it (`sketchRowError`: file and images named by `sha256:`, sizes, reason, version, its sketch). One that is not is not stored; it is an "unreadable" review item and the sync goes on.
9. **Until S5-4b**, another device has the rows and not the file: the sketch opens as "file not on this device" and its card shows the icon; "This device only" stays on the page.
## Tests
- `infrastructure/sketch_sync_test.dart` (new, 11, two devices on the in-memory server): sent and sealed, the drawing "on another device" there, the history there; a sketch kept local before goes; both devices change it (the newer whole on both, one conflict copy on both, numbered as the merge, its file kept); never trimmed; take the other (as a restore, on both); a damaged other value refused; deleted for good on one and changed on the other (no copy that names no file); a trimmed history and a purge reach the other; personal (no move, no AI named or found); a pulled row naming its file wrongly, and a revision of no sketch, are review items and the sync goes on.
- `domain/sync_merge_test.dart` (+3): the drawing whole (not this file with those images), on both devices alike; one side only; a revision never mixed, a trimmed one wins.
- `infrastructure/sketch_documents_test.dart` (+2, 1 changed), `sync_review_test.dart` (1 changed), `atomic_set_test.dart` (+2 rows: the merge with its conflict copy; the other drawing taken back).
- `ui/sync_flow_test.dart` (+1): the sketch's item says where the other drawing is and can be taken.
- **Mutations:** 22. 22 killed (6 after stronger tests; one of them had hit a line of the same text first). 1 not run and not claimed: the release of local rows only in the personal sync (a space's rows never hold a sketch).
## Found, not changed here
- **A profile with a document deleted for good cannot be restored from its export.** Its tombstone (title '', body emptied) fails the file's checks ("a document has no valid title"); found while testing a purged sketch, and true of any document since P05a. Reported to the owner as its own fix.
## Not yet
- The files: sealing, the upload and download queue, files before records (S5-4b); Supabase Storage (S5-4c); quota, server cleaning and "This device only" (S5-4d).
- The Supabase end-to-end sync tests run with sketches only once the files sync (S5-4c); the server is unchanged here.
- Device checks, rows 256 to 258.