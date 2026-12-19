// P05a T8 (ADR-0073; p05-plan.md §4, C5–C9): a document on its own page.
//   editor     flutter_quill behind the adapter (quill_adapter.dart); the
//              stored body is LifeFlow's format
//   saving     by itself (C7): 10 s after the last change, on leaving the
//              page, on opening another document, when the app goes to the
//              background; each save is a revision (C5); nothing is written
//              when nothing changed
//   [[         typing it (or the link button) offers the documents of the
//              shown space by title, or "Create …"; a link shows its target's
//              current title; a broken one says so when tapped (DOC-003)
//   files      "Attach a file": kept on this device, encrypted (ADR-0072);
//              shown as a picture or a file, or "on another device"; a PDF
//              opens in the PDF page (pdf_page.dart, ADR-0076)
//   under it   backlinks with their sentences, and the linked tasks, events
//              and goals; the history in the menu, with restore
//   view only  a viewer, a document in the trash, a body this app cannot
//              read: nothing is edited
//   read aloud P05b T4 (ADR-0078): the reader bar; the sentence read is
//              selected in the editor, which reads only meanwhile; leaving
//              the page stops it, the app going to the background pauses it
import '../assistant/assistant_page.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/foundation.dart' show setEquals;
import 'package:flutter/gestures.dart' show GestureRecognizer, TapGestureRecognizer;
import 'package:flutter_quill/quill_delta.dart' show Delta;
import '../widgets/readable_width.dart';

import 'package:application/application.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n.dart';
import '../messages.dart';
import '../providers.dart';
import '../workspace/workspace.dart';
import '../screens/goals_screen.dart' show openGoalPage;
import '../screens/spaces_ui.dart' show moveItemFlow, moveLabel;
import '../screens/task_page.dart' show openTaskPage;
import '../screens/shelf_screens.dart' show archiveFlow;
import '../task_actions.dart' show reportResult, showMessage;
import '../widgets/marquee_text.dart';
import '../widgets/options_menu.dart';
import 'documents_screen.dart' show moveUnderFlow, trashDocumentFlow;
import 'pdf_page.dart' show PdfPage, openPdfPage;
import '../screens/tasks_screen.dart' show showTextDialog;
import 'mind_map_page.dart' show MindMapDocumentEditor, MindMapExportFormat, MindMapPageHandle, exportMindMap;
import 'flowchart_page.dart' show FlowchartDocumentEditor, FlowchartExportFormat, FlowchartPageHandle, exportFlowchart;
import 'sketch_history_page.dart' show SketchHistoryPage;
import 'sketch_export.dart' show exportSketchFile, exportSketchPng;
import 'sketch_page.dart' show SketchDocumentEditor, SketchPageHandle;
import 'document_preview.dart';
import 'quill_adapter.dart';
import 'read_aloud.dart';
import 'reader_bar.dart';

/// WS1 (ADR-0123): a tab of the workspace on a wide window.
Future<void> openDocumentPage(BuildContext context, String id) {
  final tree = ProviderScope.containerOf(context, listen: false).read(documentTreeProvider).valueOrNull;
  return openWorkspaceTab(
      context,
      documentPageTab(id,
          title: _docTitle(tree, id) ?? '', pdf: tree?.where((d) => d.id == id).firstOrNull?.isPdf ?? false),
      fullscreenDialog: false);
}

String? _docTitle(List<DocumentNodeView>? docs, String id) => docs?.where((d) => d.id == id).firstOrNull?.title;

/// The document's tab (WS3: made again from its key); UX19: a PDF's icon
/// for a PDF document.
PageTab documentPageTab(String id, {String title = '', bool pdf = false}) => PageTab(
    key: 'doc:$id',
    title: title,
    icon: pdf ? Icons.picture_as_pdf_outlined : Icons.description_outlined,
    liveTitle: (ref) => _docTitle(ref.watch(documentTreeProvider).valueOrNull, id),
    builder: (_) => DocumentPage(documentId: id));

/// "1.2 MB", "340 KB", "12 B".
String formatBytes(int n) {
  if (n >= 1024 * 1024) return '${(n / (1024 * 1024)).toStringAsFixed(1)} MB';
  if (n >= 1024) return '${(n / 1024).toStringAsFixed(0)} KB';
  return '$n B';
}

enum SaveState { saved, saving, unsaved }

enum _PageAction { history, link, moveUnder, space, archive, trash }

class DocumentPage extends ConsumerStatefulWidget {
  const DocumentPage({super.key, required this.documentId});
  final String documentId;

  @override
  ConsumerState<DocumentPage> createState() => DocumentPageState();
}

class DocumentPageState extends ConsumerState<DocumentPage> {
  // Read once at the start: the page saves in dispose, when ref is gone.
  late final DocumentService _service;
  late final DocumentQueries _queries;
  late final AttachmentService _files;

  /// UX21: where the toggles closed on this device are kept.
  SettingsService? _settings;

  /// The toggles closed on this device, as last stored.
  Set<String> _closedStored = const {};
  final _title = TextEditingController();
  final _focus = FocusNode();
  final _scroll = ScrollController();
  late final AppLifecycleListener _life;

  DocumentView? _doc;
  bool _loaded = false;
  q.QuillController? _c;
  StreamSubscription<q.DocChange>? _changes;
  List<String> _ids = const [];
  String _baseline = '';
  String _savedTitle = '';
  int _version = 0;
  Timer? _idle;

  /// UX29 (ADR-0145): a mind map document's editor (saves itself).
  final _mindMap = MindMapPageHandle();

  /// UX30 (ADR-0146): a flowchart document's editor (saves itself).
  final _flowchart = FlowchartPageHandle();

  /// S5-2 (ADR-0150): a sketch's editor (saves itself).
  final _sketch = SketchPageHandle();

  /// S5-3b: counts the restores of a sketch, so its editor opens again on what was restored.
  int _sketchEpoch = 0;
  SaveState _state = SaveState.saved;
  Future<void>? _inFlight;
  bool _picking = false;

  /// P05b T4: the reader, while it is open; where each block starts in the
  /// editor (for the sentence shown).
  ReadAloud? _reader;
  Map<String, int> _offsets = const {};

  /// Whether the shown space may be changed (B4), as last built.
  late bool _canEdit = ref.read(canEditShownProvider);
  int _generation = 0;

  /// P06b W3: the title is open for editing under the app bar.
  bool _titleOpen = false;
  final _titleFocus = FocusNode();

