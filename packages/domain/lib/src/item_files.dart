// UX7 (ADR-0118): the files and pictures of a task or an event: references
// to the profile's encrypted files (ADR-0072), by their hash. The reference
// syncs; the file stays on the device that added it.
import 'dart:convert';

import 'documents.dart' show AttachmentRef, maxAttachmentNameLength;

const maxItemFiles = 30;

final _hash = RegExp(r'^sha256:[0-9a-f]{64}$');

/// The stored text of [files]: a JSON list; null for none.
String? encodeItemFiles(List<AttachmentRef> files) =>
    files.isEmpty ? null : jsonEncode([for (final f in files) f.toJson()]);

/// A stored list, read leniently: what is not a file reference (or repeats
/// one) is dropped, damaged text is no list. Never throws.
List<AttachmentRef> decodeItemFiles(Object? stored) {
  Object? raw = stored;
  if (raw is String) {
    if (raw.isEmpty) return const [];
    try {
      raw = jsonDecode(raw);
    } catch (_) {
      return const [];
    }
  }
  if (raw is! List) return const [];
  final seen = <String>{};
  return [
    for (final e in raw)
      if (e is Map &&
          e['hash'] is String &&
          _hash.hasMatch(e['hash'] as String) &&
          e['name'] is String &&
          e['size'] is int &&
          e['mime'] is String &&
          seen.add(e['hash'] as String))
        AttachmentRef(hash: e['hash'] as String, name: e['name'] as String, size: e['size'] as int, mime: e['mime'] as String),
  ];
}

/// Why [files] cannot be stored, or null.
String? itemFilesProblem(List<AttachmentRef> files) {
  if (files.length > maxItemFiles) return 'too many files';
  final seen = <String>{};
  for (final f in files) {
    if (!_hash.hasMatch(f.hash)) return 'a file is named by its sha256';
    if (!seen.add(f.hash)) return 'the same file twice';
    if (f.name.trim().isEmpty || f.name.length > maxAttachmentNameLength) return 'a file has a name';
    if (f.size < 0) return 'a file\'s size is 0 or more';
    if (f.mime.length > 255) return 'a file\'s type is too long';
  }
  return null;
}

/// Two devices' lists of one item's files, from the [base] both started
/// from: a file added on either side stays; one removed on either side goes.
/// The newer side's order, then the older side's new files.
String? mergeItemFiles(String? base, String? newer, String? older) {
  final b = {for (final f in decodeItemFiles(base)) f.hash};
  final n = decodeItemFiles(newer), o = decodeItemFiles(older);
  final nh = {for (final f in n) f.hash}, oh = {for (final f in o) f.hash};
  bool keep(String h) => (nh.contains(h) && oh.contains(h)) || !b.contains(h);
  return encodeItemFiles([
    for (final f in n)
      if (keep(f.hash)) f,
    for (final f in o)
      if (!nh.contains(f.hash) && keep(f.hash)) f,
  ]);
}
