// UX30 (ADR-0146): a flowchart document's page: the flowchart editor of the
// owner's Flowchart packages (MIT), put together as its demo does (shapes,
// toolbar, canvas, properties; on a narrow screen the shapes and properties
// in sheets), its flowchart from the document's body. Every change is saved
// after a pause, as a document's text is (C7), and when the page is left;
// the store keeps each save as a revision. The editor never stores anything
// itself. As a mind map's page (ADR-0145).
import 'dart:async';
import 'dart:math' as math;

import 'package:application/application.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;
import 'package:flowchart_flutter/flowchart_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;
import 'document_page.dart' show openDocumentPage;

/// From this width the shapes and the properties sit beside the canvas.
const flowchartWideLayout = 960.0;

/// The narrowest the search bar is laid out (its field, the type, the count
/// and three buttons).
const _searchBarWidth = 560.0;

/// What the document's page needs of its flowchart: to save what is shown
/// now (before history, a rename, the trash), and the flowchart, to export it.
class FlowchartPageHandle {
  Future<void> Function()? flush;
  FlowchartController? controller;
}

/// The flowchart of a flowchart document's [body]; null when it cannot be
/// read (or was written by a newer app).
fe.FlowchartDocument? flowchartOf(DocumentBody body) {
  final data = body.mapData;
  if (data == null || body.kind != DocumentKind.flowchart) return null;
  try {
    return switch (fe.decodeFlowchart(data)) {
      fe.Decoded(:final document) => document,
      _ => null,
    };
  } on Object {
    return null;
  }
}

/// [doc] as a flowchart document's body (the store derives its text).
DocumentBody flowchartBodyOf(fe.FlowchartDocument doc, {required String blockId}) =>
    DocumentBody.flowchart(blockId, fe.encodeFlowchart(doc), '');

class FlowchartDocumentEditor extends ConsumerStatefulWidget {
  const FlowchartDocumentEditor({super.key, required this.doc, required this.readOnly, required this.handle});
  final DocumentView doc;
  final bool readOnly;
  final FlowchartPageHandle handle;

  @override
  ConsumerState<FlowchartDocumentEditor> createState() => _FlowchartDocumentEditorState();
}

class _FlowchartDocumentEditorState extends ConsumerState<FlowchartDocumentEditor> {
  // Read at the start: the page saves in dispose, when ref is gone.
  late final DocumentService _service;
  late final DocumentQueries _queries;
  FlowchartController? _c;
  late String _blockId;

  /// The content (without times) last saved or opened.
  String _saved = '';

  /// The flowchart last seen: pan and zoom notify the controller too, so a
  /// change is a new flowchart, not a notification.
  fe.FlowchartDocument? _seen;
  Timer? _idle;
  Future<void>? _inFlight;
  bool _searching = false;

  @override
  void initState() {
    super.initState();
    _service = ref.read(documentServiceProvider);
    _queries = ref.read(documentQueriesProvider);
    final doc = flowchartOf(widget.doc.body);
    _blockId = widget.doc.body.blocks.firstOrNull?.id ?? 'f';
    if (doc != null) {
      final c = FlowchartController(document: doc);
      _seen = c.document;
      c.addListener(_onController);
      c.onOpenSubflow = (id) => unawaited(_openSubprocess(id));
      _c = c;
      _saved = fe.contentFingerprint(doc);
    }
    _shareHandle();
  }

  void _shareHandle() => widget.handle
    ..flush = _save
    ..controller = _c;

  void _onController() {
    final c = _c;
    if (c == null || identical(c.document, _seen)) return;
    _seen = c.document;
    if (widget.readOnly) return;
    _idle?.cancel();
    _idle = Timer(documentIdleSave, _saveWhenStill);
  }

  /// The pause ended: saved unless a drag is still going on (it saves after).
  void _saveWhenStill() {
    final c = _c;
    if (c != null && c.isGestureActive) {
      _idle = Timer(documentIdleSave, _saveWhenStill);
      return;
    }
    unawaited(_save());
  }

