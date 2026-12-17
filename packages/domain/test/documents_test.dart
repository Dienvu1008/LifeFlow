// P05a T1 (ADR-0066): documents as pure values.
//   format    the body round-trips exactly; the same content gives the same
//             bytes (property over random bodies); a bad body is refused
//   rules     DOC-001 (no cycle), DOC-003 (a link resolves or shows broken),
//             DOC-004 (distinct relations), titles, limits
//   links     backlinks with the sentence around the link (C6)
//   search    the FTS5 query by the exact spelling (C4)
import 'dart:math';

import 'package:domain/domain.dart';
import 'package:test/test.dart';

const hash = 'sha256:0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef';

DocumentBody sample() => DocumentBody([
      DocBlock('b1', BlockType.heading1, runs: [TextRun('Chuyến đi Đà Nẵng')]),
      DocBlock('b2', BlockType.paragraph, runs: [
        TextRun('Đi vào '),
        TextRun('tháng Sáu', marks: {TextMark.italic, TextMark.bold}),
        TextRun('. Xem '),
        TextRun('Ghi chú họp', doc: 'doc-hop'),
        TextRun(' và '),
        TextRun('bản đồ', url: 'https://example.org/map'),
        TextRun('.'),
      ]),
      DocBlock('b3', BlockType.todo, runs: [TextRun('Đặt vé')], checked: true, indent: 1),
      DocBlock('b4', BlockType.bullet, runs: [TextRun('Kem chống nắng')]),
      DocBlock('b5', BlockType.attachment,
          attachment: const AttachmentRef(hash: hash, name: 'vé máy bay.pdf', size: 52000, mime: 'application/pdf')),
      DocBlock('b6', BlockType.paragraph),
    ]);

