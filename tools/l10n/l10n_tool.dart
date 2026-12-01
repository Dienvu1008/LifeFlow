// P06h (ADR-0103): the translation tool, from the repository root.
//   dart run tools/l10n/l10n_tool.dart source <out.json>       the messages of the template, key -> English
//   dart run tools/l10n/l10n_tool.dart merge <code> <dir>      the part files of <dir> (each a JSON object of
//                                                              key -> translation) into app_<code>.arb, in the
//                                                              template's order, then checked
//   dart run tools/l10n/l10n_tool.dart check <code>            app_<code>.arb against the template
//   dart run tools/l10n/l10n_tool.dart check-all               every app_*.arb but the template
//   dart run tools/l10n/l10n_tool.dart missing <code>          the keys app_<code>.arb lacks, with their English
import 'dart:convert';
import 'dart:io';

import 'arb_check.dart';

const _dir = 'packages/ui/lib/l10n';

void main(List<String> args) {
  if (args.isEmpty) return _usage();
  final template = readArb('$_dir/app_en.arb');
  switch (args[0]) {
    case 'source':
      File(args[1]).writeAsStringSync(const JsonEncoder.withIndent('  ').convert(messagesOf(template)), encoding: utf8);
      stdout.writeln('${messagesOf(template).length} messages written to ${args[1]}');
    case 'merge':
      _merge(template, args[1], args[2]);
    case 'check':
      exit(_check(template, args[1]) ? 0 : 1);
    case 'missing':
      final have = messagesOf(readArb('$_dir/app_${args[1]}.arb'));
      final base = messagesOf(template);
      final json = {for (final e in base.entries) if (!have.containsKey(e.key)) e.key: e.value};
      stdout.writeln(const JsonEncoder.withIndent('  ').convert(json));
    case 'check-all':
      var ok = true;
      for (final f in Directory(_dir).listSync().whereType<File>()) {
        final m = RegExp(r'app_([A-Za-z_]+)\.arb$').firstMatch(f.path.replaceAll(r'\', '/'));
        if (m == null || m.group(1) == 'en') continue;
        ok &= _check(template, m.group(1)!);
      }
      exit(ok ? 0 : 1);
    default:
      _usage();
  }
}

void _usage() => stderr.writeln('usage: source <out> | merge <code> <dir> | check <code> | check-all | missing <code>');

bool _check(Map<String, Object?> template, String code) {
  final problems = checkTranslation(template: template, translation: readArb('$_dir/app_$code.arb'), locale: code);
  if (problems.isEmpty) {
    stdout.writeln('OK   $code: ${messagesOf(template).length} messages');
    return true;
  }
  stdout.writeln('FAIL $code: ${problems.length} problems');
  for (final p in problems.take(60)) {
    stdout.writeln('  $p');
  }
  if (problems.length > 60) stdout.writeln('  ... and ${problems.length - 60} more');
  return false;
}

void _merge(Map<String, Object?> template, String code, String dir) {
  final parts = <String, Object?>{};
  final files = Directory(dir).listSync().whereType<File>().where((f) => f.path.endsWith('.json')).toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  for (final f in files) {
    final j = (jsonDecode(f.readAsStringSync(encoding: utf8)) as Map).cast<String, Object?>();
    for (final e in j.entries) {
      if (parts.containsKey(e.key)) stdout.writeln('note: ${e.key} is in two parts; the later one is kept');
      parts[e.key] = e.value;
    }
  }
  final out = <String, Object?>{'@@locale': code};
  for (final k in messagesOf(template).keys) {
    if (parts.containsKey(k)) out[k] = parts[k];
  }
  File('$_dir/app_$code.arb').writeAsStringSync(writeArb(out), encoding: utf8);
  stdout.writeln('${out.length - 1} of ${messagesOf(template).length} messages merged into app_$code.arb from ${files.length} parts');
  _check(template, code);
}