  @override
  void didUpdateWidget(FlowchartDocumentEditor old) {
    super.didUpdateWidget(old);
    final c = _c;
    // Opened again (a restore, a sync): the stored flowchart is shown.
    final doc = flowchartOf(widget.doc.body);
    if (c != null && doc != null && widget.doc.version != old.doc.version) {
      final stored = fe.contentFingerprint(doc);
      if (stored != _saved && stored != fe.contentFingerprint(c.document)) {
        c.load(doc, fit: false);
        _seen = c.document;
        _saved = stored;
      }
    }
    _shareHandle();
  }

  /// UX32 (ADR-0148): a subprocess step stands for a flowchart document of
  /// its own, a subdocument of this one. Without one, it is made (titled as
  /// the step's text) and linked, and this flowchart saved with the link;
  /// then it opens, and Back returns here.
  Future<void> _openSubprocess(String nodeId) async {
    final c = _c;
    final node = c?.document.nodes[nodeId];
    if (c == null || node == null) return;
    final l = context.l10n;
    var target = node.subflowId;
    if (target == null) {
      if (widget.readOnly) return;
      final text = node.text.trim();
      final title = text.isEmpty ? l.fcTypeSubprocess : (text.length > 200 ? text.substring(0, 200) : text);
      final r = await _service.createFlowchart(title, parentId: widget.doc.id);
      if (!mounted) return;
      if (r is! CommandOk) return showMessage(context, r is CommandFailure ? describeFailure(r) : l.docLinkMissing);
      final made = r.entityId;
      if (!c.updateNode(nodeId, (n) => n.copyWith(subflowId: made))) return showMessage(context, l.docLinkMissing);
      target = made;
      await _save();
    } else {
      final d = await _queries.document(target);
      if (!mounted) return;
      if (d == null || d.isTrashed) return showMessage(context, l.docLinkMissing);
    }
    if (!mounted) return;
    await openDocumentPage(context, target);
  }

