// P06h (ADR-0103): checks of the translated ARB files. A translation has
// exactly the keys of the template (app_en.arb), no metadata of its own, and
// keeps every placeholder, the structure of a plural, the line breaks and the
// names that must not change. Used by the l10n tool and by a test.
import 'dart:convert';
import 'dart:io';

/// What must stay as it is in every language.
const _fixedTokens = ['LifeFlow', '[[', ']]', 'GGUF'];

/// The messages (key -> text) of an ARB map: every key without a leading `@`.
Map<String, String> messagesOf(Map<String, Object?> arb) => {
      for (final e in arb.entries)
        if (!e.key.startsWith('@') && e.value is String) e.key: e.value as String,
    };

/// The placeholder names a template message needs (its `@key.placeholders`).
Set<String> placeholdersOf(Map<String, Object?> template, String key) {
  final meta = template['@$key'];
  if (meta is! Map) return {};
  final ph = meta['placeholders'];
  return ph is Map ? {for (final k in ph.keys) k as String} : {};
}

/// The index of the `}` that closes the `{` at [open], or -1.
int _closing(String s, int open) {
  var depth = 0;
  for (var j = open; j < s.length; j++) {
    if (s[j] == '{') depth++;
    if (s[j] == '}') {
      depth--;
      if (depth == 0) return j;
    }
  }
  return -1;
}

/// The argument names a message uses, or null when its braces are not
/// balanced or an argument is not well formed. A plural or select is
/// `{name, plural, one{...} other{...}}`; each branch is a message too.
Set<String>? argumentsOf(String message) {
  final names = <String>{};
  var i = 0;
  while (i < message.length) {
    final c = message[i];
    if (c == '}') return null;
    if (c != '{') {
      i++;
      continue;
    }
    final close = _closing(message, i);
    if (close < 0) return null;
    final inner = message.substring(i + 1, close);
    final complex = RegExp(r'^\s*(\w+)\s*,\s*(plural|select)\s*,([\s\S]*)$').firstMatch(inner);
    if (complex != null) {
      names.add(complex.group(1)!);
      final rest = complex.group(3)!;
      var k = 0;
      while (k < rest.length) {
        final m = RegExp(r'\s*(=?\w+)\s*\{').matchAsPrefix(rest, k);
        if (m == null) {
          if (rest.substring(k).trim().isNotEmpty) return null;
          break;
        }
        final open = m.end - 1;
        final end = _closing(rest, open);
        if (end < 0) return null;
        final sub = argumentsOf(rest.substring(open + 1, end));
        if (sub == null) return null;
        names.addAll(sub);
        k = end + 1;
      }
    } else if (RegExp(r'^\s*\w+\s*$').hasMatch(inner)) {
      names.add(inner.trim());
    } else {
      return null;
    }
    i = close + 1;
  }
  return names;
}
/// Why [translation] is not a good translation of [template] into [locale];
/// empty when it is.
List<String> checkTranslation({
  required Map<String, Object?> template,
  required Map<String, Object?> translation,
  required String locale,
  double maxIdentical = 0.35,
}) {
  final out = <String>[];
  if (translation['@@locale'] != locale) out.add('@@locale is ${translation['@@locale']}, not $locale');
  final base = messagesOf(template);
  final tr = messagesOf(translation);
  for (final k in translation.keys) {
    if (k == '@@locale') continue;
    if (k.startsWith('@')) {
      out.add('$k: a translation has no metadata (it is in the template)');
    } else if (!base.containsKey(k)) {
      out.add('$k: not in the template');
    }
  }
  var identical = 0;
  for (final e in base.entries) {
    final k = e.key;
    final src = e.value;
    final dst = tr[k];
    if (dst == null) {
      out.add('$k: missing');
      continue;
    }
    if (dst.trim().isEmpty) {
      out.add('$k: empty');
      continue;
    }
    if (dst == src && src.length > 3) identical++;
    final args = argumentsOf(dst);
    if (args == null) {
      out.add('$k: braces are not balanced or an argument is not well formed: $dst');
      continue;
    }
    final need = placeholdersOf(template, k);
    for (final n in need) {
      if (!args.contains(n)) out.add('$k: the placeholder {$n} is missing');
    }
    for (final n in args) {
      if (!need.contains(n)) out.add('$k: {$n} is not a placeholder of this message');
    }
    if (src.contains(', plural,') && !RegExp(r'\bother\s*\{').hasMatch(dst)) out.add('$k: a plural needs an "other" branch');
    if (src.contains(', plural,') != dst.contains(', plural,')) out.add('$k: plural in one and not in the other');
    if ('\n'.allMatches(src).length != '\n'.allMatches(dst).length) out.add('$k: the line breaks differ');
    for (final t in _fixedTokens) {
      if (src.contains(t) && !dst.contains(t)) out.add('$k: "$t" must stay as it is');
    }
  }
  if (base.isNotEmpty && identical / base.length > maxIdentical && locale != 'en') {
    out.add('$identical of ${base.length} messages are the English text: most were not translated');
  }
  return out;
}

Map<String, Object?> readArb(String path) =>
    (jsonDecode(File(path).readAsStringSync(encoding: utf8)) as Map).cast<String, Object?>();

String writeArb(Map<String, Object?> arb) => '${const JsonEncoder.withIndent('  ').convert(arb)}\n';