// CI performance plan B5 (docs/adr/0165-ci-performance-plan.md, owner's P1): which
// test files does shard I of N run?
//
//   dart run tools/ci/shard_files.dart <package dir> <index> <count>   prints the files of one shard
//   dart run tools/ci/shard_files.dart <package dir> --all <count>     prints every shard (for a look)
//   dart run tools/ci/shard_files.dart <package dir> --check <count>   fails unless the shards are the files, each once, none empty
//   dart run tools/ci/shard_files.dart --self-test                     checks the rules
//
// The files are every `*_test.dart` under `<package dir>/test`, found each time (a new
// test file is in a shard with no list to update). They are dealt out by weight: the
// heaviest first, each to the shard that has the least so far (the "longest processing
// time first" rule), ties broken by name, so every run of every shard computes the
// same split from the same files. A file's weight is its measured seconds in
// tools/ci/test_weights.txt (`<path under the package> <seconds>`), or, when it is not
// listed (a new file), the median of the listed ones: a stale or missing weight makes
// the split less even, never incomplete. The weights come from a measured run of the
// suite (see tools/ci/measure_weights.ps1).
//
// Every file lands in exactly one shard; `--self-test` and the CI job `shards-check`
// verify that on the real tree.
import 'dart:io';

/// Every test file of [pkg], as paths under the package with `/` separators, sorted.
List<String> testFiles(String pkg) {
  final dir = Directory('$pkg/test');
  if (!dir.existsSync()) return const [];
  final files = [
    for (final f in dir.listSync(recursive: true).whereType<File>())
      if (f.path.replaceAll('\\', '/').endsWith('_test.dart')) f.path.replaceAll('\\', '/').substring(pkg.replaceAll('\\', '/').length + 1),
  ]..sort();
  return files;
}

/// The weights file's lines for [pkgName] (the folder name of the package).
Map<String, double> loadWeights(String pkgName, File file) {
  final out = <String, double>{};
  if (!file.existsSync()) return out;
  for (final line in file.readAsLinesSync()) {
    final t = line.trim();
    if (t.isEmpty || t.startsWith('#')) continue;
    final parts = t.split(RegExp(r'\s+'));
    if (parts.length != 2) continue;
    final path = parts[0];
    final secs = double.tryParse(parts[1]);
    if (secs == null || !path.startsWith('$pkgName:')) continue;
    out[path.substring(pkgName.length + 1)] = secs;
  }
  return out;
}

double _median(List<double> v) {
  if (v.isEmpty) return 1;
  final s = [...v]..sort();
  return s.length.isOdd ? s[s.length ~/ 2] : (s[s.length ~/ 2 - 1] + s[s.length ~/ 2]) / 2;
}

/// The files of each of [count] shards: heaviest first, each to the lightest shard.
List<List<String>> deal(List<String> files, Map<String, double> weights, int count) {
  final known = [for (final f in files) if (weights.containsKey(f)) weights[f]!];
  final fallback = _median(known);
  double w(String f) => weights[f] ?? fallback;
  final order = [...files]..sort((a, b) {
      final c = w(b).compareTo(w(a));
      return c != 0 ? c : a.compareTo(b);
    });
  final shards = List.generate(count, (_) => <String>[]);
  final load = List.filled(count, 0.0);
  for (final f in order) {
    var best = 0;
    for (var i = 1; i < count; i++) {
      if (load[i] < load[best]) best = i;
    }
    shards[best].add(f);
    load[best] += w(f);
  }
  for (final s in shards) {
    s.sort();
  }
  return shards;
}

int _failures = 0;
void _check(bool ok, String what) {
  if (!ok) {
    _failures++;
    stderr.writeln('FAIL: $what');
  }
}

/// Whether [shards] hold [files] exactly: every file once, none more.
bool exactlyOnce(List<String> files, List<List<String>> shards) {
  final all = [for (final s in shards) ...s]..sort();
  final want = [...files]..sort();
  if (all.length != want.length) return false;
  for (var i = 0; i < all.length; i++) {
    if (all[i] != want[i]) return false;
  }
  return true;
}

