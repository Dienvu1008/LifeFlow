// P05a T1 (ADR-0066; p05-plan.md; document-knowledge.md): documents as pure
// domain values. The body is LifeFlow's own block format, serialized
// deterministically (the same content, the same bytes), so revisions, sync and
// conflicts never depend on an editor library (ADR-0020: the editor sits
// behind an adapter). No Flutter, no database (FF-ARCH-01).
//   DOC-001  the tree has no cycle                     [DocumentTreeRules]
//   DOC-003  a link resolves or shows as broken        [resolveLink]
//   DOC-004  tree, [[…]] links, web links, attachments and links to other
//            things are distinct relations             [DocumentRelations]
import 'dart:convert';

/// The longest title a document may have.
const maxDocumentTitleLength = 200;

/// The most text one document holds (about 100 pages), and the most blocks.
const maxDocumentTextLength = 300000;
const maxDocumentBlocks = 10000;

/// The deepest indent of a list item or a to-do.
const maxBlockIndent = 5;

/// The longest file name an attachment keeps.
const maxAttachmentNameLength = 255;

/// The newest version of the body format this app reads; a body names its own,
/// so a later app can read an older body. Version 1 has no colours; version 2
/// (P06e, ADR-0100) adds a text colour and a highlight to a run. A body
/// that uses neither is still written as version 1, byte for byte as before,
/// so an older app keeps reading it and an unchanged body is never a change.
const documentFormatVersion = 2;

enum BlockType { paragraph, heading1, heading2, heading3, bullet, numbered, todo, quote, code, attachment }

/// Inline marks a run of text may carry.
enum TextMark { bold, italic, underline, strike, code }

/// P06e (ADR-0100): the colour of a run's text. A name, not a value: the app
/// draws each in a shade that reads on the light and on the dark theme.
/// No colour is the theme's own text colour.
enum TextColor { red, orange, green, blue, purple, grey }

/// P06e (ADR-0100): the background of a run (a highlighter), by name as well.
enum Highlight { yellow, green, blue, pink, orange, grey }

/// A run of text with the same marks. It may link to a document of the same
/// workspace ([doc], a `[[…]]` link) or to a web address ([url]), not both.
class TextRun {
  TextRun(this.text,
      {Set<TextMark> marks = const {}, this.doc, this.url, this.color, this.highlight})
      : marks = Set.unmodifiable(marks);
  final String text;
  final Set<TextMark> marks;
  final String? doc;
  final String? url;

  /// P06e: the text colour and the highlight, or null for none.
  final TextColor? color;
  final Highlight? highlight;

  /// This run's style with another [text].
  TextRun withText(String t) =>
      TextRun(t, marks: marks, doc: doc, url: url, color: color, highlight: highlight);

  bool sameStyle(TextRun o) =>
      doc == o.doc &&
      url == o.url &&
      color == o.color &&
      highlight == o.highlight &&
      marks.length == o.marks.length &&
      marks.containsAll(o.marks);

  Map<String, Object?> toJson() => {
        't': text,
        if (marks.isNotEmpty) 'm': [for (final m in TextMark.values) if (marks.contains(m)) m.name],
        if (color != null) 'c': color!.name,
        if (highlight != null) 'h': highlight!.name,
        if (doc != null) 'doc': doc,
        if (url != null) 'url': url,
      };

  @override
  bool operator ==(Object o) => o is TextRun && o.text == text && sameStyle(o);
  @override
  int get hashCode => Object.hash(text, doc, url, color, highlight, Object.hashAllUnordered(marks));
}

/// A file kept by its content hash (p05-plan C3: the file stays on the
/// device; the reference syncs).
class AttachmentRef {
  const AttachmentRef({required this.hash, required this.name, required this.size, required this.mime});

  /// `sha256:` followed by 64 hex digits.
  final String hash;
  final String name;
  final int size;
  final String mime;

  bool get isImage => mime.startsWith('image/');

  Map<String, Object?> toJson() => {'hash': hash, 'name': name, 'size': size, 'mime': mime};

