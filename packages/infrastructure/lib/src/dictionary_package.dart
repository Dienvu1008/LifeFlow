// P07 T2 (ADR-0108; p07-plan.md D3, D4): a dictionary package is one read-only
// SQLite file for one language: its manifest (`meta`: name, license, the notice
// its license asks for, version, counts), the entries (one row per headword and
// part of speech, the senses as JSON), and the other written forms of a
// headword (`forms`: "went" for "go"). It is Public data (data-classification
// §1), downloaded after the person agrees, opened without loading it into
// memory, and never written to by the app.
import 'dart:convert';
import 'package:application/application.dart';
import 'package:domain/domain.dart';
import 'package:foundation/foundation.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:unorm_dart/unorm_dart.dart' as unorm;

/// The version of the file format this build reads and writes.
const dictionaryPackageFormat = 1;

/// What a package says about itself.
class DictionaryPackageMeta {
  const DictionaryPackageMeta({
    required this.id,
    required this.name,
    required this.language,
    required this.source,
    required this.notice,
    this.entries = 0,
    this.forms = 0,
  });

  /// `oewn`.
  final String id;

  /// "Open English WordNet".
  final String name;
  final LanguageCode language;

  /// The source with its license, attribution and version (LF-INV-DICT-002).
  final LexicalSource source;

  /// The whole notice the licenses ask to keep on every copy.
  final String notice;
  final int entries;
  final int forms;
}

/// One headword in one part of speech, as written into a package.
class PackageEntry {
  PackageEntry({required this.headword, required this.senses, this.partOfSpeech, this.pronunciations = const [], this.forms = const []});

  final String headword;
  final String? partOfSpeech;
  final List<Sense> senses;
  final List<Pronunciation> pronunciations;

  /// The other written forms (irregular inflections, variants).
  final List<String> forms;
}

/// The key a headword is found by: NFC, lower case, one space between words,
/// a typographic apostrophe made straight. The same for what is written and
/// what is looked up.
String lookupKey(String text) =>
    unorm.nfc(text).trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ').replaceAll('\u2019', "'");

final _edges = RegExp(r'^[^\p{L}\p{N}]+|[^\p{L}\p{N}]+$', unicode: true);

/// [lookupKey] without the punctuation at the ends ("bank," → "bank").
String _stripEdges(String key) => key.replaceAll(_edges, '');

const _schema = '''
CREATE TABLE meta(key TEXT PRIMARY KEY, value TEXT NOT NULL) WITHOUT ROWID;
CREATE TABLE entries(id INTEGER PRIMARY KEY, key TEXT NOT NULL, headword TEXT NOT NULL, pos TEXT, body TEXT NOT NULL);
CREATE TABLE forms(key TEXT NOT NULL, entry_id INTEGER NOT NULL);
''';

/// Writes a package file. Used by the builder and by tests; never by the app.
class DictionaryPackageWriter {
  DictionaryPackageWriter(String path, this._meta) : _db = sqlite3.open(path) {
    _db.execute('PRAGMA journal_mode = OFF');
    _db.execute('PRAGMA synchronous = OFF');
    _db.execute(_schema);
    _db.execute('BEGIN');
    _entry = _db.prepare('INSERT INTO entries(key, headword, pos, body) VALUES (?, ?, ?, ?)');
    _form = _db.prepare('INSERT INTO forms(key, entry_id) VALUES (?, ?)');
  }

  final Database _db;
  final DictionaryPackageMeta _meta;
  late final PreparedStatement _entry;
  late final PreparedStatement _form;
  var _entries = 0;
  var _forms = 0;

  void add(PackageEntry e) {
    final body = jsonEncode({
      's': [
        for (final s in e.senses)
          {
            'd': s.definition,
            if (s.examples.isNotEmpty) 'e': s.examples,
            if (s.synonyms.isNotEmpty) 'y': s.synonyms,
          }
      ],
      if (e.pronunciations.isNotEmpty)
        'p': [
          for (final p in e.pronunciations)
            {
              if (p.ipa != null) 'i': p.ipa,
              if (p.arpabet != null) 'a': p.arpabet,
              if (p.variant != null) 'v': p.variant,
            }
        ],
    });
    _entry.execute([lookupKey(e.headword), e.headword, e.partOfSpeech, body]);
    final id = _db.lastInsertRowId;
    _entries++;
    final own = lookupKey(e.headword);
    for (final f in {for (final f in e.forms) lookupKey(f)}) {
      if (f.isEmpty || f == own) continue;
      _form.execute([f, id]);
      _forms++;
    }
  }

