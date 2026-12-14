// UX25 (ADR-0141): documents pinned to a time, to plan reading them. On the
// grids (Calendar day and week, the Timeline's grid) a pin is a block: a tap
// chooses it (its edges change it) with its sheet beside the grid (open the
// document, remove the pin); a drag moves it. In the Timeline's list it is a
// row: a tap opens the document. No repeat: pinning again is another pin.
import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../documents/document_page.dart' show openDocumentPage;
import '../l10n.dart';
import '../providers.dart';
import '../task_actions.dart' show reportResult;
import 'time_page.dart' show closeTimeSheet;

/// "09:00–10:30" on the device's clock (the pin's own without it).
String pinTime(DocumentPinItem p) {
  final s = p.deviceStart ?? p.start, e = p.deviceEnd ?? p.end;
  return e.date == s.date ? '${s.time}–${e.time}' : '${s.time}';
}

/// Removes the pin [p] and says when that failed.
Future<void> removePin(BuildContext context, WidgetRef ref, DocumentPinItem p) =>
    reportResult(context, ref.read(documentServiceProvider).unpin(p.documentId, p.pinId));

/// A pin's row in the Timeline's list: a tap opens the document.
class PinRow extends ConsumerWidget {
  const PinRow({super.key, required this.pin});
  final DocumentPinItem pin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return ListTile(
      key: ValueKey('timeline-pin-${pin.pinId}'),
      leading: const SizedBox(width: 40, child: Icon(Icons.push_pin_outlined)),
      title: Text(pin.title),
      subtitle: Text(l.pinToRead(pinTime(pin))),
      trailing: IconButton(
        key: ValueKey('timeline-pin-remove-${pin.pinId}'),
        tooltip: l.pinRemove,
        icon: const Icon(Icons.close),
        onPressed: () => removePin(context, ref, pin),
      ),
      onTap: () => openDocumentPage(context, pin.documentId),
    );
  }
}

/// A pin's sheet beside the grid (or from the bottom).
class PinSheetBody extends ConsumerWidget {
  const PinSheetBody({super.key, required this.pin});
  final DocumentPinItem pin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return Column(key: const Key('pin-sheet'), mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      ListTile(
        leading: const Icon(Icons.push_pin_outlined),
        title: Text(pin.title, style: theme.textTheme.titleMedium),
        subtitle: Text(l.pinToRead(pinTime(pin))),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
        child: Wrap(spacing: 8, runSpacing: 8, alignment: WrapAlignment.end, children: [
          TextButton.icon(
            key: const Key('pin-remove'),
            icon: const Icon(Icons.push_pin_outlined),
            label: Text(l.pinRemove),
            onPressed: () {
              final root = Navigator.of(context, rootNavigator: true);
              final pending = ref.read(documentServiceProvider).unpin(pin.documentId, pin.pinId);
              closeTimeSheet(context);
              reportResult(root.context, pending);
            },
          ),
          FilledButton.icon(
            key: const Key('pin-open'),
            icon: const Icon(Icons.description_outlined),
            label: Text(l.pinOpen),
            onPressed: () {
              final root = Navigator.of(context, rootNavigator: true);
              closeTimeSheet(context);
              openDocumentPage(root.context, pin.documentId);
            },
          ),
        ]),
      ),
    ]);
  }
}