  @override
  bool operator ==(Object o) => o is AttachmentRef && o.hash == hash && o.name == name && o.size == size && o.mime == mime;
  @override
  int get hashCode => Object.hash(hash, name, size, mime);
}

/// One block of a document. Text blocks have [runs]; an attachment block has
/// [attachment] and no runs.
class DocBlock {
  DocBlock(this.id, this.type,
      {List<TextRun> runs = const [], this.checked = false, this.indent = 0, this.attachment, this.toggle = false})
      : runs = List.unmodifiable(normalizeRuns(runs));

  /// UX21 (ADR-0137): a toggle: a paragraph that holds the blocks after it
  /// with a greater [indent] (shown or hidden under it; which ones are
  /// hidden is this device's, never in the body).
  final bool toggle;
  final String id;
  final BlockType type;
  final List<TextRun> runs;

  /// A to-do's tick.
  final bool checked;

  /// A list item's or a to-do's level, 0 to [maxBlockIndent].
  final int indent;
  final AttachmentRef? attachment;

  String get text => runs.map((r) => r.text).join();

  /// UX21: every block may be indented (under a toggle); before, only lists
  /// and to-dos were, and a body without either is written as before.
  Map<String, Object?> toJson() => {
        'id': id,
        'type': type.name,
        if (type == BlockType.attachment) 'file': attachment?.toJson() else 'runs': [for (final r in runs) r.toJson()],
        if (type == BlockType.todo) 'checked': checked,
        if (indent > 0) 'indent': indent,
        if (toggle) 'toggle': true,
      };
}

/// UX21 (ADR-0137): where the blocks held by the toggle at [i] end: the
/// blocks after it with a greater indent than its own, up to the first that
/// is not (the index after the last one held; `i + 1` when it holds none).
int toggleEnd(List<DocBlock> blocks, int i) {
  var j = i + 1;
  while (j < blocks.length && blocks[j].indent > blocks[i].indent) {
    j++;
  }
  return j;
}

/// Adjacent runs with the same style become one; empty runs go. Two bodies
/// that look the same are the same.
List<TextRun> normalizeRuns(List<TextRun> runs) {
  final out = <TextRun>[];
  for (final r in runs) {
    if (r.text.isEmpty) continue;
    if (out.isNotEmpty && out.last.sameStyle(r)) {
      final last = out.removeLast();
      out.add(last.withText(last.text + r.text));
    } else {
      out.add(r);
    }
  }
  return out;
}

/// UX19 (ADR-0135): what a document is. [text]: blocks of text (and files);
/// [pdf]: a PDF itself, its one block the file, shown in the PDF viewer.
/// Stored in the body (`"kind"`, after `"v"`), only when not [text]: an
/// older app reads a PDF document as a document holding the PDF.
/// UX29 (ADR-0145): [mindmap]: a mind map, its map in the body's `"map"`
/// (the mind map engine's canonical text) and its nodes' text as one
/// paragraph (what search and previews read). An older app does not read it
/// (a newer kind) and so never writes over it.
/// UX30 (ADR-0146): [flowchart]: a flowchart, held the same way (its
/// engine's canonical text in `"map"`, its steps' text as the paragraph).
/// S5-2 (ADR-0150): [sketch]: a sketch. The entry in Documents is only a
/// catalog row: its body is one empty paragraph and holds nothing of the
/// drawing, which is an aggregate of its own (the Sketch packages' SKCH file
/// in the file store). A build that does not know the kind reads the entry as
/// a newer one and never writes over it.
enum DocumentKind {
  text,
  pdf,
  mindmap,
  flowchart,
  sketch;

  /// Its content is an engine's text in the body's `"map"` (UX29, UX30).
  bool get holdsData => this == mindmap || this == flowchart;
}

/// UX29: the most a mind map's stored map may hold (a map of about 25 000
/// nodes; the engine's own limits are lower).
const maxMindMapDataLength = 2000000;

/// Whether [f] is a PDF (by its type, or its name when the type is generic).
bool isPdfFile(AttachmentRef f) => f.mime == 'application/pdf' || f.name.toLowerCase().endsWith('.pdf');

