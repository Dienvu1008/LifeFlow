# ADR-0144: Folders of documents, one level (UX28)
- Status: Accepted (UX28, 2026-12-14; the owner's request and his choices)
- Date: 2026-12-14
- Deciders: the owner; implementation
- Related: [ADR-0046](0046-lists-colours-and-order-keys.md) (the Overview's lists), [ADR-0067](0067-document-store-and-exact-search.md) (documents), [ADR-0102](0102-documents-grid.md) (the grid of documents), [ADR-0141](0141-document-pins.md) (UX25)
## Context
With many documents, the owner keeps some that should not become subdocuments of another. They made the screen crowded. He asked for one level of folders, as in Samsung Notes and as the Overview's lists. Dragging and ordering should follow the Overview. His choices:
- subdocuments stay; a folder holds top-level documents, and a subdocument goes with its top-level document;
- documents in no folder are under "Not in a folder", at the end;
- a folder's menu works as a list's;
- the list view stays one flat list to drag in (not the Overview's cards);
- in the grid, folders are cards that open their documents.
## Decision
1. **A new synced record kind, `documentFolder`** (table `document_folders`: title, colour, order key, archived and purged times). A document has a new `folderId`. Store and record schema 29.
   - A folder is Personal and is shared with a space as documents are.
   - A document's folder is an optional reference: a missing one means no folder.
   - The upgrade from 28 creates the table and the column. A file of schema 28 reads with no folders.
2. **Commands:**
   - `DocumentFolderCommandHandler`: create (at the end), rename, setColor, move (after another folder), trash and restore.
     - Trash puts the folder, its top-level documents and all their subdocuments in the trash at one moment.
     - Restore brings back the same ones; documents trashed on their own before stay in the trash.
   - The document commands `create` and `move` take `folderId`. It is kept only for a top-level document and must be a live folder (not trashed or archived).
   - A document's place is among its folder's own documents.
   - A document restored while its folder is away is in no folder.
3. **Archive and the trash:**
   - A folder is a new shelf kind: archive and unarchive with its documents, purge (its name blanked), and listing with what went with it.
   - A document unarchived alone while its folder is away is in no folder.
   - The Documents filter of the Archive and the Trash shows folders too.
4. **Spaces:**
   - A folder moves into or out of a space with its documents, which keep their folder, with all their subdocuments, revisions and pins.
   - A document moved alone leaves its folder behind.
5. **Reading:**
   - `DocumentNodeView.folderId` is the live folder of a top-level document; it is always null for a subdocument.
   - `watchFolders()` gives the folders in order.
   - The tree also refreshes when only a folder changes (as a sync writes it).
6. **The list view** (`document_rows.dart`, pure and tested; `documents_screen.dart`):
   - **Rows:** folders, each with its documents one step in, then "Not in a folder" (only when there are folders) and the documents in none.
   - **Folders:** a folder's row has its handle, a fold toggle, its colour, its name, how many documents and its menu. Folding is kept on the device (the Overview's set); documents' folding is now kept too.
   - **Dragging a document:**
     - onto a folder's top part: at the end of the folder above;
     - onto the rest of a folder's row: first in it;
     - onto "Not in a folder": in none;
     - onto a document: before, into, or after it. After it, the sideways move chooses the level, as on the Overview: right means under it, left means out to one of its parents, but never shallower than the next row.
   - **Dragging a folder** moves it among the folders.
   - Every drop that would change nothing is ignored. A dropped-into folder or document unfolds.
   - **Folder menu:** new document, add a PDF, rename, colour, move up, move down, move to a space, archive, trash with Undo.
   - **Document menu:** "Move to folder…" (the folder it is in is ticked and cannot be picked). The + adds "New folder".
7. **The grid:**
   - At the top, folders come first as cards, followed by the documents in none.
   - A folder's card opens its documents, with an up row and Back.
   - What is added there goes in that folder. Subdocuments open as before.
8. **Strings:** 9 new messages in 14 languages. No new dependency.
## Tests
- `infrastructure/document_folders_test.dart` (7):
  - folder commands;
  - documents in a folder: their own order, a subdocument without a folder, refusals;
  - trash and restore with the same documents;
  - an archived folder taking nothing, and a folder away showing its documents in none, at once;
  - the shelf;
  - the move set;
  - the file.
- `infrastructure/space_export_test.dart`: a folder and a document moved into a space.
- `ui/document_folders_test.dart` (11):
  - rows, drops, the sideways level, up and down, the drop line;
  - the list: folding, dragging a document into a folder and a folder above another, the + and the folder menu with Undo, Move to folder…;
  - the grid.
- `ui/document_drag_test.dart`: its rules now read the new model.
- Mutations: 39. 38 are killed, 8 of them after new tests. One survives and is equivalent: the v28 back-fill of `folderId`, since a missing key reads as null anyway. One check that could not be reached was removed: a drop never puts a document under itself, because a target inside what is dragged takes nothing.
