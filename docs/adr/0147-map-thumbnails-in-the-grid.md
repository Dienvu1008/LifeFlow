# ADR-0147: Mind maps and flowcharts drawn on their grid cards (UX31)
- Status: Accepted (UX31, 2026-12-15; the owner's request on approving UX30)
- Date: 2026-12-15
- Deciders: the owner; implementation
- Related: [ADR-0102](0102-documents-grid.md) (P06g, the grid of cards), [ADR-0145](0145-mind-maps-in-documents.md) (UX29), [ADR-0146](0146-flowcharts-in-documents.md) (UX30)
## Context
In the Documents grid a card shows the start of its document's text. For a mind map or a flowchart that is its text paragraph (its nodes' or steps' text, line after line), which says little about the map. The owner saw text on these cards and asked that they show the map's layout instead.
## Decision
1. **A card draws the map.** When a card's document is a mind map or a flowchart and its map can be read, the card's body is the map drawn small instead of the text.
   - The drawing uses each editor's own painter (`MindMapPainter.paintMap`, `FlowchartScenePainter`), so the card looks like the page: the same shapes, colours, connectors and text. No image is made, no package is added, nothing is stored.
   - The whole map is fitted into the card and centred, with a small margin; a small map is not enlarged past its own size. The flowchart is drawn without its grid or background, on the card's colour; the theme follows the app's (light or dark).
   - The drawing is not read by screen readers; the card's label (title and date) is.
2. **Read once.** The card's data (read again when any document changes, as before) decodes the map once. The drawing is kept while the stored map is the same text, and made again when it changes.
3. **Otherwise the text.** A map that cannot be read (or a newer engine's) shows the text as before; an unreadable document says so as before.
## Tests
- `ui/data_card_thumbnails_test.dart` (6): each draws its map with its painter (the nodes' text is painted), a text document keeps its text; a flowchart is fitted, centred and not enlarged; a mind map is fitted and centred; a save shows the new map (what is painted, not only what is given) and an unchanged map keeps its drawing; a map that cannot be read shows the text; phone-width cards draw without errors.
- **Mutations:** 12, all killed, 2 of them after new tests (a mind map drawn again when it changes; its centring).
## Not yet
- The same drawing in the links' preview sheet and in search results.
- The device checks, rows 223–224.