  /// Opens the title under the app bar with the cursor at its end, or
  /// closes it (and saves soon).
  void _toggleTitle() {
    if (_titleOpen) {
      _titleFocus.unfocus();
      setState(() => _titleOpen = false);
      _saveSoon();
      return;
    }
    setState(() => _titleOpen = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_titleOpen) return;
      _title.selection = TextSelection.collapsed(offset: _title.text.length);
      _titleFocus.requestFocus();
    });
  }

  @override
  void initState() {
    super.initState();
    _service = ref.read(documentServiceProvider);
    _queries = ref.read(documentQueriesProvider);
    _files = ref.read(attachmentServiceProvider);
    try {
      _settings = ref.read(settingsServiceProvider);
    } on UnimplementedError {
      _settings = null;
    }
    _life = AppLifecycleListener(onInactive: _saveSoon, onHide: _hidden, onPause: _hidden);
    _title.addListener(_edited);
    _load();
  }

  /// The editor's controller (tests type through it).
  @visibleForTesting
  q.QuillController? get controller => _c;

  /// The document cannot be changed here (a viewer, the trash, unreadable).
  bool get _viewOnly {
    final d = _doc;
    return d == null || d.isTrashed || d.isUnreadable || !_canEdit;
  }

  /// Nothing is typed: view only, or while reading aloud.
  bool get _readOnly => _viewOnly || _reader != null;

  Future<void> _load() async {
    final d = await _queries.document(widget.documentId);
    if (!mounted) return;
    _changes?.cancel();
    _c?.removeListener(_checkLinkTrigger);
    _c?.dispose();
    _c = null;
    var body = d?.body ?? DocumentBody([]);
    if (d != null && !d.isUnreadable) {
      // Each link shows its target's current title (ADR-0071).
      final targets = await _queries.linkTargets(_docLinksOf(body));
      if (!mounted) return;
      body = withLinkTitles(body, (id) => targets[id]?.state == LinkState.ok ? targets[id]!.title : null);
    }
    // UX21 (ADR-0137): the toggles closed on this device open closed.
    var closed = <String>{};
    if (d != null) {
      try {
        closed = await _settings?.closedToggles(widget.documentId) ?? <String>{};
      } on Object {
        closed = <String>{}; // an unreadable setting only opens them
      }
      if (!mounted) return;
    }
    setState(() {
      _doc = d;
      _loaded = true;
      if (d == null) return;
      _version = d.version;
      _savedTitle = d.title;
      _title.removeListener(_edited);
      _title.text = d.title;
      _title.addListener(_edited);
      _closedStored = closed;
      _closed = {...closed};
      _ids = lineIdsOf(body, closed: closed);
      _baseline = body.encode();
      _state = SaveState.saved;
      // UX19: a PDF document has no text to edit (its page is the viewer).
      if (!d.isUnreadable && d.body.kind == DocumentKind.text) {
        final c = q.QuillController(
          document: quillDocumentOf(body, dark: Theme.of(context).brightness == Brightness.dark, closed: closed),
          selection: const TextSelection.collapsed(offset: 0),
          readOnly: _readOnly,
        );
        _changes = c.changes.listen((_) => _edited());
        c.addListener(_checkLinkTrigger);
        _c = c;
      }
      _generation++;
    });
  }

  static Set<String> _docLinksOf(DocumentBody body) => {
        for (final b in body.blocks)
          for (final r in b.runs)
            if (r.doc != null) r.doc!,
      };

  void _edited() {
    if (_readOnly || !_loaded) return;
    _idle?.cancel();
    _idle = Timer(documentIdleSave, _save);
    if (_state == SaveState.saved && _dirty && mounted) setState(() => _state = SaveState.unsaved);
  }

  void _saveSoon() => unawaited(_save());

  /// The app went to the background: saved, and reading paused (D6).
  void _hidden() {
    _saveSoon();
    unawaited(_reader?.pause());
  }

  // --- toggles (UX21, ADR-0137) ---------------------------------------------------

  /// The toggles closed here now (kept on this device).
  Set<String> _closed = {};

  static List<q.Line> _linesOf(q.Document doc) => [
        for (final n in doc.root.children)
          if (n is q.Line) n else if (n is q.Block) ...n.children.whereType<q.Line>(),
      ];

  static int _indentOf(q.Line l) => (l.style.attributes[q.Attribute.indent.key]?.value as int?) ?? 0;

  static bool _isToggle(q.Line l) => l.style.attributes[q.Attribute.list.key]?.value == toggleListValue;

  static bool _isFold(q.Line? l) =>
      l != null && l.children.length == 1 && l.children.first is q.Embed && (l.children.first as q.Embed).value.type == foldEmbedType;

  /// A tap on a toggle's arrow: closed, it opens; open, it closes.
  void _toggleLine(q.Line toggle) {
    final next = toggle.nextLine;
    if (_isFold(next)) {
      _openFold(next!);
    } else {
      _closeToggle(toggle);
    }
  }

  /// The lines a toggle holds (after it, with a greater indent) go into one
  /// fold embed in their place, through the controller (so undo brings them
  /// back).
  void _closeToggle(q.Line toggle) {
    final c = _c;
    if (c == null) return;
    final lines = _linesOf(c.document);
    final read = editorLinesOf(c.document.toDelta(), ids: _ids);
    final i = lines.indexOf(toggle);
    if (i < 0 || read.length != lines.length) return;
    final indent = _indentOf(toggle);
    var j = i + 1;
    while (j < lines.length && _indentOf(lines[j]) > indent) {
      j++;
    }
    if (j == i + 1) return; // nothing in it
    final held = [for (var k = i + 1; k < j; k++) ...read[k].blocks];
    final start = lines[i + 1].documentOffset;
    final end = lines[j - 1].documentOffset + lines[j - 1].length;
    _ids = [...lineIdsOfLines(read.sublist(0, i + 1)), '', ...lineIdsOfLines(read.sublist(j))];
    c.compose(_replace(start, end - start, foldDeltaOf(held, indent)), c.selection, q.ChangeSource.local);
    _storeClosed(add: read[i].blocks.firstOrNull?.id);
  }

  /// A fold embed gives its lines back (a toggle closed inside it stays so).
  void _openFold(q.Line fold) {
    final c = _c;
    if (c == null || !_isFold(fold)) return;
    final held = foldedBlocksOf((fold.children.first as q.Embed).value.data) ?? const <DocBlock>[];
    final lines = _linesOf(c.document);
    final k = lines.indexOf(fold);
    final read = editorLinesOf(c.document.toDelta(), ids: _ids);
    if (k < 0 || read.length != lines.length) return;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final toggleId = k > 0 ? read[k - 1].blocks.firstOrNull?.id : null;
    _ids = [
      ...lineIdsOfLines(read.sublist(0, k)),
      ...blocksLineIdsOf(held, closed: _closed),
      ...lineIdsOfLines(read.sublist(k + 1)),
    ];
    c.compose(_replace(fold.documentOffset, fold.length, blocksDeltaOf(held, dark: dark, closed: _closed)), c.selection,
        q.ChangeSource.local);
    _storeClosed(remove: toggleId);
  }

  /// The change that puts [lines] in place of [length] characters at [at].
  static Delta _replace(int at, int length, Delta lines) {
    final d = Delta()..retain(at);
    for (final op in lines.toList()) {
      d.push(op);
    }
    return d..delete(length);
  }

  /// Every toggle opened (before reading aloud, which follows the text).
  void _openAll() {
    final c = _c;
    if (c == null) return;
    for (var n = 0; n < 1000; n++) {
      final fold = _linesOf(c.document).where(_isFold).firstOrNull;
      if (fold == null) return;
      _openFold(fold);
    }
  }

  /// Which toggles are closed, from the editor (whatever undo did) and the
  /// ones closed inside a closed one; kept on this device when it changed.
  /// Also on leaving and before a save ([rebuild] false while leaving).
  void _storeClosed({String? add, String? remove, bool rebuild = true}) {
    final c = _c;
    if (c == null) return;
    final read = editorLinesOf(c.document.toDelta(), ids: _ids);
    // The ids read now are the ids saved later (a new line keeps its own).
    _ids = lineIdsOfLines(read);
    final known = {..._closed, if (add != null) add}..remove(remove);
    final now = <String>{
      for (var k = 0; k + 1 < read.length; k++)
        if (read[k].blocks.length == 1 && read[k].blocks.first.toggle && read[k + 1].fold) read[k].blocks.first.id,
      for (final l in read)
        if (l.fold)
          for (final b in l.blocks)
            if (b.toggle && known.contains(b.id)) b.id,
    };
    _closed = now;
    if (!setEquals(now, _closedStored)) {
      _closedStored = now;
      unawaited(_settings?.setClosedToggles(widget.documentId, now));
    }
    if (rebuild && mounted) setState(() {});
  }

  /// The toolbar's toggle: the chosen lines become a toggle (the first) and
  /// what it holds (the others, one step in); on a toggle, it is a line again
  /// and what it held comes out one step.
  void _makeToggle() {
    final c = _c;
    if (c == null || _readOnly) return;
    final from = c.selection.start, to = c.selection.end;
    final chosen = [
      for (final l in _linesOf(c.document))
        if (l.documentOffset <= to && l.documentOffset + l.length > from && !_isFold(l)) (at: l.documentOffset, indent: _indentOf(l)),
    ];
    if (chosen.isEmpty) return;
    final firstLine = _linesOf(c.document).firstWhere((l) => l.documentOffset == chosen.first.at);
    if (_isToggle(firstLine)) return _untoggle(firstLine);
    final first = chosen.first;
    for (final a in <q.Attribute>[q.Attribute.header, q.Attribute.blockQuote, q.Attribute.codeBlock]) {
      c.formatText(first.at, 0, q.Attribute.clone(a, null));
    }
    c.formatText(first.at, 0, q.Attribute.clone(q.Attribute.list, toggleListValue));
    final rest = chosen.skip(1).toList();
    if (rest.isEmpty) return;
    final shift = first.indent + 1 - rest.map((r) => r.indent).reduce(math.min);
    if (shift <= 0) return;
    for (final r in rest) {
      c.formatText(r.at, 0, q.Attribute.getIndentLevel((r.indent + shift).clamp(0, maxBlockIndent)));
    }
  }

  void _untoggle(q.Line toggle) {
    final c = _c;
    if (c == null) return;
    final at = toggle.documentOffset;
    if (_isFold(toggle.nextLine)) _openFold(toggle.nextLine!);
    final lines = _linesOf(c.document);
    final i = lines.indexWhere((l) => l.documentOffset == at);
    if (i < 0) return;
    final indent = _indentOf(lines[i]);
    final held = [
      for (var j = i + 1; j < lines.length && _indentOf(lines[j]) > indent; j++) (at: lines[j].documentOffset, indent: _indentOf(lines[j])),
    ];
    c.formatText(at, 0, q.Attribute.clone(q.Attribute.list, null));
    for (final h in held) {
      c.formatText(h.at, 0, h.indent - 1 <= 0 ? q.Attribute.clone(q.Attribute.indent, null) : q.Attribute.getIndentLevel(h.indent - 1));
    }
  }

  /// The arrow before a toggle's line.
  Widget? _leading(q.Node node, q.LeadingConfig config) {
    if (node is! q.Line || !_isToggle(node)) return null;
    final l = context.l10n;
    final closed = _isFold(node.nextLine);
    return Semantics(
      button: true,
      label: closed ? l.docToggleOpen : l.docToggleClose,
      child: InkWell(
        key: ValueKey(closed ? 'doc-toggle-closed' : 'doc-toggle-open'),
        customBorder: const CircleBorder(),
        onTap: () => _toggleLine(node),
        child: SizedBox(
          width: config.width ?? 28,
          child: Icon(closed ? Icons.arrow_right : Icons.arrow_drop_down, size: 24),
        ),
      ),
    );
  }

  // --- read aloud (P05b T4) ------------------------------------------------------

  Future<void> _openReader() async {
    // UX21: what is read is shown: every toggle opened first.
    _openAll();
    await _save();
    final c = _c;
    if (c == null || !mounted) return;
    final body = bodyOf(c.document.toDelta(), ids: _ids);
    final r = ReadAloud(ref.read(ttsPortProvider), ref.read(settingsServiceProvider));
    r.addListener(_readerChanged);
    setState(() {
      _reader = r;
      _offsets = blockOffsetsOf(body);
    });
    await r.load(body);
  }

  /// Shows the sentence being read: selected in the editor, scrolled to.
  void _readerChanged() {
    final r = _reader, c = _c;
    if (r == null || c == null || !mounted) return;
    setState(() {});
    final s = r.current;
    final at = s == null ? null : _offsets[s.blockId];
    if (r.state == ReadState.stopped || at == null) return;
    c.updateSelection(TextSelection(baseOffset: at + s!.start, extentOffset: at + s.end), q.ChangeSource.local);
    if (!_focus.hasFocus) _focus.requestFocus();
  }

  /// The sentence shown while reading (tests read it).
  @visibleForTesting
  ReadAloud? get reader => _reader;

  void _closeReader() {
    final r = _reader;
    if (r == null) return;
    r.removeListener(_readerChanged);
    unawaited(r.stop());
    r.dispose();
    setState(() => _reader = null);
    final c = _c;
    if (c != null) c.updateSelection(TextSelection.collapsed(offset: c.selection.baseOffset), q.ChangeSource.local);
  }

  bool get _dirty {
    final c = _c;
    if (c == null) return false;
    return _titleNow != _savedTitle || bodyOf(c.document.toDelta(), ids: _ids).encode() != _baseline;
  }

  String get _titleNow {
    final t = _title.text.trim();
    return t.isEmpty ? _savedTitle : t;
  }

  /// Saves what is shown if it changed (C7). One save at a time.
  Future<void> _save() async {
    _idle?.cancel();
    while (_inFlight != null) {
      await _inFlight;
    }
    final c = _c;
    if (c == null) {
      // UX29: a mind map (UX30: a flowchart) saves what it shows.
      await _flushEditors();
      return;
    }
    // UX21: what is closed now (undo may have opened one) is kept first.
    _storeClosed(rebuild: false);
    if (_readOnly) return;
    // UX21: read once: the ids of what is saved are the ids kept after.
    final lines = editorLinesOf(c.document.toDelta(), ids: _ids);
    final body = bodyOfLines(lines);
    final title = _titleNow;
    if (title == _savedTitle && body.encode() == _baseline) {
      if (mounted && _state != SaveState.saved) setState(() => _state = SaveState.saved);
      return;
    }
    final done = Completer<void>();
    _inFlight = done.future;
    if (mounted) setState(() => _state = SaveState.saving);
    try {
      // Changed elsewhere meanwhile (a sync): both saves stay in the history.
      final stored = await _queries.document(widget.documentId);
      final elsewhere = stored != null && stored.version != _version;
      final r = await _service.save(widget.documentId, title: title, body: body);
      if (r is CommandOk) {
        _baseline = body.encode();
        _savedTitle = title;
        // UX21: by the editor's lines (a closed toggle is one line).
        _ids = lineIdsOfLines(lines);
        _version = r.newVersion.value;
        if (mounted) {
          setState(() => _state = _dirty ? SaveState.unsaved : SaveState.saved);
          if (elsewhere) {
            showMessage(context, context.l10n.docChangedElsewhere,
                action: SnackBarAction(label: context.l10n.docOpenAgain, onPressed: _load));
          }
        }
      } else if (r is CommandFailure && mounted) {
        setState(() => _state = SaveState.unsaved);
        showMessage(context, describeFailure(r));
      }
    } finally {
      _inFlight = null;
      done.complete();
    }
  }

  @override
  void dispose() {
    _idle?.cancel();
    _life.dispose();
    // Leaving the page stops the reading (D6).
    _reader?.removeListener(_readerChanged);
    _reader?.dispose();
    // Leaving the page saves it (C7); the service is kept, the page is gone.
    final c = _c;
    // UX21: and keeps which toggles are closed (undo may have opened one).
    if (c != null && _loaded) _storeClosed(rebuild: false);
    if (c != null && !_readOnly && _loaded) {
      final body = bodyOf(c.document.toDelta(), ids: _ids);
      final title = _titleNow;
      if (title != _savedTitle || body.encode() != _baseline) {
        final previous = _inFlight;
        unawaited(() async {
          if (previous != null) await previous;
          await _service.save(widget.documentId, title: title, body: body);
        }());
      }
    }
    _changes?.cancel();
    c?.removeListener(_checkLinkTrigger);
    c?.dispose();
    _title.dispose();
    _titleFocus.dispose();
    _focus.dispose();
    _scroll.dispose();
    super.dispose();
  }

  // --- [[ links ---------------------------------------------------------------

  void _checkLinkTrigger() {
    final c = _c;
    if (_picking || c == null || _readOnly) return;
    final sel = c.selection;
    if (!sel.isCollapsed) return;
    final off = sel.baseOffset;
    final text = c.document.toPlainText();
    if (off < 2 || off > text.length || text.substring(off - 2, off) != '[[') return;
    _picking = true;
    WidgetsBinding.instance.addPostFrameCallback((_) => _pickLink(off - 2, 2));
  }

  /// Offers a document to link at [at], replacing [replace] characters.
  Future<void> _pickLink(int at, int replace) async {
    _picking = true;
    final picked = await showDialog<({String id, String title})>(
      context: context,
      builder: (_) => DocumentLinkPicker(excludeId: widget.documentId),
    );
    _picking = false;
    final c = _c;
    if (picked == null || c == null || !mounted) return;
    final title = picked.title;
    c.replaceText(at, replace, title, TextSelection.collapsed(offset: at + title.length));
    c.formatText(at, title.length, q.LinkAttribute('$docLinkScheme${picked.id}'));
  }

  /// UX22: a tap on a `[[…]]` link (not a web link) is the preview's.
  GestureRecognizer? _docLinkTap(q.Attribute attribute, q.Leaf leaf) {
    final v = attribute.value;
    if (attribute.key != q.Attribute.link.key || v is! String || !v.startsWith(docLinkScheme)) return null;
    return TapGestureRecognizer()..onTap = () => unawaited(_openLinkFromTap(v));
  }

  /// No caret and no keyboard: the person is reading the link. The editor's
  /// own tap (on Android, after this one) takes the focus back, and the
  /// preview closing would give it back too: it is let go once more then.
  Future<void> _openLinkFromTap(String url) async {
    _focus.unfocus();
    await _openLink(url);
    if (mounted) _focus.unfocus();
  }

  /// What a tap on a link does (tests call it; Quill calls [_openLink]).
  @visibleForTesting
  Future<void> openLinkForTest(String url) => _openLink(url);

  Future<void> _openLink(String url) async {
    final l = context.l10n;
    if (!url.startsWith(docLinkScheme)) {
      await Clipboard.setData(ClipboardData(text: url));
      if (mounted) showMessage(context, l.docLinkCopied(url));
      return;
    }
    final id = url.substring(docLinkScheme.length);
    final t = (await _queries.linkTargets([id]))[id];
    if (!mounted) return;
    switch (t?.state) {
      case LinkState.ok:
        // P06e (ADR-0100): a preview first; the person opens it or reads on here.
        final target = await _queries.document(id);
        if (!mounted) return;
        if (target == null) return showMessage(context, l.docLinkMissing);
        final open = await showDocumentPreview(context,
            title: t!.title ?? target.title,
            body: target.body,
            note: target.isUnreadable ? l.docUnreadable : null,
            // UX20 (ADR-0136): a sheet or a popup, as chosen on this device.
            style: ref.read(linkPreviewStyleProvider));
        if (open != true || !mounted) return;
        await _save(); // switching documents saves this one (C7)
        if (mounted) await openDocumentPage(context, id);
      case LinkState.inTrash:
        showMessage(context, l.docLinkInTrash(t!.title ?? ''));
      case LinkState.missing || null:
        showMessage(context, l.docLinkMissing);
    }
  }

  // --- files --------------------------------------------------------------------

  Future<void> _attach() async {
    final l = context.l10n;
    final c = _c;
    if (c == null) return;
    PickedFile? f;
    try {
      f = await ref.read(fileGatewayProvider).pickFile(maxBytes: maxAttachmentBytes);
    } on FileTooLarge {
      if (mounted) showMessage(context, l.docFileTooLarge(formatBytes(maxAttachmentBytes)));
      return;
    }
    if (f == null || !mounted) return;
    final added = await _files.add(f.bytes, name: f.name, mime: f.mime);
    if (!mounted) return;
    final ref0 = added.ref;
    if (ref0 == null) {
      return showMessage(
          context, added.problem == AttachmentProblem.tooLarge ? l.docFileTooLarge(formatBytes(maxAttachmentBytes)) : l.docFileNotKept);
    }
    var i = c.selection.baseOffset < 0 ? c.document.length - 1 : c.selection.baseOffset;
    // A file is a block of its own: on a new line after any text before it.
    final text = c.document.toPlainText();
    if (i > 0 && i <= text.length && text[i - 1] != '\n') {
      c.replaceText(i, 0, '\n', null);
      i++;
    }
    c.replaceText(i, 0, q.BlockEmbed(attachmentEmbedType, jsonEncode(ref0.toJson())), null);
    c.replaceText(i + 1, 0, '\n', TextSelection.collapsed(offset: i + 2));
  }

  // --- the page -----------------------------------------------------------------

  /// Archives the document (what was typed is saved first).
  Future<bool> _archive(DocumentView d) async {
    await _save();
    if (!mounted) return false;
    return archiveFlow(context, ref, ShelfKind.document, d.id, d.title);
  }

  Future<void> _act(_PageAction a) async {
    final d = _doc;
    if (d == null) return;
    await _save();
    if (!mounted) return;
    switch (a) {
      case _PageAction.history:
        // S5-3b: a sketch's history is its own (the entry's revisions hold no drawing).
        final sketch = d.body.kind == DocumentKind.sketch;
        final restored = await Navigator.of(context).push<bool>(MaterialPageRoute(
            builder: (_) => sketch
                ? SketchHistoryPage(sketchId: d.id, canRestore: !_readOnly && !d.isTrashed)
                : DocumentHistoryPage(documentId: d.id, canRestore: !_readOnly)));
        if (restored == true) {
          if (sketch) setState(() => _sketchEpoch++);
          await _load();
        }
      case _PageAction.link:
        final item = await showDialog<({DocumentItemType type, String id})>(context: context, builder: (_) => const ItemLinkPicker());
        if (item == null || !mounted) return;
        await reportResult(context, _service.link(d.id, item.type, item.id));
      case _PageAction.moveUnder:
        await moveUnderFlow(context, ref,
            DocumentNodeView(id: d.id, title: d.title, parentId: d.parentId, orderKey: ''));
      case _PageAction.space:
        await moveItemFlow(context, ref, kind: 'document', id: d.id);
        if (mounted) await _load();
      case _PageAction.archive:
        if (await _archive(d) && mounted) Navigator.of(context).pop();
      case _PageAction.trash:
        if (await trashDocumentFlow(context, ref, d.id, d.title) && mounted) Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final d = _doc;
    final canEdit = _canEdit = ref.watch(canEditShownProvider);
    // UX20: read early, so the first link tapped uses the stored choice.
    ref.watch(linkPreviewStyleProvider);
    final c = _c;
    if (c != null && c.readOnly != _readOnly) c.readOnly = _readOnly;
    if (_readOnly && _titleOpen) _titleOpen = false;
    // UX19 (ADR-0135): a PDF document opens on its pages.
    if (d != null && !d.isUnreadable && d.body.pdfFile != null) return _pdfPage(context, d, d.body.pdfFile!, canEdit);
    // UX29 (ADR-0145): a mind map document opens in the mind map editor.
    if (d != null && !d.isUnreadable && d.body.kind == DocumentKind.mindmap) return _mindMapPage(context, d, canEdit);
    // UX30 (ADR-0146): a flowchart document opens in the flowchart editor.
    if (d != null && !d.isUnreadable && d.body.kind == DocumentKind.flowchart) return _flowchartPage(context, d, canEdit);
    // S5-2 (ADR-0150): a sketch opens in the sketch editor.
    if (d != null && !d.isUnreadable && d.body.kind == DocumentKind.sketch) return _sketchPage(context, d, canEdit);
    return Scaffold(
      appBar: AppBar(
        // P06b W3 (owner UI 2): the title fills the app bar and slides when
        // it is too long; the button beside it opens it for editing below.
        titleSpacing: 0,
        title: d == null
            ? Text(l.navDocuments)
            : Row(children: [
                Expanded(
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _title,
                    builder: (_, v, __) => MarqueeText(v.text.trim().isEmpty ? l.docUntitled : v.text, key: const Key('doc-app-title')),
                  ),
                ),
                if (!_readOnly)
                  IconButton(
                    key: const Key('doc-title-edit'),
                    tooltip: _titleOpen ? l.docTitleDone : l.docTitleEdit,
                    icon: Icon(_titleOpen ? Icons.expand_less : Icons.expand_more),
                    onPressed: _toggleTitle,
                  ),
              ]),
        actions: [
          if (d != null) _SaveStateIcon(doc: d, state: _state, readOnly: _viewOnly),
          // P06 T7: ask the assistant about this document.
          if (d != null && ref.watch(aiAssistantProvider) != null)
            IconButton(
              key: const Key('doc-ask-assistant'),
              tooltip: l.aiAskAssistant,
              icon: const Icon(Icons.auto_awesome),
              onPressed: () => showAskAssistant(context, RecordRef('document', widget.documentId)),
            ),
          // P06b W2: Search first, then the page's own entries.
          OptionsMenu(
            key: const Key('doc-page-menu'),
            tooltip: d == null ? null : l.actionsForTitle(d.title),
            options: [
              if (d != null) ...[
                // P06b W3: read aloud and the links moved here from the bar
                // and from under the text.
                if (!d.isUnreadable && c != null)
                  MenuOption(
                    key: const Key('doc-read-aloud'),
                    label: _reader == null ? l.docReadAloud : l.docStopReading,
                    icon: Icons.record_voice_over_outlined,
                    onSelected: _reader == null ? _openReader : _closeReader,
                  ),
                ..._documentOptions(d, canEdit),
              ],
            ],
          ),
        ],
      ),
      // WS4: the toolbar spans the pane; the editor keeps its text at a
      // reading width itself (maxContentWidth).
      body: !_loaded
          ? Center(child: CircularProgressIndicator(semanticsLabel: l.loading))
          : d == null
              ? Center(child: Text(l.docGone, key: const Key('doc-gone')))
              : PopScope(
                  onPopInvokedWithResult: (_, __) => _saveSoon(),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    if (d.isTrashed) _Banner(key: const Key('doc-in-trash'), text: l.docInTrash, action: canEdit ? _restoreAction() : null),
                    if (d.isUnreadable) _Banner(key: const Key('doc-unreadable'), text: l.docUnreadable),
                    if (_titleOpen)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                        child: TextField(
                          key: const Key('doc-title'),
                          controller: _title,
                          focusNode: _titleFocus,
                          readOnly: _readOnly,
                          maxLength: maxDocumentTitleLength,
                          maxLines: null,
                          textInputAction: TextInputAction.done,
                          style: Theme.of(context).textTheme.titleLarge,
                          decoration: InputDecoration(hintText: l.docTitleLabel, counterText: ''),
                          onSubmitted: (_) => _toggleTitle(),
                        ),
                      ),
                    if (!_readOnly && c != null)
                      _Toolbar(
                          controller: c,
                          onLink: () => _pickLink(c.selection.baseOffset, 0),
                          onAttach: _attach,
                          onToggle: _makeToggle),
                    const Divider(height: 1),
                    Expanded(
                      child: c == null
                          ? const SizedBox.shrink()
                          : q.QuillEditor(
                              key: ValueKey('doc-editor-$_generation'),
                              controller: c,
                              focusNode: _focus,
                              scrollController: _scroll,
                              config: q.QuillEditorConfig(
                                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                                maxContentWidth: readingWidth,
                                placeholder: l.docPlaceholder,
                                onLaunchUrl: _openLink,
                                // UX22: a plain tap on a [[link]] opens its
                                // preview (Quill only opens links while
                                // editing on Ctrl+click or a long press).
                                customRecognizerBuilder: _docLinkTap,
                                embedBuilders: [AttachmentEmbedBuilder(_files), FoldEmbedBuilder(onOpen: _openFold)],
                                // UX21 (ADR-0137): a toggle's arrow; what it
                                // holds starts under its text.
                                // ignore: experimental_member_use (the spike: only the arrow depends on it)
                                customLeadingBlockBuilder: _leading,
                                customStyles: q.DefaultStyles(
                                  link: TextStyle(
                                      color: Theme.of(context).colorScheme.primary,
                                      fontWeight: FontWeight.w600,
                                      decoration: TextDecoration.none),
                                  lists: q.DefaultStyles.getInstance(context).lists?.copyWith(indentWidthBuilder: toggleIndentWidth),
                                ),
                              ),
                            ),
                    ),
                    if (_reader case final r?) ReaderBar(reader: r, onClose: _closeReader),
                  ]),
                ),
    );
  }

  /// The menu entries of any document: its links, history, place, archive
  /// and trash.
  List<MenuOption> _documentOptions(DocumentView d, bool canEdit) {
    final l = context.l10n;
    // S5-5a (ADR-0162): a sketch takes links as any document; it never moves
    // into a space (ADR-0157), so it is not offered.
    final sketch = d.body.kind == DocumentKind.sketch;
    return [
      MenuOption(
          key: const Key('doc-links'),
          label: l.docLinksMenu,
          icon: Icons.link,
          onSelected: () => showLinksSheet(context, d, canEdit: canEdit && !d.isTrashed),
        ),
      MenuOption(label: l.docHistory, onSelected: () => _act(_PageAction.history)),
      if (canEdit && !d.isTrashed) ...[
        MenuOption(label: l.docLinkItem, onSelected: () => _act(_PageAction.link)),
        MenuOption(key: const Key('doc-move-under'), label: l.docMoveUnder, onSelected: () => _act(_PageAction.moveUnder)),
        if (!sketch) if (moveLabel(context, ref) case final m?) MenuOption(label: m, onSelected: () => _act(_PageAction.space)),
        MenuOption(label: l.shelfArchive, onSelected: () => _act(_PageAction.archive)),
        MenuOption(key: const Key('doc-trash'), label: l.moveToTrash, onSelected: () => _act(_PageAction.trash)),
      ],
    ];
  }

  /// UX19 (ADR-0135): a PDF document's page: the viewer, with the
  /// document's title and menu (a new title is asked for in a dialog).
  Widget _pdfPage(BuildContext context, DocumentView d, AttachmentRef pdf, bool canEdit) {
    final l = context.l10n;
    return PdfPage(
      key: ValueKey('doc-pdf-${pdf.hash}'),
      file: pdf,
      files: _files,
      title: MarqueeText(d.title, key: const Key('doc-app-title')),
      banner: d.isTrashed ? _Banner(key: const Key('doc-in-trash'), text: l.docInTrash, action: canEdit ? _restoreAction() : null) : null,
      actions: [
        OptionsMenu(
          key: const Key('doc-page-menu'),
          tooltip: l.actionsForTitle(d.title),
          options: [
            if (canEdit && !d.isTrashed)
              MenuOption(key: const Key('doc-rename'), label: l.ovRename, icon: Icons.edit_outlined, onSelected: _renamePdf),
            ..._documentOptions(d, canEdit),
          ],
        ),
      ],
    );
  }

  /// UX29 (ADR-0145): a mind map document's page: the editor, with the
  /// document's title, its menu and the exports.
  Widget _mindMapPage(BuildContext context, DocumentView d, bool canEdit) {
    final l = context.l10n;
    return _editorPage(
      context,
      d,
      canEdit,
      exports: [
        for (final (f, label, icon) in [
          (MindMapExportFormat.png, l.mmExportPng, Icons.image_outlined),
          (MindMapExportFormat.pdf, l.mmExportPdf, Icons.picture_as_pdf_outlined),
          (MindMapExportFormat.svg, l.mmExportSvg, Icons.polyline_outlined),
          (MindMapExportFormat.opml, l.mmExportOpml, Icons.account_tree_outlined),
          (MindMapExportFormat.markdown, l.mmExportMarkdown, Icons.notes),
        ])
          MenuOption(
            key: ValueKey('mm-export-${f.name}'),
            label: label,
            icon: icon,
            onSelected: () {
              final now = _mindMap.controller;
              if (now != null) exportMindMap(context, ref, now, f, d.title);
            },
          ),
      ],
      editor: MindMapDocumentEditor(key: ValueKey('mindmap-${d.id}'), doc: d, readOnly: _viewOnly, handle: _mindMap),
    );
  }

  /// UX30 (ADR-0146): a flowchart document's page, as a mind map's.
  Widget _flowchartPage(BuildContext context, DocumentView d, bool canEdit) {
    final l = context.l10n;
    return _editorPage(
      context,
      d,
      canEdit,
      exports: [
        for (final (f, label, icon) in [
          (FlowchartExportFormat.png, l.fcExportPng, Icons.image_outlined),
          (FlowchartExportFormat.json, l.fcExportJson, Icons.data_object),
        ])
          MenuOption(
            key: ValueKey('fc-export-${f.name}'),
            label: label,
            icon: icon,
            onSelected: () {
              final now = _flowchart.controller;
              if (now != null) exportFlowchart(context, ref, now, f, d.title);
            },
          ),
      ],
      editor: FlowchartDocumentEditor(key: ValueKey('flowchart-${d.id}'), doc: d, readOnly: _viewOnly, handle: _flowchart),
    );
  }

  /// S5-2 (ADR-0150): a sketch's page: the editor, with the document's title and menu.
  Widget _sketchPage(BuildContext context, DocumentView d, bool canEdit) => _editorPage(
        context,
        d,
        canEdit,
        exports: [
          MenuOption(
            key: const ValueKey('sk-export-png'),
            label: context.l10n.skExportPng,
            icon: Icons.image_outlined,
            onSelected: () {
              final now = _sketch.controller;
              if (now != null) exportSketchPng(context, ref, now, d.title);
            },
          ),
          MenuOption(
            key: const ValueKey('sk-export-skch'),
            label: context.l10n.skExportSkch,
            icon: Icons.draw_outlined,
            onSelected: () {
              final now = _sketch.controller;
              if (now != null) exportSketchFile(context, ref, now, d.title);
            },
          ),
        ],
        editor: SketchDocumentEditor(key: ValueKey('sketch-${d.id}-$_sketchEpoch'), doc: d, readOnly: _viewOnly || d.isTrashed, handle: _sketch),
      );

  /// The page of a document shown in an engine's editor (UX29, UX30): the
  /// editor, with the document's title, its menu and the [exports].
  Widget _editorPage(BuildContext context, DocumentView d, bool canEdit, {required List<MenuOption> exports, required Widget editor}) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: MarqueeText(d.title, key: const Key('doc-app-title')),
        actions: [
          OptionsMenu(
            key: const Key('doc-page-menu'),
            tooltip: l.actionsForTitle(d.title),
            options: [
              if (canEdit && !d.isTrashed)
                MenuOption(key: const Key('doc-rename'), label: l.ovRename, icon: Icons.edit_outlined, onSelected: _renamePdf),
              ...exports,
              ..._documentOptions(d, canEdit),
            ],
          ),
        ],
      ),
      body: PopScope(
        onPopInvokedWithResult: (_, __) => _saveSoon(),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (d.isTrashed) _Banner(key: const Key('doc-in-trash'), text: l.docInTrash, action: canEdit ? _restoreAction() : null),
          Expanded(child: editor),
        ]),
      ),
    );
  }

  /// Saves what an engine's editor shows (UX29, UX30); only one is open.
  Future<void> _flushEditors() async {
    await _mindMap.flush?.call();
    await _flowchart.flush?.call();
    await _sketch.flush?.call();
  }

  Future<void> _renamePdf() async {
    final d = _doc;
    if (d == null) return;
    final l = context.l10n;
    final t = await showTextDialog(context, title: l.ovRename, initial: d.title, confirmLabel: l.ovRename);
    if (t == null || t == d.title || !mounted) return;
    // UX29: a mind map's (UX30: a flowchart's) changes first, so the new
    // title keeps them.
    await _flushEditors();
    if (!mounted) return;
    final r = await reportResult(context, _service.rename(widget.documentId, t));
    if (r is CommandOk && mounted) await _load();
  }

  Widget _restoreAction() => TextButton(
        key: const Key('doc-restore'),
        onPressed: () async {
          await reportResult(context, _service.restore(widget.documentId));
          ref.invalidate(trashedDocumentsProvider);
          await _load();
        },
        child: Text(context.l10n.restore),
      );
}

