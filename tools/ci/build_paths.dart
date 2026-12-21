// CI phase B1 (docs/adr/0165-ci-performance-plan.md, owner's decision P3):
// do the release builds run in this CI run?
//
// They always run on `main`, on a tag and on a schedule or a manual run. On a
// branch (or a pull request) they run when a changed path can change what a
// build makes: the pubspec and lock files, the Android and Windows folders of
// the app, assets and fonts, ARB and build/l10n configuration, the workflow, and
// the notice scripts. Anything that cannot be decided builds: a missing base
// branch, a git failure, a list of changed files that is empty although there
// are commits, or any error. Only an explicit, checked "no build-relevant path
// changed" skips.
//
//   dart run tools/ci/build_paths.dart              decides, writes `build` and `reason`
//                                                   to $GITHUB_OUTPUT and the run summary
//   dart run tools/ci/build_paths.dart --self-test  checks the rules (runs in CI too)
import 'dart:convert';
import 'dart:io';

/// The paths that make a branch push build. Each is a pattern over a path
/// relative to the repository root, with `/` separators.
final buildPatterns = <(String, RegExp)>[
  ('**/pubspec.yaml', RegExp(r'(^|/)pubspec\.yaml$')),
  ('**/pubspec.lock', RegExp(r'(^|/)pubspec\.lock$')),
  ('apps/lifeflow_app/android/**', RegExp(r'^apps/lifeflow_app/android/')),
  ('apps/lifeflow_app/windows/**', RegExp(r'^apps/lifeflow_app/windows/')),
  ('apps/lifeflow_app/assets/**', RegExp(r'^apps/lifeflow_app/assets/')),
  ('packages/**/assets/**', RegExp(r'^packages/(.+/)?assets/')),
  ('packages/ui/fonts/**', RegExp(r'^packages/ui/fonts/')),
  ('.github/**', RegExp(r'^\.github/')),
  ('tools/licenses/**', RegExp(r'^tools/licenses/')),
  ('**/*.arb', RegExp(r'\.arb$')),
  ('build.yaml, **/build.yaml', RegExp(r'(^|/)build\.yaml$')),
  ('l10n.yaml, **/l10n.yaml', RegExp(r'(^|/)l10n\.yaml$')),
];

/// The pattern that [path] matches, or null.
String? matchedPattern(String path) {
  final p = path.replaceAll('\\', '/');
  for (final (name, re) in buildPatterns) {
    if (re.hasMatch(p)) return name;
  }
  return null;
}

class Decision {
  const Decision(this.build, this.reason, [this.matched = const []]);
  final bool build;
  final String reason;
  final List<String> matched;
}

typedef GitResult = ({int code, String out});
typedef Git = GitResult Function(List<String> args);

GitResult _realGit(List<String> args) {
  final r = Process.runSync('git', args, stdoutEncoding: utf8);
  return (code: r.exitCode, out: r.stdout as String);
}

/// Whether the builds run. Never throws; every doubt is a build.
Decision decide({required Map<String, String> env, required Git git}) {
  try {
    final event = env['GITHUB_EVENT_NAME'] ?? '';
    final ref = env['GITHUB_REF'] ?? '';
    if (event == 'schedule' || event == 'workflow_dispatch' || event == 'release') return Decision(true, 'always builds on a $event run');
    if (ref == 'refs/heads/main') return const Decision(true, 'always builds on main');
    if (ref.startsWith('refs/tags/')) return const Decision(true, 'always builds on a tag');
    final baseBranch = event == 'pull_request' ? (env['GITHUB_BASE_REF'] ?? '') : 'main';
    if (baseBranch.isEmpty) return const Decision(true, 'the base branch is not known; building');
    final mergeBase = git(['merge-base', 'HEAD', 'origin/$baseBranch']);
    if (mergeBase.code != 0 || mergeBase.out.trim().isEmpty) return Decision(true, 'no merge base with origin/$baseBranch; building');
    final base = mergeBase.out.trim();
    final ahead = git(['rev-list', '--count', '$base..HEAD']);
    final aheadCount = int.tryParse(ahead.out.trim());
    if (ahead.code != 0 || aheadCount == null) return const Decision(true, 'could not count the commits of the branch; building');
    final diff = git(['diff', '--name-only', '--no-renames', '-z', base, 'HEAD']);
    if (diff.code != 0) return const Decision(true, 'git diff failed; building');
    final files = diff.out.split('\u0000').where((f) => f.isNotEmpty).toList();
    if (files.isEmpty) {
      return aheadCount == 0
          ? Decision(false, 'no commit ahead of origin/$baseBranch: nothing to build')
          : Decision(true, '$aheadCount commit(s) ahead but no changed file listed (not trusted); building');
    }
    final matched = [for (final f in files) if (matchedPattern(f) != null) '$f  (${matchedPattern(f)})'];
    if (matched.isNotEmpty) return Decision(true, '${matched.length} of ${files.length} changed file(s) can change a build', matched);
    return Decision(false, 'none of the ${files.length} changed file(s) can change a build');
  } on Object catch (e) {
    return Decision(true, 'error (${e.runtimeType}); building');
  }
}

