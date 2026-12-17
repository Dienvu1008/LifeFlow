# ADR-0153: A sketch's card shows its drawing (S5-3c)
- Status: Accepted (S5-3, 2026-12-16; the owner's contract and the sequence he accepted)
- Date: 2026-12-16
- Deciders: the owner; implementation
- Related: [ADR-0150](0150-sketches-in-documents.md) (sketches), [ADR-0147](0147-map-thumbnails-in-the-grid.md) (the same for mind maps and flowcharts), [ADR-0152](0152-sketch-history-and-retention.md)
## Context
S5-2 gave a sketch's card on the Documents grid a pencil icon and "This device only". The owner asked, for mind maps and flowcharts, that a card show the thing itself (UX31). A sketch is the same case, with two differences: its drawing is a file in the encrypted store, not the document's body, and a save does not touch the document's row, so the card's own refresh (it follows the document tree) would never fire.
## Decision
1. **The drawing is drawn, not stored.** The card reads the sketch's current SKCH file, decodes it and draws its scene with the Sketch package's own `SketchScenePainter` (the same drawing as the page), fitted into the card and centred. No image or other copy is kept: a thumbnail would be a second file to sweep, export, restore and keep out of sync.
2. **Fit.** The scene's content box fills the card minus 8 px, centred, **never enlarged** past scale 1 (as the map thumbnails). The view is computed in one pure function (`sketchThumbnailView`, tested).
3. **Low detail.** The painter uses the package's `LodPolicy(maxDeviationPx: 1, startBelowScale: 1)`: at card size a stroke's centreline stays within 1 px of the full one. This policy is the package's experimental one and is used here only; the page and the exports are unchanged.
4. **A limit for a card.** A file over **4 MiB** is not decoded for a card (the grid scrolls while it is drawn); the card shows the icon. The page is not limited by this. A file that is missing, damaged, from a newer Sketch, or an empty page also shows the icon. The "This device only" label stays under the drawing.
5. **The refresh signal.** `SketchQueries.changes()` is a stream that fires when a sketch row or revision row changes (Drift `tableUpdates` of `sketch_documents` and `sketch_revisions`). The card's provider watches it, so a create, a save, a restore, a purge or an import shows up. Every sketch card is read again on any sketch change; a card is read only while it is on the screen (the provider disposes with it), so this is the cards in view.
6. **Where.** `ui/documents/sketch_thumbnail.dart` (provider, widget, view, painter); `documents_grid.dart` hands a sketch's card to it. No new dependency and no new word (the label is the S5-2 one).
## Tests
- `ui/sketch_thumbnail_test.dart` (12): the card draws and says this device only; an empty page, a damaged file show the icon; the 4 MiB limit (at it and one byte over, through a parameter); a save and a restore change the card; the view (wide, tall, small, far from the origin); pixels: the rectangle is inked and the rows above and below it are clear; the tap still opens the page.
- `infrastructure/sketch_documents_test.dart` (+1): `changes()` fires for a create, a save and a restore (and the entry's version does not move, so it could not be the signal), and not for a refused save.
- **Mutations:** 16. 12 killed (one after a stronger test: the limit's boundary). 2 showed dead code (an empty-file check the decoder makes anyway; a zero-size box check the fit handles) and the code was removed. 2 survive and are not claimed: the **low-detail policy** (a rectangle has no stroke to simplify; its effect is the package's, measured by it) and the **clip** to the card (the fit keeps the drawing inside; the clip only guards a wide stroke at the edge).
## Not yet
- Images in a sketch are not drawn on the card (a sketch holds none yet; S5-3d adds them and their thumbnail).
- A card for a very large drawing shows the icon rather than a reduced picture; a stored small preview would change that, at the cost described in 1.
- Device check, rows 240 and 241: the smoothness of a grid of many sketches on the phone.
