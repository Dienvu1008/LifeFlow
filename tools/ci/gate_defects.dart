// CI gate regression drill (docs/adr/0165-ci-performance-plan.md, phase B0):
// the catalog of deliberate defects, one for each gate. Applying a defect to
// a working tree must make exactly the CI step named below fail; the drill
// driver (tools/ci/run_gate_drill.ps1) pushes each defect on its own scratch
// branch, reads which job and step failed, and compares.
//
//   dart run tools/ci/gate_defects.dart list              name, job, step, annotation (tab separated)
//   dart run tools/ci/gate_defects.dart apply <name>      writes or edits the files of the defect
//   dart run tools/ci/gate_defects.dart restore <name>    removes the files it made, restores those it edited
//
// Run from the repository root. A defect never touches the code a build ships
// in a way that survives `restore`; a scratch branch with one is never merged.
import 'dart:io';

typedef Edit = ({String path, String Function(String) change});

class Defect {
  const Defect(this.name, this.job, this.step, {this.create = const {}, this.edit = const [], this.annotation = '', this.expectConclusion = ''});
  final String name;

  /// The CI job and a part of the step that must fail.
  final String job, step;

  /// Files the defect makes (path -> content), and files it edits.
  final Map<String, String> create;
  final List<Edit> edit;

  /// A text that the failure's annotation must carry (a failed test's name).
  final String annotation;

  /// For a scenario (not a defect): the conclusion every job whose name starts
  /// with [job] must have ("skipped" or "success"), and no step is looked for.
  final String expectConclusion;
}

const _drillMark = 'CI gate drill: a deliberate defect, never merged.';

String _dart(String body) => '// $_drillMark\n$body';

final _failingDartTest = _dart("import 'package:test/test.dart';\nvoid main() => test('drill: deliberate failure', () => expect(1, 2));\n");
final _failingFlutterTest =
    _dart("import 'package:flutter_test/flutter_test.dart';\nvoid main() => test('drill: deliberate failure', () => expect(1, 2));\n");
final _newPassingFlutterTest =
    _dart("import 'package:flutter_test/flutter_test.dart';\nvoid main() => test('drill: a new test file', () => expect(1, 1));\n");
final _analyzeError = _dart("final int drillDefect = 'a string, not an int';\n");

String _append(String t, String line) => '${t.endsWith('\n') ? t : '$t\n'}$line\n';

String _taggedFailing(String tag) =>
    _dart("@Tags(['$tag'])\nlibrary;\nimport 'package:test/test.dart';\nvoid main() => test('drill: deliberate failure (tagged)', () => expect(1, 2));\n");

Defect _analyze(String pkg, String path, String job, String step) => Defect('analyze-$pkg', job, step, create: {path: _analyzeError});
Defect _test(String pkg, String path, String job, String step, {bool flutter = false}) => Defect('test-$pkg', job, step,
    create: {path: flutter ? _failingFlutterTest : _failingDartTest}, annotation: 'drill: deliberate failure');