  /// Saves the flowchart shown if it changed. One save at a time.
  Future<void> _save() async {
    _idle?.cancel();
    while (_inFlight != null) {
      await _inFlight;
    }
    final c = _c;
    if (c == null || widget.readOnly) return;
    final doc = c.document;
    final now = fe.contentFingerprint(doc);
    if (now == _saved) return;
    final done = Completer<void>();
    _inFlight = done.future;
    try {
      final r = await _service.save(widget.doc.id, title: widget.doc.title, body: _bodyOf(doc));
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

  DocumentBody _bodyOf(fe.FlowchartDocument doc) =>
      flowchartBodyOf(doc.copyWith(updatedAt: DateTime.now().toUtc()), blockId: _blockId);

  @override
  void dispose() {
    _idle?.cancel();
    final c = _c;
    c?.removeListener(_onController);
    // Leaving the page saves it (C7).
    if (c != null && !widget.readOnly && fe.contentFingerprint(c.document) != _saved) {
      final body = _bodyOf(c.document);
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
      return Center(child: Text(context.l10n.docUnreadable, key: const Key('flowchart-unreadable')));
    }
    final s = flowchartStringsOf(context);
    final edit = !widget.readOnly;
    return LayoutBuilder(builder: (context, box) {
      final wide = box.maxWidth >= flowchartWideLayout;
      final extras = <Widget>[
        IconButton(
          key: const Key('fc-search'),
          tooltip: s.search,
          icon: Icon(_searching ? Icons.search_off : Icons.search),
          onPressed: () {
            setState(() => _searching = !_searching);
            if (!_searching) c.clearSearch();
          },
        ),
        if (edit && !wide)
          IconButton(
            key: const Key('fc-layout'),
            tooltip: s.autoLayout,
            icon: const Icon(Icons.account_tree_outlined),
            onPressed: () => showFlowchartLayoutSheet(context, c, strings: s),
          ),
        if (edit)
          IconButton(key: const Key('fc-check'), tooltip: s.diagnostics, icon: const Icon(Icons.rule), onPressed: () => _check(s)),
      ];
      final canvas = Stack(children: [
        Positioned.fill(child: FlowchartCanvas(key: const Key('flowchart-canvas'), controller: c, strings: s, readOnly: widget.readOnly)),
        if (wide) Positioned(right: 12, bottom: 12, child: FlowchartMiniMap(controller: c, strings: s)),
      ]);
      final main = Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (edit && wide)
          Align(alignment: AlignmentDirectional.centerStart, child: FlowchartToolbar(controller: c, strings: s, children: extras))
        else
          Align(alignment: AlignmentDirectional.centerEnd, child: Wrap(children: extras)),
        if (_searching)
          // The search bar is one row of about 430 px besides its field
          // (v0.1.0, longer in some languages): on a phone it scrolls
          // sideways rather than overflow.
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: SizedBox(
              width: math.max(box.maxWidth - 24, _searchBarWidth),
              child: FlowchartSearchBar(
                  key: const Key('fc-search-bar'), controller: c, strings: s, onClose: () => setState(() => _searching = false)),
            ),
          ),
        const Divider(height: 1),
        Expanded(child: canvas),
        if (edit && !wide) ...[
          const Divider(height: 1),
          SafeArea(
            top: false,
            child: Row(children: [
              Expanded(child: FlowchartToolbar(controller: c, strings: s, compact: true)),
              IconButton(
                key: const Key('fc-sheet-shapes'),
                tooltip: s.palette,
                icon: const Icon(Icons.category_outlined),
                onPressed: () => _sheet(FlowchartPalette(controller: c, strings: s, columns: 3)),
              ),
              IconButton(
                key: const Key('fc-sheet-properties'),
                tooltip: s.properties,
                icon: const Icon(Icons.tune),
                onPressed: () => _sheet(FlowchartPropertiesPanel(controller: c, strings: s)),
              ),
            ]),
          ),
        ],
      ]);
      if (!edit || !wide) return main;
      return Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        SizedBox(width: 230, child: FlowchartPalette(key: const Key('fc-palette'), controller: c, strings: s)),
        const VerticalDivider(width: 1),
        Expanded(child: main),
        const VerticalDivider(width: 1),
        SizedBox(width: 290, child: FlowchartPropertiesPanel(key: const Key('fc-properties'), controller: c, strings: s)),
      ]);
    });
  }

  /// A sheet over the page (on the root navigator, above the bottom bar: UX27).
  void _sheet(Widget child) => unawaited(showModalBottomSheet<void>(
        context: context,
        useRootNavigator: true,
        isScrollControlled: true,
        showDragHandle: true,
        builder: (c) => SizedBox(height: MediaQuery.sizeOf(c).height * 0.6, child: child),
      ));

  /// The diagram's check: its problems, each one shown when chosen.
  Future<void> _check(FlowchartStrings s) async {
    final c = _c;
    if (c == null) return;
    await showDialog<void>(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(s.diagnostics),
        contentPadding: const EdgeInsets.only(top: 8),
        content: SizedBox(
          width: 480,
          height: 420,
          child: FlowchartDiagnosticsPanel(
              key: const Key('fc-diagnostics'), controller: c, strings: s, profile: fe.DiagramProfile.process, onSelected: () => Navigator.pop(d)),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(d), child: Text(d.l10n.close))],
      ),
    );
  }
}

/// The formats a flowchart is exported as.
enum FlowchartExportFormat { png, json }

/// Saves [c]'s flowchart as [format] where the person chooses; says when it
/// could not be made.
Future<void> exportFlowchart(BuildContext context, WidgetRef ref, FlowchartController c, FlowchartExportFormat format, String title) async {
  final l = context.l10n;
  final files = ref.read(fileGatewayProvider);
  final name = title.trim().isEmpty ? 'flowchart' : title.trim().replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
  try {
    switch (format) {
      case FlowchartExportFormat.png:
        final png = await renderFlowchartPng(c.document, registry: c.registry, shapes: c.shapes, scale: 2);
        await files.saveBytes('$name.png', png, mime: 'image/png');
      case FlowchartExportFormat.json:
        await files.saveText('$name.flowchart.json', fe.encodeFlowchartPretty(c.document));
    }
  } on Object {
    if (context.mounted) showMessage(context, l.fcExportFailed);
  }
}