/// The kind of a stored body without reading all of it (the tree reads
/// every document): [DocumentBody.encode] writes the kind right after the
/// format version. Text for anything else.
DocumentKind documentKindOfStored(String stored) {
  final m = _storedKind.matchAsPrefix(stored);
  return m == null ? DocumentKind.text : DocumentKind.values.where((k) => k.name == m.group(1)).firstOrNull ?? DocumentKind.text;
}

final _storedKind = RegExp(r'\{"v":\d+,"kind":"(\w+)"');

/// A document's body: its blocks in order.
class DocumentBody {
  DocumentBody(List<DocBlock> blocks, {this.kind = DocumentKind.text, this.mapData}) : blocks = List.unmodifiable(blocks);

  /// A new document: one empty paragraph.
  factory DocumentBody.empty(String firstBlockId) => DocumentBody([DocBlock(firstBlockId, BlockType.paragraph)]);

  /// UX19: a PDF document: the file, and nothing else.
  factory DocumentBody.pdf(String blockId, AttachmentRef file) =>
      DocumentBody([DocBlock(blockId, BlockType.attachment, attachment: file)], kind: DocumentKind.pdf);

  /// UX29: a mind map: [data] (the engine's canonical text, opaque here)
  /// and its nodes' text, one line each, in [outline].
  factory DocumentBody.mindMap(String blockId, String data, String outline) => DocumentBody(
      [DocBlock(blockId, BlockType.paragraph, runs: [if (outline.isNotEmpty) TextRun(outline)])],
      kind: DocumentKind.mindmap,
      mapData: data);

  /// UX30: a flowchart: [data] (the flowchart engine's canonical text) and
  /// its steps' text, one line each, in [outline].
  factory DocumentBody.flowchart(String blockId, String data, String outline) => DocumentBody(
      [DocBlock(blockId, BlockType.paragraph, runs: [if (outline.isNotEmpty) TextRun(outline)])],
      kind: DocumentKind.flowchart,
      mapData: data);

  /// S5-2: a sketch's catalog entry: one empty paragraph. The drawing is not here.
  factory DocumentBody.sketch(String blockId) => DocumentBody([DocBlock(blockId, BlockType.paragraph)], kind: DocumentKind.sketch);

  final List<DocBlock> blocks;
  final DocumentKind kind;

  /// UX29: a mind map document's map (UX30: or a flowchart's); null for any
  /// other kind.
  final String? mapData;

  /// A PDF document's file; null for a text document.
  AttachmentRef? get pdfFile => kind == DocumentKind.pdf ? blocks.firstOrNull?.attachment : null;

  /// The stored form: one JSON text with a fixed key order, marks in a fixed
  /// order and runs merged, so the same content always gives the same bytes.
  String encode() => jsonEncode({
        'v': usesColours ? 2 : 1,
        if (kind != DocumentKind.text) 'kind': kind.name,
        'blocks': [for (final b in blocks) b.toJson()],
        if (kind.holdsData) 'map': mapData,
      });

  /// Whether a run has a text colour or a highlight: only such a body needs
  /// format version 2.
  bool get usesColours => blocks.any((b) => b.runs.any((r) => r.color != null || r.highlight != null));

  /// Reads a stored body; a [FormatException] for anything that is not one.
  static DocumentBody decode(String stored) {
    final Object? j;
    try {
      j = jsonDecode(stored);
    } on FormatException {
      throw const FormatException('a document body is JSON');
    }
    if (j is! Map || j['v'] is! int || j['blocks'] is! List) throw const FormatException('not a document body');
    if ((j['v'] as int) > documentFormatVersion) throw const FormatException('a newer document format');
    // UX19: a kind this app does not know is a newer app's: not read here
    // (and so never written over).
    final k = j['kind'];
    final kind = k == null ? DocumentKind.text : DocumentKind.values.where((x) => x.name == k && x != DocumentKind.text).firstOrNull;
    if (kind == null) throw const FormatException('a newer document kind');
    final map = j['map'];
    if (kind.holdsData && map is! String) throw const FormatException('a mind map or flowchart document holds its map');
    return DocumentBody([for (final b in j['blocks'] as List) _block(b)], kind: kind, mapData: kind.holdsData ? map as String : null);
  }

