// S5-2 (ADR-0150): a sketch's page: the editor of the owner's Sketch packages
// (Apache-2.0), its drawing the SKCH file of the sketch (the catalog entry is
// a document of kind sketch). The editor holds the drawing and its undo
// history; this page saves it through the SketchService at the save
// boundaries of the S5-0 contract: a short pause after the last change, the
// app pausing, and the page being left. Never per pointer sample. Each save is
// a revision. Until binary sync (S5-4) the sketch is on this device only, and
// the page says so.
import 'dart:async';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sketch_engine/sketch_engine.dart' as se;
import 'package:sketch_flutter/sketch_flutter.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../task_actions.dart' show showMessage;
import 'document_page.dart' show formatBytes;
import 'sketch_load.dart';

/// How long after the last change the drawing is saved.
const sketchIdleSave = Duration(seconds: 2);

/// What the document's page needs of its sketch: to save what is shown now
/// (before a rename, the trash, a move).
class SketchPageHandle {
  Future<void> Function()? flush;

  /// The editor, for the exports (S5-3e); null until the sketch is open.
  SketchEditorController? controller;
}

/// Why a sketch cannot be opened.
enum _Problem { none, unreadable, newer, file }

/// What the person said to a save that would leave an image a placeholder.
enum _Lossy { unasked, accepted, declined }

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

  /// The images the store is known to hold (a save sends the others' bytes).
  Set<String> _kept = {};
  _Lossy _lossy = _Lossy.unasked;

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
        final loaded = await loadSketch(_queries, content.bytes!);
        if (!mounted) return;
        _kept = loaded.kept;
        c = SketchEditorController(document: loaded.document);
        widget.handle.controller = c;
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
      // S5-5b2 (ADR-0164): a large drawing is encoded on another isolate.
      final plan = await planSketchSaveOffUi(snap, _kept);
      if (plan.lossy && !await _mayLose(plan)) return;
      final r = await _service.save(widget.doc.id, plan.file, reason: reason, assets: plan.assets, newAssets: plan.newAssets);
      if (r is CommandOk || (r is CommandFailure && (r.reason ?? '').contains('nothing changed'))) {
        _kept = {..._kept, ...plan.assets};
        c.markSaved(snap);
      } else if (r is CommandFailure && mounted) {
        showMessage(context, describeFailure(r));
      }
    } finally {
      _inFlight = null;
      done.complete();
    }
  }

  /// Whether a save that would leave images as placeholders may go on (the
  /// contract: the host asks before it overwrites). Asked once; "Save anyway"
  /// holds for the rest of the session. Without an answer (the app leaving the
  /// front, the page being left) nothing is saved over the previous version.
  Future<bool> _mayLose(SketchSavePlan plan) async {
    if (_lossy == _Lossy.accepted) return true;
    if (_lossy == _Lossy.declined || !mounted) return false;
    // Not while the app is leaving the front: nobody is there to answer.
    final life = WidgetsBinding.instance.lifecycleState;
    if (life != null && life != AppLifecycleState.resumed) return false;
    final l = SketchLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.lossySaveTitle),
        content: Text(l.lossySaveMessage(missing: plan.missing, damaged: plan.damaged)),
        actions: [
          TextButton(key: const Key('sketch-lossy-cancel'), onPressed: () => Navigator.of(ctx).pop(false), child: Text(ctx.l10n.cancel)),
          FilledButton(key: const Key('sketch-lossy-save'), onPressed: () => Navigator.of(ctx).pop(true), child: Text(l.lossySaveConfirm)),
        ],
      ),
    );
    if (!mounted) return false;
    setState(() => _lossy = ok == true ? _Lossy.accepted : _Lossy.declined);
    return ok == true;
  }

  /// "Save anyway" from the banner, after the person declined at first.
  Future<void> _acceptLoss() async {
    setState(() => _lossy = _Lossy.accepted);
    await _save();
  }

  /// Picks an image file and puts it in the drawing; the editor checks it by
  /// its content (type, size, 25 MB and 8,192 px) and says why when it refuses.
  Future<void> _insertImage() async {
    final c = _c;
    if (c == null || widget.readOnly) return;
    PickedFile? f;
    try {
      f = await ref.read(fileGatewayProvider).pickFile(maxBytes: c.assetLimits.maxBytes);
    } on FileTooLarge {
      if (mounted) showMessage(context, context.l10n.docFileTooLarge(formatBytes(c.assetLimits.maxBytes)));
      return;
    }
    if (f == null || !mounted) return;
    c.insertImage(f.bytes, name: f.name);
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
      final kept = _kept;
      final previous = _inFlight;
      final id = widget.doc.id;
      final service = _service;
      final mayLose = _lossy == _Lossy.accepted;
      unawaited(() async {
        // S5-5b2: encoded after the page has gone (on another isolate when large).
        final plan = await planSketchSaveOffUi(snap, kept);
        // A drawing that would lose an image is not saved over the previous
        // version unless the person said so (the contract); it cannot be asked now.
        if (plan.lossy && !mayLose) return;
        if (previous != null) await previous;
        await service.save(id, plan.file, assets: plan.assets, newAssets: plan.newAssets);
      }());
    }
    widget.handle.flush = null;
    widget.handle.controller = null;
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
      // S5-4d (ADR-0161): said only while sync is off (with it on, the sketch
      // syncs with everything else).
      if (!(ref.watch(syncStatusProvider).valueOrNull?.on ?? false))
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
      if (_lossy == _Lossy.declined)
        Material(
          color: Theme.of(context).colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
            child: Row(children: [
              Expanded(child: Text(l.skNotSavedBanner, key: const Key('sketch-not-saved'), style: Theme.of(context).textTheme.labelMedium)),
              TextButton(key: const Key('sketch-lossy-banner-save'), onPressed: _acceptLoss, child: Text(SketchLocalizations.of(context).lossySaveConfirm)),
            ]),
          ),
        ),
      if (!widget.readOnly) SketchToolbar(key: const Key('sketch-toolbar'), controller: c, onInsertImage: _insertImage),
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
