// P07 T2 (ADR-0108; D4): the packages of this device, against a local HTTP server.
//   download  kept only after its size and SHA-256 are checked, and when it is a
//             package this build can read; progress; a stopped download resumes
//             with a range request; a server that ignores the range starts again;
//             a wrong file is deleted; only HTTPS (a loopback address for tests)
//   index     what is installed survives a restart; delete; a second download
//             replaces the first
//   use       the installed packages are providers for the router
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import 'package:application/application.dart';
import 'package:crypto/crypto.dart';
import 'package:foundation/foundation.dart';
import 'package:infrastructure/infrastructure.dart';
import 'package:test/test.dart';
import 'dictionary_package_test.dart' show lmf, meta;

class _Server {
  _Server(this.bytes);
  Uint8List bytes;
  late HttpServer http;
  final ranges = <String?>[];
  bool honorRange = true;
  int? cutAfter;

  Future<void> start() async {
    http = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    http.listen((req) async {
      final range = req.headers.value('range');
      ranges.add(range);
      var start = 0;
      if (range != null && honorRange) {
        start = int.parse(RegExp(r'bytes=(\d+)-').firstMatch(range)!.group(1)!);
        req.response.statusCode = 206;
        req.response.headers.set('content-range', 'bytes $start-${bytes.length - 1}/${bytes.length}');
      }
      final body = bytes.sublist(start);
      req.response.contentLength = body.length;
      if (cutAfter != null && cutAfter! < body.length) {
        final s = await req.response.detachSocket(writeHeaders: true);
        s.add(body.sublist(0, cutAfter));
        await s.flush();
        s.destroy();
        return;
      }
      for (var i = 0; i < body.length; i += 1024) {
        req.response.add(body.sublist(i, min(i + 1024, body.length)));
        await req.response.flush();
        await Future<void>.delayed(const Duration(milliseconds: 2));
      }
      await req.response.close();
    });
  }

  String get url => 'http://127.0.0.1:${http.port}/oewn.lfdict';
}

