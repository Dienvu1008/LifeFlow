// P05a T8 (ADR-0073; p05-plan.md C10, C4, C12): the Documents destination,
// after Calendar. The tree of the shown space's documents, "New document",
// the trash; the search moved to the options menu (P06b W2). Documents follow
// the shown space, as every view (P04b); a viewer adds nothing (B4).
// UX28 (ADR-0144): folders (one level, as the Overview's lists) over the
// documents: in the list view one flat list to drag in, as the Overview; in
// the grid, a folder's card opens its documents.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/readable_width.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../screens/overview_view.dart' show pickColour;
import '../screens/spaces_ui.dart' show moveItemFlow, moveLabel;
import '../screens/shelf_screens.dart' show archiveFlow;
import '../screens/tasks_screen.dart' show showTextDialog;
import '../shell.dart' show shellMenuButton;
import '../task_actions.dart' show reportResult, showMessage;
import '../theme/lifeflow_theme.dart' show itemColorOf;
import '../overview_tree.dart' show DropZone;
import '../widgets/options_menu.dart';
import '../widgets/row_drag.dart';
import '../widgets/speed_dial.dart';
import 'document_page.dart';
import 'document_rows.dart';
import 'documents_grid.dart';
import 'pdf_import.dart';

/// A document with its depth in the tree.
typedef TreeRow = ({DocumentNodeView node, int depth, bool hasChildren});

/// The tree in order with depths; the children of [collapsed] ones hidden.
List<TreeRow> treeRows(List<DocumentNodeView> tree, Set<String> collapsed) {
  final ids = {for (final n in tree) n.id};
  final parents = {for (final n in tree) if (n.parentId != null && ids.contains(n.parentId)) n.parentId!};
  final depth = <String, int>{};
  final out = <TreeRow>[];
  final hiddenUnder = <String>{};
  for (final n in tree) {
    final p = ids.contains(n.parentId) ? n.parentId : null;
    final d = p == null ? 0 : (depth[p] ?? 0) + 1;
    depth[n.id] = d;
    if (p != null && (hiddenUnder.contains(p) || collapsed.contains(p))) {
      hiddenUnder.add(n.id);
      continue;
    }
    out.add((node: n, depth: d, hasChildren: parents.contains(n.id)));
  }
  return out;
}

/// One step of indentation in the list (and of the drag's sideways move).
const _indentStep = 20.0;

/// "New document" (under [parentId], or in [folderId], when given): asks for
/// a title, then opens it.
Future<void> newDocumentFlow(BuildContext context, WidgetRef ref, {String? parentId, String? folderId}) async {
  final l = context.l10n;
  final title = await showTextDialog(context, title: parentId == null ? l.docNew : l.docNewSub, confirmLabel: l.add);
  if (title == null || !context.mounted) return;
  if (folderId != null) ref.read(collapsedItemsProvider.notifier).expand(folderId);
  final r = await ref.read(documentServiceProvider).create(title, parentId: parentId, folderId: parentId == null ? folderId : null);
  if (!context.mounted) return;
  if (r is CommandFailure) return showMessage(context, describeFailure(r));
  await openDocumentPage(context, (r as CommandOk).entityId);
}

/// UX29 (ADR-0145): "New mind map" (under [parentId], or in [folderId]):
/// asks for its title (its root's text too), then opens it.
Future<void> newMindMapFlow(BuildContext context, WidgetRef ref, {String? parentId, String? folderId}) async {
  final l = context.l10n;
  final title = await showTextDialog(context, title: l.docNewMindmap, confirmLabel: l.add);
  if (title == null || !context.mounted) return;
  if (parentId != null) ref.read(collapsedItemsProvider.notifier).expand(parentId);
  if (folderId != null) ref.read(collapsedItemsProvider.notifier).expand(folderId);
  final r = await ref.read(documentServiceProvider).createMindMap(title, parentId: parentId, folderId: parentId == null ? folderId : null);
  if (!context.mounted) return;
  if (r is CommandFailure) return showMessage(context, describeFailure(r));
  await openDocumentPage(context, (r as CommandOk).entityId);
}

/// UX30 (ADR-0146): "New flowchart" (under [parentId], or in [folderId]):
/// asks for its title, then opens it (a Start step joined to an End step).
Future<void> newFlowchartFlow(BuildContext context, WidgetRef ref, {String? parentId, String? folderId}) async {
  final l = context.l10n;
  final title = await showTextDialog(context, title: l.docNewFlowchart, confirmLabel: l.add);
  if (title == null || !context.mounted) return;
  if (parentId != null) ref.read(collapsedItemsProvider.notifier).expand(parentId);
  if (folderId != null) ref.read(collapsedItemsProvider.notifier).expand(folderId);
  final r = await ref.read(documentServiceProvider).createFlowchart(title, parentId: parentId, folderId: parentId == null ? folderId : null);
  if (!context.mounted) return;
  if (r is CommandFailure) return showMessage(context, describeFailure(r));
  await openDocumentPage(context, (r as CommandOk).entityId);
}