void main() {
  _previewTests();
  _pdfKindTests();
  toggleTests();
  group('format', () {
    test('a body round-trips exactly, ids, marks, links, ticks, indents and files included', () {
      final s = sample().encode();
      final back = DocumentBody.decode(s);
      expect(back.encode(), s);
      expect(back.blocks.map((b) => b.id), ['b1', 'b2', 'b3', 'b4', 'b5', 'b6']);
      expect((back.blocks[2].checked, back.blocks[2].indent), (true, 1));
      expect(back.blocks[4].attachment, sample().blocks[4].attachment);
      expect(back.blocks[1].runs[1].marks, {TextMark.bold, TextMark.italic});
    });

    test('the stored form is fixed: key order, marks in a fixed order, runs merged, empty runs dropped', () {
      final b = DocumentBody([
        DocBlock('x', BlockType.paragraph, runs: [
          TextRun('Ghi '),
          TextRun(''),
          TextRun('chú'),
          TextRun(' họp', marks: {TextMark.strike, TextMark.bold}),
        ])
      ]);
      expect(b.encode(),
          '{"v":1,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":"Ghi chú"},{"t":" họp","m":["bold","strike"]}]}]}');
    });

    test('two links side by side stay two; a link and plain text of the same marks do not merge', () {
      final b = DocBlock('x', BlockType.paragraph,
          runs: [TextRun('A', doc: 'd1'), TextRun('B', doc: 'd2'), TextRun('C'), TextRun('D', url: 'https://a.b')]);
      expect(b.runs.length, 4);
    });

    test('an empty run of another style does not split a run in two', () {
      final b = DocBlock('x', BlockType.paragraph,
          runs: [TextRun('Ghi '), TextRun('', marks: {TextMark.bold}), TextRun('chú')]);
      expect(b.runs, [TextRun('Ghi chú')]);
    });

    test('property: the same content always gives the same bytes, and decoding changes nothing', () {
      for (var seed = 0; seed < 200; seed++) {
        final body = _random(Random(seed));
        final once = body.encode();
        expect(DocumentBody.decode(once).encode(), once, reason: 'seed $seed');
        expect(_random(Random(seed)).encode(), once, reason: 'seed $seed: built again');
        expect(DocumentBody.decode(DocumentBody.decode(once).encode()).encode(), once);
      }
    });

    test('what is not a body is refused, never half read', () {
      for (final bad in [
        'not json',
        '[]',
        '{"blocks":[]}',
        '{"v":3,"blocks":[]}',
        '{"v":2,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":"a","c":"mauve"}]}]}',
        '{"v":2,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":"a","h":"red"}]}]}',
        '{"v":2,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":"a","c":1}]}]}',
        '{"v":1,"blocks":[{"id":"x"}]}',
        '{"v":1,"blocks":[{"id":"x","type":"table","runs":[]}]}',
        '{"v":1,"blocks":[{"id":"x","type":"paragraph"}]}',
        '{"v":1,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":"a","m":["shout"]}]}]}',
        '{"v":1,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":1}]}]}',
        '{"v":1,"blocks":[{"id":"x","type":"attachment","file":{"hash":"h"}}]}',
        '{"v":1,"blocks":[{"id":"x","type":"bullet","runs":[],"indent":"2"}]}',
      ]) {
        expect(() => DocumentBody.decode(bad), throwsFormatException, reason: bad);
      }
    });

    test('P06e: colours and highlights: a body without them is still version 1, byte for byte', () {
      expect(sample().usesColours, isFalse);
      expect(sample().encode(), startsWith('{"v":1,'));
      final c = DocumentBody([
        DocBlock('x', BlockType.paragraph, runs: [
          TextRun('Ghi '),
          TextRun('quan trọng', marks: {TextMark.bold}, color: TextColor.red, highlight: Highlight.yellow),
          TextRun(' chú', highlight: Highlight.blue),
        ])
      ]);
      expect(c.usesColours, isTrue);
      expect(c.encode(),
          '{"v":2,"blocks":[{"id":"x","type":"paragraph","runs":[{"t":"Ghi "},{"t":"quan trọng","m":["bold"],"c":"red","h":"yellow"},{"t":" chú","h":"blue"}]}]}');
      final back = DocumentBody.decode(c.encode());
      expect(back.blocks.single.runs, c.blocks.single.runs);
      expect(back.blocks.single.runs[1].color, TextColor.red);
      expect(back.blocks.single.runs[2].highlight, Highlight.blue);
      // Taking the colours away makes it version 1 again.
      final plain = DocumentBody([DocBlock('x', BlockType.paragraph, runs: [TextRun('Ghi quan trọng chú')])]);
      expect(plain.encode(), startsWith('{"v":1,'));
    });

    test('P06e: runs of another colour or highlight are not merged; the same ones are', () {
      final b = DocBlock('a', BlockType.paragraph, runs: [
        TextRun('a', color: TextColor.red),
        TextRun('b', color: TextColor.red),
        TextRun('c', color: TextColor.blue),
        TextRun('d', color: TextColor.blue, highlight: Highlight.pink),
        TextRun('e', highlight: Highlight.pink),
        TextRun('f', highlight: Highlight.pink),
        TextRun('g'),
      ]);
      expect([for (final r in b.runs) r.text], ['ab', 'c', 'd', 'ef', 'g']);
    });

    test('P06e: a link keeps its colours when its text follows a rename', () {
      final b = DocumentBody([
        DocBlock('a', BlockType.paragraph, runs: [
          TextRun('Họp cũ', doc: 'a', marks: {TextMark.bold}, color: TextColor.green, highlight: Highlight.yellow),
        ])
      ]);
      final r = withLinkTitles(b, (id) => 'Họp mới').blocks.single.runs.single;
      expect((r.text, r.color, r.highlight), ('Họp mới', TextColor.green, Highlight.yellow));
      expect(r.marks, {TextMark.bold});
    });
    test('the text a search indexes: every block, a file by its name', () {
      expect(sample().plainText(),
          'Chuyến đi Đà Nẵng\nĐi vào tháng Sáu. Xem Ghi chú họp và bản đồ.\nĐặt vé\nKem chống nắng\nvé máy bay.pdf\n');
    });
  });

  group('rules', () {
    test('a valid body passes; limits and shapes are checked', () {
      expect(sample().validate(), isNull);
      expect(DocumentBody.empty('b1').validate(), isNull);
      expect(DocumentBody([]).validate(), contains('at least one block'));
      expect(DocumentBody([DocBlock('a', BlockType.paragraph), DocBlock('a', BlockType.paragraph)]).validate(),
          contains('same id'));
      expect(DocumentBody([DocBlock('', BlockType.paragraph)]).validate(), contains('block id'));
      expect(DocumentBody([DocBlock('a', BlockType.bullet, indent: maxBlockIndent + 1)]).validate(), contains('indent'));
      expect(DocumentBody([DocBlock('a', BlockType.attachment)]).validate(), contains('names its file'));
      expect(
          DocumentBody([
            DocBlock('a', BlockType.attachment, attachment: const AttachmentRef(hash: 'md5:1', name: 'x', size: 1, mime: 'a/b'))
          ]).validate(),
          contains('sha256'));
      expect(
          DocumentBody([
            DocBlock('a', BlockType.paragraph, attachment: const AttachmentRef(hash: hash, name: 'x', size: 1, mime: 'a/b'))
          ]).validate(),
          contains('only an attachment'));
      expect(DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('x', doc: 'd', url: 'https://a.b')])]).validate(),
          contains('not both'));
      expect(DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('x', url: 'javascript:alert(1)')])]).validate(),
          contains('web link'));
      expect(DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('x', url: 'mailto:a@b.c')])]).validate(), isNull);
      final long = DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('x' * (maxDocumentTextLength + 1))])]);
      expect(long.validate(), contains('at most'));
      final many = DocumentBody([for (var i = 0; i <= maxDocumentBlocks; i++) DocBlock('b$i', BlockType.paragraph)]);
      expect(many.validate(), contains('blocks'));
    });

    test('titles: 1 to 200 characters after trimming', () {
      expect(documentTitleError('Ghi chú'), isNull);
      expect(documentTitleError('   '), isNotNull);
      expect(documentTitleError('x' * maxDocumentTitleLength), isNull);
      expect(documentTitleError('x' * (maxDocumentTitleLength + 1)), isNotNull);
    });

    test('DOC-001: no document goes under itself or one of its subdocuments', () {
      expect(DocumentTreeRules.moveError(docId: 'a', newParentId: null, newParentAncestorsIncludingSelf: {}), isNull);
      expect(DocumentTreeRules.moveError(docId: 'a', newParentId: 'b', newParentAncestorsIncludingSelf: {'b', 'r'}), isNull);
      expect(DocumentTreeRules.moveError(docId: 'a', newParentId: 'a', newParentAncestorsIncludingSelf: {'a'}), isNotNull);
      expect(DocumentTreeRules.moveError(docId: 'a', newParentId: 'c', newParentAncestorsIncludingSelf: {'c', 'b', 'a'}),
          isNotNull);
    });

    test('DOC-001 property: random moves checked by the rule never make a cycle', () {
      for (var seed = 0; seed < 50; seed++) {
        final rnd = Random(seed);
        final parent = <String, String?>{for (var i = 0; i < 12; i++) 'd$i': null};
        Set<String> chain(String id) {
          final out = <String>{};
          String? at = id;
          while (at != null && out.add(at)) {
            at = parent[at];
          }
          return out;
        }

        for (var step = 0; step < 80; step++) {
          final doc = 'd${rnd.nextInt(12)}';
          final to = rnd.nextInt(4) == 0 ? null : 'd${rnd.nextInt(12)}';
          final err = DocumentTreeRules.moveError(
              docId: doc, newParentId: to, newParentAncestorsIncludingSelf: to == null ? {} : chain(to));
          if (err == null) parent[doc] = to;
        }
        for (final id in parent.keys) {
          final seen = <String>{};
          String? at = id;
          while (at != null) {
            expect(seen.add(at), isTrue, reason: 'seed $seed: a cycle through $at');
            at = parent[at];
          }
        }
      }
    });

    test('DOC-003: a link resolves, or shows as in the trash or missing; it is never dropped', () {
      final docs = {'live': false, 'trashed': true};
      bool? lookup(String id) => docs[id];
      expect(resolveLink('live', lookup), LinkState.ok);
      expect(resolveLink('trashed', lookup), LinkState.inTrash);
      expect(resolveLink('gone', lookup), LinkState.missing);
      final b = DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('Cũ', doc: 'gone')])]);
      expect(DocumentBody.decode(b.encode()).blocks.single.runs.single.doc, 'gone', reason: 'kept as it was');
    });

    test('DOC-004: the tree, [[…]] links, web links and files are separate relations', () {
      final r = relationsOf(parentId: 'p', body: sample());
      expect(r.parent, 'p');
      expect(r.docLinks, {'doc-hop'});
      expect(r.webLinks, {'https://example.org/map'});
      expect(r.attachments, {hash});
      final linkedToParent = DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('Cha', doc: 'p')])]);
      final r2 = relationsOf(parentId: null, body: linkedToParent);
      expect(r2.parent, isNull, reason: 'a link to a document does not put it in the tree');
      expect(r2.docLinks, {'p'});
    });
  });

  group('backlinks', () {
    test('the sentence around each link; one entry per sentence', () {
      final b = DocumentBody([
        DocBlock('a', BlockType.paragraph, runs: [
          TextRun('Hôm qua trời mưa. Nhớ đọc '),
          TextRun('Ghi chú họp', doc: 'hop'),
          TextRun(' trước thứ Hai! Sau đó nghỉ.'),
        ]),
        DocBlock('b', BlockType.bullet, runs: [TextRun('Xem '), TextRun('họp', doc: 'hop')]),
        DocBlock('c', BlockType.paragraph, runs: [TextRun('Không liên quan', doc: 'khac')]),
      ]);
      expect(backlinkSnippets(b, 'hop'), ['Nhớ đọc Ghi chú họp trước thứ Hai!', 'Xem họp']);
      expect(backlinkSnippets(b, 'none'), isEmpty);
      final twice = DocumentBody([
        DocBlock('a', BlockType.paragraph,
            runs: [TextRun('Xem '), TextRun('họp', doc: 'hop'), TextRun(' và lại '), TextRun('họp', doc: 'hop'), TextRun('.')]),
      ]);
      expect(backlinkSnippets(twice, 'hop'), ['Xem họp và lại họp.'], reason: 'two links in one sentence: one entry');
    });

    test('a long sentence is cut around the link', () {
      final b = DocumentBody([
        DocBlock('a', BlockType.paragraph,
            runs: [TextRun('chữ ' * 100), TextRun('ĐÍCH', doc: 't'), TextRun(' chữ' * 100)])
      ]);
      final s = backlinkSnippets(b, 't').single;
      expect(s, contains('ĐÍCH'));
      expect(s.length, lessThanOrEqualTo(maxBacklinkSnippet + 2));
      expect((s.startsWith('…'), s.endsWith('…')), (true, true));
    });
  });

  group('link titles (T6, ADR-0071)', () {
    final titles = {'a': 'Ghi chú họp', 'b': 'Sách'};
    String? titleOf(String id) => titles[id];

    test('a link shows its target\'s current title; marks kept; a broken link keeps its text', () {
      final b = DocumentBody([
        DocBlock('x', BlockType.bullet, indent: 2, runs: [
          TextRun('Xem '),
          TextRun('Họp cũ', doc: 'a', marks: {TextMark.bold}),
          TextRun(' và '),
          TextRun('Đã xoá', doc: 'gone'),
        ]),
        DocBlock('y', BlockType.todo, checked: true, runs: [TextRun('Sách', doc: 'b'), TextRun(' web', url: 'https://x.vn')]),
      ]);
      final out = withLinkTitles(b, titleOf);
      expect(out.blocks[0].runs.map((r) => (r.text, r.doc, r.marks.map((m) => m.name).join())).toList(), [
        ('Xem ', null, ''),
        ('Ghi chú họp', 'a', 'bold'),
        (' và ', null, ''),
        ('Đã xoá', 'gone', ''),
      ]);
      expect((out.blocks[0].type, out.blocks[0].indent, out.blocks[1].checked), (BlockType.bullet, 2, true));
      expect(identical(withLinkTitles(out, titleOf), out), isTrue, reason: 'nothing to change: the same body');
      expect(out.blocks[1].runs.last.url, 'https://x.vn');
    });

    test('a title that would make the body too long leaves it as it was', () {
      final long = 'x' * (maxDocumentTextLength - 1);
      final b = DocumentBody([
        DocBlock('x', BlockType.paragraph, runs: [TextRun(long), TextRun('a', doc: 'a')]),
      ]);
      expect(identical(withLinkTitles(b, titleOf), b), isTrue);
    });
  });

  // P06b W4: the assistant's chat searches a whole question by any word.
  group('a question searched (P06b W4)', () {
    test('any of its words; common words and punctuation left out', () {
      expect(searchAnyQueryOf('Tôi có việc gì về thuế không?'), '"thuế"');
      expect(searchAnyQueryOf('Khi nào họp tổ dân phố?'), '"họp" OR "tổ" OR "dân" OR "phố"');
      expect(searchAnyQueryOf('What is in my tax return?'), '"tax" OR "return"');
      expect(searchAnyQueryOf('Gì vậy?'), isNull);
      expect(searchAnyQueryOf(''), isNull);
    });

    test('each word once, numbers kept, FTS syntax cannot break it, at most 12 words', () {
      expect(searchAnyQueryOf('Thuế thuế THUẾ 2026 năm 5'), '"Thuế" OR "2026" OR "năm" OR "5"');
      expect(searchAnyQueryOf('NEAR(xy) "yz" a*b'), '"NEAR" OR "xy" OR "yz"');
      final many = List.generate(20, (i) => 'từ$i').join(' ');
      expect(searchAnyQueryOf(many)!.split(' OR '), hasLength(12));
    });
  });
  group('search query (C4)', () {
    test('words must all be there; the last may be the start of a word', () {
      expect(searchQueryOf('ghi chú'), '"ghi" "chú"*');
      expect(searchQueryOf('ghi chú '), '"ghi" "chú"');
      expect(searchQueryOf('  '), isNull);
      expect(searchQueryOf(''), isNull);
    });

    test('quotes make a phrase; quotes and FTS syntax in words cannot break the query', () {
      expect(searchQueryOf('"ghi chú" họp'), '"ghi chú" "họp"*');
      expect(searchQueryOf('"ghi chú"'), '"ghi chú"');
      expect(searchQueryOf('a"b'), '"a" "b"*');
      expect(searchQueryOf('NEAR(x) OR y*'), '"NEAR(x)" "OR" "y*"*');
    });
  });
}