void main() {
  late Directory dir;
  late Uint8List bytes;
  late _Server server;

  DictionaryPackageInfo info({String? sha, String? url, int? size}) => DictionaryPackageInfo(
        id: 'oewn',
        name: 'Open English WordNet',
        language: LanguageCode.en,
        fileName: 'oewn.lfdict',
        url: url ?? server.url,
        sizeBytes: size ?? bytes.length,
        sha256: sha ?? sha256.convert(bytes).toString(),
        license: 'CC BY 4.0',
        attribution: 'Open English WordNet (CC BY 4.0)',
        version: '2025+',
      );

  FileDictionaryPackageService service(List<DictionaryPackageInfo> list) =>
      FileDictionaryPackageService(Directory('${dir.path}/dictionaries'), list: list);

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('lifeflow_dictpk_');
    final built = '${dir.path}/built.lfdict';
    // a package big enough to arrive in many pieces: many entries
    final xml = StringBuffer(lmf.substring(0, lmf.indexOf('</Lexicon>')));
    final rnd = Random(3);
    for (var i = 0; i < 600; i++) {
      xml.write('<LexicalEntry id="e$i"><Lemma writtenForm="word$i" partOfSpeech="n"/><Sense id="x$i" synset="y$i"/></LexicalEntry>');
      xml.write('<Synset id="y$i" members="e$i" partOfSpeech="n"><Definition>meaning number $i ${rnd.nextInt(1 << 30)}</Definition></Synset>');
    }
    xml.write('</Lexicon></LexicalResource>');
    await buildWordNetPackage(xml: Stream.value(utf8.encode(xml.toString())), outPath: built, meta: meta());
    bytes = File(built).readAsBytesSync();
    server = _Server(bytes);
    await server.start();
  });
  tearDown(() async {
    await server.http.close(force: true);
    dir.deleteSync(recursive: true);
  });

  group('download', () {
    test('kept only after its size and SHA-256 are checked; progress to the end; readable', () async {
      final svc = service([info()]);
      final seen = <int>[];
      final got = await svc.download('oewn', onProgress: (r, t) => seen.add(r));
      expect(seen.last, bytes.length);
      expect(seen, orderedEquals([...seen]..sort()));
      expect((got.id, got.language, got.license, got.version), ('oewn', LanguageCode.en, 'CC BY 4.0', '2025+'));
      expect(File(got.path).readAsBytesSync(), bytes);
      expect(File('${got.path}.part').existsSync(), isFalse);
      expect(await svc.installed(), hasLength(1));
      expect(readPackageMeta(got.path).entries, greaterThan(600));
    });

    test('the installed packages are providers for the router; a word is found offline', () async {
      final svc = service([info()]);
      await svc.download('oewn');
      final providers = await svc.providers();
      addTearDown(() {
        for (final p in providers) {
          p.close();
        }
      });
      final o = await DictionaryRouter(providers: providers).lookup(LookupQuery(text: 'word42', language: LanguageCode.en));
      expect(o.answeredBy, 'package:oewn');
      expect(o.entries.single.source.line, 'Open English WordNet · CC BY 4.0');
    });

    test('a stopped download keeps what came and the next try resumes with a range request', () async {
      final svc = service([info()]);
      server.cutAfter = bytes.length ~/ 3;
      await expectLater(svc.download('oewn'), throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.network)));
      final part = File('${dir.path}/dictionaries/oewn.lfdict.part');
      expect(part.lengthSync(), bytes.length ~/ 3);
      server.cutAfter = null;
      server.ranges.clear();
      final got = await svc.download('oewn');
      expect(server.ranges.single, 'bytes=${bytes.length ~/ 3}-');
      expect(File(got.path).readAsBytesSync(), bytes);
    });

    test('cancel stops after the piece being written; what came stays for the next try', () async {
      final svc = service([info()]);
      final cancel = AiCancel();
      await expectLater(
        svc.download('oewn', cancel: cancel, onProgress: (r, t) {
          if (r > bytes.length ~/ 4) cancel.cancel();
        }),
        throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.cancelled)),
      );
      final kept = File('${dir.path}/dictionaries/oewn.lfdict.part').lengthSync();
      expect(kept, greaterThan(bytes.length ~/ 4));
      expect(kept, lessThan(bytes.length));
      expect(await svc.installed(), isEmpty);
      final again = await svc.download('oewn');
      expect(File(again.path).readAsBytesSync(), bytes);
    });

    test('a server that ignores the range sends the whole file: it starts again', () async {
      final svc = service([info()]);
      server.cutAfter = bytes.length ~/ 2;
      await expectLater(svc.download('oewn'), throwsA(isA<DictionaryFailure>()));
      server.cutAfter = null;
      server.honorRange = false;
      final got = await svc.download('oewn');
      expect(File(got.path).readAsBytesSync(), bytes);
    });

    test('a file that is not the pinned one is deleted, not kept', () async {
      final svc = service([info(sha: 'a' * 64)]);
      await expectLater(svc.download('oewn'), throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.hashMismatch)));
      expect(Directory('${dir.path}/dictionaries').listSync().whereType<File>().map((f) => f.path.split(RegExp(r'[\\/]')).last), isNot(contains('oewn.lfdict')));
      expect(File('${dir.path}/dictionaries/oewn.lfdict.part').existsSync(), isFalse);
      expect(await svc.installed(), isEmpty);
      final wrongSize = service([info(size: bytes.length - 5)]);
      await expectLater(wrongSize.download('oewn'), throwsA(isA<DictionaryFailure>()));
    });

    test('a file with the right hash that is not a package this build can read is deleted', () async {
      final junk = Uint8List.fromList([for (var i = 0; i < 3000; i++) i % 253]);
      server.bytes = junk;
      final svc = service([info(sha: sha256.convert(junk).toString(), size: junk.length)]);
      await expectLater(svc.download('oewn'), throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.unreadable)));
      expect(File('${dir.path}/dictionaries/oewn.lfdict.part').existsSync(), isFalse);
      expect(await svc.installed(), isEmpty);
    });

    test('only HTTPS (a loopback address for tests); only a package of the list; one download of a package at a time', () async {
      await expectLater(service([info(url: 'http://example.org/x.lfdict')]).download('oewn'),
          throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.insecureUrl)));
      await expectLater(service([info()]).download('nope'), throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.unknownPackage)));
      final svc = service([info()]);
      final first = svc.download('oewn');
      await expectLater(svc.download('oewn'), throwsA(isA<DictionaryFailure>().having((f) => f.kind, 'kind', DictionaryFailureKind.busy)));
      await first;
    });
  });

  group('the index', () {
    test('what is installed survives a restart; a second download replaces the first; delete takes the file', () async {
      final svc = service([info()]);
      await svc.download('oewn');
      final restarted = service([info()]);
      expect((await restarted.installed()).single.id, 'oewn');
      await restarted.download('oewn');
      expect(await restarted.installed(), hasLength(1));
      await restarted.delete('oewn');
      expect(await restarted.installed(), isEmpty);
      expect(File('${dir.path}/dictionaries/oewn.lfdict').existsSync(), isFalse);
      await restarted.delete('oewn'); // nothing to delete: no error
    });

    test('a package whose file is gone is not listed; a broken index reads as empty', () async {
      final svc = service([info()]);
      final got = await svc.download('oewn');
      File(got.path).deleteSync();
      expect(await svc.installed(), isEmpty);
      File('${dir.path}/dictionaries/dictionaries.json').writeAsStringSync('not json');
      expect(await svc.installed(), isEmpty);
    });

    test('a package that cannot be opened is left out of the providers', () async {
      final svc = service([info()]);
      final got = await svc.download('oewn');
      File(got.path).writeAsBytesSync([1, 2, 3]);
      expect(await svc.providers(), isEmpty);
    });

    test('the pinned list of the app: every entry has an HTTPS address, a size, a SHA-256, a license and an attribution', () {
      for (final p in dictionaryCatalog) {
        expect(Uri.parse(p.url).scheme, 'https', reason: p.id);
        expect(p.sha256, matches(RegExp(r'^[0-9a-f]{64}$')), reason: p.id);
        expect(p.sizeBytes, greaterThan(0), reason: p.id);
        expect(p.license, isNotEmpty, reason: p.id);
        expect(p.attribution, isNotEmpty, reason: p.id);
      }
      expect({for (final p in dictionaryCatalog) p.id}, hasLength(dictionaryCatalog.length));
    });
  });
}
