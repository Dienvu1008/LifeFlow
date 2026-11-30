# ADR-0101: "Add a PDF" from the Documents button
- Status: Accepted (P06f, 2026-11-04; the owner's request)
- Date: 2026-11-04
- Deciders: the owner; implementation
- Related: [ADR-0072](0072-encrypted-attachments.md) (files kept on the device), [ADR-0073](0073-documents-ui-and-editor-adapter.md) (attaching a file), [ADR-0076](0076-pdf-viewer.md) (the viewer)
## Context
A PDF could only be reached by making a document and attaching the file to it. The owner wants to add a PDF straight from the Documents button.
## Decision
1. **The button opens a small sheet** with "New document" and "Add a PDF". Only what works is offered: the other kinds of document the owner mentioned (mind map, flowchart, flashcards, a drawing board) are not built and are not shown. They are a matter for the roadmap (they need a body format, an editor and a spike each; see the answer of 2026-11-04 in the conversation, and `effort-estimation.md` for the units).
2. **Add a PDF** picks a file (the same picker and 25 MB limit as "Attach a file") and then:
   - refuses a file that does not start with `%PDF-` within its first kilobyte, however it is named or typed;
   - keeps the file as an attachment first, so a file the store will not keep makes no document;
   - makes a document titled with the file's name without `.pdf` (trimmed, at most 200 characters, "PDF" if nothing is left);
   - saves a body of two blocks: the file, and an empty paragraph under it to write in;
   - opens the document, where the file's tile opens the viewer (ADR-0076) and reading works as for any attached PDF (search by its text, reading aloud).
   The attachment's type is `application/pdf` by what the file is, whatever the picker said.
3. **If making the document fails** the reason is shown and nothing is left behind except a kept file, which the app sweeps when no document names it (ADR-0072). **If saving the body fails** after the document was made, the document opens (empty, with the title) and a message says the PDF is not in it; the person can attach it there.
4. The document is made at the top level. A subdocument menu has no "Add a PDF" yet.
## Consequences
- The button no longer makes a document in one tap: it is one more tap, for the sake of the choice.
- The two commands (create, save) are not one operation: a crash between them leaves an empty document with the file's name.