/// S5-2 (ADR-0150): "New sketch" (under [parentId], or in [folderId]): asks for its
/// title, then opens it (an empty drawing, on this device only).
Future<void> newSketchFlow(BuildContext context, WidgetRef ref, {String? parentId, String? folderId}) async {
  final l = context.l10n;
  final title = await showTextDialog(context, title: l.docNewSketch, confirmLabel: l.add);
  if (title == null || !context.mounted) return;
  if (parentId != null) ref.read(collapsedItemsProvider.notifier).expand(parentId);
  if (folderId != null) ref.read(collapsedItemsProvider.notifier).expand(folderId);
  final r = await ref.read(sketchServiceProvider).create(title, parentId: parentId, folderId: parentId == null ? folderId : null);
  if (!context.mounted) return;
  if (r is CommandFailure) return showMessage(context, describeFailure(r));
  await openDocumentPage(context, (r as CommandOk).entityId);
}

/// The icon of a document of [kind].
IconData documentIconOf(DocumentKind kind) => switch (kind) {
      DocumentKind.pdf => Icons.picture_as_pdf_outlined,
      DocumentKind.mindmap => Icons.hub_outlined,
      DocumentKind.flowchart => Icons.account_tree_outlined,
      DocumentKind.sketch => Icons.draw_outlined,
      DocumentKind.text => Icons.description_outlined,
    };

/// UX28: "New folder": asks for its name; it goes at the end.
Future<void> newFolderFlow(BuildContext context, WidgetRef ref) async {
  final l = context.l10n;
  final title = await showTextDialog(context, title: l.docNewFolder, confirmLabel: l.add);
  if (title == null || !context.mounted) return;
  await reportResult(context, ref.read(documentServiceProvider).createFolder(title));
}

/// The folder a document is in (its top-level document's), from [tree].
String? _folderOf(List<DocumentNodeView> tree, String id) {
  final byId = {for (final n in tree) n.id: n};
  var n = byId[id];
  while (n != null && n.parentId != null && byId.containsKey(n.parentId)) {
    n = byId[n.parentId];
  }
  return n?.folderId;
}