void _previewTests() {
  group('P06e: the preview of a document', () {
    DocBlock p(String id, String text, {BlockType type = BlockType.paragraph}) =>
        DocBlock(id, type, runs: [TextRun(text)]);
    final file = DocBlock('f', BlockType.attachment,
        attachment: const AttachmentRef(hash: 'sha256:0000000000000000000000000000000000000000000000000000000000000000', name: 'a.png', size: 1, mime: 'image/png'));

    test('a short document is shown whole, without files or empty blocks', () {
      final body = DocumentBody([p('1', 'Tiêu đề', type: BlockType.heading1), file, DocBlock('e', BlockType.paragraph), p('2', 'Nội dung.')]);
      final r = documentPreview(body);
      expect([for (final b in r.body.blocks) b.id], ['1', '2']);
      expect(r.cut, isFalse);
    });

    test('at most the given number of blocks; more left means cut', () {
      final body = DocumentBody([for (var i = 0; i < 5; i++) p('b$i', 'dòng $i')]);
      final r = documentPreview(body, maxBlocks: 3);
      expect([for (final b in r.body.blocks) b.id], ['b0', 'b1', 'b2']);
      expect(r.cut, isTrue);
      expect(documentPreview(body, maxBlocks: 5).cut, isFalse, reason: 'exactly all of them');
    });

    test('a long block is cut at the limit and ends with an ellipsis; its marks stay', () {
      final body = DocumentBody([
        DocBlock('a', BlockType.paragraph, runs: [TextRun('đầu ', marks: {TextMark.bold}), TextRun('x' * 50, color: TextColor.red), TextRun('sau', highlight: Highlight.pink)]),
        p('b', 'không tới'),
      ]);
      final r = documentPreview(body, maxChars: 20);
      final runs = r.body.blocks.single.runs;
      expect(r.cut, isTrue);
      expect(runs.first, TextRun('đầu ', marks: {TextMark.bold}));
      expect(runs[1], TextRun('x' * 16, color: TextColor.red));
      expect(runs.last.text, '…');
      expect(r.body.blocks.single.text.length, 4 + 16 + 1, reason: 'the run after the cut one is left out');
    });

    test('a block that ends exactly at the limit leaves the next one out and says so', () {
      final r = documentPreview(DocumentBody([p('a', 'x' * 20), p('b', 'sau')]), maxChars: 20);
      expect([for (final b in r.body.blocks) b.id], ['a']);
      expect(r.body.blocks.single.text, 'x' * 20, reason: 'no lone ellipsis block after it');
      expect(r.cut, isTrue);
    });

    test('a cut that falls after a space does not leave the space before the ellipsis', () {
      final r = documentPreview(DocumentBody([p('a', 'abc def ghi')]), maxChars: 4);
      expect(r.body.blocks.single.text, 'abc…');
    });
    test('an empty document, or one of files only, has an empty preview and is not cut', () {
      expect(documentPreview(DocumentBody.empty('a')).body.blocks, isEmpty);
      final r = documentPreview(DocumentBody([file]));
      expect(r.body.blocks, isEmpty);
      expect(r.cut, isFalse);
    });

    test('a block that fits to the last character is not cut', () {
      final r = documentPreview(DocumentBody([p('a', 'x' * 20)]), maxChars: 20);
      expect((r.body.blocks.single.text.length, r.cut), (20, false));
    });
  });
}
DocumentBody _random(Random rnd) {
  const words = ['Ghi', 'chú', 'họp', 'Đà', 'Nẵng', 'ăn', 'sách', ' ', '. ', '', 'quan trọng'];
  final blocks = <DocBlock>[];
  for (var i = 0; i < 1 + rnd.nextInt(12); i++) {
    final type = BlockType.values[rnd.nextInt(BlockType.values.length)];
    if (type == BlockType.attachment) {
      blocks.add(DocBlock('b$i', type,
          attachment: AttachmentRef(hash: hash, name: 'f$i.png', size: rnd.nextInt(9999), mime: 'image/png')));
      continue;
    }
    final runs = [
      for (var j = 0; j < rnd.nextInt(6); j++)
        TextRun(words[rnd.nextInt(words.length)],
            marks: {for (final m in TextMark.values) if (rnd.nextInt(4) == 0) m},
            doc: rnd.nextInt(5) == 0 ? 'd${rnd.nextInt(3)}' : null,
            color: rnd.nextInt(4) == 0 ? TextColor.values[rnd.nextInt(TextColor.values.length)] : null,
            highlight: rnd.nextInt(4) == 0 ? Highlight.values[rnd.nextInt(Highlight.values.length)] : null),
    ];
    blocks.add(DocBlock('b$i', type, runs: runs, checked: rnd.nextBool(), indent: rnd.nextInt(3)));
  }
  return DocumentBody(blocks);
}

