# ADR-0145: Mind maps as a kind of document (UX29)
- Status: Accepted (UX29, 2026-12-14; the owner's choices on the proposal of the same day)
- Date: 2026-12-14
- Deciders: the owner; implementation
- Related: [ADR-0135](0135-pdf-documents.md) (UX19, a PDF as a kind of document), [ADR-0144](0144-document-folders.md) (UX28, folders), [ADR-0018](0018-dependency-license-policy.md) (licences); the Mindmap repository's ADR-0007 (its own proposal, here amended)
## Context
Documents' "New mind map" said "coming in a later version". The owner develops a mind map engine and editor in his own repository (github.com/Dienvu1008/Mindmap: `mindmap_engine`, pure Dart; `mindmap_flutter`, the editor). He asked to bring them into Documents. That repository's ADR-0007 proposed mind maps as records of their own (`mind_maps` and their revisions, a destination of their own, schema v28). It waited on his decisions D1–D5. His choices:
- **D1:** the licence is MIT.
- **D2:** a git dependency pinned to a tag.
- **Where:** inside Documents, as a kind of document.
- **Sync:** first as documents (whole-body review); the merge by node later.
- **Later:** links from nodes to LifeFlow items, the assistant, and the merge by node.
## Decision
1. **The packages.**
   - The Mindmap repository now has an MIT `LICENSE` (root and each package) and the tag `v0.1.0`.
   - `infrastructure` depends on `mindmap_engine` and `ui` on `mindmap_flutter`. Both are git dependencies pinned to the tag's commit (`bdaaa82`). The editor's own path to the engine resolves to that commit, so both must name it the same way.
   - No other new package: the engine's `xml` is already shipped.
   - FF-ARCH-07's inventory lists both as MIT.
   - `domain` does not depend on the engine (its proposal D3 is not needed now).
2. **A kind of document** (as UX19's PDF): `DocumentKind.mindmap`.
   - The body holds `"map"`: the engine's canonical text, opaque to `domain`.
   - It also holds one paragraph with the text of the nodes and their notes, one line each. Search, previews, cards, links and the assistant read that text.
   - Rules: a map is needed, of at most 2 000 000 characters; there is one paragraph; no other kind holds a map.
   - An older app reads the kind as a newer one and never writes over it. No schema change.
   - Every document feature applies as it is: folders and dragging, subdocuments, the trash and the archive, spaces, revisions and restore, pins to a time, sync with whole-body review, and export.
3. **The store trusts no caller.**
   - The handler reads the map with the engine and writes it again in its canonical form. It takes the text from the map, never from the payload.
   - A map that cannot be read or breaks the engine's rules is refused, and a document keeps its kind.
   - `createMindMap` makes a map with only its root, titled as the document.
   - A file is refused if one of its mind maps is not exactly as the store would write it.
4. **The page.**
   - A mind map document opens in `MindMapEditor`: the canvas, toolbars, outline, properties, search and mini-map, with undo and redo.
   - A change (an edit, an undo, a redo) is saved after the documents' pause (10 s). It is also saved when the page is left, and before the page's own actions (History, a move, the trash, a rename).
   - Unchanged, nothing is saved.
   - The menu exports PNG, PDF, SVG, OPML and Markdown through the file dialogs, and has Rename and the document's entries.
   - A viewer, the trash and an unreadable map are read only.
   - A restore or a sync shows the stored map.
5. **Adding.**
   - The +'s "New mind map" asks for the title and opens the map. In the grid, inside a folder or a document, it goes there.
   - A folder's menu has "New mind map".
   - Mind maps have their own icon in the list.
6. **Strings:** the editor's 84 words come from LifeFlow's ARB files in 14 languages (FF-ARCH-10).
## Tests
- `domain/documents_test.dart` (3):
  - the kind, the map and the text round-trip;
  - the kind is read without the rest;
  - the refusals;
  - a link title update keeps the map.
- `infrastructure/mind_map_documents_test.dart` (5):
  - create, in a folder and under a document;
  - save as the engine writes it, the text from the map, nothing changed;
  - a direct command that is not trusted (its text and notes), and a fake create;
  - history;
  - the file.
- `ui/mind_map_documents_test.dart` (6):
  - the + and the editor in LifeFlow's words;
  - the save after the pause, on leaving, and nothing when unchanged;
  - the exports and a rename that keeps the map;
  - History saves first;
  - a folder's menu;
  - a viewer.
- `ui/ux16_test.dart` checks the "coming" message with the flowchart (UX30 next).
- **Mutations:** 24. 21 are killed, 4 of them after new tests. 3 survive and are equivalent:
  - a link title update keeping the map (a map's text has no links, and an invalid result is never used);
  - the editor's own "unchanged" check (the service skips an unchanged save too);
  - the save in `dispose` (leaving by Back saves first; it stays for a page closed in another way).
## Not yet
- Links from nodes to tasks, events and documents.
- The assistant's proposals.
- The merge by node.
- Importing OPML and Markdown.
- The Windows and Android device checks of the Mindmap repository, and those of rows 212–216.
