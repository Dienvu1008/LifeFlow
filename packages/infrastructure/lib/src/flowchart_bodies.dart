// UX30 (ADR-0146): a flowchart document's body, as stored: its flowchart
// read and written again by the flowchart engine (its canonical text), and
// its steps' text derived from it (what search and previews read), never
// taken from the caller. As a mind map's (ADR-0145).
import 'package:domain/domain.dart';
import 'package:flowchart_engine/flowchart_engine.dart' as fe;

/// The text of [doc]'s steps (and their notes) in reading order (top to
/// bottom, then left to right), then of its connectors'
/// labels and conditions, and of its groups and lanes, one line each.
String flowchartOutline(fe.FlowchartDocument doc) {
  String? line(String? s) => s == null || s.trim().isEmpty ? null : s.trim();
  final steps = [...doc.nodes.values]
    ..sort((a, b) => a.position.y != b.position.y
        ? a.position.y.compareTo(b.position.y)
        : a.position.x != b.position.x
            ? a.position.x.compareTo(b.position.x)
            : a.id.compareTo(b.id));
  return [
    for (final n in steps) ...[line(n.text), line(n.note)],
    for (final e in doc.edges.values) ...[line(e.label), line(e.condition)],
    for (final g in doc.groups.values) line(g.title),
    for (final l in doc.lanes.values) line(l.title),
  ].whereType<String>().join('\n');
}

/// [body] (a flowchart document's) in its stored form; throws a
/// [FormatException] when its flowchart cannot be read.
DocumentBody storedFlowchartBody(DocumentBody body) {
  final data = body.mapData;
  if (body.kind != DocumentKind.flowchart || data == null) throw const FormatException('not a flowchart document');
  final doc = switch (fe.decodeFlowchart(data)) {
    fe.Decoded(:final document) => document,
    fe.Unsupported() => throw const FormatException('the flowchart was written by a newer app'),
    fe.Malformed(:final problems) =>
      throw FormatException('the flowchart cannot be read: ${problems.isEmpty ? '' : problems.first.message}'),
  };
  final blockId = body.blocks.firstOrNull?.id ?? 'f';
  return DocumentBody.flowchart(blockId, fe.encodeFlowchart(doc), _cut(flowchartOutline(doc)));
}

/// A new flowchart titled [title]: a Start step joined to an End step.
DocumentBody newFlowchartBody(String title, {required String blockId, required String id, required DateTime now}) {
  final reg = fe.NodeTypeRegistry.builtIn();
  fe.FlowNode step(String id, String type, double y, String text) {
    final s = reg.defaultSizeOf(type);
    return fe.FlowNode(id: id, type: type, position: fe.Point(0, y), size: fe.Size(s.width, s.height), text: text);
  }

  final doc = fe.FlowchartDocument(
    id: id,
    title: title,
    createdAt: now.toUtc(),
    nodes: [step('start', 'start', 0, 'Start'), step('end', 'end', 200, 'End')],
    edges: [fe.FlowEdge(id: 'e1', sourceId: 'start', targetId: 'end')],
  );
  return DocumentBody.flowchart(blockId, fe.encodeFlowchart(doc), _cut(flowchartOutline(doc)));
}

String _cut(String s) => s.length <= maxDocumentTextLength ? s : s.substring(0, maxDocumentTextLength);