/// "Move under…": any document that is not this one or under it, or the top
/// (of the folder it is in).
Future<void> moveUnderFlow(BuildContext context, WidgetRef ref, DocumentNodeView doc) async {
  final l = context.l10n;
  final List<DocumentNodeView> tree = ref.read(documentTreeProvider).valueOrNull ?? await ref.read(documentTreeProvider.future);
  final below = <String>{doc.id};
  for (final n in tree) {
    if (n.parentId != null && below.contains(n.parentId)) below.add(n.id);
  }
  if (!context.mounted) return;
  const top = '';
  final picked = await showDialog<String>(
    context: context,
    builder: (ctx) => SimpleDialog(
      key: const Key('doc-move-under'),
      title: Text(l.docPickParent),
      children: [
        SimpleDialogOption(key: const Key('doc-move-top'), onPressed: () => Navigator.pop(ctx, top), child: Text(l.docTopLevel)),
        for (final row in treeRows(tree, const {}))
          if (!below.contains(row.node.id))
            SimpleDialogOption(
              key: ValueKey('doc-move-to-${row.node.id}'),
              onPressed: () => Navigator.pop(ctx, row.node.id),
              child: Padding(padding: EdgeInsets.only(left: 16.0 * row.depth), child: Text(row.node.title)),
            ),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  await reportResult(
      context,
      ref.read(documentServiceProvider).move(doc.id,
          parentId: picked == top ? null : picked, folderId: picked == top ? _folderOf(tree, doc.id) : null));
}

/// UX28: "Move to folder…": a folder, or none; at its end, at the top level.
Future<void> moveToFolderFlow(BuildContext context, WidgetRef ref, DocumentNodeView doc) async {
  final l = context.l10n;
  final List<DocumentFolderView> folders =
      ref.read(documentFoldersProvider).valueOrNull ?? await ref.read(documentFoldersProvider.future);
  final List<DocumentNodeView> tree = ref.read(documentTreeProvider).valueOrNull ?? await ref.read(documentTreeProvider.future);
  if (!context.mounted) return;
  const none = '';
  final current = doc.parentId == null || !tree.any((n) => n.id == doc.parentId) ? (doc.folderId ?? none) : null;
  final picked = await showDialog<String>(
    context: context,
    builder: (ctx) => SimpleDialog(
      key: const Key('doc-move-folder'),
      title: Text(l.docPickFolder),
      children: [
        for (final (id, title, icon) in [
          (none, l.docNoFolder, Icons.folder_off_outlined),
          for (final f in folders) (f.id, f.title, Icons.folder_outlined),
        ])
          SimpleDialogOption(
            key: ValueKey('doc-move-folder-${id.isEmpty ? 'none' : id}'),
            onPressed: id == current ? null : () => Navigator.pop(ctx, id),
            child: Row(children: [
              Icon(icon, size: 20),
              const SizedBox(width: 12),
              Expanded(child: Text(title)),
              if (id == current) const Icon(Icons.check, size: 18),
            ]),
          ),
      ],
    ),
  );
  if (picked == null || !context.mounted) return;
  final folder = picked == none ? null : picked;
  final tops = [for (final n in tree) if ((n.parentId == null || !tree.any((p) => p.id == n.parentId)) && n.folderId == folder && n.id != doc.id) n.id];
  if (folder != null) ref.read(collapsedItemsProvider.notifier).expand(folder);
  await reportResult(context, ref.read(documentServiceProvider).move(doc.id, folderId: folder, afterId: tops.isEmpty ? null : tops.last));
}

/// Moves a document (with its subdocuments) to the trash, and says so.
Future<bool> trashDocumentFlow(BuildContext context, WidgetRef ref, String id, String title) async {
  final r = await ref.read(documentServiceProvider).trash(id);
  if (!context.mounted) return false;
  if (r is CommandFailure) {
    showMessage(context, describeFailure(r));
    return false;
  }
  ref.invalidate(trashedDocumentsProvider);
  showMessage(context, context.l10n.docTrashed(title));
  return true;
}

/// Sends [plan] (a drop or a menu move) and unfolds where it lands.
Future<void> runDocPlan(BuildContext context, WidgetRef ref, DocPlan plan) async {
  final s = ref.read(documentServiceProvider);
  final pending = switch (plan) {
    MoveFolderPlan(:final id, :final afterId) => s.moveFolder(id, afterId: afterId),
    MoveDocPlan(:final id, :final parentId, :final folderId, :final afterId) =>
      s.move(id, parentId: parentId, folderId: folderId, afterId: afterId),
  };
  if (plan is MoveDocPlan && plan.opens != null) ref.read(collapsedItemsProvider.notifier).expand(plan.opens!);
  await reportResult(context, pending);
}

class DocumentsScreen extends ConsumerStatefulWidget {
  const DocumentsScreen({super.key});
  @override
  ConsumerState<DocumentsScreen> createState() => _DocumentsScreenState();
}

/// Where a drag hovers: row, zone and the sideways steps.
typedef _Hover = ({int index, DropZone zone, int shift});

class _DocumentsScreenState extends ConsumerState<DocumentsScreen> {
  /// P06g: in the grid, the document whose subdocuments are shown (null: the
  /// top of the folder, or of everything).
  String? _folder;

  /// UX28: in the grid, the folder whose documents are shown (null: none open).
  String? _gridFolder;

  /// The document the grid shows now: [_folder] while it is still in [tree].
  String? _folderIn(List<DocumentNodeView>? tree) =>
      ref.read(documentsLayoutProvider) == DocumentsLayout.grid && tree != null && tree.any((n) => n.id == _folder)
          ? _folder
          : null;

  /// The folder the grid shows now, while it is still there.
  String? _gridFolderIn(List<DocumentFolderView>? folders) =>
      ref.read(documentsLayoutProvider) == DocumentsLayout.grid && folders != null && folders.any((f) => f.id == _gridFolder)
          ? _gridFolder
          : null;

  /// P06b W5: what is being dragged, and the row and zone under it.
  String? _dragging;
  _Hover? _hover;
  Offset? _pointer;
  double? _downX;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final canEdit = ref.watch(canEditShownProvider);
    final layout = ref.watch(documentsLayoutProvider);
    return Scaffold(
      appBar: AppBar(
        leading: shellMenuButton(context),
        title: Text(l.navDocuments),
        actions: [
          // P06g (ADR-0102): the documents as a list or as a grid.
          PopupMenuButton<DocumentsLayout>(
            key: const Key('docs-layout'),
            tooltip: l.docViewAs,
            icon: Icon(layout == DocumentsLayout.grid ? Icons.grid_view : Icons.view_list),
            onSelected: (v) => ref.read(documentsLayoutProvider.notifier).set(v),
            itemBuilder: (_) => [
              CheckedPopupMenuItem(
                  key: const Key('docs-layout-list'), value: DocumentsLayout.list, checked: layout == DocumentsLayout.list, child: Text(l.docViewList)),
              CheckedPopupMenuItem(
                  key: const Key('docs-layout-grid'), value: DocumentsLayout.grid, checked: layout == DocumentsLayout.grid, child: Text(l.docViewGrid)),
            ],
          ),
          IconButton(
            key: const Key('doc-open-trash'),
            tooltip: l.docTrash,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => Navigator.of(context, rootNavigator: true)
                .push(MaterialPageRoute<void>(builder: (_) => const DocumentsTrashPage())),
          ),
          // P06b W2 (owner UI 1): the search left this app bar for the
          // options menu (and the Overview's +), to give the tree the room.
          const OptionsMenu(),
        ],
      ),
      // UX16 (ADR-0132): the + opens a speed dial, as in the Overview.
      floatingActionButton: canEdit
          ? SpeedDial(
              mainKey: 'docs-fab',
              heroTag: 'fab-documents',
              openTooltip: l.docAdd,
              closeTooltip: l.ovCloseAddMenu,
              entries: [
                for (final (key, label, icon) in [
                  ('fab-new-flashcard', l.docNewFlashcards, Icons.style_outlined),
                ])
                  SpeedDialEntry(key: key, label: label, icon: icon, onPressed: () => showMessage(context, l.docComingSoon(label))),
                // S5-2 (ADR-0150): a sketch.
                SpeedDialEntry(
                    key: 'fab-new-sketch', label: l.docNewSketch, icon: Icons.draw_outlined, onPressed: () => _add(context, 'sketch')),
                // UX30 (ADR-0146): a flowchart.
                SpeedDialEntry(
                    key: 'fab-new-flowchart',
                    label: l.docNewFlowchart,
                    icon: Icons.account_tree_outlined,
                    onPressed: () => _add(context, 'flowchart')),
                // UX29 (ADR-0145): a mind map.
                SpeedDialEntry(
                    key: 'fab-new-mindmap', label: l.docNewMindmap, icon: Icons.hub_outlined, onPressed: () => _add(context, 'mindmap')),
                // UX28: a folder, as the Overview's New list.
                SpeedDialEntry(
                    key: 'fab-new-folder', label: l.docNewFolder, icon: Icons.create_new_folder_outlined, onPressed: () => newFolderFlow(context, ref)),
                SpeedDialEntry(
                    key: 'fab-add-pdf', label: l.docAddPdf, icon: Icons.picture_as_pdf_outlined, onPressed: () => _add(context, 'pdf')),
                SpeedDialEntry(
                    key: 'fab-new-document', label: l.docNew, icon: Icons.description_outlined, onPressed: () => _add(context, 'document')),
              ],
            )
          : null,
      body: ReadableWidth(maxWidth: layout == DocumentsLayout.grid ? double.infinity : readableWidth, child: _tree(context, canEdit)),
    );
  }

  /// P06f: what the button adds: a document, or a PDF in a document.
  Future<void> _add(BuildContext context, String choice) async {
    // In the grid, inside a document's level, what is added goes under it;
    // in a folder's, in the folder (UX28).
    final parent = _folderIn(ref.read(documentTreeProvider).valueOrNull);
    final folder = parent == null ? _gridFolderIn(ref.read(documentFoldersProvider).valueOrNull) : null;
    if (choice == 'pdf') {
      await addPdfFlow(context, ref, parentId: parent, folderId: folder);
    } else if (choice == 'mindmap') {
      await newMindMapFlow(context, ref, parentId: parent, folderId: folder);
    } else if (choice == 'flowchart') {
      await newFlowchartFlow(context, ref, parentId: parent, folderId: folder);
    } else if (choice == 'sketch') {
      await newSketchFlow(context, ref, parentId: parent, folderId: folder);
    } else {
      await newDocumentFlow(context, ref, parentId: parent, folderId: folder);
    }
  }

  Widget _tree(BuildContext context, bool canEdit) {
    final l = context.l10n;
    final folders = ref.watch(documentFoldersProvider).valueOrNull ?? const <DocumentFolderView>[];
    return ref.watch(documentTreeProvider).when(
          loading: () => Center(child: CircularProgressIndicator(semanticsLabel: l.docLoading)),
          error: (e, _) => Center(child: Text(l.docCouldNotLoad)),
          data: (tree) {
            if (tree.isEmpty && folders.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(l.docEmpty,
                      key: const Key('docs-empty'), textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
                ),
              );
            }
            if (ref.watch(documentsLayoutProvider) == DocumentsLayout.grid) {
              final folder = _folderIn(tree);
              final inFolder = _gridFolderIn(folders);
              void up() => setState(() {
                    if (folder != null) {
                      _folder = tree.where((n) => n.id == folder).firstOrNull?.parentId;
                    } else {
                      _gridFolder = null;
                    }
                  });
              // Back goes up a level before it leaves the screen. (The router's
              // back button dispatcher, not a PopScope: the tabs are nested
              // navigators the router does not ask.)
              return BackButtonListener(
                onBackButtonPressed: () async {
                  if (folder == null && inFolder == null) return false;
                  up();
                  return true;
                },
                child: DocumentsGrid(
                  tree: tree,
                  folder: folder,
                  folders: folders,
                  inFolder: inFolder,
                  canEdit: canEdit,
                  onOpen: (id) => openDocumentPage(context, id),
                  onEnter: (id) => setState(() => _folder = id),
                  onEnterFolder: (id) => setState(() {
                    _gridFolder = id;
                    _folder = null;
                  }),
                  onUp: up,
                  menuOf: (n) => _DocMenu(node: n),
                  folderMenuOf: (f) => _FolderMenu(folder: f, ix: DocIndex(tree, folders)),
                ),
              );
            }
            return _list(context, canEdit, tree, folders);
          },
        );
  }

  /// UX28: the list: folders with their documents, then those in none; one
  /// flat list to drag in, as the Overview.
  Widget _list(BuildContext context, bool canEdit, List<DocumentNodeView> tree, List<DocumentFolderView> folders) {
    final ix = DocIndex(tree, folders);
    final collapsed = ref.watch(collapsedItemsProvider);
    final rows = documentRows(ix, collapsed);
    final look = ref.watch(appearanceProvider).valueOrNull ?? const AppearanceSettings();
    DocPlan? planAt(_Hover h) => _dragging == null ? null : resolveDocDrop(ix, rows, _dragging!, h.index, h.zone, h.shift);

    Widget rowWidget(DocListRow r) => switch (r) {
          DocFolderRow() => _FolderHeader(row: r, ix: ix, canEdit: canEdit),
          DocLooseHeaderRow() => const _LooseHeader(),
          DocItemRow() => _docTile(context, r, canEdit),
        };

    return DragHandlesScope(
      show: showDragHandles(context, look.dragHandles),
      // The drop zone follows the pointer, not the dragged copy's corner.
      child: Listener(
        onPointerDown: (e) {
          _pointer = e.position;
          _downX = e.position.dx;
        },
        onPointerMove: (e) => _pointer = e.position,
        child: ListView.builder(
          key: const Key('doc-tree'),
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: rows.length,
          itemBuilder: (context, i) {
            final r = rows[i];
            if (!canEdit) return rowWidget(r);
            final hover = _hover?.index == i ? _hover : null;
            final plan = hover == null ? null : planAt(hover);
            return _DocDropSlot(
              key: ValueKey('doc-slot-${r.id.isEmpty ? 'loose' : r.id}'),
              index: i,
              row: r,
              hover: hover,
              landing: plan == null ? null : landingIndent(ix, plan),
              fade: _dragging != null && r is DocItemRow && ix.isWithin(r.id, _dragging!),
              onHover: (h) {
                if (_hover != h) setState(() => _hover = h);
              },
              onLeave: () {
                if (_hover?.index == i) setState(() => _hover = null);
              },
              onDrop: (dragged, h) {
                setState(() => _hover = null);
                final to = resolveDocDrop(ix, rows, dragged, h.index, h.zone, h.shift);
                if (to != null) runDocPlan(context, ref, to);
              },
              isFolder: ix.isFolder,
              onDragStart: () => setState(() => _dragging = r.id),
              onDragEnd: () => setState(() {
                _dragging = null;
                _hover = null;
              }),
              pointer: () => _pointer,
              dragStartX: () => _downX,
              child: rowWidget(r),
            );
          },
        ),
      ),
    );
  }

  Widget _docTile(BuildContext context, DocItemRow r, bool canEdit) {
    final collapsed = r.collapsed;
    return ListTile(
      key: ValueKey('doc-${r.node.id}'),
      contentPadding: EdgeInsets.only(left: 8 + _indentStep * r.indent, right: 4),
      leading: Row(mainAxisSize: MainAxisSize.min, children: [
        if (canEdit) const RowDragHandle(),
        r.hasChildren
            ? IconButton(
                key: ValueKey('doc-toggle-${r.node.id}'),
                tooltip: r.node.title,
                icon: Icon(collapsed ? Icons.chevron_right : Icons.expand_more),
                onPressed: () => ref.read(collapsedItemsProvider.notifier).toggle(r.node.id),
              )
            : SizedBox(width: 48, child: Icon(documentIconOf(r.node.kind), key: ValueKey('doc-icon-${r.node.kind.name}-${r.node.id}'))),
      ]),
      // UX19 (ADR-0135): a PDF with subdocuments keeps its toggle; its PDF
      // mark goes before its title.
      title: r.node.isPdf && r.hasChildren
          ? Row(children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 6),
                child: Icon(Icons.picture_as_pdf_outlined, key: ValueKey('doc-pdf-mark-${r.node.id}'), size: 18),
              ),
              Expanded(child: Text(r.node.title, maxLines: 2, overflow: TextOverflow.ellipsis)),
            ])
          : Text(r.node.title, maxLines: 2, overflow: TextOverflow.ellipsis),
      onTap: () => openDocumentPage(context, r.node.id),
      trailing: canEdit ? _DocMenu(node: r.node) : null,
    );
  }
}

