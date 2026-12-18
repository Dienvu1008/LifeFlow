import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:application/application.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart' show MethodChannel;

/// Platform file dialogs for export / restore (UC-20a). The only place that
/// touches the file_picker plugin; `ui` sees the [FileGateway] port.
///
/// The user chooses every location. Nothing is written or read anywhere else,
/// and nothing is uploaded (SR-15).
class FilePickerGateway implements FileGateway {
  const FilePickerGateway();

  @override
  Future<bool> saveText(String suggestedName, String text) async {
    final saved = await FilePicker.saveFile(
      dialogTitle: 'Save LifeFlow export',
      fileName: suggestedName,
      bytes: Uint8List.fromList(utf8.encode(text)),
      mimeType: 'application/json',
    );
    return saved != null;
  }

  // S5-3f (ADR-0156): an export is read from a file, never into memory here.
  // On Android the picker hands a copy in the app's cache (it cannot give the
  // person's own file a path); on Windows, the person's own file.
  @override
  Future<String?> pickExportPath({required int maxBytes}) async {
    final file = await FilePicker.pickFile(dialogTitle: 'Choose a LifeFlow export');
    if (file == null) return null; // cancelled
    // Check the size BEFORE anything reads it (SR-14).
    final size = file.lengthSync() ?? await file.length();
    final path = file.path;
    if (size != null && size > maxBytes) {
      if (path != null) await releaseExport(path);
      throw const FileTooLarge();
    }
    if (path != null && path.isNotEmpty && File(path).existsSync()) return path;
    // No path this app can read: copied, as a stream, into the app's cache.
    final dir = await Directory.systemTemp.createTemp('lifeflow_pick_');
    final copy = File('${dir.path}${Platform.pathSeparator}export');
    var written = 0;
    final sink = copy.openWrite();
    try {
      await for (final chunk in file.readAsByteStream()) {
        written += chunk.length;
        if (written > maxBytes) throw const FileTooLarge();
        sink.add(chunk);
      }
    } finally {
      await sink.close();
    }
    _copies.add(copy.path);
    return copy.path;
  }

  /// The copies this gateway made itself (removed on release).
  static final _copies = <String>{};

  @override
  Future<void> releaseExport(String path) async {
    if (_copies.remove(path)) {
      final f = File(path);
      if (f.existsSync()) f.parent.deleteSync(recursive: true);
      return;
    }
    // On Android every picked file is the picker's copy in the app's cache; on
    // other systems it is the person's own file and is never touched.
    if (Platform.isAndroid) await FilePicker.clearTemporaryFiles();
  }

  static const _files = MethodChannel('app.lifeflow/files');

  // S5-3f (ADR-0156): a file copied, as a stream, where the person chooses.
  // Android: the system's "save as" and a copy into what it gives back, in the
  // app's own code (MainActivity), as the picker would take the bytes in memory.
  // Elsewhere: the picker's save dialog gives a path, and the file is copied.
  @override
  Future<bool> saveFileFrom(String suggestedName, String path, {String mime = 'application/octet-stream'}) async {
    if (Platform.isAndroid) {
      return await _files.invokeMethod<bool>('saveFileFrom', {'path': path, 'name': suggestedName, 'mime': mime}) ?? false;
    }
    final uri = await FilePicker.saveFile(fileName: suggestedName, bytes: Uint8List(0), mimeType: mime);
    if (uri == null) return false;
    final target = File(uri.toFilePath());
    try {
      await File(path).openRead().pipe(target.openWrite());
    } catch (_) {
      if (target.existsSync()) target.deleteSync();
      rethrow;
    }
    return true;
  }
  // P05a T8 (ADR-0073): a file for a document, and a copy of one saved out.
  @override
  Future<PickedFile?> pickFile({required int maxBytes}) async {
    final file = await FilePicker.pickFile(dialogTitle: 'Attach a file');
    if (file == null) return null;
    final size = file.lengthSync() ?? await file.length();
    if (size != null && size > maxBytes) throw const FileTooLarge();
    final bytes = await file.readAsBytes();
    if (bytes.length > maxBytes) throw const FileTooLarge();
    return PickedFile(name: file.name, mime: mimeOfName(file.name), bytes: bytes);
  }

  @override
  Future<bool> saveBytes(String suggestedName, Uint8List bytes, {String mime = 'application/octet-stream'}) async =>
      await FilePicker.saveFile(fileName: suggestedName, bytes: bytes, mimeType: mime) != null;
}

/// P06 T7 (ADR-0087): the path of a GGUF model the person chose ("Use a
/// model file"). Null when cancelled, or where the system gives no path (an
/// Android content address): the file is copied from a path, being too big
/// to read into memory.
Future<String?> pickModelFilePath() async {
  final file = await FilePicker.pickFile(dialogTitle: 'Choose a model file (GGUF)');
  return file?.path;
}

/// The type of a file by its name's extension, as far as LifeFlow shows it
/// (pictures inline, the rest as a file).
String mimeOfName(String name) {
  final dot = name.lastIndexOf('.');
  final ext = dot < 0 ? '' : name.substring(dot + 1).toLowerCase();
  return switch (ext) {
    'png' => 'image/png',
    'jpg' || 'jpeg' => 'image/jpeg',
    'gif' => 'image/gif',
    'webp' => 'image/webp',
    'bmp' => 'image/bmp',
    'pdf' => 'application/pdf',
    'txt' => 'text/plain',
    'md' => 'text/markdown',
    'csv' => 'text/csv',
    'doc' => 'application/msword',
    'docx' => 'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
    'xls' => 'application/vnd.ms-excel',
    'xlsx' => 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
    'ppt' => 'application/vnd.ms-powerpoint',
    'pptx' => 'application/vnd.openxmlformats-officedocument.presentationml.presentation',
    'zip' => 'application/zip',
    'mp3' => 'audio/mpeg',
    'm4a' => 'audio/mp4',
    'mp4' => 'video/mp4',
    _ => 'application/octet-stream',
  };
}
