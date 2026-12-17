// P06g (ADR-0102): the Documents destination as a grid of cards, like the
// notes of a phone: each card has the title, the start of the text (with its
// bold, colours and lists), the date, and, when the document has
// subdocuments, a chip that goes into them. The tree of the list view is shown
// one level at a time: a card opens its document, its chip opens its level.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../providers.dart';
import '../theme/lifeflow_theme.dart' show itemColorOf;
import 'data_thumbnails.dart' show DocDrawing, docThumbnail, drawingOf;
import 'quill_adapter.dart' show highlightHex, textColorHex;

/// What a card shows of a document's body.
class DocExcerpt {
  const DocExcerpt({required this.blocks, required this.cut, this.firstFile, this.files = 0});

  /// The first text blocks, cut to a few lines of characters.
  final List<DocBlock> blocks;

  /// More text follows.
  final bool cut;

  /// The name of the first file in the document, and how many there are.
  final String? firstFile;
  final int files;
}

/// The start of [body] for a card: a few blocks and characters (at most
/// [maxBlocks] and [maxChars]) with their marks and colours, and the file the
/// document holds when it has no text to show.
DocExcerpt excerptOf(DocumentBody body, {int maxBlocks = 6, int maxChars = 180}) {
  final p = documentPreview(body, maxBlocks: maxBlocks, maxChars: maxChars);
  final files = [for (final b in body.blocks) if (b.attachment != null) b.attachment!];
  return DocExcerpt(blocks: p.body.blocks, cut: p.cut, firstFile: files.firstOrNull?.name, files: files.length);
}

/// A card's content: its excerpt and when the document last changed; null
/// until it is read. Read again when any document changes.
class DocCardData {
  const DocCardData({required this.excerpt, required this.updatedAt, this.unreadable = false, this.drawing, this.kind = DocumentKind.text});
  final DocExcerpt excerpt;

  /// S5-2: what the document is; a sketch's card has no text to show.
  final DocumentKind kind;
  final DateTime updatedAt;
  final bool unreadable;

  /// UX31 (ADR-0147): a mind map's or a flowchart's map, drawn instead of
  /// its text.
  final DocDrawing? drawing;
}

final documentCardProvider = FutureProvider.autoDispose.family<DocCardData?, String>((ref, id) async {
  ref.watch(documentTreeProvider); // a save elsewhere changes the card
  final d = await ref.watch(documentQueriesProvider).document(id);
  if (d == null) return null;
  return DocCardData(
    excerpt: excerptOf(d.body),
    updatedAt: d.updatedAt.utc.toLocal(),
    unreadable: d.isUnreadable,
    drawing: d.isUnreadable ? null : drawingOf(d.body),
    kind: d.body.kind,
  );
});

/// The documents directly under [folder] (null: the top), in tree order. One
/// whose parent is not in [tree] (a parent that is archived or in the trash)
/// counts as top level, as in the list. UX28: at the top, those of the
/// folder [inFolder] (null: those in none).
List<DocumentNodeView> documentsUnder(List<DocumentNodeView> tree, String? folder, {String? inFolder}) {
  final ids = {for (final n in tree) n.id};
  return [
    for (final n in tree)
      if (folder == null ? ((n.parentId == null || !ids.contains(n.parentId)) && n.folderId == inFolder) : n.parentId == folder) n
  ];
}

/// How many documents are directly under each document of [tree].
Map<String, int> subdocumentCounts(List<DocumentNodeView> tree) {
  final out = <String, int>{};
  final ids = {for (final n in tree) n.id};
  for (final n in tree) {
    final p = n.parentId;
    if (p != null && ids.contains(p)) out[p] = (out[p] ?? 0) + 1;
  }
  return out;
}

class DocumentsGrid extends ConsumerWidget {
  const DocumentsGrid({
    super.key,
    required this.tree,
    required this.folder,
    required this.canEdit,
    required this.onOpen,
    required this.onEnter,
    required this.onUp,
    required this.menuOf,
    this.folders = const [],
    this.inFolder,
    this.onEnterFolder,
    this.folderMenuOf,
  });
  final List<DocumentNodeView> tree;

  /// UX28 (ADR-0144): the folders, as cards first at the top; [inFolder] the
  /// one open (its documents shown).
  final List<DocumentFolderView> folders;
  final String? inFolder;
  final void Function(String id)? onEnterFolder;
  final Widget Function(DocumentFolderView folder)? folderMenuOf;

  /// The document whose subdocuments are shown; null for the top.
  final String? folder;
  final bool canEdit;
  final void Function(String id) onOpen;
  final void Function(String id) onEnter;
  final VoidCallback onUp;