class _Banner extends StatelessWidget {
  const _Banner({super.key, required this.text, this.action});
  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) => MaterialBanner(
        content: Text(text),
        actions: [action ?? const SizedBox.shrink()],
      );
}

/// P06b W3 (owner UI 2): the save state as an icon in the app bar, the
/// words in its tooltip (and said on a tap, for touch): saved, saving, not
/// saved yet, or view only; in a shared space also who changed it last.
class _SaveStateIcon extends ConsumerWidget {
  const _SaveStateIcon({required this.doc, required this.state, required this.readOnly});
  final DocumentView doc;
  final SaveState state;
  final bool readOnly;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final space = ref.watch(shownSharedSpaceProvider);
    final parts = <String>[
      if (readOnly && !doc.isTrashed && !doc.isUnreadable) l.docViewOnly,
      if (!readOnly)
        switch (state) {
          SaveState.saved => l.docSaved,
          SaveState.saving => l.docSaving,
          SaveState.unsaved => l.docUnsaved,
        },
    ];
    if (space != null && doc.changedBy != null) {
      final names = ref.watch(memberNamesProvider(space.id)).valueOrNull ?? const <String, String>{};
      final at = doc.updatedAt.utc.toLocal();
      final ml = MaterialLocalizations.of(context);
      parts.add(l.spChangedBy(names[doc.changedBy] ?? l.spSomeone,
          '${ml.formatShortDate(at)} ${ml.formatTimeOfDay(TimeOfDay.fromDateTime(at))}'));
    }
    if (parts.isEmpty) return const SizedBox.shrink();
    final text = parts.join(' · ');
    final icon = readOnly
        ? Icons.visibility_outlined
        : switch (state) {
            SaveState.saved => Icons.cloud_done_outlined,
            SaveState.saving => Icons.cloud_upload_outlined,
            SaveState.unsaved => Icons.edit_note,
          };
    return IconButton(
      key: const Key('doc-status'),
      tooltip: text,
      icon: Icon(icon, key: ValueKey('doc-status-${readOnly ? 'view' : state.name}')),
      onPressed: () => showMessage(context, text),
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.controller, required this.onLink, required this.onAttach, required this.onToggle});
  final q.QuillController controller;

  /// UX21: the chosen lines as a toggle (or a toggle a line again).
  final VoidCallback onToggle;
  final VoidCallback onLink;
  final VoidCallback onAttach;

  void _block(q.Attribute a) {
    for (final off in <q.Attribute>[q.Attribute.header, q.Attribute.list, q.Attribute.blockQuote, q.Attribute.codeBlock]) {
      if (off.key != a.key) controller.formatSelection(q.Attribute.clone(off, null));
    }
    controller.formatSelection(a);
  }

  void _paragraph() {
    for (final off in <q.Attribute>[q.Attribute.header, q.Attribute.list, q.Attribute.blockQuote, q.Attribute.codeBlock, q.Attribute.indent]) {
      controller.formatSelection(q.Attribute.clone(off, null));
    }
  }

  void _toggle(q.Attribute a) {
    final on = controller.getSelectionStyle().attributes.containsKey(a.key);
    controller.formatSelection(on ? q.Attribute.clone(a, null) : a);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    Widget b(String key, String tip, IconData icon, VoidCallback f) =>
        IconButton(key: Key('doc-tool-$key'), tooltip: tip, icon: Icon(icon), onPressed: f, visualDensity: VisualDensity.compact);
    return SingleChildScrollView(
      key: const Key('doc-toolbar'),
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(children: [
        b('paragraph', l.docToolParagraph, Icons.notes, _paragraph),
        b('h1', l.docToolHeading1, Icons.looks_one_outlined, () => _block(q.Attribute.h1)),
        b('h2', l.docToolHeading2, Icons.looks_two_outlined, () => _block(q.Attribute.h2)),
        b('h3', l.docToolHeading3, Icons.looks_3_outlined, () => _block(q.Attribute.h3)),
        b('bullet', l.docToolBullet, Icons.format_list_bulleted, () => _block(q.Attribute.ul)),
        b('numbered', l.docToolNumbered, Icons.format_list_numbered, () => _block(q.Attribute.ol)),
        b('todo', l.docToolTodo, Icons.check_box_outlined, () => _block(q.Attribute.unchecked)),
        b('quote', l.docToolQuote, Icons.format_quote, () => _block(q.Attribute.blockQuote)),
        b('code', l.docToolCode, Icons.code, () => _block(q.Attribute.codeBlock)),
        b('indent', l.docToolIndent, Icons.format_indent_increase, () => controller.indentSelection(true)),
        b('outdent', l.docToolOutdent, Icons.format_indent_decrease, () => controller.indentSelection(false)),
        b('toggle', l.docToolToggle, Icons.arrow_drop_down_circle_outlined, onToggle),
        const SizedBox(width: 8),
        b('bold', l.docToolBold, Icons.format_bold, () => _toggle(q.Attribute.bold)),
        b('italic', l.docToolItalic, Icons.format_italic, () => _toggle(q.Attribute.italic)),
        b('underline', l.docToolUnderline, Icons.format_underlined, () => _toggle(q.Attribute.underline)),
        b('strike', l.docToolStrike, Icons.format_strikethrough, () => _toggle(q.Attribute.strikeThrough)),
        b('inline-code', l.docToolInlineCode, Icons.data_object, () => _toggle(q.Attribute.inlineCode)),
        // P06e (ADR-0100): the colour of the text and a highlight behind it.
        _ColourMenu<TextColor>(
          key: const Key('doc-tool-color'),
          tooltip: l.docToolColor,
          icon: Icons.format_color_text,
          noneLabel: l.docColorNone,
          values: TextColor.values,
          nameOf: (c) => colourName(l, c.name),
          swatchOf: (c, dark) => Color(int.parse('FF${textColorHex(c, dark: dark).substring(1)}', radix: 16)),
          onPick: (c, dark) => controller.formatSelection(c == null
              ? q.Attribute.clone(q.Attribute.color, null)
              : q.ColorAttribute(textColorHex(c, dark: dark))),
        ),
        _ColourMenu<Highlight>(
          key: const Key('doc-tool-highlight'),
          tooltip: l.docToolHighlight,
          icon: Icons.format_color_fill,
          noneLabel: l.docHighlightNone,
          values: Highlight.values,
          nameOf: (h) => colourName(l, h.name),
          swatchOf: (h, dark) => Color(int.parse('FF${highlightHex(h, dark: dark).substring(1)}', radix: 16)),
          onPick: (h, dark) => controller.formatSelection(h == null
              ? q.Attribute.clone(q.Attribute.background, null)
              : q.BackgroundAttribute(highlightHex(h, dark: dark))),
        ),
        const SizedBox(width: 8),
        b('link', l.docToolLink, Icons.link, onLink),
        b('attach', l.docAttach, Icons.attach_file, onAttach),
        b('undo', l.docToolUndo, Icons.undo, controller.undo),
        b('redo', l.docToolRedo, Icons.redo, controller.redo),
      ]),
    );
  }
}

