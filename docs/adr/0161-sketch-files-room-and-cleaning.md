# ADR-0161: The room sketch files take, the server's answers, and cleaning (S5-4d)
- Status: Accepted (S5-4, 2026-12-19; the owner's S5-4 design: stay on the free plan, show the room used, say when the server refuses for quota and keep everything local)
- Date: 2026-12-19
- Deciders: the owner; implementation
- Related: [ADR-0159](0159-sketch-file-sync.md) (the file sync), [ADR-0160](0160-sketch-files-in-storage.md) (Storage), the S5-4 design
## Context
S5-4c put sketch files in Supabase Storage. On the free plan the project holds 1 GB of files in all. Three things were missing:
- the app did not say why a sketch was waiting;
- it never showed how much room the files take;
- files that no record names any more (a sketch deleted for good, a trimmed autosave) stayed on the server for ever.

Supabase's documents say what happens over the quota. A Free organization that stays over it is restricted: its projects answer 402, and Storage then refuses deletes too ([HTTP status codes](https://supabase.com/kb/troubleshooting/http-status-codes), [discussion 51513](https://github.com/orgs/supabase/discussions/51513)). Cleaning has to happen before the limit, and the app has to warn before it.
## Decision
1. **Why the sketches wait** (`SyncFilesProblem`, in the report and in `SyncStatus`):
   - `noRoom`: Storage answered 402 (a restricted project), 413 (above the bucket's limit) or 507. The HTTP adapter maps these to `NoRoomForFiles`.
   - `unreachable`: the files could not be reached.
   - `failed`: the server refused them for another reason (for instance no bucket yet).
   It is kept in `sync_state.files_problem`. A sync that reaches the files step replaces it, so it clears once the files go. A sync that stops earlier (offline, signed out) leaves it as it was. Only the personal workspace's sync writes it.
2. **The room used.** After a sync with nothing left to send and no files problem, at most once a day (`cleanEvery`), the engine lists the workspace's files with their sizes (`RemoteFiles.listFiles`). It keeps the total in `sync_state.files_bytes` and the time in `files_checked_at`. Settings → Sync shows "Drawings on the server: 12.3 MB" with "A free plan holds 1 GB of files in all". From 90% of 1 GB it says "Nearly full" and asks to delete sketches no longer needed. The total covers this profile's workspace only; the 1 GB is the whole project's.
3. **Cleaning.** In the same step, a file on the server that no sketch row or revision of this device names is noted in `sync_file_orphans` (workspace, file id, first seen). It is removed (`RemoteFiles.deleteFiles`) once it has been noted for `orphanGrace` (30 days). A noted file that is named again, or is gone from the server, is forgotten. If listing or removing fails, the step waits for the next day; the sync's outcome does not depend on it.
   - Rejected: removing at once. A second device puts a sketch's files before its records, and its records can arrive later (it went offline between the two). This device would see those files as unnamed and could remove them before the records came.
   - A clock set back does not stop the step. A last look "in the future" counts as due, and an orphan first seen "in the future" is noted again now.
4. **"This device only"** is said on the sketch page and on its card only while sync is off. With sync on, the sketch syncs with everything else; why it may be waiting is said in Settings → Sync.
5. **Schema v31** adds `sync_state.files_problem`, `files_bytes` and `files_checked_at`, and the table `sync_file_orphans`. None of these is in an export or synced (they describe this device's view of the server). `recordSchemaVersion` stays 29.
## Tests
- `infrastructure/sketch_sync_test.dart` (+7, the group "room and cleaning"):
  - no room: said in the report and the status; the sketch waits here; a task goes; nothing is counted or cleaned meanwhile; an offline sync leaves it said; the next sync that puts the files clears it;
  - out of reach and refused are each said as such;
  - the room counted after a full sync (and null where files do not sync);
  - an orphan noted, kept for 29 days, removed at 30, and the room counted again;
  - looked at once a day;
  - a clock set back;
  - a noted file named again, or gone from the server, forgotten.
- `infrastructure/remote_contract_test.dart` (+1, run on the in-memory server and on local Supabase): files listed with their sizes; removed by id (one not there is no error); another account lists and removes nothing.
- `infrastructure/http_files_status_test.dart` (new, 4): 402, 413 (also as 400 with it in the body) and 507 are no room; 503 is out of reach; `listFiles` reads each size and leaves out names that are not file ids; `deleteFiles` names the workspace's objects.
- Schema: `profile_directory_test` upgrades from v30 too; `rewindProfileStore` goes back to v30; two tests read the version 31; `profile_export_test` lists the new table as not exported.
- `ui/sync_flow_test.dart` (+2): each files problem in its words, gone when cleared; the room line, "Nearly full", no line before it is counted.
- `ui/sketch_documents_test.dart` (+1): with sync on, neither the card nor the page says "This device only"; with it off, the page does again.
- Local Supabase, fresh stack: database 212/212, contract and end-to-end 70/70 (Storage's list and remove included).
- Full suite: infrastructure 981, ui 1061, app 73; FF-ARCH all OK.
- **Mutations:** 22, run one at a time. 21 killed. 1 not claimed: dropping "no files problem" from the condition for cleaning survives, because a files problem always leaves the sketch pending, and "nothing pending" is also in the condition. Both are kept, so the rule does not depend on how the push treats a sketch that waits.
## For the owner
- The migration of S5-4c (`20261218000001_sync_files.sql`) is still needed on the project; this stage needs no new one.
- If the project is ever restricted (402), Storage refuses deletes too. Upgrading, or waiting for the next billing cycle, lifts it. The "Nearly full" line is there so it does not come to that.
## Not yet (S5-5)
- Full integration, the Windows and Android builds, and the device checks. This stage's are rows 264 to 268.
