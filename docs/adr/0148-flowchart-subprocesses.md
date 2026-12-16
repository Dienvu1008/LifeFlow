# ADR-0148: Subprocesses of a flowchart are subdocuments (UX32)
- Status: Accepted (UX32, 2026-12-15; the owner's report on UX30)
- Date: 2026-12-15
- Deciders: the owner; implementation
- Related: [ADR-0146](0146-flowcharts-in-documents.md) (UX30, flowcharts; this ADR takes subprocesses off its "not yet"), [ADR-0144](0144-document-folders.md) (UX28, subdocuments and folders)
## Context
The owner made a flowchart in Documents and found "Create subprocess" disabled on a subprocess step, though it worked in the Flowchart repository's demo. The editor enables that button, and the context menu's entry, only when the host sets `FlowchartController.onOpenSubflow`. UX30 left it unset (subprocesses were listed as not yet), so the button was disabled.
In the demo the host keeps a store of flowcharts by id: a step's `subflowId` names the flowchart it opens. LifeFlow has no such store; its flowcharts are documents.
## Decision
1. **A subprocess is a flowchart document under this one.** A step's `subflowId` holds that document's id. It is a subdocument in the tree, so it follows what documents already do: folders, the trash and the archive of its parent, revisions, search, sync, sharing, export. Nothing is added to the store or the schema.
2. **Create subprocess** (a step of type subprocess with no link):
   - Makes a flowchart document (as New flowchart) under this document, titled as the step's text (the type's name when it has none; cut at 200 characters).
   - Links the step (an undoable edit of this flowchart) and saves this flowchart with the link at once, so the link is never left only on screen.
   - Opens the new document. Back returns to this flowchart as it was.
3. **Open subprocess** (a step with a link): opens that document. If it is missing or in the trash, a message says so ("This link points to a document that is not here.") and nothing is made, so a link is never silently replaced.
4. **A viewer** (shared space, trash) may open a subprocess that exists and makes none.
5. Both the properties panel button and the context menu entry work, since both call the controller's hook. The diagram check's "empty subprocess" rule is not fed (`isSubflowEmpty` is synchronous and a document is read asynchronously).
## Tests
- `ui/flowchart_documents_test.dart` (+3): the button is enabled; Create makes the subdocument, links, saves, opens it, and Back returns to the same editor; the step then opens the one it has (none made again, nothing saved again); an untitled step takes the type's name; a link to a document in the trash says so and makes none; a viewer opens an existing subprocess and makes none.
- **Mutations:** 8, all killed (the hook not set; the save after linking; the viewer guard; the trash check; the parent; the title; the open; the link).
## Not yet
- A trail or a button in a subprocess's page that goes up to its parent (Back does).
- The check's "empty subprocess" rule.
- Choosing an existing flowchart as a step's subprocess.
- Device check rows 225–226.