/// UX28: a folder's row in the list: its handle, its toggle, its colour,
/// its name, how many documents, its menu.
class _FolderHeader extends ConsumerWidget {
  const _FolderHeader({required this.row, required this.ix, required this.canEdit});
  final DocFolderRow row;
  final DocIndex ix;
  final bool canEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final f = row.folder;
    final colour = itemColorOf(context, f.colorIndex);
    return DecoratedBox(
      decoration: BoxDecoration(border: BorderDirectional(start: BorderSide(color: colour ?? Colors.transparent, width: 4))),
      child: ListTile(
        key: ValueKey('doc-folder-${f.id}'),
        contentPadding: const EdgeInsets.only(left: 4, right: 4),
        leading: Row(mainAxisSize: MainAxisSize.min, children: [
          if (canEdit) const RowDragHandle(),
          SizedBox(
            width: 40,
            child: row.count == 0
                ? null
                : IconButton(
                    key: ValueKey('doc-toggle-${f.id}'),
                    padding: EdgeInsets.zero,
                    tooltip: row.collapsed ? l.ovExpand(f.title) : l.ovCollapse(f.title),
                    icon: Icon(row.collapsed ? Icons.chevron_right : Icons.expand_more),
                    onPressed: () => ref.read(collapsedItemsProvider.notifier).toggle(f.id),
                  ),
          ),
          Icon(Icons.folder_outlined, color: colour),
        ]),
        title: Semantics(
          header: true,
          child: Text(f.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: (ListTileTheme.of(context).titleTextStyle ?? Theme.of(context).textTheme.bodyLarge)
                  ?.copyWith(fontWeight: FontWeight.w700)),
        ),
        onTap: row.count == 0 ? null : () => ref.read(collapsedItemsProvider.notifier).toggle(f.id),
        trailing: Row(mainAxisSize: MainAxisSize.min, children: [
          Text(l.docFolderCount(row.count), style: Theme.of(context).textTheme.bodySmall),
          if (canEdit) _FolderMenu(folder: f, ix: ix),
        ]),
      ),
    );
  }
}