void _emit(Decision d) {
  stdout.writeln('build=${d.build}');
  stdout.writeln('reason=${d.reason}');
  for (final m in d.matched.take(30)) {
    stdout.writeln('  $m');
  }
  final out = Platform.environment['GITHUB_OUTPUT'];
  if (out != null && out.isNotEmpty) {
    File(out).writeAsStringSync('build=${d.build}\nreason=${d.reason}\n', mode: FileMode.append);
  }
  final summary = Platform.environment['GITHUB_STEP_SUMMARY'];
  if (summary != null && summary.isNotEmpty) {
    final lines = StringBuffer('- release builds: **${d.build ? 'run' : 'skipped'}**: ${d.reason}\n');
    for (final m in d.matched.take(30)) {
      lines.writeln('  - `$m`');
    }
    File(summary).writeAsStringSync(lines.toString(), mode: FileMode.append);
  }
}

// --- the rules' own check ---------------------------------------------------------

int _failures = 0;
void _check(bool ok, String what) {
  if (!ok) {
    _failures++;
    stderr.writeln('FAIL: $what');
  }
}

/// A git that answers from a table; anything not in it is a failure.
Git _fakeGit({String? mergeBase = 'abc123', int ahead = 2, List<String>? files, bool diffFails = false, bool throws = false}) => (args) {
      if (throws) throw StateError('git is not there');
      switch (args.first) {
        case 'merge-base':
          return mergeBase == null ? (code: 1, out: '') : (code: 0, out: '$mergeBase\n');
        case 'rev-list':
          return (code: 0, out: '$ahead\n');
        case 'diff':
          return diffFails ? (code: 128, out: '') : (code: 0, out: files!.map((f) => '$f\u0000').join());
      }
      return (code: 1, out: '');
    };

Decision _on(String ref, {String event = 'push', String? base, required Git git}) =>
    decide(env: {'GITHUB_EVENT_NAME': event, 'GITHUB_REF': ref, if (base != null) 'GITHUB_BASE_REF': base}, git: git);

