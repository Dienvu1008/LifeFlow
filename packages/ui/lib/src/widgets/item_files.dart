// UX7 (ADR-0118): the files and pictures of a task or an event. A file is
// kept in the profile's encrypted files (ADR-0072) when it is picked; the
// item keeps its reference. Pictures show as thumbnails (a tap shows the
// whole picture); other files as rows (a PDF opens in the app); any file can
// be saved as a copy. A file added on another device shows its name and
// "On another device".
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../documents/document_page.dart' show formatBytes;
import '../documents/pdf_page.dart' show openPdfPage;
import '../l10n.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;

/// The side of a thumbnail, in logical pixels.
const _thumb = 96.0;

/// The files of an item. [onChanged] gets the whole new list; null: read
/// only (no add, no remove).
class ItemFilesSection extends ConsumerWidget {
  const ItemFilesSection({super.key, required this.files, required this.onChanged});
  final List<AttachmentRef> files;
  final Future<void> Function(List<AttachmentRef>)? onChanged;

  Future<void> _add(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    PickedFile? f;
    try {
      f = await ref.read(fileGatewayProvider).pickFile(maxBytes: maxAttachmentBytes);
    } on FileTooLarge {
      if (context.mounted) showMessage(context, l.docFileTooLarge(formatBytes(maxAttachmentBytes)));
      return;
    }
    if (f == null || !context.mounted) return;
    final added = await ref.read(attachmentServiceProvider).add(f.bytes, name: f.name, mime: f.mime);
    if (!context.mounted) return;
    final file = added.ref;
    if (file == null) {
      showMessage(context,
          added.problem == AttachmentProblem.tooLarge ? l.docFileTooLarge(formatBytes(maxAttachmentBytes)) : l.docFileNotKept);
      return;
    }
    if (files.any((x) => x.hash == file.hash)) {
      showMessage(context, l.filesAlready(file.name));
      return;
    }
    await onChanged!([...files, file]);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final store = ref.watch(attachmentServiceProvider);
    final pictures = [for (final f in files) if (f.isImage) f];
    final others = [for (final f in files) if (!f.isImage) f];
    Future<void> remove(AttachmentRef f) async => onChanged!([for (final x in files) if (x.hash != f.hash) x]);
    return Column(key: const Key('files-section'), crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Semantics(header: true, child: Text(l.filesSection, style: theme.textTheme.titleSmall)),
      ),
      if (pictures.isNotEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Wrap(spacing: 8, runSpacing: 8, children: [
            for (final f in pictures)
              _Thumbnail(key: ValueKey('file-thumb-${f.hash}'), file: f, store: store, onRemove: onChanged == null ? null : () => remove(f)),
          ]),
        ),
      for (final f in others)
        _FileRow(key: ValueKey('file-row-${f.hash}'), file: f, store: store, onRemove: onChanged == null ? null : () => remove(f)),
      if (files.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 0),
          child: Text(l.filesOnThisDevice,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        ),
      if (onChanged != null && files.length < maxItemFiles)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('file-add'),
              onPressed: () => _add(context, ref),
              icon: const Icon(Icons.attach_file),
              label: Text(l.filesAdd),
            ),
          ),
        ),
    ]);
  }
}

Future<void> _saveCopy(BuildContext context, WidgetRef ref, AttachmentRef f, AttachmentService store) async {
  final l = context.l10n;
  final c = await store.open(f.hash);
  final bytes = c.bytes;
  if (!context.mounted) return;
  if (bytes == null) {
    showMessage(context, c.availability == AttachmentAvailability.elsewhere ? l.docFileElsewhere(f.name, formatBytes(f.size)) : l.docFileUnreadable(f.name));
    return;
  }
  final ok = await ref.read(fileGatewayProvider).saveBytes(f.name, Uint8List.fromList(bytes), mime: f.mime);
  if (ok && context.mounted) showMessage(context, l.docFileSaved(f.name));
}

enum _FileAction { open, save, remove }

/// The menu of one file: open (a PDF), save a copy, remove.
class _FileMenu extends ConsumerWidget {
  const _FileMenu({required this.file, required this.store, required this.here, required this.onRemove});
  final AttachmentRef file;
  final AttachmentService store;
  final bool here;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final pdf = fileViewOf(file) == FileView.pdf;
    return PopupMenuButton<_FileAction>(
      key: ValueKey('file-menu-${file.hash}'),
      tooltip: l.actionsForTitle(file.name),
      onSelected: (a) async {
        switch (a) {
          case _FileAction.open:
            await openPdfPage(context, file, store);
          case _FileAction.save:
            await _saveCopy(context, ref, file, store);
          case _FileAction.remove:
            onRemove?.call();
        }
      },
      itemBuilder: (_) => [
        if (here && pdf) PopupMenuItem(key: const Key('file-open'), value: _FileAction.open, child: Text(l.pdfOpen(file.name))),
        if (here) PopupMenuItem(key: const Key('file-save'), value: _FileAction.save, child: Text(l.docFileSaveCopy)),
        if (onRemove != null) PopupMenuItem(key: const Key('file-remove'), value: _FileAction.remove, child: Text(l.filesRemove)),
      ],
    );
  }
}