/// The name of a palette colour, in the language of the app.
String colourName(AppLocalizations l, String name) => switch (name) {
      'red' => l.colRed,
      'orange' => l.colOrange,
      'green' => l.colGreen,
      'blue' => l.colBlue,
      'purple' => l.colPurple,
      'grey' => l.colGrey,
      'yellow' => l.colYellow,
      'pink' => l.colPink,
      _ => name,
    };

/// A button that opens the palette of [values]: a swatch and the name of
/// each (never colour alone), and a first entry that takes the colour away.
class _ColourMenu<T extends Enum> extends StatelessWidget {
  const _ColourMenu({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.noneLabel,
    required this.values,
    required this.nameOf,
    required this.swatchOf,
    required this.onPick,
  });
  final String tooltip;
  final IconData icon;
  final String noneLabel;
  final List<T> values;
  final String Function(T) nameOf;
  final Color Function(T, bool dark) swatchOf;
  final void Function(T? value, bool dark) onPick;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final outline = Theme.of(context).colorScheme.outline;
    return PopupMenuButton<int>(
      tooltip: tooltip,
      icon: Icon(icon),
      padding: EdgeInsets.zero,
      onSelected: (i) => onPick(i < 0 ? null : values[i], dark),
      itemBuilder: (_) => [
        PopupMenuItem(value: -1, child: Text(noneLabel)),
        for (var i = 0; i < values.length; i++)
          PopupMenuItem(
            key: ValueKey('doc-colour-${values[i].name}'),
            value: i,
            child: Row(children: [
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                    color: swatchOf(values[i], dark), shape: BoxShape.circle, border: Border.all(color: outline)),
              ),
              const SizedBox(width: 12),
              Text(nameOf(values[i])),
            ]),
          ),
      ],
    );
  }
}

