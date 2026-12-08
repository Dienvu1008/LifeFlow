// UX6 (ADR-0117): a task's checklist ("milk", "bread", ...) and the rules a
// stored one follows; the merge of two devices' copies, item by item.
import 'dart:convert';

const maxChecklistItems = 100;
const maxChecklistItemLength = 300;
const maxChecklistIdLength = 40;

/// One line of a checklist. [id] stays the same when the text or the tick
/// changes, so two devices' changes to different lines both stay.
class ChecklistItem {
  const ChecklistItem(this.id, this.text, {this.done = false});
  final String id;
  final String text;
  final bool done;

  ChecklistItem copyWith({String? text, bool? done}) => ChecklistItem(id, text ?? this.text, done: done ?? this.done);

  Map<String, Object?> toJson() => {'id': id, 'text': text, if (done) 'done': true};

  @override
  bool operator ==(Object other) => other is ChecklistItem && other.id == id && other.text == text && other.done == done;

  @override
  int get hashCode => Object.hash(id, text, done);

  @override
  String toString() => 'ChecklistItem($id, $text${done ? ', done' : ''})';
}

/// The stored text of [items]: a JSON list; null for none.
String? encodeChecklist(List<ChecklistItem> items) =>
    items.isEmpty ? null : jsonEncode([for (final i in items) i.toJson()]);

/// A stored checklist, read leniently: what is not an item (or repeats an
/// id) is dropped, damaged text is no list. Never throws.
List<ChecklistItem> decodeChecklist(Object? stored) {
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
      if (e is Map && e['id'] is String && e['text'] is String && seen.add(e['id'] as String))
        ChecklistItem(e['id'] as String, e['text'] as String, done: e['done'] == true),
  ];
}

/// Why [items] cannot be stored, or null: too many, an empty or repeated
/// id, an empty or too long line.
String? checklistProblem(List<ChecklistItem> items) {
  if (items.length > maxChecklistItems) return 'too many checklist items';
  final ids = <String>{};
  for (final i in items) {
    if (i.id.isEmpty || i.id.length > maxChecklistIdLength || !ids.add(i.id)) return 'bad checklist item id';
    final t = i.text.trim();
    if (t.isEmpty) return 'a checklist item is empty';
    if (t.length > maxChecklistItemLength || t.contains('\n')) return 'a checklist item is too long';
  }
  return null;
}

/// [items] as stored: each line trimmed.
List<ChecklistItem> normalizeChecklist(List<ChecklistItem> items) =>
    [for (final i in items) ChecklistItem(i.id, i.text.trim(), done: i.done)];

/// Two devices' copies of one checklist, from the [base] both started from
/// (stored text; null base = none in common). Per line:
/// - added on either side: kept;
/// - removed on one side: removed, unless the other side changed it;
/// - changed on both sides: per field (text, tick), the side that changed
///   it, and the [newer] side when both did.
/// The newer side's order, with the older side's new lines after the line
/// they followed there.
String? mergeChecklists(String? base, String? newer, String? older) {
  final b = {for (final i in decodeChecklist(base)) i.id: i};
  final n = decodeChecklist(newer), o = decodeChecklist(older);
  final nById = {for (final i in n) i.id: i}, oById = {for (final i in o) i.id: i};

  ChecklistItem? keep(String id) {
    final bi = b[id], ni = nById[id], oi = oById[id];
    if (ni != null && oi != null) {
      if (bi == null) return ni;
      final text = ni.text != bi.text ? ni.text : oi.text;
      final done = ni.done != bi.done ? ni.done : oi.done;
      return ChecklistItem(id, text, done: done);
    }
    // On one side only: added there (not in the base), or removed on the
    // other side, which wins unless this side changed it.
    final only = ni ?? oi!;
    return only == bi ? null : only;
  }

  final out = <ChecklistItem>[];
  for (final i in n) {
    final k = keep(i.id);
    if (k != null) out.add(k);
  }
  for (final (ix, i) in o.indexed) {
    if (nById.containsKey(i.id)) continue;
    final k = keep(i.id);
    if (k == null) continue;
    // After the line it followed on the older side, if that one is kept.
    var at = 0;
    for (var p = ix - 1; p >= 0; p--) {
      final before = out.indexWhere((x) => x.id == o[p].id);
      if (before >= 0) {
        at = before + 1;
        break;
      }
    }
    out.insert(at, k);
  }
  return encodeChecklist(out);
}

/// Two devices' sets of ticked ids (stored as JSON lists), from [base]: an id
/// ticked on either side since stays; one unticked on either side goes.
String? mergeTicked(String? base, String? local, String? remote) {
  Set<String> read(String? s) {
    if (s == null || s.isEmpty) return {};
    try {
      final v = jsonDecode(s);
      return v is List ? {for (final e in v) if (e is String) e} : {};
    } catch (_) {
      return {};
    }
  }

  final b = read(base), l = read(local), r = read(remote);
  final out = [
    for (final id in {...l, ...r})
      if ((l.contains(id) && r.contains(id)) || (!b.contains(id))) id,
  ]..sort();
  return out.isEmpty ? null : jsonEncode(out);
}