  /// The menu of a card's document (the list's menu).
  final Widget Function(DocumentNodeView node) menuOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final docs = documentsUnder(tree, folder, inFolder: inFolder);
    final counts = subdocumentCounts(tree);
    final parent = folder == null ? null : tree.where((n) => n.id == folder).firstOrNull;
    final open = inFolder == null ? null : folders.where((f) => f.id == inFolder).firstOrNull;
    // At the very top: the folders' cards before the documents in none.
    final cards = folder == null && open == null ? folders : const <DocumentFolderView>[];
    int inside(String f) {
      final tops = {for (final n in tree) if (n.folderId == f) n.id};
      var n = tops.length;
      final seen = {...tops};
      for (final d in tree) {
        if (d.parentId != null && seen.contains(d.parentId) && seen.add(d.id)) n++;
      }
      return n;
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (parent == null && open != null)
        ListTile(
          key: const Key('docs-grid-up'),
          dense: true,
          leading: IconButton(
            tooltip: l.docGridUp,
            icon: const Icon(Icons.arrow_back),
            onPressed: onUp,
          ),
          title: Row(children: [
            Icon(Icons.folder_outlined, size: 20, color: itemColorOf(context, open.colorIndex)),
            const SizedBox(width: 8),
            Expanded(child: Text(open.title, maxLines: 1, overflow: TextOverflow.ellipsis)),
          ]),
        ),
      if (parent != null)
        ListTile(
          key: const Key('docs-grid-up'),
          dense: true,
          leading: IconButton(
            tooltip: l.docGridUp,
            icon: const Icon(Icons.arrow_back),
            onPressed: onUp,
          ),
          title: Text(parent.title, maxLines: 1, overflow: TextOverflow.ellipsis),
          trailing: const Icon(Icons.open_in_new, size: 18),
          onTap: () => onOpen(parent.id),
        ),
      Expanded(
        child: docs.isEmpty && cards.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(parent == null && open != null ? l.docFolderEmpty : l.docGridFolderEmpty,
                      key: const Key('docs-grid-empty'), textAlign: TextAlign.center),
                ),
              )
            : GridView.builder(
                key: const Key('doc-grid'),
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 96),
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 220,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: cards.length + docs.length,
                itemBuilder: (context, i) {
                  if (i < cards.length) {
                    final f = cards[i];
                    return _FolderCard(
                      key: ValueKey('doc-folder-card-${f.id}'),
                      folder: f,
                      count: inside(f.id),
                      menu: canEdit ? folderMenuOf?.call(f) : null,
                      onEnter: () => onEnterFolder?.call(f.id),
                    );
                  }
                  final n = docs[i - cards.length];
                  return _DocCard(
                    key: ValueKey('doc-card-${n.id}'),
                    node: n,
                    subCount: counts[n.id] ?? 0,
                    menu: canEdit ? menuOf(n) : null,
                    onOpen: () => onOpen(n.id),
                    onEnter: () => onEnter(n.id),
                  );
                },
              ),
      ),
    ]);
  }
}

/// UX28: a folder's card at the top of the grid: a tap opens its documents.
class _FolderCard extends StatelessWidget {
  const _FolderCard({super.key, required this.folder, required this.count, required this.menu, required this.onEnter});
  final DocumentFolderView folder;
  final int count;
  final Widget? menu;
  final VoidCallback onEnter;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final colour = itemColorOf(context, folder.colorIndex) ?? theme.colorScheme.primary;
    return Semantics(
      container: true,
      button: true,
      child: Material(
        color: Color.alphaBlend(colour.withValues(alpha: 0.12), theme.colorScheme.surfaceContainerLow),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: colour.withValues(alpha: 0.5)),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('doc-folder-open-${folder.id}'),
          onTap: onEnter,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(folder.title,
                        maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ),
                ),
                if (menu != null) menu!,
              ]),
              Expanded(child: Center(child: Icon(Icons.folder, size: 56, color: colour))),
              Text(l.docFolderCount(count), style: theme.textTheme.labelSmall),
            ]),
          ),
        ),
      ),
    );
  }
}

class _DocCard extends ConsumerWidget {
  const _DocCard({super.key, required this.node, required this.subCount, required this.menu, required this.onOpen, required this.onEnter});
  final DocumentNodeView node;
  final int subCount;
  final Widget? menu;
  final VoidCallback onOpen;
  final VoidCallback onEnter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final data = ref.watch(documentCardProvider(node.id)).valueOrNull;
    final ml = MaterialLocalizations.of(context);
    final date = data == null ? '' : ml.formatShortDate(data.updatedAt);
    return Semantics(
      container: true,
      label: l.docCardLabel(node.title, date),
      child: Material(
        color: theme.colorScheme.surfaceContainerLow,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: ValueKey('doc-open-${node.id}'),
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 4, 8),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(node.title,
                        maxLines: 2, overflow: TextOverflow.ellipsis, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ),
                ),
                if (menu != null) menu!,
              ]),
              const SizedBox(height: 4),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: data == null ? const SizedBox.shrink() : _Excerpt(data: data),
                ),
              ),
              Row(children: [
                Expanded(child: Text(date, maxLines: 1, overflow: TextOverflow.ellipsis, style: theme.textTheme.labelSmall)),
                if (subCount > 0)
                  Semantics(
                    button: true,
                    label: l.docSubCount(subCount),
                    excludeSemantics: true,
                    child: InkWell(
                      key: ValueKey('doc-card-sub-${node.id}'),
                      borderRadius: BorderRadius.circular(12),
                      onTap: onEnter,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                        child: Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.folder_outlined, size: 16, color: theme.colorScheme.primary),
                          const SizedBox(width: 4),
                          Text(subCount.toString(), style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary)),
                        ]),
                      ),
                    ),
                  ),
              ]),
            ]),
          ),
        ),
      ),
    );
  }
}

