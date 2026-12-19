# ADR-0158: An export with documents deleted for good restores
- Status: Accepted (fix, 2026-12-18; found in S5-4a, the owner chose to fix it before S5-4b)
- Date: 2026-12-18
- Deciders: the owner; implementation
- Related: [ADR-0025](0025-profile-export-and-restore.md) (export and restore), [ADR-0068](0068-document-commands.md) (the file's document checks), [ADR-0094](0094-archive-and-trash.md) (delete for good), [ADR-0150](0150-sketches-in-documents.md), [ADR-0157](0157-sketch-rows-sync.md)
## Context
Deleting for good leaves a tombstone: the row stays (so the delete syncs and an old copy never brings it back), its content blanked and `purgedAt` set. For a document that is an empty title and an empty body, and each revision blanked and deleted. The export carries the tombstones. A restore checks every row as a command would have written it, and a document needs a title: so **a profile with any document deleted for good made an export that could not be restored** ("a document has no valid title"). Found in S5-4a while testing a sketch deleted for good; true of every document since P05a. Tasks, events, lists and folders deleted for good were already accepted.
## Decision
1. **A document marked purged is accepted when it is exactly what a purge leaves**: no title and the blank body. Nothing else of it is checked. One marked purged that still holds a title or a body is refused ("a document deleted for good still holds content"): a file cannot hide content behind the mark.
2. **A revision deleted and blank** (no title, the blank body) is accepted as a purge's, with its reason still checked. A deleted revision that keeps its text stays valid as before (a document in the trash).
3. **A sketch deleted for good**: its entry is a tombstone and no longer says sketch, so its content row is accepted when it is blank and deleted; one that still names its drawing is refused.
4. The restore writes the tombstones as they were (purged, blank).
## Tests
- `infrastructure/purged_export_test.dart` (new, 5): a text document, a sketch, and a task, an event, a list and a folder deleted for good: each export restores into a clean install with every row back as it was (the tombstones purged and blank); forged: purged with a title, with a body, a blank revision with an unknown reason, a purged sketch that still names its drawing: each refused.
- **Mutations:** 9, all killed.
## Consequence
Exports made before this fix by a profile with a document deleted for good restore now with this version.