// --- backlinks and linked items (a sheet from the menu) ----------------------

/// P06b W3 (owner UI 2): the backlinks and linked items, in a sheet from the
/// options menu instead of a panel under the text.
Future<void> showLinksSheet(BuildContext context, DocumentView doc, {required bool canEdit}) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _LinksSheet(doc: doc, canEdit: canEdit),
    );

class _LinksSheet extends ConsumerStatefulWidget {
  const _LinksSheet({required this.doc, required this.canEdit});
  final DocumentView doc;
  final bool canEdit;

  @override
  ConsumerState<_LinksSheet> createState() => _LinksSheetState();
}

class _LinksSheetState extends ConsumerState<_LinksSheet> {
  late Future<(List<BacklinkView>, List<DocumentItemLinkView>)> _links = _load();

  Future<(List<BacklinkView>, List<DocumentItemLinkView>)> _load() async {
    final queries = ref.read(documentQueriesProvider);
    return (await queries.backlinks(widget.doc.id), await queries.linksOf(widget.doc.id));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final theme = Theme.of(context);
    return FutureBuilder(
      future: _links,
      builder: (context, snap) {
        final (back, linked) = snap.data ?? (const <BacklinkView>[], const <DocumentItemLinkView>[]);
        Widget header(String t) => Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 2),
              child: Semantics(header: true, child: Text(t, style: theme.textTheme.titleSmall)),
            );
        return SafeArea(
          child: ConstrainedBox(
            key: const Key('doc-links-sheet'),
            constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.7),
            child: ListView(shrinkWrap: true, padding: const EdgeInsets.only(bottom: 16), children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                    child: Text(l.docLinksSummary(back.length, linked.length), style: theme.textTheme.bodyMedium),
                  ),
                  header(l.docBacklinks),
                  if (back.isEmpty) ListTile(dense: true, title: Text(l.docNoBacklinks)),
                  for (final b in back)
                    ListTile(
                      key: ValueKey('backlink-${b.id}'),
                      dense: true,
                      leading: const Icon(Icons.description_outlined),
                      title: Text(b.title),
                      subtitle: b.snippets.isEmpty ? null : Text(b.snippets.join('\n'), maxLines: 4, overflow: TextOverflow.ellipsis),
                      onTap: () => openDocumentPage(context, b.id),
                    ),
                  header(l.docLinked),
                  if (linked.isEmpty) ListTile(dense: true, title: Text(l.docNoLinked)),
                  for (final i in linked)
                    ListTile(
                      key: ValueKey('linked-${i.itemType.name}-${i.itemId}'),
                      dense: true,
                      leading: Icon(switch (i.itemType) {
                        DocumentItemType.task => Icons.check_circle_outline,
                        DocumentItemType.event => Icons.event_outlined,
                        DocumentItemType.goal => Icons.flag_outlined,
                      }),
                      title: Text(i.title ?? l.docItemMissing,
                          style: i.state == LinkedItemState.done ? const TextStyle(decoration: TextDecoration.lineThrough) : null),
                      subtitle: Text([
                        l.docItemType(i.itemType.name),
                        if (_stateText(context, i.state) case final s?) s,
                      ].join(' · ')),
                      onTap: i.state == LinkedItemState.missing
                          ? null
                          : switch (i.itemType) {
                              DocumentItemType.task => () => openTaskPage(context, i.itemId),
                              DocumentItemType.goal => () => openGoalPage(context, i.itemId),
                              DocumentItemType.event => null,
                            },
                      trailing: widget.canEdit
                          ? IconButton(
                              key: ValueKey('unlink-${i.itemType.name}-${i.itemId}'),
                              tooltip: l.docUnlink,
                              icon: const Icon(Icons.link_off),
                              onPressed: () async {
                                await reportResult(
                                    context, ref.read(documentServiceProvider).unlink(widget.doc.id, i.itemType, i.itemId));
                                if (mounted) {
                                  setState(() {
                                    _links = _load();
                                  });
                                }
                              },
                            )
                          : null,
                    ),
            ]),
          ),
        );
      },
    );
  }
}