/// The start of the text as a card shows it: formatted, a few lines, faded
/// at the end; or the file the document holds; or a note that it is empty.
class _Excerpt extends StatelessWidget {
  const _Excerpt({required this.data});
  final DocCardData data;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final dark = theme.brightness == Brightness.dark;
    final e = data.excerpt;
    final quiet = theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant);
    if (data.unreadable) {
      return Text(l.docUnreadable, key: const Key('doc-card-note'), style: quiet, maxLines: 4, overflow: TextOverflow.ellipsis);
    }
    // UX31: a mind map or a flowchart shows its map, not its text.
    if (data.drawing case final d?) return docThumbnail(d);
    // S5-2: a sketch has no text; its drawing on the card comes later (S5-3).
    if (data.kind == DocumentKind.sketch) {
      return Column(key: const Key('doc-card-sketch'), mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.draw_outlined, size: 40, color: theme.colorScheme.primary),
        const SizedBox(height: 6),
        Text(l.skThisDeviceOnly, style: quiet, maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis),
      ]);
    }
    if (e.blocks.isEmpty) {
      if (e.firstFile != null) {
        final pdf = e.firstFile!.toLowerCase().endsWith('.pdf');
        return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(pdf ? Icons.picture_as_pdf_outlined : Icons.attach_file, size: 18, color: theme.colorScheme.primary),
          const SizedBox(width: 6),
          Expanded(child: Text(e.firstFile!, key: const Key('doc-card-file'), style: quiet, maxLines: 4, overflow: TextOverflow.ellipsis)),
        ]);
      }
      return Text(l.docPreviewEmpty, key: const Key('doc-card-note'), style: quiet, maxLines: 2, overflow: TextOverflow.ellipsis);
    }
    final base = theme.textTheme.bodySmall ?? const TextStyle();
    final spans = <InlineSpan>[];
    for (final b in e.blocks) {
      final heading = b.type == BlockType.heading1 || b.type == BlockType.heading2 || b.type == BlockType.heading3;
      final prefix = switch (b.type) {
        BlockType.bullet || BlockType.numbered => '${'  ' * b.indent}• ',
        BlockType.todo => '${'  ' * b.indent}${b.checked ? '☑' : '☐'} ',
        _ => '',
      };
      final line = base.copyWith(
        fontWeight: heading ? FontWeight.w700 : null,
        fontStyle: b.type == BlockType.quote ? FontStyle.italic : null,
        fontFamily: b.type == BlockType.code ? 'monospace' : null,
        decoration: b.type == BlockType.todo && b.checked ? TextDecoration.lineThrough : null,
      );
      if (prefix.isNotEmpty) spans.add(TextSpan(text: prefix, style: line));
      for (final r in b.runs) {
        spans.add(TextSpan(
          text: r.text,
          style: line.copyWith(
            fontWeight: r.marks.contains(TextMark.bold) ? FontWeight.w700 : null,
            fontStyle: r.marks.contains(TextMark.italic) ? FontStyle.italic : null,
            fontFamily: r.marks.contains(TextMark.code) ? 'monospace' : null,
            decoration: TextDecoration.combine([
              if (r.marks.contains(TextMark.underline)) TextDecoration.underline,
              if (r.marks.contains(TextMark.strike)) TextDecoration.lineThrough,
              if (line.decoration != null) line.decoration!,
            ]),
            color: r.color == null ? null : _hex(textColorHex(r.color!, dark: dark)),
            backgroundColor: r.highlight == null ? null : _hex(highlightHex(r.highlight!, dark: dark)),
          ),
        ));
      }
      spans.add(TextSpan(text: '\n', style: line));
    }
    return ShaderMask(
      // Faded at the bottom: the text goes on past the card.
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.white, Colors.white, Colors.transparent],
        stops: [0, 0.75, 1],
      ).createShader(rect),
      blendMode: BlendMode.dstIn,
      child: Text.rich(TextSpan(children: spans), key: const Key('doc-card-text'), overflow: TextOverflow.clip),
    );
  }
}

Color _hex(String h) => Color(int.parse('FF${h.substring(1)}', radix: 16));
