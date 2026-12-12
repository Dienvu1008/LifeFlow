# ADR-0135: A PDF as a document of its own (UX19)
- Status: Accepted (UX19, 2026-12-12; the owner's request and choices of 2026-12-09)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [ADR-0101](0101-add-pdf.md) (P06f, Add a PDF), [ADR-0076](0076-pdf-viewer.md) (the PDF viewer), [ADR-0066](0066-document-record-model.md) (the body format), [ADR-0133](0133-time-selection-on-the-grid.md) (a change carried without a new schema)
## Context
"Add a PDF" (ADR-0101) made a text document holding the PDF as a file block, with an empty line under it. To read the PDF, one opened the document, then the file. The owner asked for "Add a PDF" to add the PDF itself, opening straight on its pages. His choices:
- Documents that already hold a PDF stay as they are.
- A PDF can have subdocuments in the tree.
## Decision
1. **A document has a kind:** `DocumentKind.text` (as before) or `DocumentKind.pdf`. A PDF document's body is the PDF file and nothing else: one file block naming a PDF (`DocumentBody.pdf`).
2. **The kind is stored in the body**, as `"kind":"pdf"` right after the format version. A text body is written byte for byte as before, without a kind.
   - There is no new column, and `recordSchemaVersion` stays 27. A schema-28 record would make every older build stop applying new records ("update needed") until updated.
   - An older build ignores the key and shows a PDF document as before: a document holding the PDF. If an older build saves text into it, the kind is dropped and it becomes such a document, with nothing lost.
   - A kind this build does not know (a newer app's) makes the body unreadable here, so it is shown as such and never written over.
   - The tree reads the kind from the start of the stored body (`documentKindOfStored`) without decoding it.
3. **Because the file stays a file block**, search (title and file name), the PDF text search, the file index, export with files, the file sweep, AI context and revisions work as for any document holding a PDF, with no change.
4. **One command.** `DocumentService.createPdf(title, file, {parentId, afterId})` makes the document with its body and first revision, after the file is kept. Before, a create and a save could leave an empty document if the second failed.
5. **A document keeps its kind.**
   - A save or a new title cannot turn a PDF document into a text document, or the reverse.
   - Old documents holding a PDF stay text documents.
   - An earlier version restored brings back what the document was then. A PDF that an older app turned into text is a PDF again.
6. **Its page is the PDF viewer** (`PdfPage`) with the document's title and its menu:
   - the menu has a new title (in a dialog), links, history, link an item, move under, move to a space, archive and trash;
   - the viewer keeps its own find, read aloud, assistant, copy and zoom buttons;
   - in the trash, a banner with Restore sits over the pages;
   - a file not on this device says so, and the menu stays.
7. **In the tree** a PDF document has a PDF icon. With subdocuments it keeps the fold button and has a PDF mark before its title. Its subdocuments are ordinary documents ("New subdocument" from its menu). Its workspace tab has the PDF icon. The grid card shows the file as before.
8. **A link's preview** of a PDF document shows its file's name and size instead of "This document is empty."
9. No new string, no new dependency.
## Tests
- `domain/documents_test.dart`: the kind stored and read back; text bodies unchanged; reading the kind from a stored body; an unknown kind not read; a PDF document is its PDF file only; link titles keep the kind.
- `infrastructure/document_commands_test.dart` (5): made in one command, with its revision, known as a PDF in the tree, found by search and in the file index; subdocuments and the trash; a new title keeps it a PDF, and neither kind becomes the other; an earlier version restored, also after an older app made it text; only a PDF file makes one.
- `ui/pdf_document_test.dart` (7): it opens on its pages with the document's title and menu, and leaving it saves nothing; a new title; a file elsewhere; in the trash; the tree mark and a subdocument; a document holding a PDF from before stays a text document; the link preview.
- `ui/documents_flow_test.dart` and `documents_grid_flow_test.dart`: Add a PDF makes a PDF document in one step and opens on its pages; a refused create makes nothing.
- `lifeflow_app/pdf_integration_test.dart`: Add a PDF with the real stores opens on its pages, with no clear copy on disk.
Mutation results are in the commit.