class _LooseHeader extends StatelessWidget {
  const _LooseHeader();

  @override
  Widget build(BuildContext context) => Padding(
        key: const Key('doc-loose-header'),
        padding: const EdgeInsetsDirectional.fromSTEB(16, 16, 16, 4),
        child: Semantics(
          header: true,
          child: Text(context.l10n.docNotInFolder, style: Theme.of(context).textTheme.labelLarge),
        ),
      );
}

/// UX28: a folder's menu (its row in the list, its card in the grid), as a
/// list's on the Overview.
class _FolderMenu extends ConsumerWidget {
  const _FolderMenu({required this.folder, required this.ix});
  final DocumentFolderView folder;
  final DocIndex ix;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    PopupMenuItem<String> item(String v, String label) => PopupMenuItem(value: v, child: Text(label));
    return PopupMenuButton<String>(
      key: ValueKey('doc-folder-menu-${folder.id}'),
      tooltip: l.actionsForTitle(folder.title),
      onSelected: (a) => _onAction(context, ref, a),
      itemBuilder: (_) => [
        item('doc', l.docNew),
        item('mindmap', l.docNewMindmap),
        item('flowchart', l.docNewFlowchart),
        item('sketch', l.docNewSketch),
        item('pdf', l.docAddPdf),
        item('rename', l.ovRename),
        item('colour', l.ovColour),
        if (folderUp(ix, folder.id) != null) item('up', l.ovMoveUp),
        if (folderDown(ix, folder.id) != null) item('down', l.ovMoveDown),
        if (moveLabel(context, ref) case final m?) item('space', m),
        item('archive', l.shelfArchive),
        item('trash', l.moveToTrash),
      ],
    );
  }

  Future<void> _onAction(BuildContext context, WidgetRef ref, String a) async {
    final l = context.l10n;
    final s = ref.read(documentServiceProvider);
    switch (a) {
      case 'doc':
        await newDocumentFlow(context, ref, folderId: folder.id);
      case 'mindmap':
        await newMindMapFlow(context, ref, folderId: folder.id);
      case 'flowchart':
        await newFlowchartFlow(context, ref, folderId: folder.id);
      case 'sketch':
        await newSketchFlow(context, ref, folderId: folder.id);
      case 'pdf':
        ref.read(collapsedItemsProvider.notifier).expand(folder.id);
        await addPdfFlow(context, ref, folderId: folder.id);
      case 'rename':
        final title = await showTextDialog(context, title: l.docRenameFolder, initial: folder.title, confirmLabel: l.save);
        if (title == null || !context.mounted) return;
        await reportResult(context, s.renameFolder(folder.id, title));
      case 'colour':
        final c = await pickColour(context, folder.colorIndex);
        if (c == null || !context.mounted) return;
        await reportResult(context, s.setFolderColor(folder.id, c.index));
      case 'up':
        if (folderUp(ix, folder.id) case final p?) await runDocPlan(context, ref, p);
      case 'down':
        if (folderDown(ix, folder.id) case final p?) await runDocPlan(context, ref, p);
      case 'space':
        await moveItemFlow(context, ref, kind: 'documentFolder', id: folder.id);
      case 'archive':
        await archiveFlow(context, ref, ShelfKind.folder, folder.id, folder.title);
      case 'trash':
        final r = await reportResult(context, s.trashFolder(folder.id));
        if (r is CommandOk && context.mounted) {
          ref.invalidate(trashedDocumentsProvider);
          showMessage(context, l.docFolderTrashed(folder.title),
              action: SnackBarAction(label: l.undo, onPressed: () => s.restoreFolder(folder.id)));
        }
    }
  }
}

