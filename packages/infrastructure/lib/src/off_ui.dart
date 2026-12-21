// S5-5b2 (ADR-0164): the work on a file's bytes that takes long on a phone,
// done on another isolate so the UI never waits on it. Measured on the
// Note10+ (ADR-0163): sealing or opening a 9 MB sketch file with AES-GCM (pure
// Dart) took about 2 s on the UI isolate.
//
// Each function here takes only bytes and keys (what an isolate can be sent),
// never a store or a service; a small input stays on the caller's isolate,
// where starting another would cost more than the work.
import 'dart:async';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';

/// From this many bytes, the work goes to another isolate.
const offUiBytes = 256 * 1024;

/// [work] for an input of [size] bytes: on another isolate from [offUiBytes].
/// [work] must capture only what an isolate can be sent (bytes, strings,
/// plain data), which the functions below make sure of.
Future<T> offUi<T>(int size, FutureOr<T> Function() work) => size >= offUiBytes ? Isolate.run(work) : Future.sync(work);

/// `sha256:` and 64 hex digits of [bytes] (as the file store names a file).
Future<String> sha256Of(Uint8List bytes) => offUi(bytes.length, () => 'sha256:${crypto.sha256.convert(bytes)}');

/// [bytes] sealed with AES-256-GCM under [key] and [aad]: the nonce, the
/// cipher text and the tag, one after another.
Future<Uint8List> aesGcmSeal(List<int> key, Uint8List bytes, List<int> aad) => offUi(bytes.length, () async {
      final box = await AesGcm.with256bits().encrypt(bytes, secretKey: SecretKey(key), aad: aad);
      return box.concatenation();
    });

/// The bytes of [sealed] (as [aesGcmSeal] makes them) under [key] and [aad];
/// null when it does not open (another key, another aad, changed bytes, or not
/// a sealed file).
Future<Uint8List?> aesGcmOpen(List<int> key, Uint8List sealed, List<int> aad) => offUi(sealed.length, () async {
      try {
        final box = SecretBox.fromConcatenation(sealed, nonceLength: 12, macLength: 16, copy: false);
        final clear = await AesGcm.with256bits().decrypt(box, secretKey: SecretKey(key), aad: aad);
        return clear is Uint8List ? clear : Uint8List.fromList(clear);
      } on SecretBoxAuthenticationError {
        return null;
      } on ArgumentError {
        return null;
      }
    });
