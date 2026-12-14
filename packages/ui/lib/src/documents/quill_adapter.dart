// P05a T8 (ADR-0073; S-07, ADR-0020): the only place that knows flutter_quill's
// format. A document is stored in LifeFlow's own block format (ADR-0066);
// the editor gets a Quill Delta made from it and gives back blocks.
//   lines      one Quill line is one block; a line's attributes give its type
//              (header 1–3, list bullet / ordered / checked / unchecked,
//              blockquote, code-block) and its indent (lists and to-dos)
//   colours    (P06e, ADR-0100) a text colour and a highlight, by name in the
//              stored body and as one fixed hex per theme in the editor; a
//              colour pasted from elsewhere is not one of ours and is dropped
//   inline     bold, italic, underline, strike, code; a `[[…]]` link is a
//              link to `lifeflow-doc:<id>`, a web link its address (http,
//              https, mailto only; anything else pasted in is dropped)
//   files      an attachment is a block embed of its own type, its
//              reference as JSON; other embeds (a pasted picture) are dropped
//   ids        Quill has none: they are kept by line position since the last
//              load (ADR-0066 §5)
import 'dart:convert';
import 'dart:math';

import 'package:application/application.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_quill/quill_delta.dart';

/// A `[[…]]` link in Quill: a link to this scheme and the document's id.
const docLinkScheme = 'lifeflow-doc:';

/// The embed type of an attachment block.
const attachmentEmbedType = 'lifeflow-file';

/// UX21 (ADR-0137): a toggle's line in Quill: a list of this kind (Quill
/// keeps any list value, and drops attributes of its own).
const toggleListValue = 'toggle';

/// UX21: the embed that stands in a closed toggle's place for the blocks it
/// holds (as JSON, ids included); [bodyOf] puts them back.
const foldEmbedType = 'lifeflow-fold';

/// The blocks held in a fold embed's [data], or null when it is not one.
List<DocBlock>? foldedBlocksOf(Object? data) {
  if (data is! String) return null;
  try {
    return DocumentBody.decode(data).blocks;
  } on FormatException {
    return null;
  }
}

/// The fold embed's data for [blocks].
String foldDataOf(List<DocBlock> blocks) => DocumentBody(blocks).encode();

final _random = Random.secure();

/// A new block id (16 hex digits).
String newBlockId() => [for (var i = 0; i < 8; i++) _random.nextInt(256).toRadixString(16).padLeft(2, '0')].join();

/// P06e (ADR-0100): each colour in the editor, in a shade that reads on the
/// light theme and one that reads on the dark theme.
const _textLight = {
  TextColor.red: '#c62828',
  TextColor.orange: '#e65100',
  TextColor.green: '#2e7d32',
  TextColor.blue: '#1565c0',
  TextColor.purple: '#6a1b9a',
  TextColor.grey: '#616161',
};
const _textDark = {
  TextColor.red: '#ef9a9a',
  TextColor.orange: '#ffcc80',
  TextColor.green: '#a5d6a7',
  TextColor.blue: '#90caf9',
  TextColor.purple: '#ce93d8',
  TextColor.grey: '#bdbdbd',
};
const _highlightLight = {
  Highlight.yellow: '#fff59d',
  Highlight.green: '#c8e6c9',
  Highlight.blue: '#bbdefb',
  Highlight.pink: '#f8bbd0',
  Highlight.orange: '#ffe0b2',
  Highlight.grey: '#e0e0e0',
};
const _highlightDark = {
  Highlight.yellow: '#665c00',
  Highlight.green: '#1b5e20',
  Highlight.blue: '#0d47a1',
  Highlight.pink: '#880e4f',
  Highlight.orange: '#8c4a00',
  Highlight.grey: '#424242',
};

/// The hex of [c] for the light or the dark theme.
String textColorHex(TextColor c, {required bool dark}) => (dark ? _textDark : _textLight)[c]!;

/// The hex of [h] for the light or the dark theme.
String highlightHex(Highlight h, {required bool dark}) => (dark ? _highlightDark : _highlightLight)[h]!;

