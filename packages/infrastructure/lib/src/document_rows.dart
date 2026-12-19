// P05a T3 (ADR-0068): documents read from a file (an export, an undo copy)
// are checked as the commands would check them, so a file cannot put into
// the store what no command could write.
import 'package:domain/domain.dart';

import 'document_command_handler.dart' show documentItemTypes, documentLinkIdOf;
import 'mind_map_bodies.dart' show storedDataBody;
import 'record_kinds.dart' show Row;

/// Why the documents, revisions and links of [records] cannot be restored,
/// or null: every title and body readable and valid, every link keyed by its
/// document and item, and no document under itself (DOC-001).
String? documentRowsError(Map<String, List<Row>> records) {
  String? body(Object? raw) {
    if (raw is! String) return 'a document has no body';
    try {
      final b = DocumentBody.decode(raw);
      final why = b.validate();
      if (why != null) return why;
      // UX29 (ADR-0145): a mind map as its engine writes it (its map and
      // the text taken from it), as a command would have stored it.
      // UX30: a flowchart too.
      if (b.kind.holdsData && storedDataBody(b).encode() != raw) return 'a ${b.kind.name} is not as stored';
      return null;
    } on FormatException {
      return 'a document body cannot be read';
    }
  }

  final parent = <String, String?>{};
  for (final d in records['document'] ?? const <Row>[]) {
    // A document deleted for good is a tombstone (its row stays so the
    // delete syncs): exactly the blank title and body a purge writes, and
    // nothing else is checked. One marked purged with content is refused.
    if (d['purgedAt'] != null) {
      if (!isPurgedDocument(d)) return 'a document deleted for good still holds content';
      parent[d['id'] as String] = d['parentId'] as String?;
      continue;
    }
    final t = d['title'];
    if (t is! String || documentTitleError(t) != null) return 'a document has no valid title';
    final why = body(d['body']);
    if (why != null) return why;
    parent[d['id'] as String] = d['parentId'] as String?;
  }
  for (final id in parent.keys) {
    final seen = <String>{};
    String? at = id;
    while (at != null) {
      if (!seen.add(at)) return 'a document is under itself';
      at = parent[at];
    }
  }
  for (final r in records['documentRevision'] ?? const <Row>[]) {
    // A purge blanks every revision too (deleted, with its reason kept).
    if (r['deletedAt'] != null && isPurgedDocument(r)) {
      if (!const {'save', 'conflict', 'restore'}.contains(r['reason'])) return 'a revision has an unknown reason';
      continue;
    }
    final why = body(r['body']);
    if (why != null) return 'a revision: $why';
    if (!const {'save', 'conflict', 'restore'}.contains(r['reason'])) return 'a revision has an unknown reason';
  }
  for (final l in records['documentLink'] ?? const <Row>[]) {
    final type = l['itemType'];
    if (!documentItemTypes.contains(type)) return 'a document link has an unknown item type';
    if (l['id'] != documentLinkIdOf(l['documentId'] as String, type as String, l['itemId'] as String)) {
      return 'a document link id does not match its document and item';
    }
  }
  return null;
}

/// The blank body a purge writes into a document and each of its revisions.
final _purgedBody = DocumentBody([]).encode();

/// Whether [row] (a document or a revision) holds what a purge leaves: no
/// title and the blank body.
bool isPurgedDocument(Row row) => row['title'] == '' && row['body'] == _purgedBody;