String? _stateText(BuildContext context, LinkedItemState s) => switch (s) {
      LinkedItemState.open => null,
      LinkedItemState.done => context.l10n.docItemDone,
      LinkedItemState.cancelled => context.l10n.docItemCancelled,
      LinkedItemState.trashed => context.l10n.docItemTrashed,
      LinkedItemState.missing => context.l10n.docItemMissing,
    };

// --- pickers -----------------------------------------------------------------

/// What `[[` offers: documents of the shown space by title, or "Create …".
class DocumentLinkPicker extends ConsumerStatefulWidget {
  const DocumentLinkPicker({super.key, this.excludeId});
  final String? excludeId;

  @override
  ConsumerState<DocumentLinkPicker> createState() => _DocumentLinkPickerState();
}

class _DocumentLinkPickerState extends ConsumerState<DocumentLinkPicker> {
  String _typed = '';
  late Future<List<DocumentNodeView>> _found = _find('');

  Future<List<DocumentNodeView>> _find(String v) =>
      ref.read(documentQueriesProvider).linkCandidates(v, excludeId: widget.excludeId);

  Future<void> _create() async {
    final title = _typed.trim();
    final r = await ref.read(documentServiceProvider).create(title);
    if (!mounted) return;
    if (r is CommandFailure) return showMessage(context, describeFailure(r));
    Navigator.pop(context, (id: (r as CommandOk).entityId, title: title));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AlertDialog(
      key: const Key('doc-link-picker'),
      title: Text(l.docLinkPickerTitle),
      content: SizedBox(
        width: 400,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            key: const Key('doc-link-search'),
            autofocus: true,
            decoration: InputDecoration(hintText: l.docLinkPickerHint, prefixIcon: const Icon(Icons.search)),
            onChanged: (v) => setState(() {
              _typed = v;
              _found = _find(v);
            }),
          ),
          const SizedBox(height: 8),
          Flexible(
            child: FutureBuilder<List<DocumentNodeView>>(
              future: _found,
              builder: (context, snap) => ListView(shrinkWrap: true, children: [
                for (final d in snap.data ?? const <DocumentNodeView>[])
                  ListTile(
                    key: ValueKey('doc-link-pick-${d.id}'),
                    leading: const Icon(Icons.description_outlined),
                    title: Text(d.title),
                    onTap: () => Navigator.pop(context, (id: d.id, title: d.title)),
                  ),
                if (_typed.trim().isNotEmpty && documentTitleError(_typed) == null && ref.read(canEditShownProvider))
                  ListTile(
                    key: const Key('doc-link-create'),
                    leading: const Icon(Icons.add),
                    title: Text(l.docCreateNamed(_typed.trim())),
                    onTap: _create,
                  ),
              ]),
            ),
          ),
        ]),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel))],
    );
  }
}

