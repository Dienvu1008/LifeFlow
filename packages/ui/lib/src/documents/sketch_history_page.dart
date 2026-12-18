// S5-3b (ADR-0152): the history of a sketch: every revision kept (a save on
// purpose, an autosave, a restore), newest first. A tap shows that drawing, as
// it was, and offers to restore it, as a new revision: nothing is overwritten
// and nothing is lost. Autosaves past the retention are trimmed by the store
// (the latest 20, none older than 30 days); the history shows what is left.
import 'dart:async';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sketch_flutter/sketch_flutter.dart';

import '../l10n.dart';
import '../providers.dart';
import '../task_actions.dart' show reportResult, showMessage;
import '../widgets/readable_width.dart';
import 'sketch_load.dart';

String _reasonLabel(BuildContext context, SketchRevisionReason r) {
  final l = context.l10n;
  return switch (r) {
    SketchRevisionReason.save => l.docReasonSave,
    SketchRevisionReason.autosave => l.skReasonAutosave,
    SketchRevisionReason.conflict => l.docReasonConflict,
    SketchRevisionReason.restore => l.docReasonRestore,
  };
}

class SketchHistoryPage extends ConsumerWidget {
  const SketchHistoryPage({super.key, required this.sketchId, required this.canRestore});
  final String sketchId;
  final bool canRestore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l.docHistory)),
      body: ReadableWidth(
        child: FutureBuilder<List<SketchRevisionView>>(
          future: ref.read(sketchQueriesProvider).revisions(sketchId),
          builder: (context, snap) {
            final list = snap.data;
            if (list == null) return Center(child: CircularProgressIndicator(semanticsLabel: l.loading));
            final ml = MaterialLocalizations.of(context);
            return ListView(key: const Key('sketch-history'), children: [
              for (final r in list)
                ListTile(
                  key: ValueKey('sketch-revision-${r.id}'),
                  leading: Icon(switch (r.reason) {
                    SketchRevisionReason.save => Icons.save_outlined,
                    SketchRevisionReason.autosave => Icons.autorenew,
                    SketchRevisionReason.conflict => Icons.call_split,
                    SketchRevisionReason.restore => Icons.restore,
                  }),
                  title: Text(l.docRevision(r.sketchVersion)),
                  subtitle: Text(l.docRevisionMeta(
                    _reasonLabel(context, r.reason),
                    '${ml.formatShortDate(r.savedAt.utc.toLocal())} ${ml.formatTimeOfDay(TimeOfDay.fromDateTime(r.savedAt.utc.toLocal()))}',
                    [l.docByYou, if (r.deviceId case final d?) d].join(', '),
                  )),
                  onTap: () async {
                    final restored = await Navigator.of(context)
                        .push<bool>(MaterialPageRoute(builder: (_) => SketchRevisionPage(sketchId: sketchId, revision: r, canRestore: canRestore)));
                    if (restored == true && context.mounted) Navigator.of(context).pop(true);
                  },
                ),
            ]);
          },
        ),
      ),
    );
  }
}

/// One revision's drawing, shown as it was (no input), with "Restore this version".
class SketchRevisionPage extends ConsumerStatefulWidget {
  const SketchRevisionPage({super.key, required this.sketchId, required this.revision, required this.canRestore});
  final String sketchId;
  final SketchRevisionView revision;
  final bool canRestore;

  @override
  ConsumerState<SketchRevisionPage> createState() => _SketchRevisionPageState();
}

class _SketchRevisionPageState extends ConsumerState<SketchRevisionPage> {
  SketchEditorController? _c;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final Uint8List? bytes = await ref.read(sketchQueriesProvider).revisionContent(widget.revision.id);
    SketchEditorController? c;
    if (bytes != null) {
      try {
        c = SketchEditorController(document: (await loadSketch(ref.read(sketchQueriesProvider), bytes)).document);
      } on Object {
        c = null; // newer or damaged: said below, never opened
      }
    }
    if (!mounted) {
      c?.dispose();
      return;
    }
    setState(() {
      _c = c;
      _loaded = true;
    });
  }

  @override
  void dispose() {
    _c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final c = _c;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.docRevision(widget.revision.sketchVersion), overflow: TextOverflow.ellipsis),
        actions: [
          if (widget.canRestore && c != null)
            TextButton(
              key: const Key('sketch-revision-restore'),
              onPressed: () async {
                final r = await reportResult(context, ref.read(sketchServiceProvider).restoreRevision(widget.sketchId, widget.revision.id));
                if (r is CommandOk && context.mounted) {
                  showMessage(context, l.docRestored);
                  Navigator.of(context).pop(true);
                }
              },
              child: Text(l.docRestoreVersion),
            ),
        ],
      ),
      body: !_loaded
          ? Center(child: CircularProgressIndicator(semanticsLabel: l.loading))
          : c == null
              ? Center(child: Text(l.docVersionUnreadable, key: const Key('sketch-revision-unreadable')))
              : IgnorePointer(child: SketchCanvas(key: const Key('sketch-revision-canvas'), controller: c, autofocus: false)),
    );
  }
}
