// P05a T8 (ADR-0073): LifeFlow's block format to and from flutter_quill.
import 'dart:convert';

import 'package:application/application.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_quill/flutter_quill.dart' as q;
import 'package:flutter_quill/quill_delta.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui/src/documents/quill_adapter.dart';
import 'package:ui/src/documents/tts_adapter.dart';

void main() {
  final file = AttachmentRef(hash: 'sha256:${'a' * 64}', name: 'bảng trắng.png', size: 1234, mime: 'image/png');
  DocumentBody rich() => DocumentBody([
        DocBlock('h1', BlockType.heading1, runs: [TextRun('Ghi chú họp')]),
        DocBlock('h2', BlockType.heading2, runs: [TextRun('Phần 1')]),
        DocBlock('h3', BlockType.heading3, runs: [TextRun('Chi tiết')]),
        DocBlock('p', BlockType.paragraph, runs: [
          TextRun('Xem '),
          TextRun('Kế hoạch', doc: 'doc-1', marks: {TextMark.bold}),
          TextRun(' và '),
          TextRun('trang web', url: 'https://lifeflow.vn'),
          TextRun(', '),
          TextRun('đậm nghiêng', marks: {TextMark.bold, TextMark.italic}),
          TextRun(' '),
          TextRun('gạch', marks: {TextMark.underline, TextMark.strike}),
          TextRun(' '),
          TextRun('mã', marks: {TextMark.code}),
        ]),
        DocBlock('b1', BlockType.bullet, runs: [TextRun('Một')]),
        DocBlock('b2', BlockType.bullet, indent: 2, runs: [TextRun('Hai, thụt vào')]),
        DocBlock('n', BlockType.numbered, runs: [TextRun('Số')]),
        DocBlock('t1', BlockType.todo, checked: true, runs: [TextRun('Đã xong')]),
        DocBlock('t2', BlockType.todo, indent: 1, runs: [TextRun('Chưa')]),
        DocBlock('q', BlockType.quote, runs: [TextRun('Trích dẫn')]),
        DocBlock('c', BlockType.code, runs: [TextRun('final x = 1;')]),
        DocBlock('f', BlockType.attachment, attachment: file),
        DocBlock('e', BlockType.paragraph),
      ]);

  test('every block type, mark and link survives the editor and back, with its ids', () {
    final body = rich();
    final back = bodyOf(deltaOf(body), ids: blockIdsOf(body));
    expect(back.encode(), body.encode());
    expect(back.validate(), isNull);
  });

  test('through a Quill document too (as the editor holds it)', () {
    final body = rich();
    final back = bodyOf(quillDocumentOf(body).toDelta(), ids: blockIdsOf(body));
    expect(back.encode(), body.encode());
  });

  test('P06e: every text colour and highlight survives the editor and back, on either theme', () {
    final body = DocumentBody([
      DocBlock('c', BlockType.paragraph, runs: [
        for (final c in TextColor.values) TextRun('${c.name} ', color: c),
        for (final h in Highlight.values) TextRun('${h.name} ', highlight: h),
        TextRun('both', color: TextColor.blue, highlight: Highlight.yellow, marks: {TextMark.bold}),
      ]),
    ]);
    for (final dark in [false, true]) {
      final back = bodyOf(deltaOf(body, dark: dark), ids: blockIdsOf(body));
      expect(back.encode(), body.encode(), reason: dark ? 'dark' : 'light');
      expect(back.encode(), startsWith('{"v":2,'));
      final viaQuill = bodyOf(quillDocumentOf(body, dark: dark).toDelta(), ids: blockIdsOf(body));
      expect(viaQuill.encode(), body.encode());
    }
  });

  test('P06e: the editor gets a shade for its theme, and the other theme reads back as the same name', () {
    final body = DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('x', color: TextColor.red, highlight: Highlight.pink)])]);
    Map<String, dynamic> attrs(bool dark) => deltaOf(body, dark: dark).toList().first.attributes!;
    expect(attrs(false), {'color': textColorHex(TextColor.red, dark: false), 'background': highlightHex(Highlight.pink, dark: false)});
    expect(attrs(true)['color'], isNot(attrs(false)['color']));
    expect(attrs(true)['background'], isNot(attrs(false)['background']));
    // A document opened on the light theme, changed after a switch to dark: its colours are kept.
    final mixed = Delta()
      ..insert('x', {'color': textColorHex(TextColor.red, dark: false), 'background': highlightHex(Highlight.pink, dark: true)})
      ..insert('\n');
    final run = bodyOf(mixed).blocks.single.runs.single;
    expect((run.color, run.highlight), (TextColor.red, Highlight.pink));
    // The hex is read in either case.
    final upper = Delta()
      ..insert('y', {'color': textColorHex(TextColor.green, dark: false).toUpperCase(), 'background': highlightHex(Highlight.blue, dark: true).toUpperCase()})
      ..insert('\n');
    final r = bodyOf(upper).blocks.single.runs.single;
    expect((r.color, r.highlight), (TextColor.green, Highlight.blue));
  });

  test('P06e: the shades are all different (a hex reads back as one name only)', () {
    final hexes = [
      for (final dark in [false, true]) ...[
        for (final c in TextColor.values) textColorHex(c, dark: dark),
        for (final h in Highlight.values) highlightHex(h, dark: dark),
      ]
    ];
    // A text colour and a highlight may share a hex (they are read apart); two of one kind may not.
    final text = [for (final dark in [false, true]) for (final c in TextColor.values) textColorHex(c, dark: dark)];
    final back = [for (final dark in [false, true]) for (final h in Highlight.values) highlightHex(h, dark: dark)];
    expect(text.toSet(), hasLength(text.length));
    expect(back.toSet(), hasLength(back.length));
    for (final h in hexes) {
      expect(h, matches(RegExp(r'^#[0-9a-f]{6}$')));
    }
  });

  test('P06e: a colour from elsewhere (not in the palette) is dropped, the text and its marks stay', () {
    final d = Delta()
      ..insert('lạ', {'color': '#ff0000', 'background': '#00ff00', 'bold': true})
      ..insert('\n');
    final run = bodyOf(d).blocks.single.runs.single;
    expect((run.text, run.color, run.highlight), ('lạ', null, null));
    expect(run.marks, {TextMark.bold});
  });
  test('ids by line: a new line gets a new id; an empty editor is one empty paragraph', () {
    final body = DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('A')])]);
    final d = Delta()
      ..insert('A\n')
      ..insert('B\n');
    final back = bodyOf(d, ids: blockIdsOf(body));
    expect(back.blocks.first.id, 'a');
    expect(back.blocks.last.id, isNot('a'));
    expect(back.blocks.last.id, matches(RegExp(r'^[0-9a-f]{16}$')));
    final empty = bodyOf(Delta()..insert('\n'), ids: const ['x']);
    expect([for (final b in empty.blocks) (b.id, b.type, b.text)], [('x', BlockType.paragraph, '')]);
    expect(bodyOf(Delta(), ids: const []).blocks, hasLength(1));
    expect(deltaOf(DocumentBody([])).toList().single.data, '\n');
  });

  test('a file put on a line with text: the text stays, as a block before or after it', () {
    for (final at in [0, 3, 1]) {
      final c = q.QuillController.basic();
      c.replaceText(0, 0, 'abc', const TextSelection.collapsed(offset: 3));
      c.replaceText(at, 0, q.BlockEmbed(attachmentEmbedType, jsonEncode(file.toJson())), null);
      final body = bodyOf(c.document.toDelta());
      expect(body.validate(), isNull);
      expect([for (final b in body.blocks) if (b.type != BlockType.attachment) b.text].join(), 'abc', reason: 'at $at');
      expect(body.blocks.where((b) => b.type == BlockType.attachment), hasLength(1), reason: 'at $at');
    }
  });

  test('what LifeFlow cannot keep is dropped, never stored half-read', () {
    final d = Delta()
      ..insert('lạ', {'link': 'javascript:alert(1)', 'color': '#ff0000', 'size': 'large'})
      ..insert('\n', {'align': 'center', 'indent': 3})
      ..insert({'image': 'https://example.com/a.png'})
      ..insert('\n')
      ..insert({attachmentEmbedType: 'not json'})
      ..insert('\n')
      ..insert('x', {'link': docLinkScheme})
      ..insert('\n', {'list': 'bullet', 'indent': 9});
    final body = bodyOf(d);
    expect(body.validate(), isNull);
    expect([for (final b in body.blocks) (b.type, b.text, b.indent)], [
      (BlockType.paragraph, 'lạ', 3), // UX21: a paragraph keeps its indent (under a toggle)
      (BlockType.bullet, 'x', maxBlockIndent),
    ]);
    expect([for (final r in body.blocks.first.runs) (r.doc, r.url, r.marks.length)], [(null, null, 0)]);
    expect(body.blocks.last.runs.single.doc, isNull, reason: 'a link without an id is no link');
    expect(attachmentOfEmbed('{"hash":"h","name":"n","size":1,"mime":"m"}')?.name, 'n');
    expect(attachmentOfEmbed(3), isNull);
  });

  test('P05b T4: each sentence read aloud is at its offset in the Quill document, files and links included', () {
    final body = DocumentBody([
      ...rich().blocks,
      DocBlock('f2', BlockType.attachment, attachment: file),
      DocBlock('after', BlockType.paragraph, runs: [TextRun('Sau tệp. Còn nữa!')]),
    ]);
    final text = quillDocumentOf(body).toPlainText();
    expect(readingOf(body).last.text, 'Còn nữa!');
    final at = blockOffsetsOf(body);
    final sentences = readingOf(body);
    expect(sentences, isNotEmpty);
    for (final s in sentences) {
      expect(text.substring(at[s.blockId]! + s.start, at[s.blockId]! + s.end), s.text);
    }
  });

  test('P05b T4: the reading speed in flutter_tts terms: Android x2 is normal at 0.5, Windows +0.5', () {
    expect([for (final s in [0.5, 1.0, 2.0]) platformRateOf(s, TargetPlatform.android)], [0.25, 0.5, 1.0]);
    expect([for (final s in [0.5, 1.0, 2.0]) platformRateOf(s, TargetPlatform.windows)], [0.0, 0.5, 1.5]);
    expect(platformRateOf(9, TargetPlatform.windows), 1.5, reason: 'kept within 0.5-2');
  });

  group('UX21 (ADR-0137): toggles', () {
    DocBlock p(String id, String text, {int indent = 0, bool toggle = false}) =>
        DocBlock(id, BlockType.paragraph, runs: [TextRun(text)], indent: indent, toggle: toggle);
    DocumentBody trip() => DocumentBody([
          p('t', 'Chuyến đi', toggle: true),
          p('a', 'Vé', indent: 1),
          p('h', 'KS', indent: 1, toggle: true),
          p('h1', 'Phòng', indent: 2),
          DocBlock('f', BlockType.attachment, attachment: file, indent: 2),
          p('z', 'Sau'),
        ]);

    test('a toggle is a line of its kind; every line keeps its indent; the round trip is exact', () {
      final d = deltaOf(trip());
      final ops = d.toList();
      expect(ops[1].attributes, {'list': toggleListValue});
      expect(ops[3].attributes, {'indent': 1});
      expect(ops[5].attributes, {'list': toggleListValue, 'indent': 1});
      expect(bodyOf(d, ids: lineIdsOf(trip())).encode(), trip().encode());
    });

    test('a closed toggle: one fold line in its place, its blocks given back whole, ids and all', () {
      for (final closed in [<String>{'t'}, <String>{'h'}, <String>{'t', 'h'}]) {
        final d = deltaOf(trip(), closed: closed);
        final ids = lineIdsOf(trip(), closed: closed);
        final lines = q.Document.fromDelta(d).toPlainText().split('\n')..removeLast();
        expect(lines, hasLength(ids.length), reason: 'one id per line, $closed');
        expect(ids, contains(''), reason: 'the fold line has none');
        expect(bodyOf(d, ids: ids).encode(), trip().encode(), reason: '$closed');
        expect(editorLineIdsOf(d, ids: ids), ids);
      }
      final folded = q.Document.fromDelta(deltaOf(trip(), closed: {'t'})).toPlainText();
      expect(folded, isNot(contains('Vé')));
      expect(folded, contains('Sau'));
    });

    test('a toggle closed with nothing in it stays a line; an unknown fold is dropped', () {
      final b = DocumentBody([p('t', 'Trống', toggle: true), p('z', 'Sau')]);
      expect(lineIdsOf(b, closed: {'t'}), ['t', 'z']);
      expect(deltaOf(b, closed: {'t'}).toList().where((o) => o.data is Map), isEmpty);
      final d = Delta()
        ..insert({foldEmbedType: 'not a body'})
        ..insert('\n')
        ..insert('x\n');
      expect([for (final b in bodyOf(d).blocks) b.text], ['x']);
    });

    test('a toggle on a heading is not one (a toggle is a paragraph)', () {
      final d = Delta()
        ..insert('Tiêu đề')
        ..insert('\n', {'header': 1, 'list': toggleListValue});
      final b = bodyOf(d).blocks.single;
      expect((b.type, b.toggle), (BlockType.heading1, false));
    });
  });
}
