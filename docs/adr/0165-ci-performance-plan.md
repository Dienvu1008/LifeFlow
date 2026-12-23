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

## B3: generated files verified, not regenerated (`ci/phaseB3-generated-files`)
Owner's P2. Before: the infrastructure job ran `build_runner` (66 to 85 s) and then analyzed and tested what it had just generated, so a stale committed `.g.dart` file could not be seen, and what was tested was not what ships.
- **The infrastructure job** no longer generates: it runs `pub get`, `analyze` and the tests on the committed generated files. (The `supabase-db` job already ran infrastructure tests that way.) Checked first in a clean clone of `main` on the owner's PC: analyze clean and 943 tests passed, 5 skipped, the same counts as with generation.
- **A job of its own, `generated-files`**, runs `build_runner build` and then `git diff --ignore-cr-at-eol --exit-code` over `packages/infrastructure`, and fails when a generation makes a file that is not committed. It tells how to fix it by hand. It never writes back, commits or pushes: the job has `contents: read` and keeps no credentials (`persist-credentials: false`), and its copy of the checkout goes with the runner.
- **Line endings** cannot cause a false positive: the comparison ignores a carriage return at the end of a line. (The committed files are LF in the index, no `.gitattributes` exists, and the Linux runner writes LF; on the owner's Windows PC a working copy is CRLF, which is why the rule is there.) A drill scenario commits a CRLF version of a generated file and expects the job to pass.
- The drill catalog gains `generated-edited` (a comment added to a generated file), `generated-stale` (a column added to `schema.dart` without regenerating) and `generated-crlf`. The driver now commits the defects without this PC's CRLF conversion (`-c core.autocrlf=false`), so a line-ending defect stays one.

Measured in CI for B3 (run `50945748455`, branch head `b160d31`): **the committed generated files are current** (the `generated-files` job passed: 65 s, `build_runner` 53 s; the runner's Dart is 3.14, the owner's PC 3.13.2, with the same result). The infrastructure job: 219 s, against 315 to 318 s in the B2 runs and 208 to 311 s before it (it no longer runs `build_runner`, 66 to 85 s in earlier runs; the test step 149 s, the two gates 33 s and 16 s, analyze 9 s). Counts equal the baseline: infrastructure 943 (938 passed, 5 skipped), `ff-arch-06` 2, `ff-arch-09` 8, `ff-arch-08` 40, ui 1,068 (1,067, 1), app 75 (73, 2), foundation 18, time_kernel 94, domain 207, application 22. The whole run: 9.1 min (the APK build took 501 s and was the longest job; the `ui` job 397 s). The saving is real for the infrastructure job and invisible in the push time, since `ui` and the builds are longer.
B3 drill (`docs/testing/results/ci-gate-drill-b3.md`): **6 of 6 as expected**: an edited and a stale generated file each fail the new job; the CRLF version passes it; the infrastructure test step, its analyze and the FF-ARCH-06/09 gate still fail on their defects.

## B4: the two straggler files split (`ci/phaseB4-split-files`)
Owner's P1. Test names, bodies and meaning are unchanged: tests were moved, none was added, removed or edited.
- **`app_integration_test.dart`** (1,747 lines, 27 tests, 163 s of the app suite's 203 s) became five test files by theme, over a shared `test/support/app_world.dart` (the helpers, the fakes, `World`, `pumpApp`, `settle`, `finish`, the in-memory sync server as an account sees it, and `tapAddTask`, moved as they were; two private names, `_AccountRemote` and `_NoHost`, are public now so they can be shared). The files: `app_store_test.dart` (10 tests: the platform loop of 2 plus 8), `app_planning_test.dart` (8), `app_profiles_backup_test.dart` (5), `app_session_sync_test.dart` (3), `app_share_test.dart` (1). The assistant, PDF and perf tests import the support file instead. The generator moved whole blocks of text by line range; the analyzer then removed the imports each new file does not use.
- **`profile_directory_test.dart`** (45 tests, 143 s) lost its loop of 24 schema-upgrade tests (86 s) to `profile_upgrade_cases.dart`, which three files call with a slice of the versions each: `profile_upgrade_a_test.dart` (2 to 9), `_b_` (10 to 15, 21, 22), `_c_` (23 to 30). The 21 other tests stay. The loop's body is copied line for line, inside the same group name.
- **The slices are checked when a file loads.** `profile_upgrade_cases.dart` keeps the exact list the original loop had (24 versions: 2 to 15 and 21 to 30) and throws unless the slices together are that list, each version once. Probed: a version lost, doubled or replaced each made the file fail to load (exit 1, "the upgrade slices are not the expected versions, each once"). No test was added for it. The drill has a defect for it (`b4-slice-lost`).
- **Full list compared before and after** (`tools/ci/compare_test_runs.ps1 -IgnoreFile`, JSON of a full run on a clean clone of `main` at `73555af` against a full run of the branch): infrastructure 993 against 993 and app 75 against 75, **identical** (same names, same results, none missing or repeated). With the file kept in the comparison, exactly the 24 upgrade tests differ in infrastructure, as they should. The 24 upgrade tests are 24 distinct versions, 8 in each file. `profile_directory_test.dart` has 21 tests.
- **Measured on the owner's PC (12 cores, a clean clone for the baseline):** the app suite 172.8 s to 71.7 s wall (the largest file 144.6 s to 50.4 s). The infrastructure suite 227.9 s to 222.5 s wall: no gain for a run on one runner, since the files are now many and mid-sized (the longest are `account_service_test` 85 s, `sketch_sync_test` 75 s and `profile_directory_test` 74 s); the gain is for B5, where a shard can take the upgrade files apart from the rest.

Measured in CI for B4 (run `50956419896`, branch head `12f9e21`; one run, so read as indicative): the app test step **134 s** (165 to 179 s before; 31 s of it before in the same job: flutter-action 31 s, pub get 15 s, analyze 24 s); the app job 216 s (207 to 246 s before). The infrastructure test step **101 s** (149 to 173 s before), the infrastructure job 167 s (219 to 224 s). Counts equal the baseline: app 75 (73 passed, 2 skipped), infrastructure 943 (938, 5), `ff-arch-06` 2, `-09` 8, `-08` 40. The whole run: **6.8 min**, the shortest since the work began; its longest job was `ui` (388 s). **`release-builds` was skipped** (this branch touches no build path): the rule of B1 working on a real branch push. Less is gained in CI than on the owner's PC (the app suite went from 172.8 s to 71.7 s there), because the runner has fewer cores and each new file still has to be compiled.
B4 drill (`docs/testing/results/ci-gate-drill-b4.md`): **4 of 4 caught**: a version lost from a slice (the files do not load), a failing test in the new app layout, the app analyze, and the infrastructure test step.

## B5: test files dealt to shards (`ci/phaseB5-shards`)
Owner's P1 (S2). The `ui` job runs as 3 shards and the `infrastructure` job as 2. Each shard gets a list of whole test files, so a shard compiles only its own files. The runner's `--total-shards` was measured and rejected: it splits the tests inside every file, so each shard still compiles everything (ui in 3 parts: 92/104/120 s native, 76/70/71 s by file, 175 s unsharded).
- **The deal** (`tools/ci/shard_files.dart`): every `*_test.dart` under `test/` is found on each run and dealt by weight, heaviest first to the lightest shard, ties by name. Weights are in `tools/ci/test_weights.txt` (measured locally by `measure_weights.ps1`); a file without a weight gets the median, so a new file is never dropped. Shard index and count come from `strategy.job-index` and `strategy.job-total`, so the matrix itself is the partition. A shard with no files fails the job (`dart test` with no arguments would run everything).
- **Guard:** `fitness-static` runs `shard_files.dart --self-test` and `--check` (2 for infrastructure, 3 for ui): the shards must be the files, each once, none empty. The numbers there must change together with the matrices.
- **Analyze moved out of the shards:** the job `ui-analyze`; the infrastructure analyze lives in `infrastructure-checks` with the FF-ARCH gates. The tests tagged `ff-arch-06/08/09` are excluded from the shards (`-x`) and run once there (B2).
- **Local check, full list before and after** (`compare_test_runs.ps1`): ui 1,068 against 1,068 in 3 shards, infrastructure 993 against 993 (2 shards plus the three tagged runs). Both **identical** (same names, same results, none missing or repeated).
- **Local shard times (12 cores):** ui 61/56/66 s; infrastructure 139/122 s.
Measured in CI (run `50964105586`, head `51a941a`; one run, read as indicative): ui shards **213 / 173 / 175 s**, infrastructure shards **84 / 69 s** (the ui job was 335 to 500 s before, the infrastructure job 167 s). Balance (max-min)/min: ui 23%, infrastructure 22%; (max-min)/max: 19% and 18%. Both are within the 25% target. Counts per shard: ui 352 + 409 + 307 = **1,068**; infrastructure 485 + 458 = **943**, plus `ff-arch-06` 2, `-09` 8, `-08` 40; app 75. All equal the baseline. The whole run took **8.8 min**, with `release-builds` running (this branch changes the workflow, a build path): APK 503 s, Windows 359 s. The longest non-build job was `app` (200 s), then `ui` shard 0 (213 s).
B5 drill (`docs/testing/results/ci-gate-drill-b5.md`): **7 of 7 defects caught** (ui test, infrastructure test, ui analyze, infrastructure analyze, FF-ARCH-06/09, the tag run, a lost upgrade slice). The two sharding scenarios behaved as expected: a new ui test file and a file with no weight both left every shard green. The drill did not read the total ui count of the new-file case (1,069 expected), so that count is not verified on the runner; the `--check` guard covers that every file lands in exactly one shard.

## B6: one required check, `ci-required` (`ci/phaseB6-required`)
A branch rule can require one stable name instead of a list that changes whenever a job is added, split or sharded (B5 renamed `ui` to `ui (shard i of n)`, for example).
- **The job** `ci-required` needs every other job and runs with `if: always()`, so it also runs, and fails, when a job it needs failed or was cancelled. A skipped `ci-required` would count as passing for a branch rule, so it must never be skipped.
- **The rule:** it passes only if every job in its list succeeded. The one allowed skip is `release-builds`, and only when `changes` succeeded and its output `build` is exactly `false` (the same rule as B1). A job that failed, was cancelled, was skipped any other way, or is missing from `needs` fails it. So does a job in `needs` that is not in its list, which forces the two lists to change together.
- **The reason is shown** as an annotation (`::error` with each job and its result, or `::notice` "all jobs succeeded").
- **Checked locally** by running the job's script on made-up `needs` (8 cases): all green with builds skipped on purpose, exit 0; builds skipped while `build=true`, exit 1; builds skipped after `changes` failed, exit 1; `ui` cancelled, exit 1; `app` skipped, exit 1; `ui` failed, exit 1; builds ran and passed, exit 0; a job missing, exit 1.
- **A bug found on the runner and fixed:** the first version's heredoc end marker (`PY`) sat on the same line as the comment that followed it, so Python read `PY` as code and failed after printing "all jobs succeeded". Fixed in `84fbb85`.
Measured in CI (run `50977614029`, head `84fbb85`, one run): all 16 jobs green, `ci-required` 5 s. The whole run took **6.5 min with both release builds** (APK 336 s, Windows 349 s); the longest test job was `app` (234 s), then `ui` shard 0 (209 s).
B6 drill (`docs/testing/results/ci-gate-drill-b6.md`): **4 of 4.** A failing ui test, a failing infrastructure test and an FF-ARCH-06/09 defect were each caught by their own step, and `ci-required` failed with them each time. A new ui test file left every job green, `ci-required` included. The case "builds skipped on purpose" can only run on the runner once B6 is on `main` (until then every branch changes the workflow, a build path); it is to be checked after the merge with a docs-only branch.
To do by the owner after the merge: in GitHub, Settings, Branches, require the check `ci-required` on `main`.
Checked after the merge (run `51006781228`, a docs-only branch `ci/b6-skip-check` from `main` at `068120a`): `release-builds` **skipped**, every other job green, `ci-required` **green** with "all jobs succeeded". The whole run took **4.4 min**, the shortest so far (15.7 min at the start).

## C1: least permissions, actions pinned by hash, Dependabot (`ci/phaseC1-hardening`)
Owner's D5, plus the Node 20 deprecation warnings.
- **Permissions:** the workflow now says `permissions: contents: read` at the top, so every job's token can only read the repository unless a job asks for more. None asks for more (nothing in CI writes to the repository, owner's P2). The one job that already had its own `contents: read` keeps it.
- **Pinned by hash:** every `uses:` names a full commit hash, with its tag in a comment. Hashes were read with `git ls-remote` (the peeled tag). The majors moved to the ones on Node 24, so the deprecation warnings are gone: `actions/checkout` v5 to v7.0.1, `actions/cache` v4 to v6.1.0, `actions/setup-java` v4 to v6.3.0, `supabase/setup-cli` v1 to v3.2.0 (the CLI version stays 3.1.0, set in the workflow), `dart-lang/setup-dart` v1.9.0, `subosito/flutter-action` v2.24.0. Their release notes were read for breaking changes. None touches how this workflow uses them: checkout v7 blocks fork checkouts only for `pull_request_target` and `workflow_run`, which we do not use; setup-java v6.3.0 no longer adds compiler annotations by default, while logs and failures stay the same.
- **Guard:** a step in `fitness-static` fails if any `uses:` in `.github/workflows` is not a 40-character hash.
- **Dependabot** (`.github/dependabot.yml`): weekly, the GitHub actions only, grouped in one pull request. Dart and Flutter packages are left out on purpose: updates to them change the app and are done by hand.
Measured in CI (run `51008695933`, head `e02cf80`, one run): all 16 jobs green, no warning annotations left. The whole run took 8.5 min with both builds (APK 477 s, Windows 267 s).
C1 drill (`docs/testing/results/ci-gate-drill-c1.md`): **4 of 4 caught**: an unpinned action (`actions/checkout@v7`), FF-ARCH-07, the RLS test of the database, and a ui test. `ci-required` failed with each.

## C2: the Flutter SDK and Gradle from the cache (`ci/phaseC2-caches`)
- **Flutter SDK:** `subosito/flutter-action` with `cache: true` in the ui, ui-analyze and app jobs and in the APK build. The key is the OS, channel, version and CPU, so a new Flutter version means a new cache. The Windows build does not use it: restoring there took 66 s, against 49 to 54 s for a fresh download.
- **The pub cache is not cached** (`pub-cache: false`). `pub get` takes 7 to 11 s, and the action keys it on every `pubspec.lock` at once, so the ui, app and build jobs would share one entry holding only what the first of them saved. The `llamadart` runtime cache of the app job stays as it was.
- **Gradle:** `actions/setup-java` with `cache: gradle`, keyed on the Android Gradle files and the wrapper properties.
- **Not done:** the Dart-only jobs keep no cache, since `setup-dart` takes about 5 s and `pub get` about 5 s. Inside `flutter-action` the cache step is `actions/cache@v5` by tag; the action pins it, not us. The C1 guard checks only our own `uses:` lines.
- **Risk:** a cache can hide a problem a fresh download would show, such as a dependency that can no longer be fetched. The nightly Deep Validation (C3) runs with cold caches for this reason.
Measured in CI (one run each, branch `ci/phaseC2-caches`, release builds running in all three):

| | cold (`51026752485`, saves the caches) | warm (`51029371082`) | warm, no SDK cache on Windows (`51031031552`) |
|---|---|---|---|
| Flutter setup, Linux jobs | 24 to 33 s (+3 to 11 s to save) | 15 to 24 s | 12 to 30 s |
| APK job / its build step | 572 s / 485 s | **276 s / 229 s** | 298 s / 225 s |
| Windows job / Flutter setup | 336 s / 54 s (+55 s to save) | 306 s / 66 s | 316 s / 55 s |
| Whole run | 10.8 min | **5.6 min** | 5.8 min |

Before C2 (C1's run) the APK job took 477 s (build step 434 s) and the whole run 8.5 min. The largest gain is Gradle in the APK build. The Flutter SDK saves about 10 to 15 s per Linux job.
C2 drill with warm caches (`docs/testing/results/ci-gate-drill-c2.md`): **4 of 4 caught**: a broken Android build, a broken Windows build, an app test and the ui analyze. `ci-required` failed with each.

## C3: the nightly Deep Validation (`ci/phaseC3-nightly`)
Owner's D4. A second workflow, `.github/workflows/nightly.yml`, runs at 19:00 UTC (02:00 in Vietnam), on a manual run, and on a push to a branch named `nightly/...`. It checks what `ci.yml` takes on trust:
- **Cold:** no cache of any kind (the Flutter SDK, pub and Gradle are fetched fresh).
- **Both systems:** each suite (pure packages, infrastructure, ui, app) runs on Linux and on Windows, whole, with no shards and no tag left out. That makes 8 jobs.
- **Random order, twice:** each suite runs two times with two random seeds (`tools/ci/nightly_suite.sh`). The seeds are shown on the run's page, so a failure can be run again in the same order. The second pass must count as many tests as the first.
- **Time limit per pass:** a pass that runs longer than 60 min is stopped and counted as failed. The end of a failed pass's output becomes an annotation, because a run's log needs a sign-in to read.
- **Fresh resolution:** every package resolves with `--enforce-lockfile` into an empty pub cache, then FF-ARCH-07 scans the licenses of what came down. `pub outdated` is saved as a report and never fails the run.
- **Artifacts, kept 7 days:** the tests' JSON and logs, the outdated report, the APK and the Windows build.
- **The verdict** is the job `nightly-result`, green only if every job succeeded. D2 (reuse of a green result) waits for a month of these.
- `.gitattributes` keeps `*.sh` at LF, so the script also runs under bash on the Windows runner.

**What the first runs found:**
1. **A real order dependency in two ui tests** (Linux, seed `811286676`, reproduced on the owner's PC with the same seed): `the credits are on the licenses page` (`paintings_test.dart`) and the font-licenses test in `sketch_integration_test.dart`.
   - Cause: the app adds its licenses once per test isolate, in a lazy top-level initializer in `router.dart`. Both tests first called `LicenseRegistry.reset()`. When an earlier test in the same file had already built the app, nothing was added again, and the test found no entry.
   - Fix, in the tests only: drop the `reset()`. What they check (the entry exists, exactly once; the four fonts) holds in any order. The product is unchanged. Checked with the failing seed and 5 others: 15 of 15 pass each time.
2. **The infrastructure suite on Windows was slow, not hung:** about 48 min a pass on the runner, against 3.6 min on the owner's PC. One test hit its 30 s limit from the slowness (GS-20, the backup .zip). The tests' temporary files were on drive C: of the runner. With `TEMP`/`TMP` set to the job's temp folder (drive D:) the job took **19.5 min for both passes** (96 min before).
3. **The app suite on Windows failed once,** both passes, before any test ran (no JSON was written; the log was not readable). It passed in the two runs after that, and passes on the owner's PC with the same seed. The cause is not known. The runs since then report the end of the output, so a repeat will show it.

**Measured (run `51233998563`, branch `nightly/c3-trial3`, one run):** all 12 jobs green in **21.2 min**.

| Job | Linux | Windows |
|---|---|---|
| pure packages | 74 s | 150 s |
| infrastructure | 452 s | 1,170 s |
| ui | 764 s | 1,096 s |
| app | 250 s | 406 s |
| release build | APK 465 s | 331 s |

fresh-dependencies took 55 s. Every pass counted the baseline: foundation 18, time_kernel 94, domain 207, application 22, infrastructure 993, ui 1,068, app 75, 0 failed.

**C3 drill** (`docs/testing/results/ci-gate-drill-c3.md`): a test that fails only on Windows (`nightly/drill-c3-windows`). `ci` stayed green (it runs on Linux only), the nightly's `tests (pure, windows-latest)` failed, and so did `nightly-result`. Every other nightly job was green.

**Seen in `ci` on this branch, not caused by it** (the branch changes no step of `ci.yml`): three runs failed, each in a different place and each on a network step. `UI pub get` exited 69 after 5 s, `supabase start` failed after 51 s, and the APK build failed once. The same commit passed on another branch. Earlier ones were noted in phases A to B (exit 69 once, the APK build once). A retry around the network steps (`pub get`, `supabase start`, the Gradle download) is a candidate for a later package. It is not done here.