void _pdfKindTests() {
  group('UX19 (ADR-0135): a PDF document', () {
    const pdf = AttachmentRef(hash: hash, name: 'Hóa đơn.PDF', size: 52000, mime: 'application/pdf');

    test('its kind is stored after the format version and read back; a text body is written as before', () {
      final b = DocumentBody.pdf('b1', pdf);
      expect(b.kind, DocumentKind.pdf);
      expect(b.pdfFile, pdf);
      final s = b.encode();
      expect(s, startsWith('{"v":1,"kind":"pdf","blocks":['));
      final back = DocumentBody.decode(s);
      expect(back.kind, DocumentKind.pdf);
      expect(back.pdfFile, pdf);
      expect(back.encode(), s);
      expect(sample().encode(), isNot(contains('"kind"')), reason: 'byte for byte as before');
      expect(DocumentBody.decode(sample().encode()).kind, DocumentKind.text);
      expect(sample().pdfFile, isNull, reason: 'a text document holding a PDF is not a PDF document');
      expect(DocumentBody([DocBlock('f', BlockType.attachment, attachment: pdf)]).pdfFile, isNull,
          reason: 'not even when the PDF is all it holds');
    });

    test('the kind of a stored body without reading it all', () {
      expect(documentKindOfStored(DocumentBody.pdf('b1', pdf).encode()), DocumentKind.pdf);
      expect(documentKindOfStored(sample().encode()), DocumentKind.text);
      expect(documentKindOfStored('{"v":2,"kind":"pdf","blocks":[]}'), DocumentKind.pdf);
      expect(documentKindOfStored('{"v":1,"kind":"flashcards","blocks":[]}'), DocumentKind.text, reason: 'a kind not known here');
      expect(documentKindOfStored('{"v":1,"blocks":[{"id":"b","type":"paragraph","runs":[{"t":"\\"kind\\":\\"pdf\\""}]}]}'),
          DocumentKind.text, reason: 'only right after the version');
      expect(documentKindOfStored('not json'), DocumentKind.text);
      expect(documentKindOfStored('{"v":1,"blocks":[],"kind":"pdf"}'), DocumentKind.text,
          reason: 'read where this app writes it, right after the version');
    });

    test('a kind this app does not know is a newer app\'s: not read', () {
      expect(() => DocumentBody.decode('{"v":1,"kind":"mindmap","blocks":[]}'), throwsFormatException);
      expect(() => DocumentBody.decode('{"v":1,"kind":"text","blocks":[]}'), throwsFormatException,
          reason: 'a text body is written without a kind');
    });

    test('it is its PDF file only', () {
      expect(DocumentBody.pdf('b1', pdf).validate(), isNull);
      expect(DocumentBody.pdf('b1', const AttachmentRef(hash: hash, name: 'scan.pdf', size: 1, mime: 'application/octet-stream')).validate(),
          isNull, reason: 'by its name when the type is generic');
      const png = AttachmentRef(hash: hash, name: 'a.png', size: 1, mime: 'image/png');
      expect(DocumentBody.pdf('b1', png).validate(), 'a PDF document is its PDF file only');
      expect(
          DocumentBody([DocBlock('b1', BlockType.attachment, attachment: pdf), DocBlock('b2', BlockType.paragraph)],
                  kind: DocumentKind.pdf)
              .validate(),
          'a PDF document is its PDF file only');
      expect(DocumentBody([DocBlock('b1', BlockType.paragraph)], kind: DocumentKind.pdf).validate(), 'a PDF document is its PDF file only');
    });

    test('link titles keep the kind; the text is the file\'s name, its file a relation', () {
      final b = DocumentBody.pdf('b1', pdf);
      expect(withLinkTitles(b, (_) => 'x').kind, DocumentKind.pdf);
      expect(b.plainText(), 'Hóa đơn.PDF');
      expect(relationsOf(parentId: null, body: b).attachments, {hash});
    });
  });
}

