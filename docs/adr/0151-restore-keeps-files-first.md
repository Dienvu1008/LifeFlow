# ADR-0151: A restore keeps the files first, the data after (S5-3a)
- Status: Accepted (S5-3, 2026-12-16; the owner's choice, on the S5-0 contract §7)
- Date: 2026-12-16
- Deciders: the owner; implementation
- Related: [ADR-0074](0074-export-with-documents-and-files.md) (the `.zip` with its files), [ADR-0072](0072-encrypted-attachments.md) (the file store), [ADR-0150](0150-sketches-in-documents.md) (sketches, whose files make this matter)
## Context
`restoreFile` read the `.zip`, restored the data (one command, with its undo), and only then kept the files in the profile's store. A failure between the two (a full disk, a crash) left records naming files that were not there: a photo "on another device", a PDF that does not open, a sketch that cannot be opened at all. Worse, the result of keeping each file was ignored, so a restore said it had succeeded when a file had not been kept. The contract (§7) asks for the order the other way round: stage and check, install the immutable files, commit the records, and never name a file that is missing.
## Decision
1. **Order.** The archive is read and every file's hash checked, as before. Then **the files are kept in the profile's store, then the data is restored.** The files are content-addressed and named by no record yet, so writing them first changes nothing a person sees.
2. **Where.** The profile the data goes to: the open profile (its store and key exist), or, for a clean install, the profile the file makes (it takes the id the export names, so its folder and key are known beforehand).
3. **A file that cannot be kept** stops the restore with "The files could not be kept on this device. Nothing was changed." Nothing was written to the data. Before, it was ignored.
4. **A failure of the data after the files:**
   - into the open profile: only unnamed files are left; the sweep takes them after a day (and a restore tried again finds them there);
   - into a new profile: its folder of files and its key are removed again, as its half-written database file is.
5. **Into the open profile, the choice comes first.** A restore that is still to be answered ("overwrite or merge?") writes no file.
6. **Undo of a restore** is unchanged (the files stay, named by nobody if the records go).
7. **Not changed:** the restore of a plain JSON file, the merge of records, the sizes and limits (the archive is still held in memory; see Not yet).
## Tests
- `infrastructure/export_archive_test.dart` (+4):
  - a file that cannot be kept stops a restore into a clean install: no profile, no folder, no key;
  - the same into the open profile: the data is not touched, and with room again the same file restores with its files;
  - the choice is asked for before any file is written;
  - a data restore that fails after the files went in takes a new profile's folder and key away.
- **Mutations:** 5, all killed (one only after a test of the choice, and one after a test of the failure after the files).
## Not yet
- **The 2 GB limit** the owner asked for (now 256 MB, in `maxExportFileBytes`). The archive, the files and the zip are all in memory, so a limit that large would end an Android restore in an out-of-memory error. It comes with a streaming read and write of the `.zip` on disk (S5-3), not before.
- A check of free space before writing (`dart:io` has none; it would need a plugin). A failure while writing is safe now.