// Either theme's hex reads back as the same name, so a document opened on one
// theme and edited after a switch still keeps its colours.
final _textByHex = {
  for (final m in [_textLight, _textDark])
    for (final e in m.entries) e.value: e.key,
};
final _highlightByHex = {
  for (final m in [_highlightLight, _highlightDark])
    for (final e in m.entries) e.value: e.key,
};

const _marks = {
  'bold': TextMark.bold,
  'italic': TextMark.italic,
  'underline': TextMark.underline,
  'strike': TextMark.strike,
  'code': TextMark.code,
};

bool _webAddress(String u) {
  final p = Uri.tryParse(u);
  return p != null && (p.scheme == 'http' || p.scheme == 'https' || p.scheme == 'mailto');
}

/// The blocks of an editor's [delta]. [ids] are the block ids of the last
/// load, by line.
/// UX21 (ADR-0137): [ids] go by line, as [lineIdsOf] gives them; a closed
/// toggle's fold embed gives back the blocks it holds, with their own ids.
DocumentBody bodyOf(Delta delta, {List<String> ids = const []}) {
  final lines = editorLinesOf(delta, ids: ids);
  final out = [for (final l in lines) ...l.blocks];
  if (out.isEmpty) out.add(DocBlock(ids.isNotEmpty && ids.first.isNotEmpty ? ids.first : newBlockId(), BlockType.paragraph));
  return DocumentBody(out);
}

/// UX21: the ids of the editor's lines now ('' for a fold embed's), from
/// what [bodyOf] reads of them: what a later [bodyOf] needs, whatever undo
/// or a fold changed.
List<String> editorLineIdsOf(Delta delta, {List<String> ids = const []}) => lineIdsOfLines(editorLinesOf(delta, ids: ids));

/// The ids of [lines] (as read by [editorLinesOf]), for the next reading.
List<String> lineIdsOfLines(List<EditorLine> lines) => [
      for (final l in lines) l.fold || l.blocks.isEmpty ? '' : l.blocks.first.id,
    ];

/// The body of [lines] (as read by [editorLinesOf]).
DocumentBody bodyOfLines(List<EditorLine> lines) {
  final out = [for (final l in lines) ...l.blocks];
  if (out.isEmpty) out.add(DocBlock(newBlockId(), BlockType.paragraph));
  return DocumentBody(out);
}

/// One line of the editor as blocks: one block, none (a file not ours), or
/// the blocks a fold embed holds ([fold]).
typedef EditorLine = ({List<DocBlock> blocks, bool fold});

/// The editor's lines, in order, as blocks.
List<EditorLine> editorLinesOf(Delta delta, {List<String> ids = const []}) {
  final out = <EditorLine>[];
  var runs = <TextRun>[];
  AttachmentRef? file;
  List<DocBlock>? folded;
  var embedded = false;
  var line = 0;

  int indentOf(Map<String, dynamic>? a) {
    final i = a?['indent'];
    return i is int ? i.clamp(0, maxBlockIndent) : 0;
  }

  void endLine(Map<String, dynamic>? a) {
    final id = line < ids.length && ids[line].isNotEmpty ? ids[line] : newBlockId();
    line++;
    if (embedded) {
      if (folded != null) {
        out.add((blocks: folded!, fold: true));
      } else {
        out.add((blocks: [if (file != null) DocBlock(id, BlockType.attachment, attachment: file, indent: indentOf(a))], fold: false));
      }
    } else {
      final list = a?['list'];
      final type = switch ((a?['header'], list)) {
        (1, _) => BlockType.heading1,
        (2, _) => BlockType.heading2,
        (3, _) => BlockType.heading3,
        (_, 'bullet') => BlockType.bullet,
        (_, 'ordered') => BlockType.numbered,
        (_, 'checked' || 'unchecked') => BlockType.todo,
        _ when a?['code-block'] == true => BlockType.code,
        _ when a?['blockquote'] == true => BlockType.quote,
        _ => BlockType.paragraph,
      };
      // UX21: any line may be indented (under a toggle); a toggle is a
      // paragraph.
      out.add((
        blocks: [
          DocBlock(id, type,
              runs: runs,
              checked: list == 'checked',
              indent: indentOf(a),
              toggle: list == toggleListValue && type == BlockType.paragraph),
        ],
        fold: false,
      ));
    }
    runs = [];
    file = null;
    folded = null;
    embedded = false;
  }

  for (final op in delta.toList()) {
    if (!op.isInsert) continue;
    final data = op.data;
    if (data is Map) {
      // Quill can put a block embed on a line with text ("abc[file]\n"):
      // the text before it is a block of its own, never lost.
      if (runs.isNotEmpty || embedded) endLine(null);
      embedded = true;
      final raw = data[attachmentEmbedType];
      file = raw is String ? _fileOf(raw) : null;
      folded = foldedBlocksOf(data[foldEmbedType]);
      continue;
    }
    final parts = (data as String).split('\n');
    for (var i = 0; i < parts.length; i++) {
      if (parts[i].isNotEmpty) {
        // Text after a file on the same line: the file ends there.
        if (embedded) endLine(null);
        runs.add(_run(parts[i], op.attributes));
      }
      if (i < parts.length - 1) endLine(op.attributes);
    }
  }
  if (runs.isNotEmpty || embedded) endLine(null);
  return out;
}

