// P05a T9 (ADR-0074; p05-plan.md C11): the export as a `.zip` when documents
// have files on this device: the JSON export (as ever, with its checksum)
// and each file beside it, decrypted, named by its hash. An export without
// files stays a plain JSON file, readable as before.
//   lifeflow-export.json        the export (ProfileExport, ≤ 64 MB)
//   attachments/<64 hex>        one file per content (sha256 of the bytes)
// Entries are stored, not compressed (the files are pictures and documents,
// mostly compressed already): reading accepts stored entries only, so a zip
// cannot unpack to more than its own size (no zip bomb). Reading treats the
// zip as untrusted (SR-14): only these names, sizes checked before the bytes
// are read, each file checked against its name.
//
// S5-3f (ADR-0156): on disk, as a stream. The zip is written to a file one
// entry at a time (each file is read from the store, written, and let go), and
// read from a file the same way: its directory first, then one entry at a
// time. What is in memory is the JSON (at most 64 MB) and one file (at most
// 25 MB), whatever the size of the zip. The same reader takes bytes in memory
// (a small file, the tests).
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:application/application.dart';
import 'package:archive/archive_io.dart';
import 'attachment_store.dart' show attachmentHashOf;
import 'profile_export.dart' show ExportRejected, maxExportBytes;

const exportArchiveJsonName = 'lifeflow-export.json';
const exportArchiveFilesDir = 'attachments/';

/// At most this many files in an export (a document's limit is far above
/// what a person attaches; this only bounds a forged file).
const maxExportArchiveFiles = 20000;

/// Whether [bytes] look like a zip (the local file header's signature).
bool isZipArchive(List<int> bytes) =>
    bytes.length >= 4 && bytes[0] == 0x50 && bytes[1] == 0x4b && bytes[2] == 0x03 && bytes[3] == 0x04;

/// Whether the file at [path] starts as a zip does.
bool isZipFile(String path) {
  final f = File(path).openSync();
  try {
    return isZipArchive(f.readSync(4));
  } finally {
    f.closeSync();
  }
}

String _entryOf(String hash) => '$exportArchiveFilesDir${hash.substring('sha256:'.length)}';

/// The `.zip` of [json] and [files] (by `sha256:` hash), in memory. For small
/// archives and the tests; an export writes [writeExportArchive].
Uint8List buildExportArchive(String json, Map<String, Uint8List> files) {
  final text = utf8.encode(json);
  final a = Archive()..addFile(ArchiveFile.noCompress(exportArchiveJsonName, text.length, text));
  for (final hash in files.keys.toList()..sort()) {
    final b = files[hash]!;
    a.addFile(ArchiveFile.noCompress(_entryOf(hash), b.length, b));
  }
  return ZipEncoder().encodeBytes(a);
}

/// Writes the `.zip` of [json] and the files [hashes] to [path], one file at a
/// time: [read] gives a file's bytes (null: not on this device, left out).
/// Returns how many files were written. A failure leaves no file at [path].
Future<int> writeExportArchive(String path, String json, Iterable<String> hashes, Future<Uint8List?> Function(String hash) read) async {
  final out = File(path);
  final enc = ZipFileEncoder()..create(path, level: ZipFileEncoder.store);
  var n = 0;
  try {
    final text = utf8.encode(json);
    enc.addArchiveFile(ArchiveFile.noCompress(exportArchiveJsonName, text.length, text));
    for (final hash in hashes.toList()..sort()) {
      final b = await read(hash);
      if (b == null) continue;
      enc.addArchiveFile(ArchiveFile.noCompress(_entryOf(hash), b.length, b));
      n++;
    }
    await enc.close();
    return n;
  } catch (_) {
    try {
      await enc.close();
    } catch (_) {}
    if (out.existsSync()) out.deleteSync();
    rethrow;
  }
}

const _notAnExport = ExportRejected(RestoreRejection.notAnExport, 'This is not a LifeFlow export file.');
const _damaged = ExportRejected(RestoreRejection.corrupted, 'This file was changed or damaged and cannot be restored.');

/// An export file as picked, opened to be read: a plain JSON file (its
/// [text]) or a `.zip` (its [text] and its files, read one at a time). Its
/// structure is checked when it is opened: only stored entries, one JSON, the
/// names and sizes of the files. Close it when done.
class ExportSource {
  ExportSource._(this.text, this._entries, this._input);

