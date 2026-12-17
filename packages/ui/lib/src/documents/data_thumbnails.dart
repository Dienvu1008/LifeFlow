// UX31 (ADR-0147): a mind map's or a flowchart's card in the Documents grid
// shows the map itself, drawn small by its editor's own painter (the same
// drawing as the page), fitted into the card; not its text.
import 'dart:math' as math;

import 'package:application/application.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;
import 'package:flowchart_flutter/flowchart_flutter.dart';
import 'package:flutter/material.dart';
import 'package:mindmap_flutter/mindmap_flutter.dart';

import 'flowchart_page.dart' show flowchartOf;
import 'mind_map_page.dart' show mindMapOf;

/// The most a thumbnail enlarges a small map (a lone root stays its size).
const _maxThumbnailScale = 1.0;

/// The space kept around the map, in its own units.
const _thumbnailPadding = 16.0;

/// What a card draws of a document: its mind map or its flowchart, read
/// once when the card is read.
sealed class DocDrawing {
  const DocDrawing(this.source);

  /// The stored map: the same text is the same drawing.
  final String source;
}

class MindMapDrawing extends DocDrawing {
  const MindMapDrawing(super.source, this.map);
  final MindMap map;
}

class FlowchartDrawing extends DocDrawing {
  const FlowchartDrawing(super.source, this.document);
  final fe.FlowchartDocument document;
}

/// The drawing of [body] (a mind map's or a flowchart's); null for another
/// kind or a map that cannot be read, so the card shows its text instead.
DocDrawing? drawingOf(DocumentBody body) {
  final source = body.mapData;
  if (source == null) return null;
  switch (body.kind) {
    case DocumentKind.mindmap:
      final map = mindMapOf(body);
      return map == null ? null : MindMapDrawing(source, map);
    case DocumentKind.flowchart:
      final doc = flowchartOf(body);
      return doc == null ? null : FlowchartDrawing(source, doc);
    case DocumentKind.text || DocumentKind.pdf || DocumentKind.sketch:
      return null;
  }
}

/// [d] drawn small; a new map is a new thumbnail.
Widget docThumbnail(DocDrawing d) => switch (d) {
      MindMapDrawing(:final map) => MindMapThumbnail(key: ValueKey(d.source), map: map),
      FlowchartDrawing(:final document) => FlowchartThumbnail(key: ValueKey(d.source), document: document),
    };

/// The scale that fits [content] (with [_thumbnailPadding]) into [box],
/// never enlarging past [_maxThumbnailScale].
double _fit(Size box, double width, double height) => math.min(
    _maxThumbnailScale,
    math.min(box.width / (width + 2 * _thumbnailPadding), box.height / (height + 2 * _thumbnailPadding)));

/// A mind map drawn small: its layout, branches and nodes, centred.
class MindMapThumbnail extends StatefulWidget {
  const MindMapThumbnail({super.key, required this.map});
  final MindMap map;

  @override
  State<MindMapThumbnail> createState() => _MindMapThumbnailState();
}

class _MindMapThumbnailState extends State<MindMapThumbnail> {
  late final MindMapController _c = MindMapController(map: widget.map, readOnly: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
        child: RepaintBoundary(
          child: CustomPaint(
            key: const Key('doc-card-mindmap'),
            painter: MindMapThumbnailPainter(_c, MindMapViewTheme.of(context)),
            size: Size.infinite,
          ),
        ),
      );
}

/// Draws a mind map fitted into its size and centred.
class MindMapThumbnailPainter extends CustomPainter {
  MindMapThumbnailPainter(this.controller, this.theme);

  /// What is drawn: the map and its layout.
  final MindMapController controller;
  final MindMapViewTheme theme;

  MindMapController get c => controller;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final layout = c.layout;
    final b = layout.bounds;
    final s = _fit(size, b.width, b.height);
    canvas.save();
    canvas.clipRect(Offset.zero & size);
    canvas.translate((size.width - b.width * s) / 2, (size.height - b.height * s) / 2);
    canvas.scale(s);
    canvas.translate(-b.left, -b.top);
    MindMapPainter(
      map: c.map,
      layout: layout,
      sizer: c.sizer,
      zoom: 1,
      pan: Offset.zero,
      viewTheme: theme,
      paintBackground: false,
      cull: false,
    ).paintMap(canvas, b);
    canvas.restore();
  }

  @override
  bool shouldRepaint(MindMapThumbnailPainter old) => old.c != c || old.theme != theme;
}

/// A flowchart drawn small: its steps, connectors, groups and lanes, centred.
class FlowchartThumbnail extends StatefulWidget {
  const FlowchartThumbnail({super.key, required this.document});
  final fe.FlowchartDocument document;

  @override
  State<FlowchartThumbnail> createState() => _FlowchartThumbnailState();
}

class _FlowchartThumbnailState extends State<FlowchartThumbnail> {
  late final FlowchartController _c = FlowchartController(document: widget.document);
  final _text = TextCache();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlowchartThemeData.of(context);
    return LayoutBuilder(builder: (context, box) {
      final size = box.biggest;
      final content = _c.contentBounds() ?? const Rect.fromLTWH(0, 0, 120, 60);
      final s = size.isEmpty ? 1.0 : _fit(size, content.width, content.height);
      // The view that centres the flowchart in the card (no one listens).
      _c.viewportSize = size;
      _c.view = ViewTransform(scale: s, offset: Offset(size.width / 2, size.height / 2) - content.center * s);
      return ExcludeSemantics(
        child: RepaintBoundary(
          child: CustomPaint(
            key: const Key('doc-card-flowchart'),
            painter: FlowchartScenePainter(
              controller: _c,
              theme: theme,
              textCache: _text,
              showGrid: false,
              paintBackground: false,
              textDirection: Directionality.of(context),
            ),
            size: size,
          ),
        ),
      );
    });
  }
}