  /// All the text, block by block (what search indexes, with [title]).
  String plainText() => [
        for (final b in blocks) b.type == BlockType.attachment ? (b.attachment?.name ?? '') : b.text,
      ].join('\n');

  int get textLength => blocks.fold(0, (n, b) => n + b.text.length);

  /// Why this body cannot be saved, or null.
  String? validate() {
    if (blocks.isEmpty) return 'a document has at least one block';
    if (kind == DocumentKind.pdf) {
      final f = blocks.length == 1 ? blocks.first.attachment : null;
      if (f == null || !isPdfFile(f)) return 'a PDF document is its PDF file only';
    }
    if (kind == DocumentKind.sketch) {
      if (blocks.length != 1 || blocks.first.type != BlockType.paragraph || blocks.first.runs.isNotEmpty) {
        return 'a sketch entry has one empty paragraph: the drawing is not in the body';
      }
    }
    if (kind.holdsData) {
      final d = mapData;
      if (d == null || d.isEmpty) return 'a ${kind.name} document holds its map';
      if (d.length > maxMindMapDataLength) return 'a ${kind.name} holds at most $maxMindMapDataLength characters';
      if (blocks.length != 1 || blocks.first.type != BlockType.paragraph) return 'a ${kind.name} document has one paragraph: its text';
    } else if (mapData != null) {
      return 'only a mind map or flowchart document holds a map';
    }
    if (blocks.length > maxDocumentBlocks) return 'a document has at most $maxDocumentBlocks blocks';
    if (textLength > maxDocumentTextLength) return 'a document holds at most $maxDocumentTextLength characters';
    final ids = <String>{};
    for (final b in blocks) {
      if (b.id.isEmpty || b.id.length > 64) return 'a block id is 1 to 64 characters';
      if (!ids.add(b.id)) return 'two blocks have the same id';
      if (b.indent < 0 || b.indent > maxBlockIndent) return 'an indent is 0 to $maxBlockIndent';
      if (b.toggle && b.type != BlockType.paragraph) return 'a toggle is a paragraph';
      if (b.type == BlockType.attachment) {
        final a = b.attachment;
        if (a == null) return 'an attachment block names its file';
        if (!RegExp(r'^sha256:[0-9a-f]{64}$').hasMatch(a.hash)) return 'an attachment is named by its sha256';
        if (a.name.trim().isEmpty || a.name.length > maxAttachmentNameLength) return 'an attachment has a name';
        if (a.size < 0) return 'an attachment\'s size is 0 or more';
      } else {
        if (b.attachment != null) return 'only an attachment block names a file';
        for (final r in b.runs) {
          if (r.doc != null && r.url != null) return 'a run links to a document or to a web address, not both';
          if (r.doc != null && r.doc!.isEmpty) return 'a link names a document';
          final u = r.url;
          if (u != null && !_webAddress(u)) return 'a web link is an http, https or mailto address';
        }
      }
    }
    return null;
  }
}

bool _webAddress(String u) {
  final p = Uri.tryParse(u);
  return p != null && (p.scheme == 'http' || p.scheme == 'https' || p.scheme == 'mailto');
}

DocBlock _block(Object? b) {
  if (b is! Map) throw const FormatException('a block is an object');
  final id = b['id'], typeName = b['type'];
  if (id is! String || typeName is! String) throw const FormatException('a block has an id and a type');
  final type = BlockType.values.where((t) => t.name == typeName).firstOrNull;
  if (type == null) throw FormatException('unknown block type $typeName');
  final indent = b['indent'] ?? 0;
  if (indent is! int) throw const FormatException('an indent is a number');
  if (type == BlockType.attachment) {
    final f = b['file'];
    if (f is! Map || f['hash'] is! String || f['name'] is! String || f['size'] is! int || f['mime'] is! String) {
      throw const FormatException('an attachment block names its file');
    }
    return DocBlock(id, type,
        attachment: AttachmentRef(hash: f['hash'], name: f['name'], size: f['size'], mime: f['mime']), indent: indent);
  }
  final runs = b['runs'];
  if (runs is! List) throw const FormatException('a text block has runs');
  return DocBlock(id, type,
      runs: [for (final r in runs) _run(r)], checked: b['checked'] == true, indent: indent, toggle: b['toggle'] == true);
}

