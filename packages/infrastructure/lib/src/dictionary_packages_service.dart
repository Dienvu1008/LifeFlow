// P07 T2 (ADR-0108; D4): the dictionary packages of this device, downloaded from
// a pinned list after the person agrees (the UI shows the size first). Checked
// by size and SHA-256 before they are kept; a stopped download resumes with a
// range request; only HTTPS (a loopback address for tests). Like the models of
// P06 (ADR-0083), in a folder of the app, not of a profile.
import 'dart:convert';
import 'dart:io';
import 'package:application/application.dart';
import 'package:crypto/crypto.dart';
import 'package:foundation/foundation.dart';
import 'package:http/http.dart' as http;
import 'dictionary_package.dart';

bool _loopback(Uri u) => u.host == 'localhost' || u.host == '127.0.0.1' || u.host == '::1';

class FileDictionaryPackageService implements DictionaryPackages {
  FileDictionaryPackageService(this.folder, {http.Client? client, List<DictionaryPackageInfo> list = dictionaryCatalog})
      : _client = client ?? http.Client(),
        _list = list;

  final Directory folder;
  final http.Client _client;
  final List<DictionaryPackageInfo> _list;
  final _busy = <String>{};

  File get _index => File('${folder.path}${Platform.pathSeparator}dictionaries.json');
  String _path(String file) => '${folder.path}${Platform.pathSeparator}$file';

  Future<List<Map>> _read() async {
    if (!await _index.exists()) return [];
    try {
      return ((jsonDecode(await _index.readAsString()) as Map)['packages'] as List).cast<Map>();
    } on Object {
      return [];
    }
  }

  Future<void> _write(List<Map> packages) async {
    await folder.create(recursive: true);
    final tmp = File('${_index.path}.tmp');
    await tmp.writeAsString(jsonEncode({'packages': packages}), flush: true);
    await tmp.rename(_index.path);
  }

  InstalledDictionary _installed(Map m) => InstalledDictionary(
        id: m['id'] as String,
        name: m['name'] as String,
        language: LanguageCode.parse(m['language'] as String),
        path: _path(m['file'] as String),
        sizeBytes: m['sizeBytes'] as int,
        sha256: m['sha256'] as String,
        license: m['license'] as String,
        version: m['version'] as String,
      );

  @override
  List<DictionaryPackageInfo> catalog() => List.unmodifiable(_list);

  @override
  Future<List<InstalledDictionary>> installed() async => [
        for (final m in await _read())
          if (File(_path(m['file'] as String)).existsSync()) _installed(m),
      ];

  @override
  Future<InstalledDictionary> download(String id, {void Function(int received, int total)? onProgress, AiCancel? cancel}) async {
    final info = _list.where((p) => p.id == id).firstOrNull;
    if (info == null) throw DictionaryFailure(DictionaryFailureKind.unknownPackage, id);
    final uri = Uri.parse(info.url);
    if (uri.scheme != 'https' && !_loopback(uri)) throw DictionaryFailure(DictionaryFailureKind.insecureUrl, info.url);
    if (!_busy.add(id)) throw DictionaryFailure(DictionaryFailureKind.busy, id);
    try {
      await folder.create(recursive: true);
      final part = File(_path('${info.fileName}.part'));
      var have = await part.exists() ? await part.length() : 0;
      if (have > info.sizeBytes) {
        await part.delete();
        have = 0;
      }
      if (have < info.sizeBytes) {
        final req = http.Request('GET', uri);
        if (have > 0) req.headers['range'] = 'bytes=$have-';
        final http.StreamedResponse res;
        try {
          res = await _client.send(req);
        } on Object catch (e) {
          throw DictionaryFailure(DictionaryFailureKind.network, '$e');
        }
        if (res.statusCode == 200) {
          have = 0; // the server sends the whole file
        } else if (res.statusCode != 206 || !(res.headers['content-range'] ?? '').startsWith('bytes $have-')) {
          await res.stream.drain<void>();
          throw DictionaryFailure(DictionaryFailureKind.network, 'HTTP ${res.statusCode}');
        }
        final out = await part.open(mode: have == 0 ? FileMode.write : FileMode.append);
        try {
          await for (final chunk in res.stream) {
            have += chunk.length;
            if (have > info.sizeBytes) break;
            await out.writeFrom(chunk);
            onProgress?.call(have, info.sizeBytes);
            // A stop takes effect after the chunk being written; what came is
            // kept for the next try, and a file already whole is kept whole.
            if ((cancel?.isCancelled ?? false) && have < info.sizeBytes) {
              throw const DictionaryFailure(DictionaryFailureKind.cancelled);
            }
          }
        } on DictionaryFailure {
          rethrow;
        } on Object catch (e) {
          throw DictionaryFailure(DictionaryFailureKind.network, '$e');
        } finally {
          await out.close();
        }
      }
      final size = await part.length();
      final digest = size == info.sizeBytes ? (await sha256.bind(part.openRead()).first).toString() : '';
      if (digest != info.sha256) {
        await part.delete();
        throw DictionaryFailure(DictionaryFailureKind.hashMismatch, 'size $size');
      }
      // The right file, and one this build can read.
      final DictionaryPackageMeta meta;
      try {
        meta = readPackageMeta(part.path);
      } on DictionaryFailure {
        await part.delete();
        rethrow;
      }
      final dest = _path(info.fileName);
      if (await File(dest).exists()) await File(dest).delete();
      await part.rename(dest);
      final entry = {
        'id': info.id,
        'name': meta.name,
        'language': meta.language.value,
        'file': info.fileName,
        'sizeBytes': info.sizeBytes,
        'sha256': info.sha256,
        'license': meta.source.license,
        'version': meta.source.version ?? info.version,
      };
      await _write([
        for (final m in await _read())
          if (m['id'] != id) m,
        entry,
      ]);
      return _installed(entry);
    } finally {
      _busy.remove(id);
    }
  }

  @override
  Future<void> delete(String id) async {
    final all = await _read();
    for (final m in all.where((m) => m['id'] == id)) {
      final f = File(_path(m['file'] as String));
      if (await f.exists()) await f.delete();
    }
    await _write([for (final m in all) if (m['id'] != id) m]);
  }

  /// The providers of the packages installed: one per package, to give to a
  /// `DictionaryRouter`. A package that cannot be opened is left out.
  Future<List<SqliteDictionaryProvider>> providers() async {
    final out = <SqliteDictionaryProvider>[];
    for (final p in await installed()) {
      try {
        out.add(SqliteDictionaryProvider.open(p.path));
      } on DictionaryFailure {
        continue;
      }
    }
    return out;
  }
}

/// The packages the app offers, pinned (HTTPS, size, SHA-256, license). Empty
/// until the first package is built and hosted (P07 T4).
const List<DictionaryPackageInfo> dictionaryCatalog = [];