  /// The export's JSON text.
  final String text;
  final List<({String hash, ArchiveFile file})> _entries;
  final InputStream? _input;

  /// The hashes of the files the zip holds (none for a JSON file).
  List<String> get hashes => [for (final e in _entries) e.hash];
  int get fileCount => _entries.length;

  /// Opens the export at [path]. Throws [ExportRejected].
  static ExportSource openPath(String path) {
    final File f = File(path);
    if (!isZipFile(path)) {
      if (f.lengthSync() > maxExportBytes) throw _notAnExport;
      return ExportSource._(utf8.decode(f.readAsBytesSync(), allowMalformed: true), const [], null);
    }
    return _openZip(InputFileStream(path));
  }

  /// Opens an export held in memory. Throws [ExportRejected].
  static ExportSource openBytes(Uint8List bytes) {
    if (!isZipArchive(bytes)) {
      // Not valid UTF-8 just means "not an export"; the reader says so.
      return ExportSource._(utf8.decode(bytes, allowMalformed: true), const [], null);
    }
    return _openZip(InputMemoryStream(bytes));
  }

  static ExportSource _openZip(InputStream input) {
    try {
      final Archive a;
      try {
        a = ZipDecoder().decodeStream(input);
      } catch (_) {
        throw _notAnExport;
      }
      String? text;
      final entries = <({String hash, ArchiveFile file})>[];
      final seen = <String>{};
      final name = RegExp('^${RegExp.escape(exportArchiveFilesDir)}([0-9a-f]{64})\$');
      for (final f in a.files) {
        if (!f.isFile) continue;
        if (f.compression != null && f.compression != CompressionType.none) throw _notAnExport;
        if (f.name == exportArchiveJsonName) {
          if (text != null || f.size > maxExportBytes) throw _notAnExport;
          text = utf8.decode(_read(f, maxExportBytes), allowMalformed: true);
          continue;
        }
        final m = name.firstMatch(f.name);
        if (m == null) continue; // anything else in the zip is not ours: ignored
        if (entries.length >= maxExportArchiveFiles || f.size > maxAttachmentBytes) throw _notAnExport;
        final hash = 'sha256:${m.group(1)}';
        if (!seen.add(hash)) continue; // the same file twice: once is enough
        entries.add((hash: hash, file: f));
      }
      if (text == null) throw _notAnExport;
      return ExportSource._(text, entries, input);
    } catch (_) {
      input.closeSync();
      rethrow;
    }
  }

  /// Each file of the zip, in order, read and checked against its name (a
  /// file that is not its hash: [ExportRejected], corrupted). [use] is
  /// awaited before the next is read, so one file is in memory at a time.
  Future<void> forEachFile(Future<void> Function(String hash, Uint8List bytes) use) async {
    for (final e in _entries) {
      final raw = _read(e.file, maxAttachmentBytes);
      if (attachmentHashOf(raw) != e.hash) throw _damaged;
      await use(e.hash, raw);
    }
  }

  /// Reads every file and checks it, keeping none.
  Future<void> verifyFiles() => forEachFile((_, __) async {});

  void close() => _input?.closeSync();
}

/// The entry's bytes, never more than [max] (the declared size may lie).
Uint8List _read(ArchiveFile f, int max) {
  final Uint8List raw;
  try {
    // Written out, not kept by the entry: the bytes are ours, and the next
    // entry is read into new memory, not added to what this one held.
    final out = OutputMemoryStream();
    f.decompress(out);
    raw = out.getBytes();
  } catch (_) {
    throw _damaged;
  }
  if (raw.length > max || raw.length != f.size) throw _damaged;
  return raw;
}

/// An export file as picked, all in memory: its JSON text and, for a `.zip`,
/// its files by `sha256:` hash. Throws [ExportRejected]. For small files and
/// the tests; a restore reads with [ExportSource].
Future<({String text, Map<String, Uint8List> files})> readExportFile(Uint8List bytes) async {
  final s = ExportSource.openBytes(bytes);
  try {
    final files = <String, Uint8List>{};
    await s.forEachFile((h, b) async => files[h] = b);
    return (text: s.text, files: files);
  } finally {
    s.close();
  }
}
