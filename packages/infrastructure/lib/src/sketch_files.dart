// S5-2 (ADR-0150; the contract's §8, the file collector's gate): every file of
// the store that a sketch names, so that the sweep keeps it and an export
// carries it. A sketch names a file in four places: its current SKCH file,
// the SKCH file of each of its revisions (every one kept, trashed, archived
// or not), and the images each of those lists (none until S5-3). A purged
// sketch's rows are blank, so it names none.
import 'dart:convert';

import 'package:drift/drift.dart';

import 'app_database.dart';

/// The hashes of the files the sketches name: of [workspaceId], or of the
/// whole store when null.
Future<Set<String>> sketchFileHashes(AppDatabase db, {String? workspaceId}) async {
  final out = <String>{};
  final where = workspaceId == null ? '' : ' WHERE workspace_id = ?';
  final vars = [if (workspaceId != null) Variable<String>(workspaceId)];
  for (final table in const ['sketch_documents', 'sketch_revisions']) {
    for (final r in await db.customSelect('SELECT skch, assets FROM $table$where', variables: vars).get()) {
      final skch = r.read<String>('skch');
      if (skch.isNotEmpty) out.add(skch);
      out.addAll(sketchAssetHashes(r.read<String>('assets')));
    }
  }
  return out;
}

/// The image files in a row's `assets` (a JSON list of hashes, or of
/// objects with a `hash`); anything else in it is ignored.
Iterable<String> sketchAssetHashes(String assets) sync* {
  final Object? list;
  try {
    list = jsonDecode(assets);
  } on FormatException {
    return;
  }
  if (list is! List) return;
  for (final a in list) {
    if (a is String && a.isNotEmpty) yield a;
    if (a is Map && a['hash'] is String && (a['hash'] as String).isNotEmpty) yield a['hash'] as String;
  }
}
