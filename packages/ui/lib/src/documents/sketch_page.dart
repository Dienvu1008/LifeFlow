// S5-2 (ADR-0150): a sketch's page: the editor of the owner's Sketch packages
// (Apache-2.0), its drawing the SKCH file of the sketch (the catalog entry is
// a document of kind sketch). The editor holds the drawing and its undo
// history; this page saves it through the SketchService at the save
// boundaries of the S5-0 contract: a short pause after the last change, the
// app pausing, and the page being left. Never per pointer sample. Each save is
// a revision. Until binary sync (S5-4) the sketch is on this device only, and
// the page says so.
import 'dart:async';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;

/// How long after the last change the drawing is saved.
const sketchIdleSave = Duration(seconds: 2);

/// What the document's page needs of its sketch: to save what is shown now
/// (before a rename, the trash, a move).
class SketchPageHandle {
  Future<void> Function()? flush;
}

/// Why a sketch cannot be opened.
enum _Problem { none, unreadable, newer, file }

class SketchDocumentEditor extends ConsumerStatefulWidget {
  const SketchDocumentEditor({super.key, required this.doc, required this.readOnly, required this.handle});
  final DocumentView doc;

  /// The trash, or a viewer: the drawing is shown and nothing is changed.
  final bool readOnly;
  final SketchPageHandle handle;

  @override
  ConsumerState<SketchDocumentEditor> createState() => _SketchDocumentEditorState();
}

class _SketchDocumentEditorState extends ConsumerState<SketchDocumentEditor> with WidgetsBindingObserver {
  // Read at the start: the page saves in dispose, when ref is gone.
  late final SketchService _service;
  late final SketchQueries _queries;
  SketchEditorController? _c;
  _Problem _problem = _Problem.none;
  bool _loaded = false;
  Timer? _idle;
  Future<void>? _inFlight;

  @override
  void initState() {
    super.initState();
    _service = ref.read(sketchServiceProvider);
    _queries = ref.read(sketchQueriesProvider);
    WidgetsBinding.instance.addObserver(this);
    widget.handle.flush = _save;
    unawaited(_load());
  }

  Future<void> _load() async {
    final content = await _queries.sketch(widget.doc.id);
    if (!mounted) return;
    var problem = _Problem.none;
    SketchEditorController? c;
    if (content == null) {
      problem = _Problem.unreadable;
    } else if (content.bytes == null) {
      problem = _Problem.file;
    } else {
      try {
        c = SketchEditorController(document: se.decodeDocumentBinary(content.bytes!));
      } on se.UnsupportedFormatVersion {
        problem = _Problem.newer;
      } on se.UnsupportedFeature {
        problem = _Problem.newer;
      } on Object {
        problem = _Problem.unreadable;
      }
    }
    setState(() {
      _c = c;
      _problem = problem;
      _loaded = true;
    });
    c?.addListener(_onChanged);
  }

  void _onChanged() {
    final c = _c;
    if (c == null || widget.readOnly) return;
    final notices = c.takeNotices();
    if (notices.isNotEmpty && mounted) {
      final l = SketchLocalizations.of(context);
      for (final n in notices) {
        showMessage(context, l.notice(n));
      }
    }
    if (!c.isDirty) return;
    _idle?.cancel();
    _idle = Timer(sketchIdleSave, () => unawaited(_save(SketchSaveReason.autosave)));
  }

  /// Saves the drawing shown if it changed. One save at a time.
  Future<void> _save([SketchSaveReason reason = SketchSaveReason.save]) async {
    _idle?.cancel();
    while (_inFlight != null) {
      await _inFlight;
    }
    final c = _c;
    if (c == null || widget.readOnly || !c.isDirty) return;
    final done = Completer<void>();
    _inFlight = done.future;
    try {
      final snap = c.snapshot();
      final (Uint8List bytes, _) = se.encodeDocumentBinaryWithReport(snap, embedAssets: false);
      final r = await _service.save(widget.doc.id, bytes, reason: reason);
      if (r is CommandOk || (r is CommandFailure && (r.reason ?? '').contains('nothing changed'))) {
        c.markSaved(snap);
      } else if (r is CommandFailure && mounted) {
        showMessage(context, describeFailure(r));
      }
    } finally {
      _inFlight = null;
      done.complete();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused || state == AppLifecycleState.hidden || state == AppLifecycleState.inactive) {
      unawaited(_save(SketchSaveReason.autosave));
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _idle?.cancel();
    final c = _c;
    c?.removeListener(_onChanged);
    // Leaving the page saves it (S5-0 contract: the editor's close).
    if (c != null && !widget.readOnly && c.isDirty) {
      final snap = c.snapshot();
      final (bytes, _) = se.encodeDocumentBinaryWithReport(snap, embedAssets: false);
      final previous = _inFlight;
      final id = widget.doc.id;
      unawaited(() async {
        if (previous != null) await previous;
        await _service.save(id, bytes);
      }());
    }
    widget.handle.flush = null;
    c?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (!_loaded) return Center(child: CircularProgressIndicator(semanticsLabel: l.loading));
    final c = _c;
    if (c == null) {
      final text = switch (_problem) {
        _Problem.newer => l.skNeedsUpdate,
        _Problem.file => l.skFileMissing,
        _ => l.docUnreadable,
      };
      return Center(child: Padding(padding: const EdgeInsets.all(24), child: Text(text, key: const Key('sketch-unreadable'), textAlign: TextAlign.center)));
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Row(children: [
          const Icon(Icons.devices_other_outlined, size: 16),
          const SizedBox(width: 6),
          Expanded(
            child: Text(l.skThisDeviceOnly, key: const Key('sketch-local-only'), style: Theme.of(context).textTheme.labelMedium),
          ),
        ]),
      ),
      if (!widget.readOnly) SketchToolbar(key: const Key('sketch-toolbar'), controller: c),
      const Divider(height: 1),
      Expanded(
        child: IgnorePointer(
          ignoring: widget.readOnly,
          child: SketchCanvas(key: const Key('sketch-canvas'), controller: c, autofocus: !widget.readOnly),
        ),
      ),
    ]);
  }
}
