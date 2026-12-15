// UX28 (ADR-0144): the Documents list as pure data, as the Overview's
// (ADR-0047): the folders, each with its documents (and their subdocuments),
// then the documents in no folder. Which rows show (folded ones hide what is
// in them), and where a drop or a menu move puts a document or a folder, are
// decided here and tested without widgets. The store checks every move again.
import 'package:application/application.dart';

import '../overview_tree.dart' show DropZone;

/// One row of the list.
sealed class DocListRow {
  const DocListRow();
  String get id;

  /// Steps from the left: a folder's documents are one step in.
  int get indent;
}

class DocFolderRow extends DocListRow {
  const DocFolderRow(this.folder, {required this.collapsed, required this.count});
  final DocumentFolderView folder;
  final bool collapsed;

  /// The documents in it (with their subdocuments).
  final int count;
  @override
  String get id => folder.id;
  @override
  int get indent => 0;
}

/// "Not in a folder", over the documents in none (only when there are folders).
class DocLooseHeaderRow extends DocListRow {
  const DocLooseHeaderRow();
  @override
  String get id => '';
  @override
  int get indent => 0;
}

class DocItemRow extends DocListRow {
  const DocItemRow(this.node, {required this.depth, required this.hasChildren, required this.collapsed, this.folderId});
  final DocumentNodeView node;

  /// 0 for a top-level document.
  final int depth;
  final bool hasChildren;
  final bool collapsed;

  /// The folder of its top-level document (null: none).
  final String? folderId;
  @override
  String get id => node.id;
  @override
  int get indent => depth + (folderId == null ? 0 : 1);
}

/// The documents and folders, indexed.
class DocIndex {
  DocIndex(List<DocumentNodeView> tree, List<DocumentFolderView> folders) {
    for (final f in folders) {
      this.folders[f.id] = f;
      folderIds.add(f.id);
    }
    for (final n in tree) {
      nodes[n.id] = n;
    }
    for (final n in tree) {
      final p = n.parentId != null && nodes.containsKey(n.parentId) ? n.parentId : null;
      parentOf[n.id] = p;
      if (p == null) {
        final f = this.folders.containsKey(n.folderId) ? n.folderId : null;
        sectionOf[n.id] = f;
        tops.putIfAbsent(f, () => []).add(n.id);
      } else {
        sectionOf[n.id] = sectionOf[p];
        kidsOf.putIfAbsent(p, () => []).add(n.id);
      }
      order.add(n.id);
    }
  }

  final folders = <String, DocumentFolderView>{};
  final folderIds = <String>[];
  final nodes = <String, DocumentNodeView>{};
  final parentOf = <String, String?>{};

  /// The folder of each document's top-level document (null: none).
  final sectionOf = <String, String?>{};
  final tops = <String?, List<String>>{};
  final kidsOf = <String, List<String>>{};

  /// Tree order.
  final order = <String>[];

  bool isFolder(String id) => folders.containsKey(id);

  int depthOf(String id) {
    var d = 0;
    for (var p = parentOf[id]; p != null; p = parentOf[p]) {
      d++;
    }
    return d;
  }

  /// [id] is [ancestor] or under it.
  bool isWithin(String id, String ancestor) {
    for (String? x = id; x != null; x = parentOf[x]) {
      if (x == ancestor) return true;
    }
    return false;
  }

  /// What is beside [id] where it is (the top of its folder, or under its parent).
  List<String> siblingsOf(String id) => parentOf[id] == null ? tops[sectionOf[id]] ?? const [] : kidsOf[parentOf[id]] ?? const [];

  int countIn(String? folder) => [for (final id in order) if (sectionOf[id] == folder) id].length;
}

