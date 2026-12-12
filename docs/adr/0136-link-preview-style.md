# ADR-0136: A linked document's preview as a sheet or a popup; the toggle-block spike (UX20)
- Status: Accepted (UX20, 2026-12-12; the owner's request and choices of 2026-12-09)
- Date: 2026-12-12
- Deciders: the owner; implementation
- Related: [ADR-0100](0100-text-colours-and-link-preview.md) (P06e, the preview sheet), [ADR-0135](0135-pdf-documents.md) (UX19), [the toggle-block spike](../research/ux20-toggle-blocks-spike.md)
## Context
Tapping a `[[…]]` link in a document shows a preview of the linked document as a sheet from the bottom (P06e): its title, the start of its text, then Open or Keep reading. The owner asked for a setting to show it as a popup instead.

He also asked to collapse and expand a chosen range of a document, as in AppFlowy or Notion, with the state kept on each device. He agreed to a Notion-style toggle block, with a spike first.
## Decision
1. **Settings → Documents** (a new section) has "A linked document": At the bottom (the sheet, as before, and the default) or In a popup.
2. **It is a device setting** (`ui.documents.linkPreview`), like the Documents and Timeline layouts. A bad stored value is the sheet.
3. **The popup** is a dialog in the middle, at most 560 wide. It has the same content and choices as the sheet:
   - the title and the start of the text, or a PDF's file (UX19), or "cannot be read here";
   - Open, which saves this document first and opens the linked one;
   - Keep reading, which closes the popup; a tap outside does the same.
4. **The document page reads the setting when it opens**, so the first link tapped after the app starts uses the stored choice rather than the default.
5. **Toggle blocks: the spike** is in `docs/research/ux20-toggle-blocks-spike.md`. flutter_quill cannot hide lines and drops attributes of our own. The spike proposes a design that works with what it keeps:
   - a toggle is a block with `"toggle": true`, and it holds the blocks after it with a greater indent;
   - there is no new block type or format version, so older apps show the document open and lose no text;
   - which toggles are closed stays on each device;
   - in the editor, a closed toggle's children are put aside in an embed, with undo kept.
   It is to be built as UX21 once the owner agrees.
6. **Strings:** 4 new messages in 14 languages. No new dependency.
## Tests
- `ui/link_preview_test.dart` (4): the sheet by default; the popup with the same title, text and choices, in the middle and no wider than 560, with Keep reading and Open; the choice in Settings, kept on the device; a choice stored before used by the first link.
- `infrastructure/overview_test.dart`: the setting, its default and a bad value.
Mutation results are in the commit.