  /// Writes the manifest and the indexes, and closes the file.
  void close() {
    _entry.close();
    _form.close();
    final meta = {
      'format': '$dictionaryPackageFormat',
      'id': _meta.id,
      'name': _meta.name,
      'language': _meta.language.value,
      'source_name': _meta.source.name,
      'license': _meta.source.license,
      'attribution': _meta.source.attribution,
      'notice': _meta.notice,
      'version': _meta.source.version ?? '',
      'url': _meta.source.url ?? '',
      'entries': '$_entries',
      'forms': '$_forms',
    };
    for (final m in meta.entries) {
      _db.execute('INSERT INTO meta(key, value) VALUES (?, ?)', [m.key, m.value]);
    }
    _db.execute('CREATE INDEX entries_key ON entries(key)');
    _db.execute('CREATE INDEX forms_key ON forms(key)');
    _db.execute('COMMIT');
    _db.execute('VACUUM');
    _db.close();
  }
}

/// Reads the manifest of the package at [path], or throws
/// [DictionaryFailure] (`unreadable`) when it is not one this build can read.
DictionaryPackageMeta readPackageMeta(String path) {
  final db = _open(path);
  try {
    return _meta(db);
  } finally {
    db.close();
  }
}

Database _open(String path) {
  try {
    return sqlite3.open(path, mode: OpenMode.readOnly);
  } on SqliteException catch (e) {
    throw DictionaryFailure(DictionaryFailureKind.unreadable, e.message);
  }
}

DictionaryPackageMeta _meta(Database db) {
  final Map<String, String> m;
  try {
    m = {for (final r in db.select('SELECT key, value FROM meta')) r['key'] as String: r['value'] as String};
  } on SqliteException catch (e) {
    throw DictionaryFailure(DictionaryFailureKind.unreadable, e.message);
  }
  if (m['format'] != '$dictionaryPackageFormat') {
    throw DictionaryFailure(DictionaryFailureKind.unreadable, 'format ${m['format']}');
  }
  try {
    return DictionaryPackageMeta(
      id: m['id']!,
      name: m['name']!,
      language: LanguageCode.parse(m['language']!),
      source: LexicalSource(
        name: m['source_name']!,
        license: m['license']!,
        attribution: m['attribution']!,
        version: m['version']!.isEmpty ? null : m['version'],
        url: m['url']!.isEmpty ? null : m['url'],
      ),
      notice: m['notice']!,
      entries: int.parse(m['entries']!),
      forms: int.parse(m['forms']!),
    );
  } on Object catch (e) {
    throw DictionaryFailure(DictionaryFailureKind.unreadable, '$e');
  }
}

/// Looks words up in one package, offline.
class SqliteDictionaryProvider implements DictionaryProvider {
  SqliteDictionaryProvider._(this._db, this.meta);

  /// Opens the package at [path] for reading; throws [DictionaryFailure] when it
  /// is not a package this build can read.
  factory SqliteDictionaryProvider.open(String path) {
    final db = _open(path);
    try {
      return SqliteDictionaryProvider._(db, _meta(db));
    } on Object {
      db.close();
      rethrow;
    }
  }

  final Database _db;
  final DictionaryPackageMeta meta;

  @override
  String get id => 'package:${meta.id}';

  @override
  String get name => meta.name;

  @override
  LookupSite get site => LookupSite.device;

  @override
  bool serves(LanguageCode language) => language == meta.language;

  void close() => _db.close();