TextRun _run(Object? r) {
  if (r is! Map || r['t'] is! String) throw const FormatException('a run has text');
  final marks = <TextMark>{};
  for (final m in (r['m'] as List?) ?? const []) {
    final mark = TextMark.values.where((x) => x.name == m).firstOrNull;
    if (mark == null) throw FormatException('unknown mark $m');
    marks.add(mark);
  }
  final doc = r['doc'], url = r['url'];
  if ((doc != null && doc is! String) || (url != null && url is! String)) throw const FormatException('a link is text');
  final c = r['c'], h = r['h'];
  final color = c == null ? null : TextColor.values.where((x) => x.name == c).firstOrNull;
  final highlight = h == null ? null : Highlight.values.where((x) => x.name == h).firstOrNull;
  if ((c != null && color == null) || (h != null && highlight == null)) throw FormatException('unknown colour  ');
  return TextRun(r['t'] as String,
      marks: marks, doc: doc as String?, url: url as String?, color: color, highlight: highlight);
}

/// Why a title cannot be used, or null.
String? documentTitleError(String title) {
  final t = title.trim();
  if (t.isEmpty) return 'a document has a title';
  if (t.length > maxDocumentTitleLength) return 'a title is at most $maxDocumentTitleLength characters';
  return null;
}

// --- relations (DOC-004) ---------------------------------------------------

/// The relations of one document, each of its own kind (DOC-004): its place
/// in the tree, the documents its text links to, the web addresses, the
/// files. Links to tasks, events and goals are records of their own
/// (`documentLink`), never part of the body.
class DocumentRelations {
  const DocumentRelations({required this.parent, required this.docLinks, required this.webLinks, required this.attachments});
  final String? parent;
  final Set<String> docLinks;
  final Set<String> webLinks;
  final Set<String> attachments;
}

DocumentRelations relationsOf({required String? parentId, required DocumentBody body}) {
  final docs = <String>{}, urls = <String>{}, files = <String>{};
  for (final b in body.blocks) {
    if (b.attachment case final a?) files.add(a.hash);
    for (final r in b.runs) {
      if (r.doc case final d?) docs.add(d);
      if (r.url case final u?) urls.add(u);
    }
  }
  return DocumentRelations(parent: parentId, docLinks: docs, webLinks: urls, attachments: files);
}

// --- [[…]] links and backlinks (DOC-003, C6) --------------------------------

enum LinkState { ok, inTrash, missing }

/// What a `[[…]]` link shows (DOC-003): the document, a document in the
/// trash, or one that is gone. A link is never removed for being broken.
/// [lookup] gives the target's trash state, or null when there is none in
/// the link's workspace.
LinkState resolveLink(String target, bool? Function(String id) lookup) => switch (lookup(target)) {
      null => LinkState.missing,
      true => LinkState.inTrash,
      false => LinkState.ok,
    };

/// P05a T6 (ADR-0071): [body] with the text of each `[[…]]` link set to its
/// target's current title, so the stored text (and search) follows a rename.
/// [titleOf] gives the title of a live target in the link's workspace, or
/// null: a broken link keeps the text it had (DOC-003). [body] itself when
/// nothing changes, or when the result would not be a valid body.
DocumentBody withLinkTitles(DocumentBody body, String? Function(String id) titleOf) {
  TextRun current(TextRun r) {
    final d = r.doc;
    final title = d == null ? null : titleOf(d);
    return title == null || title == r.text ? r : r.withText(title);
  }

  final blocks = [
    for (final b in body.blocks)
      DocBlock(b.id, b.type, checked: b.checked, indent: b.indent, attachment: b.attachment, toggle: b.toggle, runs: [
        for (final r in b.runs) current(r),
      ]),
  ];
  final out = DocumentBody(blocks, kind: body.kind, mapData: body.mapData);
  if (out.encode() == body.encode()) return body;
  return out.validate() == null ? out : body;
}