/// P06b W5 (owner UI 3), UX28: a row of the list that can be dragged (by
/// its handle, or a long press on touch and where the handles are hidden)
/// and dropped on, as the Overview's: a document's top quarter puts what is
/// dragged before it, its bottom quarter after it (the sideways move then
/// chooses the level), the middle into it; a folder's top part before it,
/// the rest into it; "Not in a folder" into none.
class _DocDropSlot extends StatelessWidget {
  const _DocDropSlot({
    super.key,
    required this.index,
    required this.row,
    required this.hover,
    required this.landing,
    required this.fade,
    required this.onHover,
    required this.onLeave,
    required this.onDrop,
    required this.isFolder,
    required this.onDragStart,
    required this.onDragEnd,
    required this.pointer,
    required this.dragStartX,
    required this.child,
  });
  final int index;
  final DocListRow row;
  final Offset? Function() pointer;
  final double? Function() dragStartX;

  /// The zone of this row under what is dragged, if any.
  final _Hover? hover;

  /// The steps from the left it would land at; null when it cannot land here.
  final int? landing;

  /// This row is the dragged one, or under it.
  final bool fade;
  final ValueChanged<_Hover> onHover;
  final VoidCallback onLeave;
  final void Function(String dragged, _Hover hover) onDrop;
  final bool Function(String id) isFolder;
  final VoidCallback onDragStart;
  final VoidCallback onDragEnd;
  final Widget child;

