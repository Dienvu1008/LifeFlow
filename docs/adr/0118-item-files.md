# ADR-0118: Files and pictures on tasks and events, kept on the device (UX7)
- Status: Accepted (UX7, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0072](0072-encrypted-attachments.md) (the encrypted files), [ADR-0076](0076-pdf-viewer.md) (the PDF page), [ADR-0116](0116-place-links-documents.md) (UX5), [ADR-0117](0117-task-checklists.md) (UX6), the plan [ux4-ux9-plan.md](../roadmap/ux4-ux9-plan.md)

## Context
The owner (2026-12-05), point 1 of the UX request: besides links, a task or an event should hold media and files. Answer to Q2: **files are not synced for now**; they stay on the device that added them, and the other devices show the name and "not on this device". Syncing files is a later, larger step.

Documents already keep pictures and files (P05a, ADR-0072): the bytes are encrypted in the profile's folder and named by their hash, and a document's body keeps only the reference.

## Decision
1. **The same store.** A picked file is kept in the profile's encrypted files (`AttachmentService.add`, at most 25 MB). The same file twice is kept once. The item keeps the **reference** `{hash, name, size, mime}`.
2. **Storage:** a new JSON column `files` on tasks and events, a list of references.
   - Rules (`domain/item_files.dart`): at most 30 files; a `sha256:` hash; no file twice; a name of 1 to 255 characters; a size of 0 or more.
   - Reading is lenient: entries that are not a reference, or repeat one, are dropped. Writes are checked in the service (`validationFailed`) and the handler (`DomainRejection`).
   - Task op `setFiles`. An event's files are part of its create and update commands, like its links.
3. **What syncs:** the references. A device without the file shows its name, its size and "On another device". It can still remove the file from the item, but not open it or save a copy.
4. **Merge** file by file, from the last common copy: a file added on either side stays; one removed on either side goes. There is no review, because nothing is lost (the bytes stay on the device that has them).
5. **The page** (task page under Links, before Documents; event editor under Links):
   - pictures as 96 px thumbnails, decoded at that size; a tap shows the whole picture (zoom) with "Save a copy";
   - other files as rows with their name and size; a PDF opens in the app's PDF page; any file can be saved as a copy;
   - each file has a menu: open (a PDF), save a copy, remove;
   - a note says that files stay on the device that added them;
   - "Add a file or picture" uses the system file picker, as documents do.
   - In the event editor the file is kept when picked and named by the event when it is saved. An event that is not saved leaves an unnamed file, which the sweep removes after a day.
6. **Clean-up.** The sweep (`DriftAttachmentService.sweep`, at each start) now also keeps the files that tasks and events name, also in the trash or archived. Removing a file from an item leaves it for the sweep if nothing else names it.
7. **Purge** blanks the references. The file goes at the next sweep.
8. **Export:** the references are exported and capped (`maxStoredFilesLength`). A `.zip` export now also carries the files that the tasks and events name and that are on this device (`_filesNamedIn`), as it does for documents; a restore keeps them with the profile's key. An export of version 23 reads with no files.
9. **Store version 24** (`currentSchemaVersion`, `recordSchemaVersion`). A device on an older build says "update needed" for rows from this one.
10. **Strings:** 8 new messages in 14 languages. The rest reuse the documents' file messages.

## Alternatives
- **A new record kind for item files**: more bookkeeping (purge, space move, references) for a short list that belongs to its item. Rejected: a column like the links.
- **Opening any file outside the app**: it needs a decrypted copy written to a shared folder, readable by other apps. Rejected for now: "Save a copy" lets the person choose where it goes; pictures and PDFs open inside the app.
- **Syncing the bytes**: the owner chose to keep them on the device for now.

## Consequences
- On another device only the names are seen until file sync comes.
- The sweep reads two more columns at each start.
- Items on the Timeline and the Calendar do not show their files.

## Tests
- `infrastructure/item_files_test.dart` (12): a task's files stored with the file, read back, removed; the rules; the handler refuses a payload that is not a list of files; lenient reading; purge of a task and an event; an event's files on create and update and a refused one; the sweep keeps what tasks and events name (also in the trash) and removes the rest; export (and one of schema 23), an oversized value refused; merge file by file and inside task and event records.
- `infrastructure/export_archive_test.dart`: the `.zip` carries a task's and an event's files to a clean install.
- `ui/item_files_flow_test.dart` (6): a picture kept, shown as a thumbnail, opened, saved, removed; a PDF row that opens and another file saved as a copy; the same file twice; too large and cancelled; files from another device; the event editor.

Mutation results are in the commit.