/// P06e (ADR-0100): the start of [body] for a preview of the document, as
/// the reader of a link sees it before deciding to open it: text blocks only
/// (a file or a picture is not shown), no empty block, at most [maxBlocks]
/// blocks and [maxChars] characters; the last text is cut there and ends with
/// "…". [cut] says whether anything was left out.
({DocumentBody body, bool cut}) documentPreview(DocumentBody body, {int maxBlocks = 12, int maxChars = 700}) {
  final out = <DocBlock>[];
  var left = maxChars;
  var cut = false;
  for (final b in body.blocks) {
    if (b.text.isEmpty) continue; // a file has no text, an empty block says nothing
    if (out.length >= maxBlocks || left <= 0) {
      cut = true;
      break;
    }
    if (b.text.length <= left) {
      out.add(b);
      left -= b.text.length;
      continue;
    }
    // Cut inside this block, run by run; the cut ends the preview.
    final runs = <TextRun>[];
    var room = left;
    for (final r in b.runs) {
      if (room <= 0) break;
      runs.add(r.text.length <= room ? r : r.withText(r.text.substring(0, room).trimRight()));
      room -= r.text.length;
    }
    runs.add(TextRun('…'));
    out.add(DocBlock(b.id, b.type, runs: runs, checked: b.checked, indent: b.indent));
    cut = true;
    break;
  }
  return (body: DocumentBody(out), cut: cut);
}

/// The longest sentence a backlink shows; a longer one is cut around the link.
const maxBacklinkSnippet = 200;

/// Under a document: each place in [body] that links to [target], with the
/// sentence around it (C6). One entry per linking block and sentence.
List<String> backlinkSnippets(DocumentBody body, String target) {
  final out = <String>[];
  for (final b in body.blocks) {
    var at = 0;
    for (final r in b.runs) {
      if (r.doc == target) {
        final s = _sentenceAround(b.text, at, at + r.text.length);
        if (!out.contains(s)) out.add(s);
      }
      at += r.text.length;
    }
  }
  return out;
}

String _sentenceAround(String text, int start, int end) {
  bool stop(int i) => '.!?…'.contains(text[i]) && (i + 1 == text.length || text[i + 1] == ' ');
  // From after the stop before the link to the first stop after it (kept).
  var a = start;
  while (a > 0 && !stop(a - 1)) {
    a--;
  }
  var z = end;
  while (z < text.length && !stop(z)) {
    z++;
  }
  if (z < text.length) z++;
  var s = text.substring(a, z).trim();
  if (s.length <= maxBacklinkSnippet) return s;
  final mid = (start + end) ~/ 2 - a;
  final from = (mid - maxBacklinkSnippet ~/ 2).clamp(0, s.length - maxBacklinkSnippet);
  s = s.substring(from, from + maxBacklinkSnippet).trim();
  return '${from > 0 ? '…' : ''}$s…';
}

// --- the tree (DOC-001) -----------------------------------------------------

class DocumentTreeRules {
  /// Why [docId] cannot go under [newParentId], or null. The caller gives
  /// the new parent and all its ancestors ([newParentAncestorsIncludingSelf]),
  /// read in the same workspace. To the top level is always allowed.
  static String? moveError({
    required String docId,
    required String? newParentId,
    required Set<String> newParentAncestorsIncludingSelf,
  }) {
    if (newParentId == null) return null;
    if (newParentAncestorsIncludingSelf.contains(docId)) return 'a document cannot go under itself or its own subdocuments';
    return null;
  }
}

// --- revisions (C5, C7) -----------------------------------------------------

/// Why a revision was written.
enum RevisionReason {
  /// A save (C7: leaving, switching, the app to the background, 10 s idle).
  save,