  _Hover? _hoverAt(BuildContext context, Offset global, String dragged) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.hasSize) return null;
    final f = (box.globalToLocal(global).dy / box.size.height).clamp(0.0, 1.0);
    final DropZone zone;
    switch (row) {
      case DocFolderRow():
        zone = f < 0.3 ? DropZone.before : DropZone.into;
      case DocLooseHeaderRow():
        zone = DropZone.into;
      case DocItemRow():
        zone = isFolder(dragged)
            ? (f < 0.5 ? DropZone.before : DropZone.after)
            : (f < 0.25 ? DropZone.before : (f > 0.75 ? DropZone.after : DropZone.into));
    }
    final start = dragStartX() ?? global.dx;
    return (index: index, zone: zone, shift: ((global.dx - start) / _indentStep).round());
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final h = hover;
    final ok = landing != null;
    Widget content = AnimatedOpacity(opacity: fade ? 0.35 : 1, duration: const Duration(milliseconds: 120), child: child);
    if (h?.zone == DropZone.into && ok) {
      content = Material(key: const Key('doc-drop-into'), color: scheme.primaryContainer.withValues(alpha: 0.6), child: content);
    }
    final target = DragTarget<String>(
      onWillAcceptWithDetails: (_) => true,
      onMove: (d) {
        final z = _hoverAt(context, pointer() ?? d.offset, d.data);
        if (z != null) onHover(z);
      },
      onLeave: (_) => onLeave(),
      onAcceptWithDetails: (d) {
        final z = _hoverAt(context, pointer() ?? d.offset, d.data) ?? hover;
        if (z != null) onDrop(d.data, z);
      },
      builder: (context, _, __) => Stack(children: [
        content,
        if (h != null && h.zone != DropZone.into && ok)
          AnimatedPositionedDirectional(
            key: const Key('doc-drop-line'),
            duration: const Duration(milliseconds: 120),
            start: 8 + _indentStep * landing! + 8,
            end: 8,
            top: h.zone == DropZone.before ? 0 : null,
            bottom: h.zone == DropZone.after ? 0 : null,
            height: 3,
            child: DecoratedBox(decoration: BoxDecoration(color: scheme.primary, borderRadius: BorderRadius.circular(2))),
          ),
      ]),
    );
    final r = row;
    if (r is DocLooseHeaderRow) return target;
    return RowDragScope(
      id: r.id,
      title: switch (r) {
        DocFolderRow(:final folder) => folder.title,
        DocItemRow(:final node) => node.title,
        DocLooseHeaderRow() => '',
      },
      preview: child,
      rowBox: () => context.findRenderObject() as RenderBox?,
      onStart: onDragStart,
      onEnd: onDragEnd,
      child: Builder(builder: (context) => longPressRowDrag(context, target)),
    );
  }
}

