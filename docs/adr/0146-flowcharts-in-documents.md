# ADR-0146: Flowcharts as a kind of document (UX30)
- Status: Accepted (UX30, 2026-12-15; the owner's choices of UX29, "Anh duyệt UX29, em có thể merge và làm tiếp")
- Date: 2026-12-15
- Deciders: the owner; implementation
- Related: [ADR-0145](0145-mind-maps-in-documents.md) (UX29, mind maps, the same way), [ADR-0135](0135-pdf-documents.md) (UX19, a PDF as a kind of document), [ADR-0018](0018-dependency-license-policy.md) (licences); the Flowchart repository's ADR-0005 (its own proposal, here amended)
## Context
Documents' "New flowchart" said "coming in a later version". The owner develops a flowchart engine and editor in his own repository (github.com/Dienvu1008/Flowchart: `flowchart_engine`, pure Dart; `flowchart_flutter`, the editor widgets). He asked to bring them into Documents together with the mind maps, and chose the same answers for both (ADR-0145): MIT, a git dependency pinned to a tag, a kind of document inside Documents, sync as documents first; later the links from steps to items, the assistant, the merge by step and subprocesses. That repository's ADR-0005 proposed flowcharts as records of their own; as for mind maps, they are documents here.
## Decision
1. **The packages.**
   - The Flowchart repository now has an MIT `LICENSE` and the tag `v0.1.0` (commit `0ad49b6`).
   - `infrastructure` depends on `flowchart_engine`; `ui` on `flowchart_flutter` and on `flowchart_engine` (the editor does not export the engine's reading, writing and comparing). All are git dependencies pinned to the tag's commit, since the editor's own path to the engine resolves to it.
   - No other new package. FF-ARCH-07's inventory lists both as MIT.
2. **A kind of document:** `DocumentKind.flowchart`, held as a mind map is.
   - The body's `"map"` holds the engine's canonical text, opaque to `domain`; one paragraph holds the text of the steps (top to bottom, then left to right) and their notes, then the connectors' labels and conditions, then the groups' and lanes' titles, one line each. Search, previews, links and the assistant read that text.
   - `DocumentKind.holdsData` (a mind map or a flowchart) carries the rules both share: a map is needed, of at most 2 000 000 characters; one paragraph; no other kind holds one.
   - An older app reads the kind as a newer one and never writes over it. No schema change.
   - Every document feature applies as it is (folders, subdocuments, trash, archive, spaces, revisions, pins, sync, export).
3. **The store trusts no caller.**
   - The handler and the service read the flowchart with the engine and write it again in its canonical form (`storedDataBody` chooses the engine by kind); the text comes from the flowchart, never from the payload.
   - A flowchart that cannot be read, or written by a newer engine, is refused; a document keeps its kind.
   - `createFlowchart` makes a Start step joined to an End step, titled as the document.
   - A file is refused if one of its flowcharts is not exactly as the store would write it.
4. **The page.** The editor has no single widget; it is put together as the Flowchart demo does:
   - From 960 px wide: the shapes on the left, the toolbar above the canvas, the mini-map on the canvas, the properties on the right. Narrower: the canvas, the short toolbar below with the shapes and the properties in sheets (on the root navigator, UX27).
   - Search (the editor's search bar; on a phone it scrolls sideways, as v0.1.0's bar needs about 430 px besides its field), auto layout with its preview, and the diagram check.
   - A change is a new flowchart from the controller (pan and zoom are not); after the documents' pause (10 s) it is saved unless a drag is still going on, and when the page is left, and before the page's own actions (History, a rename, a move, the trash). A change undone before the pause saves nothing: the content without its times is compared.
   - The menu exports PNG (2×) and the flowchart file (JSON, pretty), and has Rename and the document's entries.
   - A viewer, the trash and an unreadable flowchart are read only: only the canvas (pan, zoom, select) and search.
   - A restore or a sync shows the stored flowchart in the same editor.
5. **Adding:** the +'s "New flowchart" (in the grid's folder or document) and a folder's menu; flowcharts have their own icon.
6. **Strings:** the editor's 94 words and 3 of the page come from LifeFlow's ARB files in 14 languages (FF-ARCH-10).
## Tests
- `domain/documents_test.dart` (4): the round trip and the kind read alone; only a mind map and a flowchart hold a map; the refusals; a link title update keeps the kind and the map.
- `infrastructure/flowchart_documents_test.dart` (4): create (in a folder, a title needed); a save as the engine writes it, the text from the flowchart (steps, notes, labels, conditions), nothing changed, the refusals (unreadable, another format, a newer engine's, another kind); a direct command that is not trusted and a fake create; the file.
- `ui/flowchart_documents_test.dart` (11): the + and the editor; the save after the pause, a pan not a change, on leaving, nothing when unchanged; an undo before the pause; narrow and wide layouts, search and the check; the exports and a rename; History saves first; a restored revision shown; a folder's menu; the words in Vietnamese; a viewer.
- `ui/ux16_test.dart` checks the "coming" message with the sketch.
- **Mutations:** 28. 27 are killed, 2 of them after new tests (a connector's condition in the text; a newer engine's flowchart refused). 1 survives and is equivalent: the save in `dispose` (leaving by Back saves first; it stays for a page closed in another way), as in UX29.
## Not yet
- Links from steps to tasks, events and documents; the assistant; the merge by step.
- Templates, copy and paste as JSON, importing a flowchart file.
- The search bar's width on phones belongs in the Flowchart repository.
- The device checks, rows 217–222.
- Subprocesses came in UX32 ([ADR-0148](0148-flowchart-subprocesses.md)); at first the editor's "Create subprocess" stayed disabled.
