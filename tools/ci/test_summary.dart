// CI audit, phase 0 (docs/adr/0165-ci-phase0-instrumentation.md): how many
// tests a suite really ran. Reads the JSON file that `dart test` or
// `flutter test` writes with `--file-reporter json:<file>`, prints one line
//   TEST-COUNT suite=<name> total=<n> passed=<n> skipped=<n> failed=<n>
// adds it to the job's summary page, and fails when no test ran or the file is
// missing, so a suite that silently stops running tests cannot pass. A failed
// test is named, with the first line of its error (CI's log needs a sign-in to
// read; the annotation does not).
//
//   dart run tools/ci/test_summary.dart <suite name> <json file> [expected total]
//
// With an expected total the run also fails when the number of tests differs
// (used from phase A on, to catch a suite or a shard that drops tests).
import 'dart:convert';
import 'dart:io';

void main(List<String> args) {
  if (args.length < 2) {
    stderr.writeln('usage: test_summary.dart <suite> <json file> [expected total]');
    exit(64);
  }
  final suite = args[0];
  final file = File(args[1]);
  final expected = args.length > 2 ? int.tryParse(args[2]) : null;
  if (!file.existsSync()) {
    stderr.writeln('TEST-COUNT suite=$suite: no result file (${args[1]}); the suite did not run');
    exit(1);
  }
  final names = <int, String>{};
  var passed = 0, skipped = 0, failed = 0;
  final failedIds = <int>[];
  final firstError = <int, String>{};
  for (final line in file.readAsLinesSync()) {
    if (!line.startsWith('{')) continue;
    final Map<String, dynamic> e;
    try {
      e = jsonDecode(line) as Map<String, dynamic>;
    } on FormatException {
      continue;
    }
    switch (e['type']) {
      case 'testStart':
        final t = e['test'] as Map<String, dynamic>;
        names[t['id'] as int] = t['name'] as String;
      case 'error':
        final id = e['testID'] as int;
        firstError.putIfAbsent(id, () => (e['error'] as String? ?? '').split('\n').first);
      case 'testDone':
        final name = names[e['testID'] as int] ?? '';
        final result = e['result'] as String?;
        final isLoading = name.startsWith('loading ');
        // A suite that failed to load is a failure; a loaded one is not a test.
        if (isLoading) {
          if (result != 'success') {
            failed++;
            failedIds.add(e['testID'] as int);
          }
          continue;
        }
        if (e['hidden'] == true) continue;
        if (e['skipped'] == true) {
          skipped++;
        } else if (result == 'success') {
          passed++;
        } else {
          failed++;
          failedIds.add(e['testID'] as int);
        }
    }
  }
  final total = passed + skipped + failed;
  final line = 'TEST-COUNT suite=$suite total=$total passed=$passed skipped=$skipped failed=$failed';
  stdout.writeln(line);
  // An annotation: it shows on the run's page and can be read through the API.
  if (Platform.environment['GITHUB_ACTIONS'] == 'true') stdout.writeln('::notice title=test count::$line');
  final summary = Platform.environment['GITHUB_STEP_SUMMARY'];
  if (summary != null && summary.isNotEmpty) {
    File(summary).writeAsStringSync('- $line`\n', mode: FileMode.append);
  }
  for (final id in failedIds) {
    var what = '${names[id]} :: ${firstError[id] ?? 'no error text'}';
    if (what.length > 400) what = '${what.substring(0, 400)}...';
    stdout.writeln('FAILED suite=$suite: $what');
    if (Platform.environment['GITHUB_ACTIONS'] == 'true') stdout.writeln('::error title=failed test::$suite: $what');
    if (summary != null && summary.isNotEmpty) File(summary).writeAsStringSync('- failed ($suite): $what\n', mode: FileMode.append);
  }
  if (total == 0) {
    stderr.writeln('no test ran in suite $suite');
    exit(1);
  }
  if (expected != null && total != expected) {
    stderr.writeln('suite $suite ran $total tests, expected $expected');
    exit(1);
  }
}