/// The rows shown, [collapsed] folders and documents folded.
List<DocListRow> documentRows(DocIndex ix, Set<String> collapsed) {
  final out = <DocListRow>[];
  void section(String? folder) {
    final hidden = <String>{};
    for (final id in ix.order) {
      if (ix.sectionOf[id] != folder) continue;
      final p = ix.parentOf[id];
      if (p != null && (hidden.contains(p) || collapsed.contains(p))) {
        hidden.add(id);
        continue;
      }
      final kids = ix.kidsOf[id]?.isNotEmpty ?? false;
      out.add(DocItemRow(ix.nodes[id]!,
          depth: ix.depthOf(id), hasChildren: kids, collapsed: collapsed.contains(id), folderId: folder));
    }
  }

  for (final f in ix.folderIds) {
    final folded = collapsed.contains(f);
    out.add(DocFolderRow(ix.folders[f]!, collapsed: folded, count: ix.countIn(f)));
    if (!folded) section(f);
  }
  if (ix.folderIds.isNotEmpty && (ix.tops[null]?.isNotEmpty ?? false)) out.add(const DocLooseHeaderRow());
  section(null);
  return out;
}

/// Where a drop or a menu move puts something.
sealed class DocPlan {
  const DocPlan();
}

class MoveFolderPlan extends DocPlan {
  const MoveFolderPlan(this.id, this.afterId);
  final String id;
  final String? afterId;
  @override
  bool operator ==(Object o) => o is MoveFolderPlan && o.id == id && o.afterId == afterId;
  @override
  int get hashCode => Object.hash(id, afterId);
  @override
  String toString() => 'MoveFolderPlan($id after $afterId)';
}

class MoveDocPlan extends DocPlan {
  const MoveDocPlan(this.id, {this.parentId, this.folderId, this.afterId});
  final String id;

  /// Under this document (then no folder of its own), or at the top of
  /// [folderId] (null: in none).
  final String? parentId;
  final String? folderId;
  final String? afterId;

  /// The folder or document to unfold, so it is seen where it lands.
  String? get opens => parentId ?? folderId;
  @override
  bool operator ==(Object o) =>
      o is MoveDocPlan && o.id == id && o.parentId == parentId && o.folderId == folderId && o.afterId == afterId;
  @override
  int get hashCode => Object.hash(id, parentId, folderId, afterId);
  @override
  String toString() => 'MoveDocPlan($id under $parentId in $folderId after $afterId)';
}

/// The steps from the left where [plan] puts a document (for the drop line).
int landingIndent(DocIndex ix, DocPlan? plan) {
  if (plan is! MoveDocPlan) return 0;
  final p = plan.parentId;
  if (p != null) return ix.depthOf(p) + 1 + (ix.sectionOf[p] == null ? 0 : 1);
  return plan.folderId == null ? 0 : 1;
}

/// [plan] unless it changes nothing (the drops never put a document under
/// itself: a target in what is dragged takes nothing).
DocPlan? _checked(DocIndex ix, DocPlan plan) {
  switch (plan) {
    case MoveFolderPlan(:final id, :final afterId):
      final others = [for (final f in ix.folderIds) if (f != id) f];
      final i = ix.folderIds.indexOf(id);
      final now = i <= 0 ? null : ix.folderIds[i - 1];
      if (afterId == id || (afterId != null && !others.contains(afterId))) return null;
      return afterId == now ? null : plan;
    case MoveDocPlan(:final id, :final afterId):
      if (afterId == id) return null;
      final sibs = ix.siblingsOf(id);
      final i = sibs.indexOf(id);
      final now = MoveDocPlan(id,
          parentId: ix.parentOf[id], folderId: ix.parentOf[id] == null ? ix.sectionOf[id] : null, afterId: i <= 0 ? null : sibs[i - 1]);
      return plan == now ? null : plan;
  }
}