/// A file that is not a picture: its name and size; a PDF opens on a tap.
class _FileRow extends StatefulWidget {
  const _FileRow({super.key, required this.file, required this.store, required this.onRemove});
  final AttachmentRef file;
  final AttachmentService store;
  final VoidCallback? onRemove;

  @override
  State<_FileRow> createState() => _FileRowState();
}

class _FileRowState extends State<_FileRow> {
  late final Future<AttachmentAvailability> _where = widget.store.availability(widget.file.hash);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final f = widget.file;
    final theme = Theme.of(context);
    return FutureBuilder<AttachmentAvailability>(
      future: _where,
      builder: (context, snap) {
        final here = snap.data == AttachmentAvailability.here;
        final pdf = fileViewOf(f) == FileView.pdf;
        return ListTile(
          leading: Icon(
            !here && snap.hasData
                ? Icons.devices_other
                : pdf
                    ? Icons.picture_as_pdf_outlined
                    : Icons.insert_drive_file_outlined,
            color: here || !snap.hasData ? null : theme.colorScheme.outline,
          ),
          title: Text(f.name, maxLines: 2, overflow: TextOverflow.ellipsis),
          subtitle: Text(here || !snap.hasData ? formatBytes(f.size) : l.filesElsewhere(formatBytes(f.size))),
          onTap: here && pdf ? () => openPdfPage(context, f, widget.store) : null,
          trailing: _FileMenu(file: f, store: widget.store, here: here, onRemove: widget.onRemove),
        );
      },
    );
  }
}

/// A picture: a small copy of it (decoded at the thumbnail's size); a tap
/// shows the whole picture.
class _Thumbnail extends ConsumerStatefulWidget {
  const _Thumbnail({super.key, required this.file, required this.store, required this.onRemove});
  final AttachmentRef file;
  final AttachmentService store;
  final VoidCallback? onRemove;

  @override
  ConsumerState<_Thumbnail> createState() => _ThumbnailState();
}

class _ThumbnailState extends ConsumerState<_Thumbnail> {
  late final Future<AttachmentContent> _content = widget.store.open(widget.file.hash);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final f = widget.file;
    final theme = Theme.of(context);
    final px = (_thumb * MediaQuery.devicePixelRatioOf(context)).round();
    return FutureBuilder<AttachmentContent>(
      future: _content,
      builder: (context, snap) {
        final c = snap.data;
        final bytes = c?.availability == AttachmentAvailability.here ? c?.bytes : null;
        final Widget inside;
        if (c == null) {
          inside = const SizedBox.shrink();
        } else if (bytes != null) {
          inside = Image.memory(bytes,
              key: ValueKey('file-picture-${f.hash}'),
              cacheWidth: px,
              fit: BoxFit.cover,
              semanticLabel: f.name,
              errorBuilder: (_, __, ___) => const Center(child: Icon(Icons.broken_image_outlined)));
        } else {
          final elsewhere = c.availability == AttachmentAvailability.elsewhere;
          inside = Padding(
            padding: const EdgeInsets.all(6),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(elsewhere ? Icons.devices_other : Icons.broken_image_outlined,
                  color: elsewhere ? theme.colorScheme.outline : theme.colorScheme.error),
              const SizedBox(height: 4),
              Text(elsewhere ? l.filesElsewhereShort : l.filesUnreadableShort,
                  key: ValueKey('file-${elsewhere ? 'elsewhere' : 'unreadable'}-${f.hash}'),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  style: theme.textTheme.labelSmall),
            ]),
          );
        }
        return Tooltip(
          message: f.name,
          child: SizedBox.square(
            dimension: _thumb,
            child: Stack(fit: StackFit.expand, children: [
              Material(
                color: theme.colorScheme.surfaceContainerHighest,
                clipBehavior: Clip.antiAlias,
                borderRadius: BorderRadius.circular(8),
                child: InkWell(
                  onTap: bytes == null ? null : () => _showPicture(context, f, bytes),
                  child: inside,
                ),
              ),
              PositionedDirectional(
                top: 0,
                end: 0,
                child: Material(
                  color: theme.colorScheme.surface.withValues(alpha: 0.8),
                  shape: const CircleBorder(),
                  child: _FileMenu(file: f, store: widget.store, here: bytes != null, onRemove: widget.onRemove),
                ),
              ),
            ]),
          ),
        );
      },
    );
  }

  void _showPicture(BuildContext context, AttachmentRef f, Uint8List bytes) {
    showDialog<void>(
      context: context,
      builder: (ctx) => Dialog(
        key: const Key('file-picture-view'),
        clipBehavior: Clip.antiAlias,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Flexible(
            child: InteractiveViewer(
              maxScale: 5,
              child: Image.memory(bytes, fit: BoxFit.contain, semanticLabel: f.name),
            ),
          ),
          ListTile(
            title: Text(f.name, maxLines: 1, overflow: TextOverflow.ellipsis),
            subtitle: Text(formatBytes(f.size)),
            trailing: IconButton(
              tooltip: ctx.l10n.docFileSaveCopy,
              icon: const Icon(Icons.download_outlined),
              onPressed: () => _saveCopy(ctx, ref, f, widget.store),
            ),
          ),
        ]),
      ),
    );
  }
}
