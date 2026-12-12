// P06e (ADR-0100): the preview of a linked document, as a sheet from the
// bottom, like the preview of a link on Wikipedia: the title and the start of
// the text, read-only, and the choice between opening it and reading on
// where the person is. Nothing is saved or left by showing it.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;

import '../l10n.dart';
import 'document_page.dart' show formatBytes;
import 'quill_adapter.dart';

/// Shows the start of [body] under [title]. True when the person chose to
/// open the document; false or null when they read on (a swipe down, a tap
/// outside or "Keep reading").
/// UX20 (ADR-0136): [style] says where: a sheet from the bottom, or a popup
/// in the middle (the same content and choices).
Future<bool?> showDocumentPreview(
  BuildContext context, {
  required String title,
  required DocumentBody body,
  String? note,
  LinkPreviewStyle style = LinkPreviewStyle.sheet,
}) =>
    switch (style) {
      LinkPreviewStyle.sheet => showModalBottomSheet<bool>(
          context: context,
          isScrollControlled: true,
          showDragHandle: true,
          builder: (_) => DocumentPreviewSheet(title: title, body: body, note: note),
        ),
      LinkPreviewStyle.popup => showDialog<bool>(
          context: context,
          builder: (_) => Dialog(
            key: const Key('doc-preview-popup'),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: previewPopupWidth),
              child: Padding(
                padding: const EdgeInsets.only(top: 20),
                child: DocumentPreviewSheet(title: title, body: body, note: note),
              ),
            ),
          ),
        ),
    };

/// UX20: the widest the popup gets.
const previewPopupWidth = 560.0;

class DocumentPreviewSheet extends StatefulWidget {
  const DocumentPreviewSheet({super.key, required this.title, required this.body, this.note});
  final String title;
  final DocumentBody body;

  /// Said instead of the text (a body this app cannot read).
  final String? note;

  @override
  State<DocumentPreviewSheet> createState() => _DocumentPreviewSheetState();
}

class _DocumentPreviewSheetState extends State<DocumentPreviewSheet> {
  q.QuillController? _c;
  late final ({DocumentBody body, bool cut}) _preview = documentPreview(widget.body);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_c == null && widget.note == null && _preview.body.blocks.isNotEmpty) {
      _c = q.QuillController(
        document: quillDocumentOf(_preview.body, dark: Theme.of(context).brightness == Brightness.dark),
        selection: const TextSelection.collapsed(offset: 0),
        readOnly: true,
      );
    }
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final c = _c;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.45;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Column(
          key: const Key('doc-preview'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Semantics(
              header: true,
              child: Text(widget.title, key: const Key('doc-preview-title'), style: theme.textTheme.titleLarge, maxLines: 2, overflow: TextOverflow.ellipsis),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxHeight),
                child: SingleChildScrollView(
                  child: widget.note == null && widget.body.pdfFile != null
                      // UX19 (ADR-0135): a PDF document: its file.
                      ? Row(key: const Key('doc-preview-pdf'), children: [
                          Icon(Icons.picture_as_pdf_outlined, color: theme.colorScheme.primary),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(l.docFileHere(widget.body.pdfFile!.name, formatBytes(widget.body.pdfFile!.size)),
                                style: theme.textTheme.bodyMedium),
                          ),
                        ])
                      : c != null
                      ? q.QuillEditor.basic(
                          key: const Key('doc-preview-text'),
                          controller: c,
                          config: q.QuillEditorConfig(
                            scrollable: false,
                            padding: EdgeInsets.zero,
                            // A link inside a preview is not followed from here.
                            onLaunchUrl: (_) {},
                          ),
                        )
                      : Text(widget.note ?? l.docPreviewEmpty,
                          key: const Key('doc-preview-note'), style: theme.textTheme.bodyMedium),
                ),
              ),
            ),
            if (_preview.cut && c != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(l.docPreviewMore, key: const Key('doc-preview-more'), style: theme.textTheme.labelSmall),
              ),
            const SizedBox(height: 8),
            Row(mainAxisAlignment: MainAxisAlignment.end, children: [
              TextButton(
                key: const Key('doc-preview-keep'),
                onPressed: () => Navigator.of(context).pop(false),
                child: Text(l.docKeepReading),
              ),
              const SizedBox(width: 8),
              FilledButton(
                key: const Key('doc-preview-open'),
                onPressed: () => Navigator.of(context).pop(true),
                child: Text(l.docOpenLinked),
              ),
            ]),
          ],
        ),
      ),
    );
  }
}
