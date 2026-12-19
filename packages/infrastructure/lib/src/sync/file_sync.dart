// S5-4b (ADR-0159; the owner's exception to C3): the files of sketches on the
// server. A file is the store's (decrypted with the device's own key, sealed
// again with the workspace key) and goes under a keyed id of its content hash,
// so the server sees neither content nor which picture it is. Order (the
// S5-0 contract §7, applied to sync): a push puts the files its records name
// BEFORE the records, so another device never gets a record whose file is
// not on the server. A pull takes the files of the drawings shown at once;
// older revisions' files and images when they are opened.
import 'dart:typed_data';
import 'package:application/application.dart';
import '../attachment_store.dart' show attachmentHashOf;
import '../sketch_files.dart' show sketchAssetHashes;
import 'sealing.dart';

/// The files a sketch row ([kind] `sketch` or `sketchRevision`) names: its
/// SKCH file and its images. None for a row deleted for good (blank).
Set<String> sketchRowFiles(Map<String, dynamic> row) {
  final skch = row['skch'];
  if (skch is! String || skch.isEmpty) return const {};
  final assets = row['assets'];
  return {skch, if (assets is String) ...sketchAssetHashes(assets)};
}

/// What one sync did with files.
class FileSyncCounts {
  int up = 0, down = 0, missing = 0, broken = 0;
}

/// The files of one workspace between this profile's store and the server.
class SketchFileSync {
  SketchFileSync({required this.remote, required this.store, required this.sealer, required this.workspaceId});
  final RemoteFiles remote;
  final AttachmentService store;
  final RecordSealer sealer;
  final String workspaceId;
  final counts = FileSyncCounts();

  /// Puts on the server every file of [hashes] that is here and not there
  /// yet. A file that is not here was put by the device that made it, before
  /// its record. Throws [RemoteFailure]: then nothing that names the file is
  /// pushed.
  Future<void> upload(Iterable<String> hashes) async {
    final byId = <String, String>{};
    for (final h in hashes) {
      byId[await sealer.fileId(h)] = h;
    }
    if (byId.isEmpty) return;
    final missing = await remote.missingFiles(workspaceId, byId.keys);
    for (final id in missing) {
      final h = byId[id];
      if (h == null) continue;
      final bytes = (await store.open(h)).bytes;
      if (bytes == null) continue;
      await remote.putFile(workspaceId, id, await sealer.sealFile(id, bytes));
      counts.up++;
    }
  }

  /// Takes the file of [hash] from the server into the store: true when it
  /// is here now. Not there, or not the file it is named for (damaged,
  /// another key): false, and nothing is kept. Throws [RemoteFailure].
  Future<bool> fetch(String hash) async {
    if (await store.availability(hash) == AttachmentAvailability.here) return true;
    final id = await sealer.fileId(hash);
    final sealed = await remote.getFile(workspaceId, id);
    if (sealed == null) {
      counts.missing++;
      return false;
    }
    final Uint8List clear;
    try {
      clear = await sealer.openFile(id, hash, sealed, attachmentHashOf);
    } on SealBroken {
      counts.broken++;
      return false;
    }
    final kept = await store.add(clear, name: hash.substring('sha256:'.length), mime: 'application/octet-stream');
    if (kept.ref == null) return false;
    counts.down++;
    return true;
  }
}
