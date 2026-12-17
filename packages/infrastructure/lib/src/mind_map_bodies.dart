// UX29 (ADR-0145): a mind map document's body, as stored: its map read and
// written again by the mind map engine (its canonical text, so the same map
// is always the same bytes), and its nodes' text derived from that map (what
// search and previews read), never taken from the caller.
import 'package:domain/domain.dart';
import 'package:mindmap_engine/mindmap_engine.dart';

import 'flowchart_bodies.dart' show storedFlowchartBody;

/// UX30: [body] in its stored form when its kind holds an engine's text (a
/// mind map, a flowchart); [body] itself otherwise. Throws a
/// [FormatException] when that text cannot be read.
DocumentBody storedDataBody(DocumentBody body) => switch (body.kind) {
      DocumentKind.mindmap => storedMindMapBody(body),
      DocumentKind.flowchart => storedFlowchartBody(body),
      DocumentKind.text || DocumentKind.pdf || DocumentKind.sketch => body,
    };

/// The text of [map]'s nodes in order (the root first), and their notes,
/// one line each.
String mindMapOutline(MindMap map) => [
      for (final n in map.preorder()) ...[
        if (n.text.trim().isNotEmpty) n.text.trim(),
        if (n.notes.trim().isNotEmpty) n.notes.trim(),
      ],
    ].join('\n');

/// [body] (a mind map document's) in its stored form; throws a
/// [FormatException] when its map cannot be read or breaks the engine's rules.
DocumentBody storedMindMapBody(DocumentBody body) {
  final data = body.mapData;
  if (body.kind != DocumentKind.mindmap || data == null) throw const FormatException('not a mind map document');
  final MindMap map;
  try {
    map = const MindMapCodec().decode(data);
  } on UnsupportedMindMapVersion {
    throw const FormatException('the mind map was written by a newer app');
  } on MindMapFormatException catch (e) {
    throw FormatException('the mind map cannot be read: ${e.message}');
  }
  final blockId = body.blocks.firstOrNull?.id ?? 'm';
  return DocumentBody.mindMap(blockId, const MindMapCodec().encode(map), _cut(mindMapOutline(map)));
}

/// A new mind map document titled [title]: its root, and nothing else.
DocumentBody newMindMapBody(String title, {required String blockId, IdGenerator? ids}) {
  final map = MindMap.create(title: title, ids: ids);
  return DocumentBody.mindMap(blockId, const MindMapCodec().encode(map), _cut(mindMapOutline(map)));
}

/// The text kept within a document's limit (search reads the start).
String _cut(String s) => s.length <= maxDocumentTextLength ? s : s.substring(0, maxDocumentTextLength);
