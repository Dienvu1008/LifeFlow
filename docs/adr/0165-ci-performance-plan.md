# ADR-0165: CI performance plan, phases 0 and A
- Status: Accepted (2026-12-21; the owner approved decisions D1 to D5 of the audit and phases 0 and A)
- Date: 2026-12-21
- Deciders: the owner; implementation
- Related: [the audit](../testing/ci-performance-audit-phase1.md), [architecture fitness functions](../testing/architecture-fitness-functions.md), [ADR-0163](0163-release-builds-and-sketch-costs-on-device.md)
## Context
A push took about 15.7 minutes (median critical path 941 s): `static-and-unit` (308 s), then `flutter-ui-and-app` (633 s), which waited for it only through `needs:`. The audit measured where the time goes and proposed a roadmap that removes no check.
## Decisions of the owner
- **D1** Release builds on a branch only when build-relevant paths change; always on `main`, tags and nightly. (Phase B, O7.)
- **D2** Reuse a green result for an identical tree on `main`, on conditions; later. (Phase B, O6.)
- **D3** Test files may be split to allow sharding; tests move, none is removed. (Phase B, O4.)
- **D4** A nightly Deep Validation run. (Phase C.)
- **D5** Third-party actions pinned by hash, with Dependabot. (Phase C, O11.)
## Phase 0: measure (`ci/phase0-instrumentation`)
1. The combined steps are split: pub get, code generation, analyze and test are each a step, so CI shows how long each takes (the audit could not tell).
2. `tools/ci/test_summary.dart` reads the JSON that each suite writes (`--file-reporter json:`) and prints `TEST-COUNT suite=<s> total=<n> passed=<n> skipped=<n> failed=<n>`. The line is an annotation on the run and a line on its summary page. It fails when no test ran or the result file is missing, and, given an expected total, when the count differs.
3. Every job has a `timeout-minutes` (30, 40, 40, 20; the default was 360).
4. Nothing was removed or changed: the same commands run, with `-r github` now on the pure packages too.
Baseline counts, from a full local run: foundation 18, time_kernel 94, domain 207, application 22, infrastructure 988 passed and 5 skipped, ui 1,067 and 1, app 73 and 2.