/// "Link to a task or goal…": tasks found by title, and the goals.
class ItemLinkPicker extends ConsumerStatefulWidget {
  const ItemLinkPicker({super.key});

  @override
  ConsumerState<ItemLinkPicker> createState() => _ItemLinkPickerState();
}

class _ItemLinkPickerState extends ConsumerState<ItemLinkPicker> {
  Future<SearchResults> _found = Future.value(SearchResults.empty);

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final goals = ref.watch(goalsProvider(false)).valueOrNull ?? const <GoalView>[];
    return AlertDialog(
      key: const Key('doc-item-picker'),
      title: Text(l.docPickItemTitle),
      content: SizedBox(
        width: 400,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          TextField(
            key: const Key('doc-item-search'),
            autofocus: true,
            decoration: InputDecoration(hintText: l.docPickItemHint, prefixIcon: const Icon(Icons.search)),
            onChanged: (v) {
              final found = ref.read(searchQueriesProvider).search(v, limit: 20);
              setState(() {
                _found = found;
              });
            },
          ),
          Flexible(
            child: FutureBuilder<SearchResults>(
              future: _found,
              builder: (context, snap) => ListView(shrinkWrap: true, children: [
                for (final t in snap.data?.tasks ?? const <TaskHitView>[])
                  ListTile(
                    key: ValueKey('doc-item-task-${t.id}'),
                    leading: const Icon(Icons.check_circle_outline),
                    title: Text(t.title),
                    onTap: () => Navigator.pop(context, (type: DocumentItemType.task, id: t.id)),
                  ),
                if (goals.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Text(l.docGoalsHeader, style: Theme.of(context).textTheme.titleSmall),
                  ),
                for (final g in goals)
                  ListTile(
                    key: ValueKey('doc-item-goal-${g.id}'),
                    leading: const Icon(Icons.flag_outlined),
                    title: Text(g.title),
                    onTap: () => Navigator.pop(context, (type: DocumentItemType.goal, id: g.id)),
                  ),
              ]),
            ),
          ),
        ]),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel))],
    );
  }
}

// --- toggles in the editor (UX21, ADR-0137) ------------------------------------

/// A line indented under a toggle starts under the toggle's text (two font
/// sizes a step, the room of the arrow); lists keep Quill's own indents.
q.HorizontalSpacing toggleIndentWidth(
    q.Block block, BuildContext context, int count, q.LeadingBlockNumberPointWidth numberPointWidth) {
  final attrs = block.style.attributes;
  if (attrs.containsKey(q.Attribute.list.key) || attrs.containsKey(q.Attribute.blockQuote.key) || attrs.containsKey(q.Attribute.codeBlock.key)) {
    final base = q.TextBlockUtils.defaultIndentWidthBuilder(block, context, count, numberPointWidth);
    final indent = attrs[q.Attribute.indent.key]?.value;
    if (attrs[q.Attribute.list.key]?.value != toggleListValue || indent is! int) return base;
    // A toggle inside a toggle: its arrow under the outer one's text.
    final fontSize = q.DefaultStyles.getInstance(context).paragraph?.style.fontSize ?? 16;
    return q.HorizontalSpacing(base.left + fontSize * indent, base.right);
  }
  final indent = attrs[q.Attribute.indent.key]?.value;
  if (indent is! int) return q.TextBlockUtils.defaultIndentWidthBuilder(block, context, count, numberPointWidth);
  final fontSize = q.DefaultStyles.getInstance(context).paragraph?.style.fontSize ?? 16;
  return q.HorizontalSpacing(fontSize * 2 * indent, 0);
}

/// A closed toggle's fold: a quiet bar saying how much is in it; a tap
/// opens it.
class FoldEmbedBuilder extends q.EmbedBuilder {
  const FoldEmbedBuilder({required this.onOpen});
  final void Function(q.Line fold) onOpen;

  @override
  String get key => foldEmbedType;

  @override
  Widget build(BuildContext context, q.EmbedContext embedContext) {
    final l = context.l10n;
    final theme = Theme.of(context);
    final n = foldedBlocksOf(embedContext.node.value.data)?.length ?? 0;
    final line = embedContext.node.parent;
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: InkWell(
        key: const Key('doc-fold'),
        borderRadius: BorderRadius.circular(6),
        onTap: line is q.Line ? () => onOpen(line) : null,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(l.docFoldedLines(n),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant, fontStyle: FontStyle.italic)),
        ),
      ),
    );
  }
}

// --- files in the editor -----------------------------------------------------

class AttachmentEmbedBuilder extends q.EmbedBuilder {
  const AttachmentEmbedBuilder(this.files);
  final AttachmentService files;

  @override
  String get key => attachmentEmbedType;

  @override
  Widget build(BuildContext context, q.EmbedContext embedContext) {
    final a = attachmentOfEmbed(embedContext.node.value.data);
    if (a == null) return const SizedBox.shrink();
    // Keyed by the file: Quill may reuse a line's widget for another file.
    return AttachmentTile(key: ValueKey(a.hash), file: a, files: files);
  }
}

/// A file of a document: the picture itself, or the file with "Save a
/// copy" (a PDF also opens, ADR-0076); "On another device" or "Cannot be
/// read" otherwise (ADR-0072).
class AttachmentTile extends ConsumerStatefulWidget {
  const AttachmentTile({super.key, required this.file, required this.files});
  final AttachmentRef file;
  final AttachmentService files;

  @override
  ConsumerState<AttachmentTile> createState() => _AttachmentTileState();
}

class _AttachmentTileState extends ConsumerState<AttachmentTile> {
  late final Future<AttachmentContent> _content = widget.file.isImage
      ? widget.files.open(widget.file.hash)
      : widget.files.availability(widget.file.hash).then((a) => AttachmentContent(a));