void _selfTest() {
  // The paths: what builds, and what must not.
  const builds = [
    'pubspec.yaml',
    'apps/lifeflow_app/pubspec.yaml',
    'packages/ui/pubspec.lock',
    'apps/lifeflow_app/android/app/build.gradle.kts',
    'apps/lifeflow_app/windows/CMakeLists.txt',
    'apps/lifeflow_app/windows/runner/main.cpp',
    'apps/lifeflow_app/assets/app_icon/icon.png',
    'packages/ui/assets/x.png',
    'packages/domain/assets/deep/er/x.txt',
    'packages/assets/x.txt',
    'packages/ui/fonts/BeVietnamPro/BeVietnamPro-400.ttf',
    '.github/workflows/ci.yml',
    'tools/licenses/fetch_pdfium_notices.ps1',
    'packages/ui/lib/l10n/app_en.arb',
    'app_vi.arb',
    'tools/x/y.arb',
    'build.yaml',
    'packages/infrastructure/build.yaml',
    'l10n.yaml',
    'packages/ui/l10n.yaml',
    r'apps\lifeflow_app\android\app\src\main\AndroidManifest.xml',
  ];
  const skips = [
    'docs/README.md',
    'docs/assets/x.png',
    'docs/adr/0165-ci-performance-plan.md',
    'packages/domain/lib/x.dart',
    'packages/infrastructure/lib/src/app_database.g.dart',
    'packages/ui/lib/src/screens/sync_screen.dart',
    'packages/ui/test/x_test.dart',
    'apps/lifeflow_app/lib/main.dart',
    'apps/lifeflow_app/test/x_test.dart',
    'apps/lifeflow_app/windows_notes.md',
    'apps/lifeflow_app/android_notes.md',
    'supabase/migrations/20261218000001_sync_files.sql',
    'tools/ci/build_paths.dart',
    'tools/fitness/license_inventory.txt',
    'pubspec.yaml.bak',
    'x/mypubspec.yaml',
    'my_build.yaml',
    'xl10n.yaml',
    'arb/readme.txt',
  ];
  for (final f in builds) {
    _check(matchedPattern(f) != null, '$f must make a build');
  }
  for (final f in skips) {
    _check(matchedPattern(f) == null, '$f must not make a build');
  }
  // The decisions.
  _check(_on('refs/heads/x', event: 'schedule', git: _fakeGit(files: ['docs/a.md'])).build, 'a scheduled run builds');
  _check(_on('refs/heads/x', event: 'workflow_dispatch', git: _fakeGit(files: ['docs/a.md'])).build, 'a manual run builds');
  _check(_on('refs/heads/main', git: _fakeGit(files: ['docs/a.md'])).build, 'main builds');
  _check(_on('refs/tags/v1.0', git: _fakeGit(files: ['docs/a.md'])).build, 'a tag builds');
  _check(!_on('refs/heads/x', git: _fakeGit(files: ['docs/a.md', 'packages/domain/lib/a.dart'])).build, 'a branch with no build path skips');
  final hit = _on('refs/heads/x', git: _fakeGit(files: ['docs/a.md', 'apps/lifeflow_app/android/app/build.gradle.kts']));
  _check(hit.build && hit.matched.length == 1, 'a branch with one build path builds and names it');
  _check(_on('refs/pull/3/merge', event: 'pull_request', base: 'main', git: _fakeGit(files: ['x.arb'])).build, 'a pull request with an ARB file builds');
  _check(!_on('refs/pull/3/merge', event: 'pull_request', base: 'main', git: _fakeGit(files: ['docs/a.md'])).build, 'a pull request with docs only skips');
  _check(_on('refs/pull/3/merge', event: 'pull_request', git: _fakeGit(files: ['docs/a.md'])).build, 'a pull request without a base builds');
  // The doubts: all build.
  _check(_on('refs/heads/x', git: _fakeGit(mergeBase: null, files: ['docs/a.md'])).build, 'no merge base builds');
  _check(_on('refs/heads/x', git: _fakeGit(diffFails: true)).build, 'a failed diff builds');
  _check(_on('refs/heads/x', git: _fakeGit(throws: true)).build, 'a git that throws builds');
  _check(_on('refs/heads/x', git: _fakeGit(ahead: 3, files: [])).build, 'commits ahead but no listed file builds');
  _check(!_on('refs/heads/x', git: _fakeGit(ahead: 0, files: [])).build, 'a branch with nothing ahead skips (checked: no commit)');
  _check(_on('', git: _fakeGit(files: ['docs/a.md'])).build == false, 'a branch push with no ref is still decided by its files');
  _check(decide(env: const {}, git: (a) => throw StateError('x')).build, 'an empty environment with a throwing git builds');
  if (_failures > 0) {
    stderr.writeln('build_paths self-test: $_failures failure(s)');
    exit(1);
  }
  stdout.writeln('build_paths self-test OK: ${builds.length} paths build, ${skips.length} do not, decisions checked');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    _selfTest();
    return;
  }
  _emit(decide(env: Platform.environment, git: _realGit));
}