Measured in the first phase 0 run (CI, one run; the audit's medians are in parentheses): code generation (`build_runner`) 66 s; infrastructure analyze 8 s; infrastructure tests 173 s; UI pub get 10 s, analyze 24 s, tests 439 s (413 s); app pub get 5 s, analyze 19 s, tests 165 s. So analysis is a small part; the UI tests and `build_runner` are the large ones. The counts equal the local baseline exactly: foundation 18, time_kernel 94, domain 207, application 22, infrastructure 993 (988 passed, 5 skipped), ui 1,068 (1,067, 1), app 75 (73, 2).
## Phase A: parallel jobs (`ci/phaseA-parallel`)
1. No job has `needs:` any more. None used what another makes; the old `needs` only made one wait for the other (the audit's bottleneck B1).
2. `static-and-unit` is split into `fitness-static` (FF-ARCH-01, 04, 07 and its self-test, 10: they read files only), `pure-packages` (foundation, time_kernel, domain, application) and `infrastructure` (its tests, and FF-ARCH-06/09 and 08, which run its tagged tests).
3. `flutter-ui-and-app` is split into `ui` and `app` (the llamadart cache moves to `app`, the only job that needs it).
4. A newer push to a branch cancels that branch's older run. `main` and tags are never cancelled.
5. `release-builds` and `supabase-db` are unchanged apart from losing `needs`. Builds on every push remain until phase B (D1).
Every command that ran before still runs: a script compares the commands and actions of the two workflow files and finds none missing (60 after, 54 before; the 6 added are the checkout and set-up steps the new jobs each need). The job names changed; the historic test notes that name the old jobs describe past runs.
Expected: the critical path is the `ui` job (about 32 + 10 + 24 + 439 s), about 8.5 minutes against 15.7. The check of this is in the run of the branch and in the owner's hand-over.

Found by the first run of this branch: FF-ARCH-07 reads the pub cache (the fonts and notices of the packages the lock file names, including the Sketch packages' fonts from the Git checkout), not only the repository. The audit had missed that coupling: in the old job it passed because the tests' pub get had filled the cache first. The fitness job now resolves the five Dart packages before it, which is the same cache content the old job had (checked with an empty cache: the five pub get take 25 s locally and FF-ARCH-07 then passes; with none, it fails with the four Noto Sans fonts "no pubspec declares"). The check itself is unchanged. A later phase may make this explicit, for instance by resolving the app too, so that the check reads every package, not the subset a pub get of the Dart packages brings.

## Phase A results (`ci/phaseA-parallel`, three runs of the branch; each is one run, so the numbers are indicative)
| | before (audit, median of 12 runs) | after (green run `50721693730`) |
|---|---|---|
| Wall time of a push | about 15.7 min (941 s critical path; observed 13.5 to 17.1) | 7.5 min |
| Longest jobs | static-and-unit 308 s, then flutter-ui-and-app 633 s | apk build 441 s, ui 389 s, windows build 376 s |
| Runner time of a run | 1,731 s | 1,808 s (+4%: five more jobs each set up) |

- **The critical path is now the release builds** (441 s and 376 s against the ui job's 389 s), as the audit predicted for after the shards. In the other two runs the APK build took 541 s and 413 s; builds vary by more than 100 s between runs. Phase B (D1) takes them off the branch path.
- **Test counts equal the baseline exactly** in the green run: foundation 18, time_kernel 94, domain 207, application 22, infrastructure 993 (988 passed, 5 skipped), ui 1,068 (1,067, 1), app 75 (73, 2).
- **Every command still runs** (compared against the phase 0 workflow: none missing).
- **Two runs failed on the way, neither because a check was weakened.** The first: FF-ARCH-07 needed the pub cache (described above), fixed. The second: one test of the app suite failed (72 passed, 1 failed, 2 skipped) and the next run of the same code passed. The failed test was not identified (CI logs need a sign-in; the annotation carried only the counts). The app test code was not touched; the suite passed 4 of 4 times on the owner's PC just after, and in three other CI runs of the same job. The historic test notes record one earlier unexplained failure of this job on Linux ([p04b-two-person-run.md](../testing/p04b-two-person-run.md)). It is treated as a possible flaky test until proven otherwise: the test summary now names a failed test and its first error line as an annotation, so the next occurrence can be identified.
- **Job names changed**: `static-and-unit` is now `fitness-static`, `pure-packages` and `infrastructure`; `flutter-ui-and-app` is `ui` and `app`. Nothing in the repository refers to the old names except notes about past runs. If branch protection is added, the jobs to require are the seven new ones; an aggregate check is planned for phase C.
## Exit of phase A, against the audit's criterion
Met: counts equal; no command lost; a wall time of 7.5 min (target about 7.5). Not met: "10 green runs" (3 runs were made; two failed for the reasons above and the third is green), so the owner is asked to watch the first runs on `main` after the merge. The gate regression drill of the audit (a deliberate defect for each gate) was not run in this phase: no gate command changed. It is required before phase B, where tests and gates are moved.

## Phase B: owner's decisions (2026-12-21)
- **P1** File-list sharding (S2) with the straggler splits (B4). Test names, bodies and meaning unchanged. Acceptance compares the full list of test names before and after the split, not only the count; the 24 schema-upgrade tests assert the exact set of versions each file covers. Shard balance is measured on the GitHub runner with a target of at most 25% between shards.
- **P2** B3: the infrastructure tests run on the committed generated files; a separate job runs `build_runner` and `git diff --exit-code`; CI never writes or commits generated files; line endings are handled so they cannot cause a false positive.
- **P3** B1: builds by path, with the audit's list plus `packages/**/assets/**`, `**/*.arb`, `build.yaml`, `**/build.yaml`, `l10n.yaml`, `**/l10n.yaml`. Always on `main`, tags and nightly. If the list of changed files cannot be found, or the `changes` job fails, the builds run.
- **P4** D2 only after the nightly Deep Validation (phase C) is stable; a month in shadow mode first, with the real tests still running; reuse only when every required test and gate is fully green (no required job skipped, cancelled, missing or unknown), and the fingerprint covers all the workflows involved, reusable workflows, CI scripts, toolchain versions and test-affecting configuration. Any disagreement in the shadow month keeps reuse off.
- General: no change to the application's architecture, business logic or test meaning to speed up CI; after each package the drill and the related gates run; job times, test counts, shard balance and skipped jobs are recorded; `ci-required` stays the one required check; measured results are reported apart from forecasts.
## B0: the gate regression drill
- `tools/ci/gate_defects.dart`: a catalog of 21 deliberate defects, one for each gate: the six static architecture gates (FF-ARCH-01, 04, 06/09, 07, 08, 10), an analyze error in each of the 7 packages, a failing test in each of the 7 suites, and an access policy that lets every signed-in account read every record (the RLS tests). Each names the CI job and step that must fail.
- `tools/ci/run_gate_drill.ps1`: for each defect, a scratch branch `drill/<name>` with only that defect is pushed, CI runs on it, and the job and step that failed are read back and compared; then the branches are deleted. Defects are sent in waves of 7. `-Local` runs the four file-based gates on the PC. The result goes to `docs/testing/results/ci-gate-drill-<label>.md`.
- A defect may make other jobs fail too (an import that cannot resolve fails `analyze` as well); those are listed in the "Also failed" column and do not count against the drill. A test defect also checks that the failed test's name shows in the annotation.
- Scratch branches are never merged and are deleted by the script; the defects live only in the catalog.

Result of the baseline drill (`docs/testing/results/ci-gate-drill-b0-baseline.md`, base `a01c670`, the workflow of phases 0 and A): **21 of 21 defects caught**, each by the job and step named. 3 waves of 7 took about 17 minutes each. One unrelated failure appeared (`supabase-db`, step `Sync server contract`, exit code 69 after 134 s instead of 35 s, in the `analyze-ui` run); it is recorded in the report as an environment failure, to be watched. B0 changes no workflow: the job times, test counts and shard balance of the phase A runs stand as the baseline for the next package.

## B1: release builds by path (`ci/phaseB1-builds-by-path`)
Rules (owner's P3):
- **Always build** on `main`, on a tag (`v*`, now also a trigger), on a schedule and on a manual run (`workflow_dispatch`, new).
- **On a branch or a pull request**, build when a changed path can change a build: `**/pubspec.yaml`, `**/pubspec.lock`, `apps/lifeflow_app/{android,windows,assets}/**`, `packages/**/assets/**`, `packages/ui/fonts/**`, `.github/**`, `tools/licenses/**`, `**/*.arb`, `build.yaml` and `**/build.yaml`, `l10n.yaml` and `**/l10n.yaml`.
- **Any doubt builds.** `tools/ci/build_paths.dart` turns every error (no `origin/main`, no merge base, a failing git, a thrown exception, an unknown base branch, an empty list of changed files although commits are ahead) into a build. It skips only when the list of changed files was read, is checked, and has no build path, or when no commit is ahead of `origin/main`. The job that uses its answer (`release-builds`) is skipped only if the `changes` job succeeded and its output is exactly `false`; a failed, skipped or missing `changes` job builds.
- The list is taken against the merge base with `origin/main` (with full history), as `-z` and without rename detection, so a path moved out of a build folder counts, and names with spaces or accents are read correctly.
- The rules have a self-test (`build_paths.dart --self-test`: 21 paths that build, 19 that do not, and the decisions including every doubt), run in `fitness-static` on every push.
- Each run says what it decided, and why, on its summary page.
- Cost: the builds now wait for the `changes` job (about 15 s) before they start.

Result of the B1 drill (`docs/testing/results/ci-gate-drill-b1.md`, base `09ade3b`): **10 of 12 as expected**; the two others (`b1-docs`, `b1-dart`, which should skip the builds) built, because the drill branches come from the unmerged B1 branch, whose own change to `.github/**` is a build path against `main`. They are to be run again from `main` right after the merge; until then the skip is shown by the self-test and by clone runs, not by CI. Measured on the runner: the `changes` job takes 10 s; a branch push that touches `.github/**` builds both (APK 386 s, Windows 342 s in the second run; in the first run the APK build failed after 50 s and passed on the identical rerun, so it is a transient failure whose cause is not known; the `supabase-db` exit 69 of the B0 drill is the other such event). The workflow is 6.8 and 8.5 minutes in the two branch runs (the `ui` job ran 390 s and 501 s).

Verification of B1 after the merge (`docs/testing/results/ci-gate-drill-b1-from-main.md`, base `b6a72bb`, which is on `main`): **4 of 4 as expected**. A docs-only change and a Dart-only change skipped both builds; an ARB change and a pubspec change ran both and both were green. The CI run of the merge commit itself (`main`) ran both builds (APK 525 s, Windows 290 s; `changes` 10 s; wall 9.2 min), as the rule says. The first drill's two "not as expected" results are explained by the branch base, as written in the B1 report.
## B2: the tagged tests run once (`ci/phaseB2-tags-once`)
- **Before:** the 50 tests tagged `ff-arch-06` (2), `ff-arch-09` (8) and `ff-arch-08` (40) ran in the full infrastructure run and again in the two gate scripts.
- **Now:** the infrastructure run leaves the three tags out (`dart test -x ff-arch-06 -x ff-arch-08 -x ff-arch-09`); the gate scripts run the tagged tests, as before, with the same minimum counts and the same static guards. A tag partitions the tests (a test has it or not), and the four files that carry them are tagged as a whole.
- **Counting in CI:** the two scripts write a JSON result when `LF_FF_TEST_JSON_DIR` is set (no other change to what they check), and each run prints `TEST-COUNT` for the infrastructure run and for `ff-arch-06`, `-09` and `-08`.
- **Proof, by name (`tools/ci/compare_test_runs.ps1`, run on the owner's PC):** the full run has 993 tests; the run without the tags 943, and the three tagged runs 2, 40 and 8: 993 in all. As multisets of "file :: name :: result" the two sides are identical: nothing missing, nothing twice, no overlap. The same script reports a missing test (one tagged run left out: 8 missing) and a repeated one (a run counted twice: 8 repeated).
- `tools/ci/compare_test_runs.ps1` is also what B4 and B5 will use (with `-IgnoreFile` for B4, which moves tests between files).

Measured in CI for B2 (run `50767269926`, branch head `2208b33`): counts: infrastructure 943 (938 passed, 5 skipped), `ff-arch-06` 2, `ff-arch-09` 8, `ff-arch-08` 40: 993 in all, equal to the baseline. Times: the infrastructure test step 156 s, the two gates 35 s and 17 s: 208 s together against 223 s in the phase 0 run (one run each, so the 15 s are within the noise between runs). **The forecast of about 42 s was not reached**: the 50 tests are few; most of what each gate costs is starting `dart test` again and compiling the files, which still happens once per gate. The infrastructure job took 318 s in this run (208 to 311 s before). The effect of B2 on the push time is nil; it removes the double run of 50 tests, and the repeated compile is for B5 (shards) to reduce.
B2 drill (`docs/testing/results/ci-gate-drill-b2.md`): **7 of 7 caught**: the gates FF-ARCH-06/09 and 08, a failing tagged test for each of the three tags (the case that matters now, since the main run no longer runs them), the infrastructure test step and the infrastructure analyze.
