// UX29 (ADR-0145): a mind map document's page: the mind map editor of the
// owner's Mindmap packages (MIT), its map from the document's body. Every
// change (an edit, an undo, a redo) is saved after a pause, as a document's
// text is (C7), and when the page is left; the store keeps each save as a
// revision. The editor never stores anything itself.
import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mindmap_flutter/mindmap_flutter.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;

/// What the document's page needs of its mind map: to save what is shown
/// now (before history, a move, the trash), and the map, to export it.
class MindMapPageHandle {
  Future<void> Function()? flush;
  MindMapController? controller;
}

/// The map of a mind map document's [body]; null when it cannot be read.
MindMap? mindMapOf(DocumentBody body) {
  final data = body.mapData;
  if (data == null) return null;
  try {
    return const MindMapCodec().decode(data);
  } on Object {
    return null;
  }
}

/// [map] as a mind map document's body (the store derives its text).
DocumentBody mindMapBodyOf(MindMap map, {required String blockId}) =>
    DocumentBody.mindMap(blockId, const MindMapCodec().encode(map), '');

class MindMapDocumentEditor extends ConsumerStatefulWidget {
  const MindMapDocumentEditor({super.key, required this.doc, required this.readOnly, required this.handle});
  final DocumentView doc;
  final bool readOnly;
  final MindMapPageHandle handle;

  @override
  ConsumerState<MindMapDocumentEditor> createState() => _MindMapDocumentEditorState();
}

class _MindMapDocumentEditorState extends ConsumerState<MindMapDocumentEditor> {
  // Read at the start: the page saves in dispose, when ref is gone.
  late final DocumentService _service;
  MindMapController? _c;
  late String _blockId;
  String _saved = '';
  Timer? _idle;
  Future<void>? _inFlight;

  @override
  void initState() {
    super.initState();
    _service = ref.read(documentServiceProvider);
    final map = mindMapOf(widget.doc.body);
    _blockId = widget.doc.body.blocks.firstOrNull?.id ?? 'm';
    if (map != null) {
      final c = MindMapController(map: map, readOnly: widget.readOnly);
      c.addEditListener((_) {
        _idle?.cancel();
        _idle = Timer(documentIdleSave, _save);
      });
      _c = c;
      _saved = const MindMapCodec().encode(map);
    }
    widget.handle
      ..flush = _save
      ..controller = _c;
  }

  @override
  void didUpdateWidget(MindMapDocumentEditor old) {
    super.didUpdateWidget(old);
    final c = _c;
    if (c != null && c.readOnly != widget.readOnly) c.readOnly = widget.readOnly;
    // Opened again (a restore, a sync): the stored map is shown.
    final map = mindMapOf(widget.doc.body);
    if (c != null && map != null && widget.doc.version != old.doc.version) {
      final stored = const MindMapCodec().encode(map);
      if (stored != _saved && stored != const MindMapCodec().encode(c.map)) {
        c.replaceMap(map);
        _saved = stored;
      }
    }
    widget.handle
      ..flush = _save
      ..controller = _c;
  }

  /// Saves the map shown if it changed. One save at a time.
  Future<void> _save() async {
    _idle?.cancel();
    while (_inFlight != null) {
      await _inFlight;
    }
    final c = _c;
    if (c == null || widget.readOnly) return;
    final now = const MindMapCodec().encode(c.map);
    if (now == _saved) return;
    final done = Completer<void>();
    _inFlight = done.future;
    try {
      final r = await _service.save(widget.doc.id, title: widget.doc.title, body: mindMapBodyOf(c.map, blockId: _blockId));
      if (r is CommandOk) {
        _saved = now;
      } else if (r is CommandFailure && mounted) {
        showMessage(context, describeFailure(r));
      }
    } finally {
      _inFlight = null;
      done.complete();
    }
  }

  @override
  void dispose() {
    _idle?.cancel();
    // Leaving the page saves it (C7).
    final c = _c;
    if (c != null && !widget.readOnly && const MindMapCodec().encode(c.map) != _saved) {
      final body = mindMapBodyOf(c.map, blockId: _blockId);
      final previous = _inFlight;
      unawaited(() async {
        if (previous != null) await previous;
        await _service.save(widget.doc.id, title: widget.doc.title, body: body);
      }());
    }
    if (widget.handle.controller == c) {
      widget.handle
        ..flush = null
        ..controller = null;
    }
    c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _c;
    if (c == null) {
      return Center(child: Text(context.l10n.docUnreadable, key: const Key('mindmap-unreadable')));
    }
    return MindMapEditor(key: const Key('mindmap-editor'), controller: c, strings: mindMapStringsOf(context));
  }
}

/// The formats a mind map is exported as.
enum MindMapExportFormat { png, pdf, svg, opml, markdown }