enum _DocAction { sub, move, folder, space, archive, trash }

class _DocMenu extends ConsumerWidget {
  const _DocMenu({required this.node});
  final DocumentNodeView node;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return PopupMenuButton<_DocAction>(
      key: ValueKey('doc-menu-${node.id}'),
      tooltip: l.actionsForTitle(node.title),
      onSelected: (a) async {
        switch (a) {
          case _DocAction.sub:
            await newDocumentFlow(context, ref, parentId: node.id);
          case _DocAction.move:
            await moveUnderFlow(context, ref, node);
          case _DocAction.folder:
            await moveToFolderFlow(context, ref, node);
          case _DocAction.space:
            await moveItemFlow(context, ref, kind: 'document', id: node.id);
          case _DocAction.archive:
            await archiveFlow(context, ref, ShelfKind.document, node.id, node.title);
          case _DocAction.trash:
            await trashDocumentFlow(context, ref, node.id, node.title);
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: _DocAction.sub, child: Text(l.docNewSub)),
        PopupMenuItem(value: _DocAction.move, child: Text(l.docMoveUnder)),
        PopupMenuItem(value: _DocAction.folder, child: Text(l.docMoveToFolder)),
        // S5-5a (ADR-0162): a sketch never moves into a space (ADR-0157).
        if (node.kind != DocumentKind.sketch) if (moveLabel(context, ref) case final m?) PopupMenuItem(value: _DocAction.space, child: Text(m)),
        PopupMenuItem(value: _DocAction.archive, child: Text(l.shelfArchive)),
        PopupMenuItem(value: _DocAction.trash, child: Text(l.moveToTrash)),
      ],
    );
  }
}

/// The documents in the trash: each as it was trashed (its subdocuments
/// come back with it).
class DocumentsTrashPage extends ConsumerWidget {
  const DocumentsTrashPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final canEdit = ref.watch(canEditShownProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l.docTrash)),
      body: ReadableWidth(child: ref.watch(trashedDocumentsProvider).when(
            loading: () => Center(child: CircularProgressIndicator(semanticsLabel: l.docLoading)),
            error: (e, _) => Center(child: Text(l.docCouldNotLoad)),
            data: (list) => list.isEmpty
                ? Center(child: Text(l.docTrashEmpty, key: const Key('doc-trash-empty')))
                : ListView(key: const Key('doc-trash'), children: [
                    for (final d in list)
                      ListTile(
                        key: ValueKey('doc-trashed-${d.id}'),
                        leading: const Icon(Icons.description_outlined),
                        title: Text(d.title),
                        onTap: () => openDocumentPage(context, d.id),
                        trailing: canEdit
                            ? TextButton(
                                key: ValueKey('doc-restore-${d.id}'),
                                onPressed: () async {
                                  await reportResult(context, ref.read(documentServiceProvider).restore(d.id));
                                  ref.invalidate(trashedDocumentsProvider);
                                },
                                child: Text(l.restore),
                              )
                            : null,
                      ),
                  ]),
          )),
    );
  }
}
