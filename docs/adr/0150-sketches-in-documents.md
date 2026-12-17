# ADR-0150: Sketches in Documents: the entry, the content, and staying on the device (S5-2)
- Status: Accepted (S5-2, 2026-12-16; the owner's S5-0 integration contract and his approval of S5-1)
- Date: 2026-12-16
- Deciders: the owner; implementation
- Related: [ADR-0149](0149-sketch-packages-and-font-assets.md) (S5-1, the packages), [ADR-0145](0145-mind-maps-in-documents.md) and [ADR-0146](0146-flowcharts-in-documents.md) (the other engines, held in the body), [ADR-0072](0072-encrypted-attachments.md) (the file store), [ADR-0144](0144-document-folders.md) (the last additive schema), [ADR-0059](0059-sync-egress-classification.md) (what never leaves the device); the Sketch repository's S5-0 integration contract
## Context
The owner's contract (S5-0) differs from mind maps and flowcharts on purpose. A sketch is a **separate aggregate** with its own tables: its drawing is never in a document's body. It is a normal entry in Documents (folders, trash, tabs). Until binary sync (S5-4) it is personal and local, and the screens say "This device only".
## Decision
1. **Two parts, one id.**
   - **The entry:** a document of kind `sketch` (`DocumentKind.sketch`). Its body is one empty paragraph; nothing of the drawing. The tree, folders, grid, trash, archive, move and rename are the documents' own.
   - **The content:** `sketch_documents` (same id as the entry: the current SKCH file, its size, the images it needs, as a JSON list) and `sketch_revisions` (written once, never changed: the file, the sketch's version, the reason `save | autosave | restore`, the device).
   - Schema **v30**, additive. The **record schema stays 29**: the sketches' rows are Restricted and never leave the device, so no synced record changed shape (an older build keeps syncing). The export reads a file of schema 29 as one with no sketches (it fills the record tables added since the store's schema, not the record schema).
2. **The drawing is a file.** One SKCH file of the Sketch packages, written without image bytes (`embedAssets: false`), kept in the profile's encrypted, content-addressed file store (ADR-0072) under `sha256:<hex>`. The Sketch id is the entry's. No image is accepted yet: a drawing with an image, or a command naming images, is refused (S5-3).
3. **Commands** (each through the gateway; authorization, audit, outbox, event log and dedupe as every command):
   - **Create:** `DocumentCommandHandler`'s `create` with a `sketch` payload makes the entry, its first revision, the content row and its first sketch revision **in one command**; a handler made without the file check refuses it.
   - **`SaveSketch`** and **`RestoreSketchRevision`** (`SketchCommandHandler`, entity `sketch`): a new revision and the content row's new file, one version up. Refused: a sketch in the trash or not of this workspace, a file not in the store, a hash or size that is not one, images, nothing changed (the same file), a revision written twice.
   - **The service decodes and validates** the SKCH with the engine before keeping it: not a sketch, another sketch's id, or images: refused. The handler cannot read files; it checks that the named file is in the store.
   - **A sketch takes no links or pins** (they would be synced records of a sketch that stays here); the entry keeps its kind on every save.
4. **Staying on the device.** `sketch` and `sketchRevision` are Restricted (`kindClasses`), and so is a `document` or a `documentRevision` whose body is a sketch's. The sync engine then marks their outbox rows `local` before anything is sealed or sent; moving into a space is refused ("restricted data never moves"); the assistant never reads them. Neither kind is in `sharedSpaceKinds`. S5-4 will change the class when the files can travel.
5. **Lifecycle.**
   - Trash, restore, move and archive are the entry's (the content rows stay, with their files).
   - **Delete for good** also blanks the content and every revision (their files are named by nobody then) and tombstones them.
   - **Files:** the sweep keeps every file a sketch or any of its revisions names (and their images); the export `.zip` carries them; the export's validation checks the sketches' rows as a command writes them (`sketchRowsError`): an entry has its content, a hash is a hash, a revision has a known reason and a version, a blank row is a deleted one.
6. **The page.** The editor of `sketch_flutter` (toolbar and canvas) under the document's own app bar and menu (Rename and the document's entries), with "This device only" above it.
   - **Saves** only at the contract's boundaries, never per pointer sample: 2 seconds after the last change (an `autosave`), when the app goes to the background, when the page is left, and before the page's own actions (rename, trash, move).
   - A sketch in the trash is drawn but takes no input and is never saved over. A file that is not on this device, one written by a newer Sketch (`UnsupportedFormatVersion`, `UnsupportedFeature`: "update LifeFlow") or a damaged one is said and **never written over**.
   - `New sketch` is a real entry in the + (the grid's folder or document) and in a folder's menu, with its own icon; on the grid a card shows the icon and "This device only" (the drawing on the card comes with S5-3).
7. **Words.** `sketch_flutter` asks a `SketchLocalizations` for every word it shows; LifeFlow answers from its ARB files (148 words and the page's 3, in 14 languages) through an adapter and a delegate in the app. Keyboard shortcuts are key names and stay as the package writes them. English is checked against the package's own text, member by member.
## Tests
- `domain/documents_test.dart` (+4): the entry's body, its refusals, an unknown kind refused (so an older build never writes over it), link titles.
- `infrastructure/sketch_documents_test.dart` (15): create (an entry with no drawing, content, first revision and file; in a folder, under a document); saves as revisions (the entry untouched); the refusals; images refused; restore; a direct command not trusted; a fake create; local only (classes, no links or pins); trash, restore and delete for good; the sweep; the export's files and rows (tampered files refused, a schema-29 file read); `sketchRowsError` as a pure function.
- `infrastructure/atomic_set_test.dart` (+5 rows, FF-ARCH-06): create, save, restore a revision, trash, restore, each with the whole atomic set and a clean rollback.
- `infrastructure/sync_review_test.dart` (+1): a sketch is never sealed or sent (4 withheld), its outbox rows are `local`, a text document beside it syncs, the other device has no trace.
- `infrastructure/export_archive_test.dart` (+1): the `.zip` carries all three files of a sketch; a clean install gets the sketch back, opens it, and has its history.
- `infrastructure/profile_directory_test.dart`: the v29 store upgrades to v30 (tables, index, empty and usable); the older loops pass.
- `ui/sketch_documents_test.dart` (14): the +, the editor on this device only, its icon; the autosave, leaving, nothing changed; rename saves first; a failed save is tried again; the trash; files not there, newer, damaged; a folder's menu; the grid card; the app pausing; input only when it can change; the words in English (identical to the package's) and in each language, Vietnamese in the app.
- **Mutations:** 35 (20 on the store, 15 on the page). 34 killed, 1 of them after a stronger test (the icon). 1 equivalent: `sketch()` also returns null for a blank content row, but the entry's body of a deleted-for-good sketch is already blank.
- **The database job, run in full on this machine** (Docker, Supabase CLI 3.1.0, a fresh database): `supabase test db` 195 of 195, and the five sync contract and end-to-end tests on the local REST API 59 of 59. The sync server is not touched.
- **Builds** (this machine, once; CI has none yet): `flutter build windows --debug` and `flutter build apk --debug` succeed.
- **The suite on this branch:** domain 204, application 22, infrastructure 907, ui 992, app 73; every FF-ARCH check OK.
## Found on the way
- A file exported by the previous build (schema 29) was refused ("missing sketchDocuments"): the export filled the record tables added since the *record* schema, and v30 added tables without moving it. Now it fills those added since the store's schema.
## Not yet
- **The history of a sketch** in the app (the revisions are kept; the commands exist; no list or restore button), the retention rule (the latest 20 autosaves, 30 days) and its prune command: S5-3.
- **Images**, the lossy-save question, the card's drawing, the restore order (files before the database commit), the raster and SKCH export with their limits: S5-3.
- **Binary sync, conflict copies, sharing in a space:** S5-4.
- **Device checks** (rows 228–233), above all touch, stylus and the Samsung keyboard on the phone.