  Future<void> _saveCopy() async {
    final l = context.l10n;
    final c = await widget.files.open(widget.file.hash);
    final bytes = c.bytes;
    if (!mounted) return;
    if (bytes == null) return showMessage(context, l.docFileUnreadable(widget.file.name));
    final ok = await ref.read(fileGatewayProvider).saveBytes(widget.file.name, Uint8List.fromList(bytes), mime: widget.file.mime);
    if (ok && mounted) showMessage(context, l.docFileSaved(widget.file.name));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final f = widget.file;
    return FutureBuilder<AttachmentContent>(
      future: _content,
      builder: (context, snap) {
        final c = snap.data;
        final theme = Theme.of(context);
        Widget card(Widget child) => Card(
              key: ValueKey('doc-file-${f.hash}'),
              margin: const EdgeInsets.symmetric(vertical: 6),
              child: child,
            );
        if (c == null) return card(const SizedBox(height: 56));
        switch (c.availability) {
          case AttachmentAvailability.here when c.bytes != null && f.isImage:
            return card(Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 360),
                child: Image.memory(c.bytes!, fit: BoxFit.contain, semanticLabel: f.name,
                    errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined)),
              ),
              ListTile(
                dense: true,
                title: Text(l.docFileHere(f.name, formatBytes(f.size))),
                trailing: IconButton(tooltip: l.docFileSaveCopy, icon: const Icon(Icons.download_outlined), onPressed: _saveCopy),
              ),
            ]));
          case AttachmentAvailability.here:
            // P05b D8: a PDF opens in the app from here (ADR-0076).
            final pdf = fileViewOf(f) == FileView.pdf;
            return card(ListTile(
              key: pdf ? ValueKey('doc-file-open-${f.hash}') : null,
              leading: Icon(pdf ? Icons.picture_as_pdf_outlined : Icons.insert_drive_file_outlined),
              title: Text(l.docFileHere(f.name, formatBytes(f.size))),
              onTap: pdf ? () => openPdfPage(context, f, widget.files) : null,
              trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                if (pdf)
                  IconButton(
                      tooltip: l.pdfOpen(f.name),
                      icon: const Icon(Icons.chrome_reader_mode_outlined),
                      onPressed: () => openPdfPage(context, f, widget.files)),
                IconButton(
                    key: ValueKey('doc-file-save-${f.hash}'),
                    tooltip: l.docFileSaveCopy,
                    icon: const Icon(Icons.download_outlined),
                    onPressed: _saveCopy),
              ]),
            ));
          case AttachmentAvailability.elsewhere:
            return card(ListTile(
              key: ValueKey('doc-file-elsewhere-${f.hash}'),
              leading: Icon(Icons.devices_other, color: theme.colorScheme.outline),
              title: Text(l.docFileElsewhere(f.name, formatBytes(f.size))),
            ));
          case AttachmentAvailability.unreadable:
            return card(ListTile(
              leading: Icon(Icons.broken_image_outlined, color: theme.colorScheme.error),
              title: Text(l.docFileUnreadable(f.name)),
            ));
        }
      },
    );
  }
}

// --- history -------------------------------------------------------------------

/// The history, newest first (C5, C9); a version opens to be read and can
/// be restored as a new one.
class DocumentHistoryPage extends ConsumerWidget {
  const DocumentHistoryPage({super.key, required this.documentId, required this.canRestore});
  final String documentId;
  final bool canRestore;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final space = ref.watch(shownSharedSpaceProvider);
    final names =
        space == null ? const <String, String>{} : ref.watch(memberNamesProvider(space.id)).valueOrNull ?? const <String, String>{};
    return Scaffold(
      appBar: AppBar(title: Text(l.docHistory)),
      body: ReadableWidth(child: FutureBuilder<List<DocumentRevisionView>>(
        future: ref.read(documentQueriesProvider).revisions(documentId),
        builder: (context, snap) {
          final list = snap.data;
          if (list == null) return Center(child: CircularProgressIndicator(semanticsLabel: l.loading));
          final ml = MaterialLocalizations.of(context);
          return ListView(key: const Key('doc-history'), children: [
            for (final r in list)
              ListTile(
                key: ValueKey('revision-${r.id}'),
                leading: Icon(switch (r.reason) {
                  RevisionReason.save => Icons.save_outlined,
                  RevisionReason.conflict => Icons.call_split,
                  RevisionReason.restore => Icons.restore,
                }),
                title: Text(l.docRevision(r.documentVersion)),
                subtitle: Text(l.docRevisionMeta(
                  switch (r.reason) {
                    RevisionReason.save => l.docReasonSave,
                    RevisionReason.conflict => l.docReasonConflict,
                    RevisionReason.restore => l.docReasonRestore,
                  },
                  '${ml.formatShortDate(r.savedAt.utc.toLocal())} ${ml.formatTimeOfDay(TimeOfDay.fromDateTime(r.savedAt.utc.toLocal()))}',
                  [
                    r.author == null ? l.docByYou : (names[r.author] ?? l.spSomeone),
                    if (r.deviceId case final d?) d,
                  ].join(', '),
                )),
                onTap: () async {
                  final restored = await Navigator.of(context).push<bool>(MaterialPageRoute(
                      builder: (_) => RevisionPage(documentId: documentId, revision: r, canRestore: canRestore)));
                  if (restored == true && context.mounted) Navigator.of(context).pop(true);
                },
              ),
          ]);
        },
      )),
    );
  }
}

class RevisionPage extends ConsumerStatefulWidget {
  const RevisionPage({super.key, required this.documentId, required this.revision, required this.canRestore});
  final String documentId;
  final DocumentRevisionView revision;
  final bool canRestore;

  @override
  ConsumerState<RevisionPage> createState() => _RevisionPageState();
}

class _RevisionPageState extends ConsumerState<RevisionPage> {
  late final AttachmentService _files = ref.read(attachmentServiceProvider);
  q.QuillController? _c;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    ref.read(documentQueriesProvider).revisionContent(widget.revision.id).then((content) {
      if (!mounted) return;
      setState(() {
        _loaded = true;
        if (content != null) {
          _c = q.QuillController(
            document: quillDocumentOf(content.$2, dark: Theme.of(context).brightness == Brightness.dark),
            selection: const TextSelection.collapsed(offset: 0),
            readOnly: true,
          );
        }
      });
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
        title: Text([widget.revision.title, l.docRevision(widget.revision.documentVersion)].join(' · '),
            overflow: TextOverflow.ellipsis),
        actions: [
          if (widget.canRestore && c != null)
            TextButton(
              key: const Key('revision-restore'),
              onPressed: () async {
                final r = await reportResult(
                    context, ref.read(documentServiceProvider).restoreRevision(widget.documentId, widget.revision.id));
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
              ? Center(child: Text(l.docVersionUnreadable, key: const Key('revision-unreadable')))
              : q.QuillEditor.basic(
                  controller: c,
                  config: q.QuillEditorConfig(
                    padding: const EdgeInsets.all(16),
                    maxContentWidth: readingWidth,
                    embedBuilders: [AttachmentEmbedBuilder(_files)],
                  ),
                ),
    );
  }
}

// --- an item's documents (its page) ------------------------------------------

/// The documents linked to a task, an event or a goal, on the item's page.
/// UX5 (ADR-0116): [editable] adds "Link a document" (search, or a new
/// document by its name) and a way to remove each link.
class ItemDocumentsSection extends ConsumerWidget {
  const ItemDocumentsSection({super.key, required this.type, required this.itemId, this.editable = false});
  final DocumentItemType type;
  final String itemId;
  final bool editable;

  Future<void> _link(BuildContext context, WidgetRef ref) async {
    final picked = await showDialog<({String id, String title})>(context: context, builder: (_) => const DocumentLinkPicker());
    if (picked == null || !context.mounted) return;
    await reportResult(context, ref.read(documentServiceProvider).link(picked.id, type, itemId));
    ref.invalidate(itemDocumentsProvider((type: type, id: itemId)));
  }

  Future<void> _unlink(BuildContext context, WidgetRef ref, String documentId) async {
    await reportResult(context, ref.read(documentServiceProvider).unlink(documentId, type, itemId));
    ref.invalidate(itemDocumentsProvider((type: type, id: itemId)));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final docs = ref.watch(itemDocumentsProvider((type: type, id: itemId))).valueOrNull ?? const <DocumentNodeView>[];
    if (docs.isEmpty && !editable) return const SizedBox.shrink();
    return Column(key: const Key('item-documents'), crossAxisAlignment: CrossAxisAlignment.start, children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Semantics(header: true, child: Text(l.docItemDocuments, style: Theme.of(context).textTheme.titleSmall)),
      ),
      for (final d in docs)
        ListTile(
          key: ValueKey('item-doc-${d.id}'),
          leading: const Icon(Icons.description_outlined),
          title: Text(d.title),
          onTap: () => openDocumentPage(context, d.id),
          trailing: editable
              ? IconButton(
                  key: ValueKey('item-doc-unlink-${d.id}'),
                  tooltip: l.docUnlinkFrom(d.title),
                  icon: const Icon(Icons.link_off),
                  onPressed: () => _unlink(context, ref, d.id),
                )
              : null,
        ),
      if (editable)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: TextButton.icon(
            key: const Key('item-doc-link'),
            onPressed: () => _link(context, ref),
            icon: const Icon(Icons.note_add_outlined),
            label: Text(l.docLinkOne),
          ),
        ),
    ]);
  }
}
