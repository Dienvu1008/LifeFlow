// S5-2 (ADR-0150): the rows of sketches in a file (an export, a restore) are
// checked as a command would have written them, as every other row is: a file
// is validated before anything is changed (ADR-0029). Pure, tested.
import 'dart:convert';

import 'package:application/application.dart' show maxAttachmentBytes;
import 'package:domain/domain.dart' show DocumentKind, documentKindOfStored;

import 'sketch_command_handler.dart' show sketchRevisionReasons;

final _hash = RegExp(r'^sha256:[0-9a-f]{64}$');

/// Why the sketches of [records] (by kind name, as an export holds them)
/// cannot be restored, or null.
String? sketchRowsError(Map<String, List<Map<String, dynamic>>> records) {
  final sketches = records['sketch'] ?? const [];
  final revisions = records['sketchRevision'] ?? const [];
  final documents = {
    for (final d in records['document'] ?? const <Map<String, dynamic>>[]) d['id'] as String: d,
  };
  final sketchIds = <String>{};

  for (final s in sketches) {
    final id = s['id'] as String;
    sketchIds.add(id);
    final entry = documents[id];
    // A sketch deleted for good: its entry is a tombstone (no longer says
    // sketch) and its own row must be blank and deleted too.
    final purged = entry != null && entry['purgedAt'] != null;
    if (purged && (s['skch'] != '' || s['deletedAt'] == null)) return 'a sketch deleted for good still names its drawing';
    if (entry == null || (!purged && documentKindOfStored(entry['body'] as String) != DocumentKind.sketch)) {
      return 'a sketch is the content of a document that is not a sketch';
    }
    if (s['workspaceId'] != entry['workspaceId']) return 'a sketch is in another workspace than its entry';
    if (sketchRowError('sketch', s) case final why?) return why;
  }
  for (final r in revisions) {
    if (sketchRowError('sketchRevision', r) case final why?) return why;

  }
  // Every sketch entry has its content (a purged one has its blank row).
  for (final d in documents.values) {
    if (documentKindOfStored(d['body'] as String) == DocumentKind.sketch && !sketchIds.contains(d['id'])) {
      return 'a sketch has no content';
    }
  }
  return null;
}

/// S5-4a (ADR-0157): why one row of a sketch ([kind] `sketch` or
/// `sketchRevision`) is not as a command writes it, or null. A file and an
/// export are checked with it, and so is every row a sync pulls.
String? sketchRowError(String kind, Map<String, dynamic> r) {
  if (kind == 'sketchRevision') {
    if (!sketchRevisionReasons.contains(r['reason']) && r['reason'] != 'conflict') return 'a sketch revision has an unknown reason';
    final v = r['sketchVersion'];
    if (v is! int || v < 1) return 'a sketch revision has no version';
    if (r['sketchId'] is! String) return 'a sketch revision is of no sketch';
  }
  return _fileError(r, kind == 'sketch' ? 'sketch' : 'sketch revision');
}

/// A file reference: a hash, or empty on a row deleted for good.
String? _fileError(Map<String, dynamic> r, String what) {
  final skch = r['skch'];
  final size = r['skchSize'];
  if (skch is! String || size is! int) return 'a $what names its file wrongly';
  if (skch.isEmpty) {
    return r['deletedAt'] != null && size == 0 ? null : 'a $what has no file but is not deleted';
  }
  if (!_hash.hasMatch(skch) || size < 1 || size > maxAttachmentBytes) return 'a $what names a file wrongly';
  final assets = r['assets'];
  if (assets is! String) return 'a $what has unreadable images';
  try {
    final list = jsonDecode(assets);
    if (list is! List) return 'a $what has unreadable images';
    for (final a in list) {
      final h = a is Map ? a['hash'] : a;
      if (h is! String || !_hash.hasMatch(h)) return 'a $what names an image wrongly';
    }
  } on FormatException {
    return 'a $what has unreadable images';
  }
  return null;
}