/// Saves [c]'s map as [format] where the person chooses; says when it could
/// not be made.
Future<void> exportMindMap(BuildContext context, WidgetRef ref, MindMapController c, MindMapExportFormat format, String title) async {
  final l = context.l10n;
  final files = ref.read(fileGatewayProvider);
  final name = title.trim().isEmpty ? 'mindmap' : title.trim().replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
  try {
    switch (format) {
      case MindMapExportFormat.png:
        await files.saveBytes('$name.png', await MindMapExport.png(c), mime: 'image/png');
      case MindMapExportFormat.pdf:
        await files.saveBytes('$name.pdf', await MindMapExport.pdf(c), mime: 'application/pdf');
      case MindMapExportFormat.svg:
        await files.saveBytes('$name.svg', Uint8List.fromList(utf8.encode(MindMapExport.svg(c).content)), mime: 'image/svg+xml');
      case MindMapExportFormat.opml:
        await files.saveText('$name.opml', const OpmlFormat().export(c.map).content);
      case MindMapExportFormat.markdown:
        await files.saveText('$name.md', const MarkdownOutlineFormat().export(c.map).content);
    }
  } on Object {
    if (context.mounted) showMessage(context, l.mmExportFailed);
  }
}

/// The editor's words from LifeFlow's languages (FF-ARCH-10).
MindMapStrings mindMapStringsOf(BuildContext context) {
  final l = context.l10n;
  return MindMapStrings(
    undo: l.mmUndo,
    redo: l.mmRedo,
    addChild: l.mmAddChild,
    addSibling: l.mmAddSibling,
    edit: l.mmEdit,
    delete: l.mmDelete,
    deleteNodeOnly: l.mmDeleteNodeOnly,
    duplicate: l.mmDuplicate,
    promote: l.mmPromote,
    demote: l.mmDemote,
    moveUp: l.mmMoveUp,
    moveDown: l.mmMoveDown,
    collapse: l.mmCollapse,
    expand: l.mmExpand,
    expandAll: l.mmExpandAll,
    collapseAll: l.mmCollapseAll,
    focusBranch: l.mmFocusBranch,
    showWholeMap: l.mmShowWholeMap,
    fitToScreen: l.mmFitToScreen,
    centerRoot: l.mmCenterRoot,
    centerSelected: l.mmCenterSelected,
    zoomIn: l.mmZoomIn,
    zoomOut: l.mmZoomOut,
    link: l.mmLink,
    linkHint: l.mmLinkHint,
    cancel: l.mmCancel,
    done: l.mmDone,
    search: l.mmSearch,
    searchHint: l.mmSearchHint,
    noResults: l.mmNoResults,
    layout: l.mmLayout,
    theme: l.mmTheme,
    exportTitle: l.mmExportTitle,
    importTitle: l.mmImportTitle,
    properties: l.mmProperties,
    outline: l.mmOutline,
    text: l.mmText,
    notes: l.mmNotes,
    tags: l.mmTags,
    addTag: l.mmAddTag,
    references: l.mmReferences,
    addReference: l.mmAddReference,
    relationships: l.mmRelationships,
    relationshipLabel: l.mmRelationshipLabel,
    removeRelationship: l.mmRemoveRelationship,
    reverseRelationship: l.mmReverseRelationship,
    background: l.mmBackground,
    textColor: l.mmTextColor,
    shape: l.mmShape,
    border: l.mmBorder,
    icon: l.mmIcon,
    bold: l.mmBold,
    italic: l.mmItalic,
    alignment: l.mmAlignment,
    clear: l.mmClear,
    noSelection: l.mmNoSelection,
    more: l.mmMore,
    hiddenNodes: l.mmHiddenNodes,
    missingReference: l.mmMissingReference,
    minimap: l.mmMinimap,
    layoutNames: {
      'leftToRight': l.mmLayoutLeftToRight,
      'rightToLeft': l.mmLayoutRightToLeft,
      'topToBottom': l.mmLayoutTopToBottom,
      'balanced': l.mmLayoutBalanced,
      'radial': l.mmLayoutRadial,
    },
    shapeNames: {
      'roundedRectangle': l.mmShapeRounded,
      'rectangle': l.mmShapeRectangle,
      'ellipse': l.mmShapeEllipse,
      'pill': l.mmShapePill,
      'underline': l.mmShapeUnderline,
      'none': l.mmShapeNone,
    },
    borderNames: {'solid': l.mmBorderSolid, 'dashed': l.mmBorderDashed, 'dotted': l.mmBorderDotted, 'none': l.mmBorderNone},
    alignNames: {'start': l.mmAlignStart, 'center': l.mmAlignCenter, 'end': l.mmAlignEnd},
  );
}