void toggleTests() {
  group('UX21 (ADR-0137): toggles', () {
    DocBlock p(String id, String text, {int indent = 0, bool toggle = false}) =>
        DocBlock(id, BlockType.paragraph, runs: [TextRun(text)], indent: indent, toggle: toggle);

    test('a toggle and the indents under it are stored and read back; a body without them is written as before', () {
      final b = DocumentBody([
        p('t', 'Chuyến đi', toggle: true),
        p('a', 'Vé', indent: 1),
        DocBlock('f', BlockType.attachment,
            attachment: const AttachmentRef(hash: hash, name: 'vé.pdf', size: 1, mime: 'application/pdf'), indent: 1),
        p('z', 'Sau'),
      ]);
      final s = b.encode();
      expect(s, contains('"toggle":true'));
      expect(s, startsWith('{"v":1,'), reason: 'no new format version');
      final back = DocumentBody.decode(s);
      expect([for (final x in back.blocks) (x.indent, x.toggle)], [(0, true), (1, false), (1, false), (0, false)]);
      expect(back.encode(), s);
      expect(sample().encode(), isNot(contains('"toggle"')));
      expect(DocumentBody([p('a', 'x')]).encode(), '{"v":1,"blocks":[{"id":"a","type":"paragraph","runs":[{"t":"x"}]}]}');
    });

    test('a toggle is a paragraph', () {
      expect(DocumentBody([p('t', 'x', toggle: true)]).validate(), isNull);
      expect(DocumentBody([DocBlock('h', BlockType.heading1, runs: [TextRun('x')], toggle: true)]).validate(), 'a toggle is a paragraph');
      expect(DocumentBody([p('t', 'x', indent: maxBlockIndent + 1)]).validate(), contains('an indent is'));
    });

    test('what a toggle holds: the blocks after it with a greater indent', () {
      final blocks = [
        p('t', 'A', toggle: true),
        p('a', 'a', indent: 1),
        p('h', 'H', indent: 1, toggle: true),
        p('h1', 'h', indent: 2),
        p('z', 'Z'),
      ];
      expect(toggleEnd(blocks, 0), 4);
      expect(toggleEnd(blocks, 2), 4);
      expect(toggleEnd(blocks, 4), 5, reason: 'holds nothing');
      expect(toggleEnd(blocks, 1), 2);
    });

    test('link titles keep a toggle and its indents', () {
      final b = DocumentBody([
        DocBlock('t', BlockType.paragraph, runs: [TextRun('Xem '), TextRun('cũ', doc: 'd1')], toggle: true),
        p('a', 'x', indent: 1),
      ]);
      final out = withLinkTitles(b, (_) => 'Mới');
      expect([for (final x in out.blocks) (x.indent, x.toggle)], [(0, true), (1, false)]);
    });
  });
  // UX29 (ADR-0145): a mind map document.
  group('a mind map document', () {
    test('its kind, its map and its text are stored and read back; the kind is read without the rest', () {
      final b = DocumentBody.mindMap('b1', '{"format":"x"}', 'Ideas\nOne');
      final s = b.encode();
      expect(s, startsWith('{"v":1,"kind":"mindmap","blocks":['));
      expect(s, endsWith(',"map":"{\\"format\\":\\"x\\"}"}'));
      expect(documentKindOfStored(s), DocumentKind.mindmap);
      final back = DocumentBody.decode(s);
      expect((back.kind, back.mapData, back.plainText()), (DocumentKind.mindmap, '{"format":"x"}', 'Ideas\nOne'));
      expect(back.encode(), s);
      expect(b.validate(), isNull);
      expect(DocumentBody.mindMap('b1', '{}', '').validate(), isNull, reason: 'no text yet');
    });

    test('refused: no map, a map too long, more than its one paragraph, a map on another kind', () {
      expect(() => DocumentBody.decode('{"v":1,"kind":"mindmap","blocks":[]}'), throwsFormatException);
      expect(DocumentBody.mindMap('b1', '', 'x').validate(), isNotNull);
      expect(DocumentBody.mindMap('b1', 'x' * (maxMindMapDataLength + 1), 'x').validate(), isNotNull);
      expect(
          DocumentBody([DocBlock('a', BlockType.paragraph), DocBlock('b', BlockType.paragraph)], kind: DocumentKind.mindmap, mapData: '{}')
              .validate(),
          isNotNull);
      expect(DocumentBody([DocBlock('a', BlockType.paragraph)], mapData: '{}').validate(), isNotNull);
      expect(DocumentBody.decode('{"v":1,"blocks":[],"map":"{}"}').mapData, isNull, reason: 'a text body reads no map');
    });

    test('a link title update keeps the map', () {
      final b = DocumentBody.mindMap('b1', '{}', 'x');
      expect(withLinkTitles(b, (_) => 'T').mapData, '{}');
    });
  });
  // S5-2 (ADR-0150): a sketch's catalog entry.
  group('a sketch entry', () {
    test('its kind is stored and read back, without the drawing; the kind is read without the rest', () {
      final b = DocumentBody.sketch('b1');
      final s = b.encode();
      expect(s, '{"v":1,"kind":"sketch","blocks":[{"id":"b1","type":"paragraph","runs":[]}]}');
      expect(documentKindOfStored(s), DocumentKind.sketch);
      final back = DocumentBody.decode(s);
      expect((back.kind, back.mapData, back.plainText()), (DocumentKind.sketch, null, ''));
      expect(back.encode(), s);
      expect(b.validate(), isNull);
      expect(DocumentKind.sketch.holdsData, isFalse, reason: 'no engine text in the body');
    });

    test('refused: text in it, a second block, another kind of block, a map', () {
      expect(DocumentBody([DocBlock('a', BlockType.paragraph, runs: [TextRun('x')])], kind: DocumentKind.sketch).validate(), contains('one empty paragraph'));
      expect(DocumentBody([DocBlock('a', BlockType.paragraph), DocBlock('b', BlockType.paragraph)], kind: DocumentKind.sketch).validate(), isNotNull);
      expect(DocumentBody([DocBlock('a', BlockType.heading1)], kind: DocumentKind.sketch).validate(), isNotNull);
      expect(DocumentBody([DocBlock('a', BlockType.paragraph)], kind: DocumentKind.sketch, mapData: '{}').validate(), isNotNull);
    });

    test('a build that does not know the kind refuses the entry, so it never writes over it', () {
      // What an older build does with a kind it has no case for.
      expect(() => DocumentBody.decode('{"v":1,"kind":"hologram","blocks":[]}'), throwsFormatException);
      expect(documentKindOfStored('{"v":1,"kind":"hologram","blocks":[]}'), DocumentKind.text, reason: 'read where this app writes it');
    });

    test('link title updates keep the kind', () {
      expect(withLinkTitles(DocumentBody.sketch('b1'), (_) => 'T').kind, DocumentKind.sketch);
    });
  });
  // UX30 (ADR-0146): a flowchart document.
  group('a flowchart document', () {
    test('its kind, its map and its text are stored and read back; the kind is read without the rest', () {
      final b = DocumentBody.flowchart('b1', '{"format":"f"}', 'Start\nEnd');
      final s = b.encode();
      expect(s, startsWith('{"v":1,"kind":"flowchart","blocks":['));
      expect(s, endsWith(',"map":"{\\"format\\":\\"f\\"}"}'));
      expect(documentKindOfStored(s), DocumentKind.flowchart);
      final back = DocumentBody.decode(s);
      expect((back.kind, back.mapData, back.plainText()), (DocumentKind.flowchart, '{"format":"f"}', 'Start\nEnd'));
      expect(back.encode(), s);
      expect(b.validate(), isNull);
      expect(DocumentBody.flowchart('b1', '{}', '').validate(), isNull, reason: 'no text yet');
    });

    test('only a mind map and a flowchart hold a map', () {
      expect([for (final k in DocumentKind.values) if (k.holdsData) k], [DocumentKind.mindmap, DocumentKind.flowchart]);
    });

    test('refused: no map, a map too long, more than its one paragraph, a file block', () {
      expect(() => DocumentBody.decode('{"v":1,"kind":"flowchart","blocks":[]}'), throwsFormatException);
      expect(() => DocumentBody.decode('{"v":1,"kind":"flowchart","blocks":[],"map":3}'), throwsFormatException);
      expect(DocumentBody.flowchart('b1', '', 'x').validate(), 'a flowchart document holds its map');
      expect(DocumentBody.flowchart('b1', 'x' * (maxMindMapDataLength + 1), 'x').validate(), contains('a flowchart holds at most'));
      expect(DocumentBody.flowchart('b1', 'x' * maxMindMapDataLength, 'x').validate(), isNull);
      expect(
          DocumentBody([DocBlock('a', BlockType.paragraph), DocBlock('b', BlockType.paragraph)], kind: DocumentKind.flowchart, mapData: '{}')
              .validate(),
          'a flowchart document has one paragraph: its text');
      expect(
          DocumentBody([DocBlock('a', BlockType.heading1)], kind: DocumentKind.flowchart, mapData: '{}').validate(),
          'a flowchart document has one paragraph: its text');
      expect(DocumentBody.pdf('b1', const AttachmentRef(hash: hash, name: 'a.pdf', size: 1, mime: 'application/pdf')).encode(),
          isNot(contains('"map"')), reason: 'a PDF writes no map');
    });

    test('a link title update keeps the kind and the map', () {
      final out = withLinkTitles(DocumentBody.flowchart('b1', '{}', 'x'), (_) => 'T');
      expect((out.kind, out.mapData), (DocumentKind.flowchart, '{}'));
    });
  });
}