  /// The other side of a sync conflict, kept (DOC-005, GS-08).
  conflict,

  /// A restore of an earlier revision, saved as a new one.
  restore,
}

/// When the editor saves on its own (C7).
const documentIdleSave = Duration(seconds: 10);

// --- search (C4) -------------------------------------------------------------

/// An FTS5 query for what a person typed, by the exact spelling (C4): every
/// word must be there; the last one may be the start of a word unless the
/// input ends with a space; text in double quotes is a phrase. Null when there
/// is nothing to look for. The caller normalizes [input] (NFC) as it
/// normalized the indexed text.
String? searchQueryOf(String input) {
  final parts = <String>[];
  final phrase = RegExp(r'"([^"]*)"');
  var rest = input;
  for (final m in phrase.allMatches(input)) {
    final p = m.group(1)!.trim();
    if (p.isNotEmpty) parts.add(_quote(p));
  }
  rest = input.replaceAll(phrase, ' ').replaceAll('"', ' ');
  final words = rest.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
  final prefixLast = words.isNotEmpty && !RegExp(r'\s$').hasMatch(input) && !input.trimRight().endsWith('"');
  for (var i = 0; i < words.length; i++) {
    final w = _quote(words[i]);
    parts.add(prefixLast && i == words.length - 1 ? '$w*' : w);
  }
  return parts.isEmpty ? null : parts.join(' ');
}

/// Every `"` was taken out above (phrases end at one), so a word or a phrase
/// never holds one: quoting is enough to keep FTS5's syntax out.
String _quote(String s) => '"$s"';

/// Words too common to look for when a whole question is searched (P06b
/// W4): Vietnamese syllables and English words that say nothing of the
/// subject. Compared in lower case.
const _questionStopWords = {
  // Vietnamese
  'tôi', 'mình', 'em', 'anh', 'chị', 'bạn', 'có', 'không', 'là', 'của', 'và', 'thì', 'mà', 'với', 'cho', 'này',
  'kia', 'đó', 'những', 'các', 'một', 'gì', 'nào', 'sao', 'được', 'đã', 'đang', 'sẽ', 'cần', 'phải', 'hãy', 'giúp',
  'ơi', 'nhé', 'nhỉ', 'ạ', 'à', 'về', 'trong', 'ngoài', 'lúc', 'khi', 'nếu', 'hay', 'hoặc', 'thế', 'vậy', 'bao',
  'nhiêu', 'việc', 'gồm', 'nữa', 'rồi', 'còn', 'ở', 'đâu', 'ai', 'bị', 'để', 'từ', 'ra', 'vào', 'lên', 'xuống',
  // English
  'the', 'a', 'an', 'and', 'or', 'of', 'to', 'in', 'on', 'at', 'for', 'is', 'are', 'was', 'be', 'do', 'does', 'did',
  'i', 'me', 'my', 'you', 'your', 'we', 'it', 'what', 'which', 'who', 'when', 'where', 'how', 'why', 'have', 'has',
  'can', 'could', 'should', 'would', 'will', 'please', 'about', 'with', 'this', 'that', 'there', 'any', 'some',
};

/// P06b W4: an FTS5 query for a whole question, as the assistant's chat
/// searches it: any of its words (not every word, as a typed search), common
/// ones and punctuation left out, at most [maxWords]. Null when no word is
/// left. The caller normalizes [question] (NFC) as for [searchQueryOf].
String? searchAnyQueryOf(String question, {int maxWords = 12}) {
  final words = <String>[];
  for (final raw in question.split(RegExp(r'[\s\p{P}\p{S}]+', unicode: true))) {
    final w = raw.trim();
    if (w.isEmpty || w.length < 2 && !RegExp(r'\d').hasMatch(w)) continue;
    if (_questionStopWords.contains(w.toLowerCase())) continue;
    if (words.any((x) => x.toLowerCase() == w.toLowerCase())) continue;
    words.add(w);
    if (words.length == maxWords) break;
  }
  return words.isEmpty ? null : words.map(_quote).join(' OR ');
}