AttachmentRef? _fileOf(String raw) {
  try {
    final j = jsonDecode(raw);
    if (j is Map && j['hash'] is String && j['name'] is String && j['size'] is int && j['mime'] is String) {
      return AttachmentRef(hash: j['hash'] as String, name: j['name'] as String, size: j['size'] as int, mime: j['mime'] as String);
    }
  } on FormatException {
    // not one of ours: dropped
  }
  return null;
}

TextRun _run(String text, Map<String, dynamic>? a) {
  final link = a?['link'];
  String? doc, url;
  if (link is String) {
    if (link.startsWith(docLinkScheme) && link.length > docLinkScheme.length) {
      doc = link.substring(docLinkScheme.length);
    } else if (_webAddress(link)) {
      url = link;
    }
  }
  final color = a?['color'], background = a?['background'];
  return TextRun(text,
      marks: {for (final e in _marks.entries) if (a?[e.key] == true) e.value},
      doc: doc,
      url: url,
      color: color is String ? _textByHex[color.toLowerCase()] : null,
      highlight: background is String ? _highlightByHex[background.toLowerCase()] : null);
}

/// The editor's Delta for [body]; [dark] picks the shades of the colours.
/// UX21 (ADR-0137): a toggle in [closed] (by block id) that holds blocks is
/// followed by one fold embed with them, one step under it.
Delta deltaOf(DocumentBody body, {bool dark = false, Set<String> closed = const {}}) =>
    _deltaOf(body.blocks, dark: dark, closed: closed);

/// The fold embed of [held] under a toggle of [indent] (its line one step in).
Delta foldDeltaOf(List<DocBlock> held, int indent) => Delta()
  ..insert(q.BlockEmbed(foldEmbedType, foldDataOf(held)).toJson())
  ..insert('\n', {'indent': (indent + 1).clamp(1, maxBlockIndent)});

/// The lines of [blocks] (a part of a body).
Delta blocksDeltaOf(List<DocBlock> blocks, {bool dark = false, Set<String> closed = const {}}) =>
    _deltaOf(blocks, dark: dark, closed: closed, emptyLine: false);

Delta _deltaOf(List<DocBlock> blocks, {bool dark = false, Set<String> closed = const {}, bool emptyLine = true}) {
  final d = Delta();
  for (var i = 0; i < blocks.length; i++) {
    final b = blocks[i];
    final indent = b.indent > 0 ? {'indent': b.indent} : null;
    if (b.type == BlockType.attachment) {
      final a = b.attachment;
      if (a != null) {
        d.insert(q.BlockEmbed(attachmentEmbedType, jsonEncode(a.toJson())).toJson());
        d.insert('\n', indent);
      }
      continue;
    }
    _line(d, b, dark: dark);
    if (b.toggle && closed.contains(b.id)) {
      final end = toggleEnd(blocks, i);
      if (end > i + 1) {
        for (final op in foldDeltaOf(blocks.sublist(i + 1, end), b.indent).toList()) {
          d.push(op);
        }
        i = end - 1;
      }
    }
  }
  if (d.isEmpty && emptyLine) d.insert('\n');
  return d;
}