void _selfTest() {
  final files = [for (var i = 0; i < 40; i++) 'a${i.toString().padLeft(2, '0')}_test.dart'];
  final weights = {for (var i = 0; i < 30; i++) files[i]: (i % 7 + 1) * 3.0};
  for (final n in [1, 2, 3, 5, 7]) {
    final shards = deal(files, weights, n);
    _check(shards.length == n, 'shard count for $n');
    _check(exactlyOnce(files, shards), 'every file exactly once for $n shards (10 of 40 unweighted)');
    _check(shards.every((s) => s.isNotEmpty), 'no shard empty for $n shards');
  }
  // The same files give the same split, whatever the order they come in.
  final a = deal(files, weights, 3), b = deal(files.reversed.toList(), weights, 3);
  _check(a.toString() == b.toString(), 'the split does not depend on the order of the files');
  // A new file with no weight is dealt, never dropped.
  final more = [...files, 'zz_new_test.dart'];
  _check(exactlyOnce(more, deal(more, weights, 3)), 'a new unweighted file is in exactly one shard');
  // No weights at all still deals every file.
  _check(exactlyOnce(files, deal(files, const {}, 4)), 'with no weights every file is still dealt');
  // Balance: with weights, the heaviest shard is not more than a heaviest file above the lightest.
  final shards = deal(files, weights, 3);
  double sum(List<String> s) => s.fold(0.0, (t, f) => t + (weights[f] ?? 12.0));
  final sums = shards.map(sum).toList()..sort();
  _check(sums.last - sums.first <= 21.0, 'balance within the weight of one file: $sums');
  // An empty directory deals nothing and does not fail.
  _check(deal(const [], const {}, 3).every((s) => s.isEmpty), 'no files, no work');
  if (_failures > 0) {
    stderr.writeln('shard_files self-test: $_failures failure(s)');
    exit(1);
  }
  stdout.writeln('shard_files self-test OK');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    _selfTest();
    return;
  }
  if (args.length != 3) {
    stderr.writeln('usage: shard_files.dart <package dir> <index|--all> <count>');
    exit(64);
  }
  final pkg = args[0].replaceAll('\\', '/').replaceAll(RegExp(r'/+$'), '');
  final count = int.tryParse(args[2]);
  if (count == null || count < 1) {
    stderr.writeln('the shard count must be a positive number');
    exit(64);
  }
  final files = testFiles(pkg);
  if (files.isEmpty) {
    stderr.writeln('no test file under $pkg/test');
    exit(1);
  }
  final name = pkg.split('/').last;
  final shards = deal(files, loadWeights(name, File('tools/ci/test_weights.txt')), count);
  if (!exactlyOnce(files, shards)) {
    stderr.writeln('internal error: the shards are not the files, each once');
    exit(1);
  }
  if (args[1] == '--check') {
    final sizes = [for (final s in shards) s.length];
    final known = loadWeights(name, File('tools/ci/test_weights.txt'));
    final fallback = _median(known.values.toList());
    final weight = [for (final s in shards) s.fold(0.0, (t, f) => t + (known[f] ?? fallback))];
    stdout.writeln('$pkg: ${files.length} test files in $count shard(s): files $sizes, weights ${weight.map((w) => w.toStringAsFixed(0)).toList()} s');
    if (sizes.any((n) => n == 0)) {
      stderr.writeln('a shard has no file: $count shards are too many for ${files.length} files');
      exit(1);
    }
    return;
  }
  if (args[1] == '--all') {
    for (var i = 0; i < count; i++) {
      stdout.writeln('# shard $i: ${shards[i].length} files');
      shards[i].forEach(stdout.writeln);
    }
    return;
  }
  final index = int.tryParse(args[1]);
  if (index == null || index < 0 || index >= count) {
    stderr.writeln('the shard index must be 0 to ${count - 1}');
    exit(64);
  }
  shards[index].forEach(stdout.writeln);
}
