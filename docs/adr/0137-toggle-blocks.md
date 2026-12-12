# ADR-0137: Collapsing part of a document: toggles (UX21)
- Status: Accepted (UX21, 2026-12-12; the owner's go after the UX20 spike)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [the spike](../research/ux20-toggle-blocks-spike.md), [ADR-0136](0136-link-preview-style.md) (UX20), [ADR-0066](0066-document-record-model.md) (the body format), [ADR-0073](0073-documents-ui-and-editor-adapter.md) (the editor adapter)
## Context
The owner asked to collapse and expand a chosen part of a document, as in AppFlowy or Notion, with the collapsed state kept on each device and not synced. The UX20 spike found that flutter_quill 11.6 cannot hide lines and drops attributes of its own. It proposed a design that works with what Quill keeps, and the owner agreed.
## Decision
1. **A toggle is a paragraph** with `"toggle": true` in the body. It holds the blocks after it with a greater indent, up to the first that is not (`toggleEnd`).
   - Every block may now have an indent, not only lists and to-dos; files may too.
   - There is no new block type and no new format version. A body with neither a toggle nor a paragraph indent is written byte for byte as before.
   - An older app shows every block, open and flat, and loses no text. If it saves the document, the toggle mark and the paragraph indents go; the text stays.
2. **Which toggles are closed is this device's** (`ui.documents.closed.<document id>`, the toggles' block ids). It is never in the body, never synced and never in a revision.
3. **In the editor:**
   - A toggle is a line with `list: "toggle"`, with an arrow before it (Quill's leading builder, marked experimental; only the arrow depends on it). A line under a toggle starts under the toggle's text.
   - Closing a toggle replaces what it holds with one `lifeflow-fold` embed holding those blocks as JSON, ids included. The embed is drawn as a quiet "3 more lines" bar.
   - The arrow, or a tap on the bar, opens the toggle again. A toggle closed inside it stays closed.
   - Both go through the controller, so undo works.
   - The adapter reads a fold embed back as its blocks, so saving, search, export, sync, the preview, the cards and the history always see the whole document. Opening or closing a toggle saves nothing.
4. **Line ids:** the editor's lines are read once per save, and the ids saved are the ids kept after it (a closed toggle is one line). Which toggles are closed is read from the editor before each save and on leaving, so after an undo what is kept is what is shown.
5. **The toolbar's toggle button:**
   - On chosen lines, the first becomes a toggle and the others move one step in under it, keeping their relative indents.
   - On a toggle, it becomes a line again and what it held comes out one step.
   - The indent buttons work on any line.
6. **Reading aloud opens every toggle first**, since the text read is shown as it is read.
7. **A viewer** (a shared space, the trash) can open and close toggles too; only this device keeps it.
8. **Strings:** 4 new messages in 14 languages. No new dependency.
## Tests
- `domain/documents_test.dart`: a toggle and indents stored and read back, with no change for other bodies; a toggle is a paragraph; what a toggle holds; link titles keep them.
- `ui/quill_adapter_test.dart`: a toggle's line and every line's indent, with an exact round trip; closed toggles (outer, inner and both) as one fold line each, given back whole with their ids, and one id per line; an empty toggle; an unknown fold dropped; a heading is not a toggle.
- `ui/toggle_flow_test.dart` (10):
  - the arrow closes and opens a toggle, and nothing is saved;
  - closed toggles open closed the next time, and the bar opens one;
  - an inner toggle stays closed when the outer one opens;
  - typing with a toggle closed saves the whole document;
  - undo after closing brings the lines back, and what is kept follows: on leaving, with the page closed without "back", and with the app in the background;
  - the toolbar makes and unmakes a toggle;
  - reading aloud opens them all;
  - a viewer can open and close toggles.
- `infrastructure/overview_test.dart`: the device setting, per document.
Mutation results are in the commit.