final defects = <Defect>[
  // The static architecture gates.
  Defect('ff01', 'fitness-static', 'FF-ARCH-01',
      create: {'packages/domain/lib/zz_drill_defect.dart': _dart("import 'package:flutter/material.dart';\nclass Drill {}\n")}),
  Defect('ff04', 'fitness-static', 'FF-ARCH-04',
      create: {'packages/ui/lib/zz_drill_defect.dart': _dart("import 'package:infrastructure/infrastructure.dart';\nclass Drill {}\n")}),
  Defect('ff07', 'fitness-static', 'FF-ARCH-07', edit: [
    (
      path: 'tools/fitness/license_inventory.txt',
      change: (t) => t.split('\n').where((l) => !l.startsWith('pub:cryptography ')).join('\n'),
    ),
  ]),
  Defect('ff10', 'fitness-static', 'FF-ARCH-10',
      create: {'packages/ui/lib/src/zz_drill_defect.dart': _dart("import 'package:flutter/material.dart';\nWidget drill() => const Text('A raw string in the UI');\n")}),
  Defect('ff06-09', 'infrastructure-checks', 'FF-ARCH-06 + FF-ARCH-09', create: {
    'packages/infrastructure/lib/src/zz_drill_defect.dart': _dart(
        "import 'package:application/application.dart';\nclass DrillHandler implements CommandHandler {\n  @override\n  dynamic noSuchMethod(Invocation i) => null;\n}\n"),
  }),
  Defect('ff08', 'infrastructure-checks', 'FF-ARCH-08',
      create: {'packages/infrastructure/lib/src/zz_drill_defect.dart': _dart("const drillLeak = {'untrusted': true};\n")}),
  // `analyze` of every package.
  _analyze('foundation', 'packages/foundation/lib/zz_drill_defect.dart', 'pure-packages', 'Foundation analyze + test'),
  _analyze('time_kernel', 'packages/time_kernel/lib/zz_drill_defect.dart', 'pure-packages', 'Time Kernel analyze + test'),
  _analyze('domain', 'packages/domain/lib/zz_drill_defect.dart', 'pure-packages', 'Domain analyze + test'),
  _analyze('application', 'packages/application/lib/zz_drill_defect.dart', 'pure-packages', 'Application analyze + test'),
  _analyze('infrastructure', 'packages/infrastructure/lib/zz_drill_defect.dart', 'infrastructure-checks', 'Infrastructure analyze'),
  _analyze('ui', 'packages/ui/lib/zz_drill_defect.dart', 'ui-analyze', 'UI analyze'),
  _analyze('app', 'apps/lifeflow_app/lib/zz_drill_defect.dart', 'app', 'App analyze'),
  // A failing test in every suite.
  _test('foundation', 'packages/foundation/test/zz_drill_failing_test.dart', 'pure-packages', 'Foundation analyze + test'),
  _test('time_kernel', 'packages/time_kernel/test/zz_drill_failing_test.dart', 'pure-packages', 'Time Kernel analyze + test'),
  _test('domain', 'packages/domain/test/zz_drill_failing_test.dart', 'pure-packages', 'Domain analyze + test'),
  _test('application', 'packages/application/test/zz_drill_failing_test.dart', 'pure-packages', 'Application analyze + test'),
  _test('infrastructure', 'packages/infrastructure/test/zz_drill_failing_test.dart', 'infrastructure', 'Infrastructure test'),
  _test('ui', 'packages/ui/test/zz_drill_failing_test.dart', 'ui', 'UI widget tests', flutter: true),
  _test('app', 'apps/lifeflow_app/test/zz_drill_failing_test.dart', 'app', 'App integration tests', flutter: true),
  // Phase B1: the release builds by path (tools/ci/build_paths.dart). A change that
  // cannot change a build must skip them; one that can must run them; a broken
  // build on a build path must fail them.
  Defect('b1-docs', 'release-builds', '', create: {'docs/zz_drill_note.md': '# $_drillMark\n'}, expectConclusion: 'skipped'),
  Defect('b1-dart', 'release-builds', '', create: {'packages/domain/lib/zz_drill_ok.dart': _dart('// harmless\n')}, expectConclusion: 'skipped'),
  Defect('b1-arb', 'release-builds', '', create: {'tools/zz_drill/zz_drill.arb': '{}\n'}, expectConclusion: 'success'),
  Defect('b1-build-yaml', 'release-builds', '', create: {'tools/zz_drill/build.yaml': '# $_drillMark\n'}, expectConclusion: 'success'),
  Defect('b1-l10n-yaml', 'release-builds', '', create: {'tools/zz_drill/l10n.yaml': '# $_drillMark\n'}, expectConclusion: 'success'),
  Defect('b1-assets', 'release-builds', '', create: {'packages/domain/assets/zz_drill.txt': 'x\n'}, expectConclusion: 'success'),
  Defect('b1-pubspec', 'release-builds', '', edit: [(path: 'packages/foundation/pubspec.yaml', change: (t) => _append(t, '# drill'))], expectConclusion: 'success'),
  Defect('b1-android-break', 'release-builds (ubuntu-latest, apk)', 'Release build (apk)',
      edit: [(path: 'apps/lifeflow_app/android/app/build.gradle.kts', change: (t) => _append(t, 'this is not kotlin'))]),
  Defect('b1-windows-break', 'release-builds (windows-latest, windows)', 'Release build (windows)',
      edit: [(path: 'apps/lifeflow_app/windows/CMakeLists.txt', change: (t) => _append(t, 'this_is_not_a_cmake_command('))]),
  // Phase B2: a failing test that carries a fitness tag no longer fails the
  // infrastructure run (which leaves the tags out); its gate must fail.
  Defect('tag-ff06', 'infrastructure-checks', 'FF-ARCH-06 + FF-ARCH-09',
      create: {'packages/infrastructure/test/zz_drill_tagged_failing_test.dart': _taggedFailing('ff-arch-06')}, annotation: 'deliberate failure (tagged)'),
  Defect('tag-ff09', 'infrastructure-checks', 'FF-ARCH-06 + FF-ARCH-09',
      create: {'packages/infrastructure/test/zz_drill_tagged_failing_test.dart': _taggedFailing('ff-arch-09')}, annotation: 'deliberate failure (tagged)'),
  Defect('tag-ff08', 'infrastructure-checks', 'FF-ARCH-08',
      create: {'packages/infrastructure/test/zz_drill_tagged_failing_test.dart': _taggedFailing('ff-arch-08')}, annotation: 'deliberate failure (tagged)'),
  // Phase B3: the committed generated files are checked against a fresh
  // generation, in a job of their own; the tests run on the committed files.
  Defect('generated-edited', 'generated-files', 'generated files are current', edit: [
    (path: 'packages/infrastructure/lib/src/registry_database.g.dart', change: (t) => _append(t, '// drill: edited by hand')),
  ]),
  Defect('generated-stale', 'generated-files', 'generated files are current', edit: [
    (
      path: 'packages/infrastructure/lib/src/schema.dart',
      change: (t) => t.replaceAll('\r\n', '\n').replaceFirst(
          '  DateTimeColumn get firstSeen => dateTime()();\n  @override\n  Set<Column> get primaryKey => {workspaceId, fileId};',
          '  DateTimeColumn get firstSeen => dateTime()();\n  TextColumn get zzDrillColumn => text().nullable()();\n  @override\n  Set<Column> get primaryKey => {workspaceId, fileId};'),
    ),
  ]),
  // Line endings alone must not fail it: the same file with CRLF is still current.
  Defect('generated-crlf', 'generated-files', '', edit: [
    (path: 'packages/infrastructure/lib/src/registry_database.g.dart', change: (t) => t.replaceAll('\r\n', '\n').replaceAll('\n', '\r\n')),
  ], expectConclusion: 'success'),
  // Phase B4: the 24 schema-upgrade tests are shared by three files. A version
  // lost from the slices must fail the infrastructure test step (the files do not load).
  Defect('b4-slice-lost', 'infrastructure', 'Infrastructure test', edit: [
    (
      path: 'packages/infrastructure/test/profile_upgrade_cases.dart',
      change: (t) => t.replaceAll('\r\n', '\n').replaceFirst('[23, 24, 25, 26, 27, 28, 29, 30],', '[23, 24, 25, 26, 27, 28, 29],'),
    ),
  ]),
  // Phase B5: the test files are dealt among shards. A new file is in exactly one shard (no
  // list to update), and with no weights file the files are still all dealt; both leave every
  // job green (the counts are read by hand: the suite's total, plus one for the new file).
  Defect('b5-new-file', 'ui', '', create: {'packages/ui/test/zz_drill_new_test.dart': _newPassingFlutterTest}, expectConclusion: 'success'),
  Defect('c1-unpinned', 'fitness-static', 'Every action is pinned to a commit', edit: [
    (path: '.github/workflows/ci.yml', change: (t) => t.replaceFirst(RegExp(r'actions/checkout@[0-9a-f]{40}[^\r\n]*'), 'actions/checkout@v7')),
  ]),
  // Network retry: a package that does not exist exits 69 like a network failure, so pub get
  // is tried 3 times, and the step must still fail.
  Defect('retry-missing-package', 'ui-analyze', 'UI pub get', edit: [
    (path: 'packages/ui/pubspec.yaml', change: (t) => t.replaceFirst(RegExp(r'^dependencies:\r?\n', multiLine: true), 'dependencies:\n  does_not_exist_lifeflow_xyz: ^1.0.0\n')),
  ]),
  Defect('b5-no-weights', 'infrastructure', '', edit: [(path: 'tools/ci/test_weights.txt', change: (t) => '# emptied for the drill\n')], expectConclusion: 'success'),  // An access policy that lets every signed-in account read every record.
  Defect('rls', 'supabase-db', 'Database tests', create: {
    'supabase/migrations/20991231000001_zz_drill_defect.sql':
        '-- $_drillMark\ncreate policy zz_drill_everyone_reads on public.sync_records for select to authenticated using (true);\n',
  }),
];