  @override
  Future<List<LexicalEntry>> lookup(LookupQuery query) async {
    if (!serves(query.language)) return const [];
    final exact = lookupKey(query.text);
    for (final key in {exact, _stripEdges(exact)}) {
      if (key.isEmpty) continue;
      final rows = _byKey(key);
      if (rows.isNotEmpty) return rows;
    }
    // Another written form: "went", "aardwolves".
    final stripped = _stripEdges(exact);
    for (final key in {exact, stripped}) {
      if (key.isEmpty) continue;
      final rows = _db.select(
          'SELECT e.id, e.headword, e.pos, e.body FROM forms f JOIN entries e ON e.id = f.entry_id WHERE f.key = ? ORDER BY e.id', [key]);
      if (rows.isNotEmpty) return [for (final r in rows) _entryOf(r)];
    }
    // A regular inflection of an English word: "banks", "running", "tried".
    if (meta.language == LanguageCode.en) {
      for (final key in englishBaseForms(stripped)) {
        final rows = _byKey(key);
        if (rows.isNotEmpty) return rows;
      }
    }
    return const [];
  }

  List<LexicalEntry> _byKey(String key) =>
      [for (final r in _db.select('SELECT id, headword, pos, body FROM entries WHERE key = ? ORDER BY id', [key])) _entryOf(r)];

  LexicalEntry _entryOf(Row r) {
    final body = jsonDecode(r['body'] as String) as Map<String, Object?>;
    return LexicalEntry(
      headword: r['headword'] as String,
      language: meta.language,
      partOfSpeech: r['pos'] as String?,
      source: meta.source,
      senses: [
        for (final s in (body['s'] as List).cast<Map>())
          Sense(
            definition: s['d'] as String,
            examples: [for (final e in (s['e'] as List? ?? const [])) e as String],
            synonyms: [for (final y in (s['y'] as List? ?? const [])) y as String],
          )
      ],
      pronunciations: [
        for (final p in (body['p'] as List? ?? const []).cast<Map>())
          Pronunciation(ipa: p['i'] as String?, arpabet: p['a'] as String?, variant: p['v'] as String?)
      ],
    );
  }
}

/// The base forms an English word may have, most likely first, for a word that
/// is not in the dictionary as written: plurals and third person (`banks`,
/// `boxes`, `cities`), past forms (`walked`, `liked`, `stopped`, `tried`) and
/// `-ing` forms (`walking`, `making`, `running`), comparatives (`bigger`,
/// `happiest`). Irregular forms are in the package's `forms`.
List<String> englishBaseForms(String word) {
  final w = word.toLowerCase();
  final out = <String>[];
  void add(String s) {
    if (s.length >= 2 && s != w && !out.contains(s)) out.add(s);
  }

  bool doubled(String stem) => stem.length >= 3 && stem[stem.length - 1] == stem[stem.length - 2] && !'aeiou'.contains(stem[stem.length - 1]);

  if (w.endsWith('ies') && w.length > 4) add('${w.substring(0, w.length - 3)}y');
  if (w.endsWith('es') && w.length > 3) add(w.substring(0, w.length - 2));
  if (w.endsWith('s') && !w.endsWith('ss') && w.length > 2) add(w.substring(0, w.length - 1));
  if (w.endsWith('ied') && w.length > 4) add('${w.substring(0, w.length - 3)}y');
  if (w.endsWith('ed') && w.length > 3) {
    final stem = w.substring(0, w.length - 2);
    add(stem);
    add('${stem}e');
    if (doubled(stem)) add(stem.substring(0, stem.length - 1));
  }
  if (w.endsWith('ing') && w.length > 4) {
    final stem = w.substring(0, w.length - 3);
    add(stem);
    add('${stem}e');
    if (doubled(stem)) add(stem.substring(0, stem.length - 1));
  }
  if (w.endsWith('ier') && w.length > 4) add('${w.substring(0, w.length - 3)}y');
  if (w.endsWith('iest') && w.length > 5) add('${w.substring(0, w.length - 4)}y');
  if (w.endsWith('er') && w.length > 3) {
    final stem = w.substring(0, w.length - 2);
    add(stem);
    add('${stem}e');
    if (doubled(stem)) add(stem.substring(0, stem.length - 1));
  }
  if (w.endsWith('est') && w.length > 4) {
    final stem = w.substring(0, w.length - 3);
    add(stem);
    add('${stem}e');
    if (doubled(stem)) add(stem.substring(0, stem.length - 1));
  }
  return out;
}