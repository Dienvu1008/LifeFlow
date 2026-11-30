# ADR-0102: Documents as a list or as a grid
- Status: Accepted (P06g, 2026-11-04; the owner's request, with the notes of a phone as the model)
- Date: 2026-11-04
- Deciders: the owner; implementation
- Related: [ADR-0073](0073-documents-ui-and-editor-adapter.md) (the Documents destination and its tree), [ADR-0100](0100-text-colours-and-link-preview.md) (the colours a card shows)
## Context
The Documents destination showed one view: the tree as a list, with folding, drag and drop and a menu on each row. The owner wants to choose how it looks, the list or a grid of cards.
## Decision
1. **A choice in the app bar** ("View as": List, Grid; the one shown is ticked). It is a setting of this device (`ui.documents.layout`), kept as the other appearance choices are; the list is the default, and an unknown stored value is the list.
2. **The grid is one level of the tree at a time.** Its cards are the documents directly under the level shown (the top first). A document whose parent is not in the tree (the parent is archived or in the trash) is on the top level, as in the list. Order is the tree's order (the order the person gave), not the date.
   - A card opens its document.
   - A document with subdocuments has a chip with their number; it goes into that level. A line at the top of a level names the document it belongs to (a tap opens that document) with an "Up one level" button. The back button goes up one level before it leaves the screen; at the top it is not taken.
   - A level whose document is trashed or moved away shows the top. An empty level says so.
3. **A card** has the title (two lines), the start of the text, the date of the last change and the chip. The start of the text is the same "start of a document" as the preview of a link (`documentPreview`: a few blocks and 180 characters, no files, no empty blocks), drawn with its bold, italic, strike, code, colours and highlights, headings in bold, lists with a bullet and to-dos with their tick, and faded at the bottom. A document of a file only shows the file's name (with a PDF icon for a PDF). An empty document says so; one this app cannot read says that. The text is read for the cards in view, and again when any document changes.
4. **The same actions.** The menu on a card is the row's menu (new subdocument, move under, move to a space, archive, trash), and not shown to a viewer. The + button adds under the level shown: a document, or a PDF (ADR-0101).
5. **Not in the grid:** dragging to reorder or to nest (it stays in the list view, where the order is seen), and folding. A card for a picture or a PDF page (a thumbnail) is not made: the text excerpt is, and the file's name.
## Consequences
- Each card in view reads its document's body once; a long list scrolls without reading the ones off screen (a lazy grid).
- A document that is trashed while it is open in the grid disappears from it with the next change of the tree, like in the list.
- A later sort (by date, by title) would be an option beside the choice; the data a card has (the date) is there for it.