Defect _byName(String name) => defects.firstWhere((d) => d.name == name, orElse: () {
      stderr.writeln('unknown defect "$name"; known: ${defects.map((d) => d.name).join(', ')}');
      exit(64);
    });

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('usage: gate_defects.dart list | apply <name> | restore <name>');
    exit(64);
  }
  switch (args[0]) {
    case 'list':
      for (final d in defects) {
        stdout.writeln('${d.name}\t${d.job}\t${d.step}\t${d.annotation}\t${d.expectConclusion}');
      }
    case 'apply':
      final d = _byName(args[1]);
      for (final e in d.create.entries) {
        final f = File(e.key)..parent.createSync(recursive: true);
        f.writeAsStringSync(e.value);
      }
      for (final e in d.edit) {
        final f = File(e.path);
        f.writeAsStringSync(e.change(f.readAsStringSync()));
      }
      stdout.writeln('applied ${d.name}');
    case 'restore':
      final d = _byName(args[1]);
      for (final p in d.create.keys) {
        final f = File(p);
        if (f.existsSync()) f.deleteSync();
        // The folders the defect made, when they are empty now.
        for (var dir = f.parent; dir.path != '.' && dir.existsSync() && dir.listSync().isEmpty; dir = dir.parent) {
          dir.deleteSync();
        }
      }
      for (final e in d.edit) {
        final r = Process.runSync('git', ['checkout', '--', e.path]);
        if (r.exitCode != 0) {
          stderr.writeln('could not restore ${e.path}: ${r.stderr}');
          exit(1);
        }
      }
      stdout.writeln('restored ${d.name}');
    default:
      stderr.writeln('unknown command ${args[0]}');
      exit(64);
  }
}