/// One text block's line.
void _line(Delta d, DocBlock b, {required bool dark}) {
  for (final r in b.runs) {
    final attrs = <String, dynamic>{
      for (final e in _marks.entries) if (r.marks.contains(e.value)) e.key: true,
      if (r.color != null) 'color': textColorHex(r.color!, dark: dark),
      if (r.highlight != null) 'background': highlightHex(r.highlight!, dark: dark),
      if (r.doc != null) 'link': '$docLinkScheme${r.doc}',
      if (r.url != null) 'link': r.url,
    };
    d.insert(r.text, attrs.isEmpty ? null : attrs);
  }
  final line = <String, dynamic>{
    ...switch (b.type) {
      BlockType.heading1 => {'header': 1},
      BlockType.heading2 => {'header': 2},
      BlockType.heading3 => {'header': 3},
      BlockType.bullet => {'list': 'bullet'},
      BlockType.numbered => {'list': 'ordered'},
      BlockType.todo => {'list': b.checked ? 'checked' : 'unchecked'},
      BlockType.quote => {'blockquote': true},
      BlockType.code => {'code-block': true},
      _ when b.toggle => {'list': toggleListValue},
      _ => const <String, dynamic>{},
    },
    // UX21: any block may be indented (under a toggle).
    if (b.indent > 0) 'indent': b.indent,
  };
  d.insert('\n', line.isEmpty ? null : line);
}

/// A Quill document for [body]; UX21: the toggles in [closed] closed.
q.Document quillDocumentOf(DocumentBody body, {bool dark = false, Set<String> closed = const {}}) =>
    q.Document.fromDelta(deltaOf(body, dark: dark, closed: closed));

/// The block ids of [body], by line, for [bodyOf].
List<String> blockIdsOf(DocumentBody body) => lineIdsOf(body);

/// UX21 (ADR-0137): the ids of the lines [deltaOf] makes of [body] with the
/// toggles in [closed] closed; a fold embed's line has none ('').
List<String> lineIdsOf(DocumentBody body, {Set<String> closed = const {}}) => _lineIdsOf(body.blocks, closed);

List<String> _lineIdsOf(List<DocBlock> blocks, Set<String> closed) {
  final out = <String>[];
  for (var i = 0; i < blocks.length; i++) {
    final b = blocks[i];
    if (b.type == BlockType.attachment && b.attachment == null) continue;
    out.add(b.id);
    if (b.toggle && closed.contains(b.id)) {
      final end = toggleEnd(blocks, i);
      if (end > i + 1) {
        out.add('');
        i = end - 1;
      }
    }
  }
  return out;
}

/// UX21: the line ids of [blocks] (a part of a body), as [lineIdsOf].
List<String> blocksLineIdsOf(List<DocBlock> blocks, {Set<String> closed = const {}}) => _lineIdsOf(blocks, closed);

/// The attachment of an embed's data, or null.
AttachmentRef? attachmentOfEmbed(Object? data) => data is String ? _fileOf(data) : null;

/// P05b T4 (ADR-0078): where each text block of [body] starts in its Quill
/// document ([deltaOf]: one line per block, a file one embed), so a sentence
/// read aloud can be shown in the editor.
Map<String, int> blockOffsetsOf(DocumentBody body) {
  final out = <String, int>{};
  var at = 0;
  for (final b in body.blocks) {
    if (b.type == BlockType.attachment) {
      if (b.attachment != null) at += 2; // the embed and its line end
      continue;
    }
    out[b.id] = at;
    at += b.text.length + 1;
  }
  return out;
}
