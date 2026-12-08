// UX7 (ADR-0118): a command's files of a task or an event, checked before
// they are stored.
import 'package:application/application.dart';

/// The longest stored list a restored or pulled row may carry (well above
/// what the rules let a command write, JSON escapes included).
const maxStoredFilesLength = maxItemFiles * (2 * maxAttachmentNameLength + 2 * 255 + 200);

/// The payload's files as stored (JSON text), or null for none. Rejects a
/// value that is not a list of file references or breaks the rules.
String? filesOfPayload(Map<String, Object?> payload) {
  final raw = payload['files'];
  if (raw == null) return null;
  if (raw is! List) throw DomainRejection('bad files');
  final files = <AttachmentRef>[];
  for (final e in raw) {
    if (e is! Map || e['hash'] is! String || e['name'] is! String || e['size'] is! int || e['mime'] is! String) {
      throw DomainRejection('bad files');
    }
    files.add(AttachmentRef(hash: e['hash'] as String, name: (e['name'] as String).trim(), size: e['size'] as int, mime: e['mime'] as String));
  }
  final problem = itemFilesProblem(files);
  if (problem != null) throw DomainRejection(problem);
  return encodeItemFiles(files);
}
