# ADR-0100: Text colour and highlight, and a preview of a linked document
- Status: Accepted (P06e, 2026-11-04; the owner's request before the device check)
- Date: 2026-11-04
- Deciders: the owner; implementation
- Related: [ADR-0066](0066-document-record-model.md) (the body format), [ADR-0071](0071-document-links-and-search.md) (links), [ADR-0073](0073-documents-ui-and-editor-adapter.md) (the editor and its adapter; this ADR amends its "Dropped" list)
## Context
The owner wants to colour text and highlight it in a document, and, when a document is linked into another, to see the linked document as a sheet from the bottom when he taps the link (as the preview of a link on Wikipedia), and then choose between reading it and reading on where he is.
## Decision
### 1. Text colour and highlight
1. **They are part of the body, by name.** A run of text may have a `TextColor` (red, orange, green, blue, purple, grey) and a `Highlight` (yellow, green, blue, pink, orange, grey). Adjacent runs merge only when their colour and highlight are the same too. A fixed palette keeps the documents readable on both themes, and a name is a decision about meaning ("red") not a shade.
2. **Format version.** A body that uses neither is still written as version 1, byte for byte as before; one that uses them is version 2, so:
   - an unchanged document is never a change (no revision, nothing to sync);
   - an older build refuses a version 2 body ("a newer document format", ADR-0066 §3) instead of reading it without the colours and saving it back without them;
   - taking the last colour away makes the body version 1 again.
   An unknown colour name in a body is refused, as an unknown mark is.
3. **In the editor** each name is a hex colour, a shade for the light theme and another for the dark theme (`textColorHex`, `highlightHex`), chosen when the document is opened. Either theme's hex reads back as the same name, so a theme change while writing loses nothing. A colour pasted from another app is not in the palette and is dropped, with the text and its other marks (ADR-0073's list of what is dropped keeps "colours" for this reason: only ours are kept).
4. **The toolbar** has two buttons, "Text colour" and "Highlight". Each opens a menu of the six colours, every one with its swatch and its name (never colour alone), and a first entry that takes it away. They apply to the selected text, or to what is typed next when nothing is selected. A link keeps its colours when its text follows a rename (ADR-0071).
5. **Reading and the others.** Search, the assistant's context, reading aloud, export and the history see the text as before; the colours travel in the body.
### 2. The preview of a linked document
1. **Tapping a `[[…]]` link shows a sheet from the bottom** with the target's title, the start of its text (read-only, with its formatting) and two buttons: **Open** and **Keep reading**. A swipe down or a tap outside is "Keep reading". Nothing is saved or left by showing it; "Open" saves the document being written first, as before (C7), and then opens the other.
2. **The start of a document** (`documentPreview`, domain): text blocks only (no file or picture), no empty block, at most 12 blocks and 700 characters, the last cut at the limit and ended with "…"; when something was left out the sheet says "The document goes on." An empty document says so; a body this app cannot read says that.
3. **A link in the trash, or to a document that is gone,** still gets only its message (ADR-0073 §5): there is nothing to read.
4. A link inside a preview is not followed from there. The sheet is the same for a document that is only viewed.
## Consequences
- Another device on an older build cannot open a document that uses colours until it is updated (as for any change of the body format).
- A colour is a palette name; arbitrary colours (a colour picker) are not offered. They would need a version and a way to keep them readable on both themes.
- On a wide window the preview is a sheet too; a hover preview (a mouse resting on the link) is not built.