/// The editor's words from LifeFlow's languages (FF-ARCH-10).
FlowchartStrings flowchartStringsOf(BuildContext context) {
  final l = context.l10n;
  return FlowchartStrings(
    canvasLabel: l.fcCanvasLabel,
    undo: l.fcUndo,
    redo: l.fcRedo,
    delete: l.fcDelete,
    duplicate: l.fcDuplicate,
    copy: l.fcCopy,
    cut: l.fcCut,
    paste: l.fcPaste,
    selectAll: l.fcSelectAll,
    group: l.fcGroup,
    ungroup: l.fcUngroup,
    editText: l.fcEditText,
    zoomIn: l.fcZoomIn,
    zoomOut: l.fcZoomOut,
    fitToScreen: l.fcFitToScreen,
    actualSize: l.fcActualSize,
    centerOnSelection: l.fcCenterOnSelection,
    snapToGrid: l.fcSnapToGrid,
    showGrid: l.fcShowGrid,
    panTool: l.fcPanTool,
    selectTool: l.fcSelectTool,
    addStep: l.fcAddStep,
    palette: l.fcPalette,
    properties: l.fcProperties,
    text: l.fcText,
    note: l.fcNote,
    type: l.fcType,
    shape: l.fcShape,
    fillColor: l.fcFillColor,
    label: l.fcLabel,
    condition: l.fcCondition,
    route: l.fcRoute,
    direction: l.fcDirection,
    lineStyle: l.fcLineStyle,
    title: l.fcTitle,
    nothingSelected: l.fcNothingSelected,
    manySelected: l.fcManySelected,
    defaultColor: l.fcDefaultColor,
    textColor: l.fcTextColor,
    lineColor: l.fcLineColor,
    bold: l.fcBold,
    italic: l.fcItalic,
    fontSize: l.fcFontSize,
    tags: l.fcTags,
    icon: l.fcIcon,
    lineWidth: l.fcLineWidth,
    resetRoute: l.fcResetRoute,
    waypoints: l.fcWaypoints,
    lanes: l.fcLanes,
    addLane: l.fcAddLane,
    laneSize: l.fcLaneSize,
    moveEarlier: l.fcMoveEarlier,
    moveLater: l.fcMoveLater,
    deleteLane: l.fcDeleteLane,
    laneOrientation: l.fcLaneOrientation,
    laneRows: l.fcLaneRows,
    laneColumns: l.fcLaneColumns,
    profile: l.fcProfile,
    profiles: {'basic': l.fcProfileBasic, 'process': l.fcProfileProcess, 'strict': l.fcProfileStrict},
    openSubprocess: l.fcOpenSubprocess,
    createSubprocess: l.fcCreateSubprocess,
    autoLayout: l.fcAutoLayout,
    layoutDirections: {'tb': l.fcLayoutTb, 'bt': l.fcLayoutBt, 'lr': l.fcLayoutLr, 'rl': l.fcLayoutRl},
    apply: l.fcApply,
    cancel: l.fcCancel,
    search: l.fcSearch,
    allTypes: l.fcAllTypes,
    noMatches: l.fcNoMatches,
    previous: l.fcPrevious,
    next: l.fcNext,
    selectUpstream: l.fcSelectUpstream,
    selectDownstream: l.fcSelectDownstream,
    selectConnected: l.fcSelectConnected,
    editLabel: l.fcEditLabel,
    diagnostics: l.fcDiagnostics,
    noProblems: l.fcNoProblems,
    miniMap: l.fcMiniMap,
    nodeTypes: {
      'start': l.fcTypeStart,
      'end': l.fcTypeEnd,
      'process': l.fcTypeProcess,
      'decision': l.fcTypeDecision,
      'input': l.fcTypeInput,
      'output': l.fcTypeOutput,
      'document': l.fcTypeDocument,
      'database': l.fcTypeDatabase,
      'subprocess': l.fcTypeSubprocess,
      'connector': l.fcTypeConnector,
      'manualOperation': l.fcTypeManualOperation,
      'annotation': l.fcTypeAnnotation,
    },
  );
}
