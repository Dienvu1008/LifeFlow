# Spike (UX20): collapsing and expanding part of a document
- Date: 2026-12-12
- Asked by: the owner (2026-12-09): collapse and expand a chosen range of text, as in AppFlowy or Notion. The collapsed state stays on each device and is not synced. The agreed form is a Notion-style toggle block, with a spike first.
- Editor: flutter_quill 11.6.0, behind `quill_adapter.dart` (ADR-0073).
## Questions and findings
Each finding was checked with a throwaway probe against flutter_quill 11.6.0, which was then deleted.
1. **Can the editor hide lines?** No. flutter_quill has no folding: every line of the document is drawn.
   - So a collapsed part must be taken out of the editor's document while it is collapsed, and put back when it opens.
2. **Can a line carry a mark of our own** ("this line is in toggle X")? No.
   - Quill keeps only the attributes in its own registry (`Attribute.fromKeyValue` returns null for any other key).
   - The registry is private and cannot be added to. An attribute of our own would be dropped on load.
3. **Can existing attributes carry a toggle?** Yes:
   - `list: "toggle"` on a line is kept, since Quill does not check the value of `list`.
   - The editor draws such a line without errors, and `customLeadingBlockBuilder` (marked experimental in 11.6) can draw our arrow in front of it.
   - `indent` on a plain paragraph line is kept, and Enter at the end of an indented line gives the new line the same indent.
4. **Can a collapsed part be put aside with undo still working?** Yes.
   - Replacing the lines with a block embed of our own (`lifeflow-fold`, holding the hidden blocks) through the controller works, as files already do.
   - Undo brings the lines back.
## Proposed design (to be built as UX21 after the owner's go)
**What is stored and synced** (the document body, ADR-0066):
- A toggle is a text block with `"toggle": true` (a paragraph or a heading).
- It holds the blocks that follow it with a greater indent, as Notion's children do.
- `indent`, which today only lists and to-dos have, is allowed on every text block.
- No new block type and no new format version.
- An older app reads such a document: it shows every block, open and flat, and loses no text. If it saves the document, the toggle mark and the paragraph indents go; the text stays.

**What stays on the device:** which toggles are closed, as a device setting per document (as the PDF's last page is, ADR-0076). It is never synced and never in the body.

**In the editor:**
- A toggle is a line with `list: "toggle"`, with an arrow in front (the leading builder). A tap on the arrow closes or opens it.
- Closing replaces its children with one `lifeflow-fold` embed holding them, drawn as a quiet "… n more lines" bar. Opening puts them back. Both go through the controller, so undo works.
- `bodyOf` puts the children of a closed toggle back in their place. Saving, search, read aloud, the preview, export and sync always see the whole document.
- "Collapse" on a chosen range (the toolbar, or the selection's menu) makes the first chosen line the toggle and indents the rest one step under it. "Uncollapse" does the reverse.
- Tab and Shift+Tab on a line indent it under a toggle, or take it out.

**What must be handled:**
- Find in the document, and a search hit inside a closed toggle: open the toggle first.
- Read aloud: start offsets count the hidden lines (`blockOffsetsOf`).
- Copy and paste of a closed toggle: the embed carries its children, so pasting keeps them.
- Revisions and the history page show everything open.
- `customLeadingBlockBuilder` is experimental in flutter_quill. A change upstream would only cost the arrow, and it is covered by tests.

**Size:** about one step like UX17:
- the body rule and its tests;
- the adapter, folding and unfolding, and its tests;
- the toolbar action, the device setting, and the strings in 14 languages.
## Alternatives left out
- **A new block type with nested children.** A new block type makes the whole document unreadable in older apps (`unknown block type`), and nesting changes the format version.
- **Collapsible headings only** (a heading hides everything up to the next heading of its level, as in Word or Obsidian). This needs no format change, but it does not collapse an arbitrary chosen range, which is what the owner asked for. It could come later on the same folding machinery.
- **Hiding lines with a style** (a tiny font or zero height). Quill has no line-level style that hides a line, and the cursor would still walk through the hidden text.
