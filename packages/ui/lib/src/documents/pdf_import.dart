// P06f (ADR-0101): "Add a PDF" from the Documents button: choose a PDF and
// it is added (its name for the title). UX19 (ADR-0135): as a PDF document
// of its own, which opens on its pages. The file is kept on the device as any
// attachment (ADR-0072), with the same 25 MB limit.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;
import 'document_page.dart' show formatBytes, openDocumentPage;

/// The title of a document made from the PDF named [fileName]: the name
/// without its `.pdf`, trimmed and cut to the longest title; "PDF" when
/// nothing is left.
String pdfTitleOf(String fileName) {
  var t = fileName.trim().replaceAll(RegExp(r'\.pdf$', caseSensitive: false), '').trim();
  if (t.length > maxDocumentTitleLength) t = t.substring(0, maxDocumentTitleLength).trim();
  return t.isEmpty ? 'PDF' : t;
}

/// Whether [bytes] start like a PDF: `%PDF-` within the first kilobyte (what
/// the format allows). A file named `.pdf` that is not one is refused.
bool looksLikePdf(List<int> bytes) {
  final end = bytes.length < 1024 ? bytes.length : 1024;
  const magic = [0x25, 0x50, 0x44, 0x46, 0x2d]; // %PDF-
  for (var i = 0; i + magic.length <= end; i++) {
    var same = true;
    for (var j = 0; j < magic.length; j++) {
      if (bytes[i + j] != magic[j]) {
        same = false;
        break;
      }
    }
    if (same) return true;
  }
  return false;
}

/// Picks a PDF and makes a document with it (under [parentId] when given).
Future<void> addPdfFlow(BuildContext context, WidgetRef ref, {String? parentId, String? folderId}) async {
  final l = context.l10n;
  final documents = ref.read(documentServiceProvider);
  final files = ref.read(attachmentServiceProvider);
  PickedFile? f;
  try {
    f = await ref.read(fileGatewayProvider).pickFile(maxBytes: maxAttachmentBytes);
  } on FileTooLarge {
    if (context.mounted) showMessage(context, l.docFileTooLarge(formatBytes(maxAttachmentBytes)));
    return;
  }
  if (f == null || !context.mounted) return;
  if (!looksLikePdf(f.bytes)) return showMessage(context, l.docNotPdf(f.name));

  // The file first: if it cannot be kept, no document is made.
  final added = await files.add(f.bytes, name: f.name, mime: 'application/pdf');
  if (!context.mounted) return;
  final file = added.ref;
  if (file == null) {
    return showMessage(
        context, added.problem == AttachmentProblem.tooLarge ? l.docFileTooLarge(formatBytes(maxAttachmentBytes)) : l.docFileNotKept);
  }
  // UX19 (ADR-0135): the PDF itself, as a document of its own, in one
  // command; it opens on its pages.
  final created = await documents.createPdf(pdfTitleOf(f.name), file, parentId: parentId, folderId: folderId);
  if (!context.mounted) return;
  if (created is CommandFailure) return showMessage(context, describeFailure(created));
  await openDocumentPage(context, (created as CommandOk).entityId);
}