/// Where [dragged] lands when dropped on row [index] of [rows] in [zone];
/// [shift] is how many steps right (or left, negative) the pointer moved since
/// the drag began: dropped below a document, it chooses the level (under
/// the document above, or out to one of its parents), as on the Overview.
DocPlan? resolveDocDrop(DocIndex ix, List<DocListRow> rows, String dragged, int index, DropZone zone, int shift) {
  if (index < 0 || index >= rows.length) return null;
  final row = rows[index];

  if (ix.isFolder(dragged)) {
    final String? after;
    switch (row) {
      case DocFolderRow(:final folder):
        if (zone == DropZone.before) {
          final others = [for (final f in ix.folderIds) if (f != dragged) f];
          final i = others.indexOf(folder.id);
          after = i <= 0 ? null : others[i - 1];
        } else {
          after = folder.id;
        }
      case DocItemRow(:final folderId):
        after = folderId ?? ix.folderIds.lastWhere((f) => f != dragged, orElse: () => '');
      case DocLooseHeaderRow():
        after = ix.folderIds.lastWhere((f) => f != dragged, orElse: () => '');
    }
    return _checked(ix, MoveFolderPlan(dragged, after == '' ? null : after));
  }
  if (!ix.nodes.containsKey(dragged)) return null;

  List<String> without(List<String>? l) => [for (final x in l ?? const <String>[]) if (x != dragged) x];
  MoveDocPlan at(String? parent, String? folder, String? after) =>
      MoveDocPlan(dragged, parentId: parent, folderId: parent == null ? folder : null, afterId: after);

  switch (row) {
    case DocLooseHeaderRow():
      return _checked(ix, at(null, null, null));
    case DocFolderRow(:final folder):
      if (zone != DropZone.before) return _checked(ix, at(null, folder.id, null));
      // Just above a folder: at the end of the folder before it.
      final i = ix.folderIds.indexOf(folder.id);
      if (i <= 0) return null;
      final prev = ix.folderIds[i - 1];
      final tops = without(ix.tops[prev]);
      return _checked(ix, at(null, prev, tops.isEmpty ? null : tops.last));
    case DocItemRow(:final node, :final folderId, :final depth, :final collapsed):
      final t = node.id;
      if (ix.isWithin(t, dragged)) return null;
      final kids = without(ix.kidsOf[t]);
      switch (zone) {
        case DropZone.into:
          return _checked(ix, at(t, null, kids.isEmpty ? null : kids.last));
        case DropZone.before:
          final p = ix.parentOf[t];
          final sibs = without(p == null ? ix.tops[folderId] : ix.kidsOf[p]);
          final i = sibs.indexOf(t);
          return _checked(ix, at(p, folderId, i <= 0 ? null : sibs[i - 1]));
        case DropZone.after:
          // Open with subdocuments: they show right below, so first among them.
          if (kids.isNotEmpty && !collapsed) return _checked(ix, at(t, null, null));
          // The level: no shallower than the next row of its folder.
          var next = index + 1;
          while (next < rows.length && rows[next] is DocItemRow && ix.isWithin(rows[next].id, dragged)) {
            next++;
          }
          final nextRow = next < rows.length ? rows[next] : null;
          final min = nextRow is DocItemRow && nextRow.folderId == folderId ? nextRow.depth : 0;
          final level = (depth + shift).clamp(min, depth + 1);
          if (level == depth + 1) return _checked(ix, at(t, null, kids.isEmpty ? null : kids.last));
          var a = t;
          for (var d = depth; d > level; d--) {
            a = ix.parentOf[a]!;
          }
          return _checked(ix, at(ix.parentOf[a], folderId, a));
      }
  }
}

/// UX28: a folder one place up or down (null: it cannot go further).
DocPlan? folderUp(DocIndex ix, String id) {
  final i = ix.folderIds.indexOf(id);
  if (i <= 0) return null;
  return MoveFolderPlan(id, i - 2 < 0 ? null : ix.folderIds[i - 2]);
}

DocPlan? folderDown(DocIndex ix, String id) {
  final i = ix.folderIds.indexOf(id);
  if (i < 0 || i >= ix.folderIds.length - 1) return null;
  return MoveFolderPlan(id, ix.folderIds[i + 1]);
}
