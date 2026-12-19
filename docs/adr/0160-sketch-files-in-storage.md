# ADR-0160: Sketch files in Supabase Storage (S5-4c)
- Status: Accepted (S5-4, 2026-12-18; the owner's exception to C3 and the S5-4 design; the owner applies the migration to the project)
- Date: 2026-12-18
- Deciders: the owner; implementation
- Related: [ADR-0159](0159-sketch-file-sync.md) (the file sync), [ADR-0052](0052-sync-backend-and-end-to-end-encryption.md), [ADR-0055](0055-sync-server-port-and-contract.md) (the contract tests), the S5-4 design
## Context
S5-4b synced a sketch's files through a `RemoteFiles` port, against an in-memory server only. This stage puts the files in the project's Supabase Storage and turns file sync on in the app.
## Decision
1. **Migration `20261218000001_sync_files.sql`** (applied to the project by the owner, as every migration):
   - a **private bucket `sync-files`**, 50 MB an object (the free plan's most; the app's files are at most 25 MB, 25 MB + 29 sealed);
   - objects named `<workspace id>/<64 hex file id>` only (`private.sync_file_workspace`);
   - Storage policies: **read** by whoever may read the workspace (`private.role_in`), **write** by its owner or an editor, **delete** by its owner; **no update** (written once);
   - `public.missing_sync_files(workspace, ids)`: of at most 1000 ids, those not there; only to who may write the workspace.
2. **The HTTP adapter** (`HttpRemoteGateway` now implements `RemoteFiles`): Storage's REST API with the account's token (upload with `x-upsert: false`, an object already there accepted as the same file; download from the authenticated path, "not found" as none; list and remove by prefix). Storage answers some errors as 400 with the real status in its body; it is read from there.
3. **Wired in the app.** The sync gets the server's files and the profile's store; a sketch's file not on the device (an older revision opened) is asked of the sync. Until the migration is on the project, putting a file fails: then (next point) only the sketches wait.
4. **A sketch waits; nothing else does.** S5-4b stopped the whole push when a file could not be put. Now the sketches' records stay pending and every other record goes; the report says offline (files out of reach) or failed (refused, e.g. no bucket yet), with "files" in its detail. Signed out or not the account's workspace still stop the sync.
5. **"Delete my data from the server" takes the files first**, then the workspace: once its row is gone nobody may reach its objects, and Storage does not delete them with the row.
6. **Local stack and CI**: Storage is on in `supabase/config.toml`; its schema exists only with the Storage service, so CI's database job starts the stack with Storage (not the database alone) and runs the database tests and the end-to-end tests on it, in that order.
## Tests
- `supabase/tests/database/sync_files.test.sql` (new, 17, pgTAP): the bucket private and its size; A writes and reads its file; a file written once; a name that is not a file id and another workspace refused; `missing_sync_files` (the one not there, none asked, at most 1000); B reads, writes and asks nothing of A's; anon nothing; B's delete removes nothing; A deletes its own. Storage refuses SQL deletes unless asked; the test asks, so the policies decide.
- `infrastructure/remote_contract_test.dart` (+4, run on the in-memory server and on local Supabase): put once and read back exactly, the missing ones named, put again keeps the first; another account gets nothing and can write and ask nothing; no session nothing; a bad id refused; every file deleted, then the workspace. The in-memory server was made to answer as Storage (a file another account may not read is not there; a deleted workspace's files are left behind).
- `infrastructure/sync_supabase_e2e_test.dart` (+1): a sketch and its image reach the other device through Storage; an older drawing when opened; deleting the server data.
- `infrastructure/sketch_sync_test.dart` (+1, 1 changed): files out of reach, a task still goes; "Delete my data" takes the files.
- Local Supabase, fresh stack in CI's order: database 212/212, contract and end-to-end 68/68.
- **Mutations:** 10. 8 killed (1 after the in-memory server kept a deleted workspace's files, as Storage does). 1 equivalent and not claimed: signed out during the files (the records' push then stops the same way). 1 showed a redundant line, removed.
## For the owner
- **Apply the migration** to the project (`supabase db push`, or the SQL editor) **before** this version reaches a device; until then sketches wait to sync (everything else syncs).
- The free plan: 1 GB of Storage in all, 5 GB of traffic a month. S5-4d shows the use and what to do when it is full.
## Not yet (S5-4d)
- The quota and its errors shown; cleaning the server of files no record names; "This device only" removed when sync is on; more device checks. This stage's are rows 260 to 263.