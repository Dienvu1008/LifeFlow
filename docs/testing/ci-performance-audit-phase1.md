# CI/CD performance audit, Phase 1

- Repository: `Dienvu1008/LifeFlow`, `main` at `624acfe` (public repository)
- Date of the audit: 2026-12-21
- Scope: analysis only. No source file, test or CI configuration was changed. Raw data is in `data/` next to this file.
- Status: **for review. Nothing in this document is implemented.**

## 0. Summary

1. **A push takes about 15.7 minutes (median critical path 941 s) and the work that sets that time is not in the tests.** The longest chain is `static-and-unit` (308 s) followed by `flutter-ui-and-app` (633 s). The second job waits for the first only through `needs:`; it uses nothing the first produces.
2. **Removing that wait and splitting the Flutter job brings a push to about 7.5 minutes** (derived from measured job times). It changes no check.
3. **Sharding the big suites and splitting two single-file stragglers brings it to about 4 to 5 minutes** (theoretical until a trial run). One test file is 80% of the app suite (163 s of 203 s) and one is 64% of the infrastructure wall time (143 s of 223 s), so sharding alone does not help those two.
4. **92% of the runs on `main` (72 of 78 in 28 days) re-ran a tree that had already passed on the branch** (930 of 2,415 wall minutes, 39%). This is the largest single saving in total compute, and it does not touch any gate.
5. **Dependency-aware test selection is feasible at package level but is not worth building now.** In 122 branch pushes, 18% touched only documents and 14% touched CI or tools (which need everything). The other 68% needed the infrastructure, UI and app suites in 80%, 75% and 82% of cases. A perfect selector would shorten the wall time of very few pushes, because the slowest needed suite (the UI) is required in three of four.
6. **Mandatory checks stay mandatory in every tier.** Section 8 lists them. Three architecture checks the fitness document specifies (FF-ARCH-02, 03, 05) are not implemented in CI today; that is a gap in protection, unrelated to speed.
7. **The main unknown is inside the combined steps.** CI reports `analyze`, `pub get`, code generation and `test` as one step, so how long each takes there is not known. Local cold numbers (code generation 97 s, analyze 136 s) cannot be transferred, because they would add up to more than the whole CI step (221 s). Step 0 of the roadmap is to split the steps, at no risk, before any change that depends on the answer.

Evidence tags used below: **[M]** measured in CI (GitHub step timestamps), **[L]** measured on the owner's PC, **[D]** derived by arithmetic from [M], **[T]** theoretical, not measured.

## 1. Current CI architecture

One workflow, `.github/workflows/ci.yml`. Trigger: `push` to every branch and `pull_request`. No `permissions:`, no `concurrency:`, no `timeout-minutes:`. 200 runs between 2026-11-23 and 2026-12-21 (7.1 a day), all `push` events. [M]

```mermaid
flowchart TD
  T["push (any branch) / pull_request"] --> S
  T --> DB
  subgraph S["static-and-unit  (ubuntu)  median 308 s"]
    direction TB
    S1["setup-dart + checkout  ~17 s"] --> S2["foundation, time_kernel, domain, application:<br/>pub get, analyze, test  ~28 s"]
    S2 --> S3["infrastructure: pub get, build_runner,<br/>analyze, test (983 tests)  221 s"]
    S3 --> S4["FF-ARCH-01, 04  ~2 s"]
    S4 --> S5["FF-ARCH-06+09 (reruns 8 tagged tests)  28 s"]
    S5 --> S6["FF-ARCH-08 (reruns 40 tagged tests)  14 s"]
    S6 --> S7["FF-ARCH-07 self-test + license scan, FF-ARCH-10  ~3 s"]
  end
  S -->|needs| F
  S -->|needs| RW
  S -->|needs| RA
  subgraph F["flutter-ui-and-app  (ubuntu)  median 633 s"]
    direction TB
    F1["flutter-action: install SDK  36 s"] --> F2["ui: pub get, analyze, test (1,067 tests)  413 s"]
    F2 --> F3["app: pub get, analyze, test (73 tests)  179 s"]
  end
  subgraph RW["release-builds windows  median 302 s"]
    RW1["flutter-action 56 s"] --> RW2["flutter build windows --release 237 s"]
  end
  subgraph RA["release-builds apk  median 397 s"]
    RA1["setup-java + flutter-action 33 s"] --> RA2["flutter build apk --release 352 s"]
  end
  subgraph DB["supabase-db  (ubuntu)  median 91 s"]
    DB1["supabase start (with Storage)  39 s"] --> DB2["pgTAP tests  5 s"] --> DB3["contract + e2e tests  35 s"]
  end
```

Critical path: `static-and-unit` then `flutter-ui-and-app`: 308 + 633 = 941 s. The two release builds and `supabase-db` run beside it and finish earlier. Observed wall time of recent full runs: 13.5 to 17.1 minutes. Runner time per run: 308 + 633 + 91 + 302 + 397 = 1,731 s (28.9 minutes). The repository is public, so runner minutes cost nothing; the goal here is feedback time, not billing.

Caches today: `llamadart` native runtime (376 MB) and the Dart SDK from `setup-dart` (252 MB). No Flutter SDK, pub, Gradle or build-output cache. [M: GitHub cache list]

## 2. Inventory of jobs, steps and scripts

| Job | Needs | Runner | Median (min..max) | What it gates |
|---|---|---|---|---|
| `static-and-unit` | none | ubuntu | 308 s (241..357) [M] | pure packages; infrastructure tests; FF-ARCH-01, 04, 06, 07, 08, 09, 10 |
| `flutter-ui-and-app` | `static-and-unit` | ubuntu | 633 s (545..685) [M] | UI widget tests; app integration tests |
| `release-builds` (windows) | `static-and-unit` | windows | 302 s (254..341), n=5 [M] | a release build of Windows compiles |
| `release-builds` (apk) | `static-and-unit` | ubuntu | 397 s (392..535), n=5 [M] | a release build of Android compiles |
| `supabase-db` | none | ubuntu | 91 s (73..119) [M] | RLS and storage policies (pgTAP); sync contract and end-to-end against local Supabase |

Steps over 10 s at the median [M]: infrastructure analyze+test 221 s (161..265); UI analyze+test 413 s (341..453); app analyze+test 179 s (160..184); APK build 352 s; Windows build 237 s; flutter-action 36 s, 33 s and 56 s; FF-ARCH-06+09 28 s; FF-ARCH-08 14 s; Supabase start 39 s; Supabase contract 35 s. Everything else is under 10 s.

Tests by suite: foundation 18, time_kernel 94, domain 207, application 22, infrastructure 983 (5 skipped), ui 1,067 (1 skipped), app 73 (2 skipped).

Scripts in `tools/`:

| Script | In CI | Reads | Notes |
|---|---|---|---|
| `fitness/ff_arch_01_pure_domain.dart` | yes | domain, time_kernel, foundation imports | about 1 s [L] |
| `fitness/ff_arch_04_ui_isolation.dart` | yes | `packages/ui/{lib,test}`, its pubspec | about 1 s [L] |
| `fitness/ff_arch_06_09.dart` | yes | infrastructure handlers; then runs `dart test -t <tag>` | 28 s [M]; the tests it runs are also in the full infrastructure run |
| `fitness/ff_arch_08_ai_egress.dart` | yes | all of `packages/` and `apps/` (static guard); then runs `dart test -t <tag>` | 14 s [M]; same duplication |
| `fitness/ff_arch_07_test.dart`, `ff_arch_07_licenses.dart` | yes | `apps/lifeflow_app/pubspec.lock`, Gradle file, `assets/licenses/**`, `license_inventory.txt` | about 2 s [L] |
| `fitness/ff_arch_10_ui_strings.dart` | yes | `packages/ui/lib`, baseline file | about 1 s [L] |
| `l10n/arb_check.dart` | indirectly | imported by `packages/ui/test/l10n_coverage_test.dart` | |
| `licenses/*.ps1`, `perf/run_sketch_perf.ps1` | no | manual and device tools | |

Packages not in CI: `packages/testing` (4 lines, no tests). Platforms: all tests run on Linux only; Windows and Android are exercised by release builds only. The perf harness runs on a device only.

Failures in the 200 runs [M]: 8 (4%), all on branches, none on `main`. Four failed in the infrastructure test step, one in the UI step, two in the app step, one in the Supabase start step. None failed in a fitness script or a pure package. The absence of fitness failures says nothing against them; they guard invariants that a commit changes rarely.

## 3. Execution-time breakdown and bottlenecks

Test time by file, measured on the owner's PC (12 cores, JSON reporter; relative weights are reliable, absolute values are not transferable) [L]:

| Suite | Files | Wall | Sum of per-file run time | Concentration |
|---|---|---|---|---|
| infrastructure | 78 | 223 s | 1,160 s | 8 files make 50%; longest file `profile_directory_test` 143 s (64% of wall) |
| ui | 95 | 175 s | 753 s run + 267 s compile | 28 files make 50%; longest 23 s; flat |
| app | 11 | 172 s | 203 s run + 103 s compile | one file, `app_integration_test` (27 tests), 163 s = 80% |

Bottlenecks, in order of effect on the 941 s path:

| # | Finding | Evidence | Effect |
|---|---|---|---|
| B1 | `flutter-ui-and-app` and the release builds wait for `static-and-unit` through `needs:` though they use none of its output. | workflow file; no artifacts shared [M] | 308 s on the critical path |
| B2 | UI tests and app tests run one after the other inside one job; the app tests do not depend on the UI result. | step times 413 s + 179 s [M] | up to 179 s on the path after B1 is fixed |
| B3 | Straggler files: `app_integration_test` (163 s) and `profile_directory_test` (143 s) cannot be shortened by running files in parallel. | per-file times [L] | floor of the app and infrastructure suites |
| B4 | Per-job set-up: flutter-action 33 to 56 s in three jobs, no SDK, pub or Gradle cache. | [M] | 33 to 56 s per job |
| B5 | Duplicate execution: FF-ARCH-06/09 and 08 rerun 8 + 40 tagged tests that are in the full infrastructure run; the in-memory half of the sync contract tests runs in `static-and-unit` and again in `supabase-db`. | scripts, workflow [M] | 42 s of a serial job; about 35 s in a parallel job |
| B6 | Every merge to `main` runs the whole workflow again on a tree already green on the branch. | 72 of 78 `main` runs [M] | 930 of 2,415 wall minutes |
| B7 | Both release builds run on every push: 699 of 1,731 runner seconds per run (40%). | [M] | not critical today (397 s < 633 s); becomes the critical path once B1, B2 and the shards are fixed |
| B8 | `dart run build_runner build` runs in every CI run though the two generated files are committed. | `git ls-files` | unknown in CI; 97 s locally cold [L]. It also hides a stale committed file: CI regenerates, then tests the regenerated version |
| B9 | Superseded runs of one branch are not cancelled. | 7 of 200 pushes arrived while the previous run of that branch was still running; at most 46 wall minutes [M] | small |

What the data does not show: the split of the infrastructure, UI and app steps into `pub get`, analyze, code generation and tests. CI logs need an authenticated download. Local cold timings in a clean clone [L], with a warm pub cache and Windows Defender active: `dart pub get` 1 to 2 s; `build_runner` 97 s; `dart analyze` (infrastructure) 136 s; `flutter analyze` (ui) 104 s and (app) 57 s; FF-ARCH-06+09 38 s; FF-ARCH-08 9 s. Their sum for infrastructure would exceed the whole CI step (221 s) before the tests, so the CI runner is clearly faster at these than this PC. **Treat all sub-step estimates as unknown until step 0 of the roadmap.**

## 4. Proposed architecture: Fast CI, Full CI, Deep Validation

The central finding is that the lever is parallelism, not selection. So Fast CI runs the **same tests** as today, in parallel, and the tiers differ in what else they add.

```mermaid
flowchart LR
  subgraph FAST["Fast CI: any branch push or pull_request  (target 4 to 8 min)"]
    direction TB
    f1["fitness: FF-ARCH-01, 04, 07, 10 + static guards of 06, 08, 09"]
    f2["pure: foundation, time_kernel, domain, application"]
    f3["infrastructure analyze + generated-file check"]
    f4["infrastructure tests, 2 shards (FF-ARCH-06/08/09 tagged tests run once, as their own gate)"]
    f5["ui analyze"]
    f6["ui tests, 3 shards"]
    f7["app analyze + tests"]
    f8["supabase-db (unchanged)"]
  end
  subgraph FULL["Full CI: push to main, nightly, manual, label ci:full"]
    direction TB
    g1["tests: reused from a green Fast CI of the identical tree, otherwise run as Fast CI"]
    g2["release builds: Windows + Android"]
    g3["supabase-db"]
  end
  subgraph DEEP["Deep Validation: tag v*, nightly, manual"]
    direction TB
    d1["Full CI with no reuse and cold caches"]
    d2["tests on a Windows runner (parity, never run in CI today)"]
    d3["randomized test order, run twice (flakiness)"]
    d4["fresh dependency resolution: license scan and pub outdated report"]
    d5["release artifacts kept"]
  end
  FAST --> FULL --> DEEP
```

Decisions the owner has to make are marked **[D1]** to **[D5]** in section 9. Two properties hold in every tier: no test or fitness check is removed; any run of a release (tag) executes everything.

| Tier | Trigger | Content | Wall target |
|---|---|---|---|
| Fast CI | push to any branch except `main`; pull_request | all fitness checks; analyze for every package; all test suites in parallel and sharded; Supabase job; release builds only when build-relevant paths change [D1] | 4 to 5 min without builds, 7 min with them |
| Full CI | push to `main`; nightly; manual; label `ci:full` | Fast CI's test jobs reused when the tree is identical to a green Fast CI tree [D2], otherwise run again; both release builds always | about 7 min (builds) |
| Deep Validation | tag `v*`; nightly; manual | Full CI with no reuse and cold caches; tests on a Windows runner; randomized order, two runs; fresh resolution and license scan; artifacts kept | not on the development path |

## 5. Dependency-aware test selection

**Package graph** (path dependencies; transitive through `application → domain → time_kernel → foundation`):

```
foundation <- time_kernel <- domain <- application <- infrastructure <- app
                                          ^              (also: ui <- app)
                                          └──── ui (depends on application and foundation)
```

Reverse closure, the suites a change in each package can break:

| Change in | Suites to run |
|---|---|
| `foundation` | all |
| `time_kernel` | time_kernel, domain, application, infrastructure, ui, app |
| `domain` | domain, application, infrastructure, ui, app |
| `application` | application, infrastructure, ui, app |
| `infrastructure` | infrastructure, app |
| `ui` | ui, app, and infrastructure's two tests that read ui files (below) |
| `apps/lifeflow_app` | app |

**Couplings that a package map alone misses** (found by reading the tests and scripts):

1. `infrastructure/test/sketch_engine_pin_test.dart` reads `../ui/pubspec.yaml`.
2. `infrastructure/test/pdf_search_test.dart` reads `../ui/fonts/BeVietnamPro-400.ttf`.
3. `ui/test/l10n_coverage_test.dart` imports `tools/l10n/arb_check.dart`.
4. FF-ARCH-08's static guard scans every Dart file under `packages/` and `apps/`; a change anywhere can break it.
5. FF-ARCH-07 depends on the app's `pubspec.lock`, the Gradle file, `assets/licenses/**` and `tools/fitness/license_inventory.txt`.
6. `app_database.g.dart` and `registry_database.g.dart` are committed and tied to `schema.dart`.
7. `supabase/migrations/**` relates to the infrastructure sync tests (the end-to-end part needs the local stack) and to the `supabase-db` job.
8. The Sketch packages are pinned by Git hash in two pubspecs and a lock file.
9. App tests run the real stores behind the real UI; they cover every layer.
10. Anything under `.github/`, `tools/`, a `pubspec.yaml` or `pubspec.lock`, and the Flutter version pin, can change every result.

**Strategy if selection is ever built.** A path that is not in an explicit map selects everything. The base is the merge base with `main`, not `github.event.before` (which is empty on a new branch and unreliable after a force push). Items 1 to 10 are written as rules. A label `ci:full` and the nightly Full run are the backstop.

**What it would save, from the 122 branch pushes in the data [M/D]:**

| Footprint of the push | Share | Selection effect |
|---|---|---|
| documents only | 18% (22) | nothing to run |
| touches `.github/` or `tools/` | 14% (17) | everything |
| needs the infrastructure suite | 80% (97) | |
| needs the UI suite | 75% (91) | |
| needs the app suite | 82% (100) | |

A perfect selector shortens the wall time of the 18% that need no tests, and of almost no others, because the UI suite (the slowest) is needed in 75%. **Recommendation: build only the documents-only skip (O9), and only after the roadmap's earlier phases. Do not build file-level selection.** The tests here are integration-style (the app suite exercises every layer), so a file-to-test map would need coverage data per test, which is heavy to build and to keep right, for no measurable gain.

## 6. Optimizations in detail

Each states the current behavior, the proposal, the expected saving with its evidence tag, the quality and architecture risks, and how to verify it.

**O1. Remove the artificial wait.** Current: three jobs have `needs: static-and-unit`. Proposed: no `needs`; every job starts at once. Saving: wall 941 s to 633 s, **-308 s (-33%)** [D from M: the jobs share no artifact]. Risk: when `static-and-unit` fails, the other jobs still run (3 of 200 runs skipped them; each would have used about 10 more runner minutes); a failing run reports every failing gate at once, which is more information. Verify: run old and new workflow on the same commit; the set of tests executed and their count are equal (infrastructure 983, ui 1,067, app 73, pure 341).

**O2. Split the Flutter job.** Current: UI analyze+test, then app analyze+test, in one job. Proposed: separate jobs for UI and app, and `analyze` apart from the tests. Saving: after O1, 633 s to 36 + 413 = 449 s for the UI job (**-184 s**), with the app job at 36 + 179 s beside it [D]. Splitting `analyze` from the tests also gives the first measure of how long analysis takes in CI. Risk: none for gates; one more `flutter pub get` and SDK install per job (+36 s of runner time each). Verify: as O1.

**O3. Give the fitness checks and the pure packages their own jobs.** Current: they run after the 221 s infrastructure step in one serial job. Proposed: one job for FF-ARCH-01, 04, 07, 10 and the static guards (about 10 s of work), one for the four pure packages (about 28 s), one for infrastructure. Saving: not on the critical path after O1 and O2; a fitness violation is reported in about 1 minute instead of 5 [D]. Risk: none. Verify: the drill in section 7 shows each gate still fails.

**O4. Shard the large suites and split the two straggler files.** Current: `dart test` and `flutter test` run each suite in one process pool on one runner. Proposed: UI in 3 shards and infrastructure in 2 (`--total-shards` and `--shard-index`; both runners support them, and sharding by index includes any new test file automatically); `app_integration_test` (27 tests) and `profile_directory_test` (45 tests, one loop per old schema version) split into several files. Saving: UI tests 413 s to about 140 s plus 36 s of set-up per shard; app suite 179 s to about 70 s; infrastructure floor falls from 143 s to about 60 s once its file is split. Wall after O1 to O4 without builds: **about 3.5 to 4.5 minutes** [T: shard balance and per-shard overhead are not measured; I believe `--total-shards` splits by file, which must be confirmed in a trial]. Risk: a shard silently dropping tests. Using the runners' own sharding avoids hand-kept file lists; a count check (tests executed across shards equals the single-run count) covers the rest. Splitting a test file moves tests; it removes none (same count). Runner time rises by about 3 minutes per run (five more jobs, each with set-up). Verify: counts equal across 5 runs on one SHA; the nightly Full run compares per-suite counts.

**O5. Run the tagged fitness tests once.** Current: FF-ARCH-06/09 (8 tests) and 08 (40 tests) run inside the full infrastructure run and again as their own step. Proposed: the dedicated gate runs them once, and the infrastructure shards exclude those tags (`-x`), so the union is still every test exactly once. Saving: 28 + 14 s median [M], but only on the critical path before O1; afterwards it shortens the infrastructure job by a few tens of seconds. Risk: an exclusion that is too wide drops tests; a count check catches it. Verify: counts as O4.

**O6. Do not repeat on `main` what already passed.** Current: a merge to `main` runs everything again; 72 of 78 `main` runs had a tree identical to a green branch tip (930 of 2,415 wall minutes, 39%) [M/D]. Proposed: on `main`, look up a successful Fast CI run for the same tree hash (`git rev-parse HEAD^{tree}`), reuse its result for the test jobs, and always run the release builds [D2]. Saving: the test portion of about 9 in 10 `main` runs; `main` latency about 16 min to about 7 min (builds only); total runner time -39% of runs [D]. Risk: (1) a tree equal to a green branch tree was tested on the same code, but a dependency resolved later (pub lock files are committed, so this is small), a changed external service or a flaky test can differ; (2) the reused run must have been a complete one (all jobs, no selection). Mitigation: reuse only a run whose conclusion is `success` and whose workflow file hash equals the current one; the nightly Deep run is the backstop. Verify: replay the 78 `main` runs offline: the rule would have reused 72 and run 6.

**O7. Release builds: trigger on path, and always on `main` and tags.** Current: both builds run on every push (40% of runner time per run). Proposed: on branches, build only when a build-relevant path changes: any `pubspec.yaml` or `pubspec.lock`, `apps/lifeflow_app/{android,windows,assets}/**`, `.github/**`; always on `main`, tags and nightly [D1]. Saving: -699 runner seconds on pushes that do not touch those paths; matters for wall time only after O4, when the APK job (397 s) would become the longest [D]. Risk: a Dart-only change that analyzes and tests cleanly but fails an AOT release build would first be seen on `main` instead of the branch; I know of no such case in 3 runs of the job, which is too few to say it cannot happen. Verify: none of the 3 recorded build failures (there are none) is missed; monitor `main` build failures for a month.

**O8. Caches.** Current: only the llamadart runtime and the Dart SDK are cached. Proposed: Flutter SDK and pub cache through `subosito/flutter-action`'s cache options and Gradle through `actions/setup-java`'s `cache: gradle`; key the pub cache on `hashFiles('**/pubspec.lock')`, which is safe because every `pubspec.lock` is committed. Saving: flutter-action steps are 33 to 56 s [M]; a cache hit should remove about half [T]. Gradle and pub gains are unknown [T]. Risk: a stale cache hiding a changed dependency; the lock-file key and the Deep run's cold caches cover it. Verify: two runs after the change, compare step times; keep the cache only if the gain exceeds 15 s per job.

**O9. Documents-only skip (the only selection worth building).** Current: a documents-only push runs everything. Proposed: a first job computes the footprint against the merge base; if every changed path is under `docs/` or is a `*.md` file outside `tools/` and `.github/`, the test jobs are skipped but a final aggregate check still reports success. Saving: 18% of branch pushes (22 of 122) [D]; about 2.8 minutes per push on average now, about 0.7 after O1 to O4. Risk: the files must not feed any script (none reads `docs/` today); a `paths-ignore` filter would leave required checks "pending" forever, so use a job-level gate. Verify: shadow mode for 4 weeks, with the full workflow also running; zero disagreements allowed.

**O10. Cancel superseded runs on non-`main` branches.** Current: none. Proposed: `concurrency` with `cancel-in-progress` for branches other than `main` and tags. Saving: 7 of 200 runs, at most 46 wall minutes in 28 days (1.9%) [M]. Risk: a cancelled run leaves no result for that commit, so never apply it to `main` or tags. Verify: by inspection.

**O11. Gate hygiene (not about speed).**
- `timeout-minutes` on each job (today the default is 360).
- `permissions: contents: read`.
- Pin third-party actions by commit hash (today they are mutable tags: `actions/checkout@v5`, `subosito/flutter-action@v2`, `dart-lang/setup-dart@v1`, `supabase/setup-cli@v1`, `actions/cache@v4`, `actions/setup-java@v4`) with Dependabot for actions.
- Replace the silent `build_runner build` with a check that the committed `.g.dart` files are current (`git diff --exit-code` after generating).
- Implement FF-ARCH-02, 03 and 05 (specified in `docs/testing/architecture-fitness-functions.md`, absent from CI). FF-ARCH-05, a cycle check on the package graph, is a few lines.
- One aggregate job (for example `ci-required`) so that branch-protection checks stay stable if sharding changes the job names.

## 7. Risk analysis, especially false-negative selection

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| A path missing from the selection map skips a suite that would fail | medium, grows with every new file type | a broken change reaches `main` | unknown path selects everything; selection limited to the documents-only skip; shadow mode first |
| Coupling through non-Dart inputs (assets, ARB, fonts, SQL, lock files) | present today (10 found) | as above | written as rules; nightly Full run |
| Stale base: branch green on an old `main`, semantic conflict on merge | exists now, independent of this work | a broken `main` | Full CI on `main`; reuse in O6 only for an identical tree |
| Sharding or exclusion silently drops tests | low with runner-native sharding | a gate is weaker without notice | per-suite executed-test count compared with the expected count; nightly comparison |
| Reuse of a result for an identical tree hides a dependency or service change | low (lock files are committed) | stale pass | reuse only `success` runs of the same workflow hash; Deep run on cold caches |
| Parallel jobs hit a runner or queue limit | low (queue time was 2 to 22 s) | slower, not weaker | check after O1 |
| Cache serves stale content | low | wrong build | lock-hash keys; Deep run with no cache |
| Release breakage first seen on `main` after O7 | low, not measurable yet (3 runs of the job) | a broken `main`, not a broken release | builds always on `main`, tags and nightly |
| Timing noise misleads the savings (same job varied 241 to 357 s) | certain | wrong conclusions | compare medians of at least 5 runs |

**Gate regression drill, to be run once per phase on a scratch branch.** Introduce one deliberate defect for each gate and confirm the new workflow fails on exactly that gate: a forbidden import in `domain` (FF-ARCH-01); an infrastructure import in `ui` (04); a handler that skips the atomic set (06) and one that skips authorization (09); an unlisted license in the lock file (07); a Restricted item routed to the cloud checkpoint (08); a raw string in a UI file (10); a failing test in each suite; a broken RLS policy in a migration; a stale `.g.dart` file (after O11). The phase is accepted only if every defect is caught and the executed-test counts equal the baseline.

## 8. Checks that must stay mandatory in every tier

| Check | Why it cannot be dropped or reduced |
|---|---|
| FF-ARCH-01 pure domain imports; FF-ARCH-04 ui isolation | layering of the whole architecture |
| FF-ARCH-06 atomic set and FF-ARCH-09 authorization before the domain (static guards and tagged tests) | LF-INV-GOV-003 and LF-INV-GOV-002: no partial commit, no unauthorized write |
| FF-ARCH-08 no Restricted item toward the cloud AI (static guards and tagged tests) | LF-INV-PRIV-002 and 003; privacy |
| FF-ARCH-07 license scan and its self-test | ADR-0018; legal risk |
| FF-ARCH-10 UI strings ratchet | the 14-language rule |
| `analyze` of every package, including tests | the compiler-level safety net |
| All unit, widget and integration suites | none is redundant; the app suite exercises every layer |
| `supabase-db` (pgTAP, contract, end-to-end) | access control of synced data (R-PERMISSION) and of the Storage bucket |
| Release builds of Windows and Android on `main`, tags and nightly | what is shipped must build |
| On release: Deep Validation | full, cold, cross-platform run |

## 9. Roadmap

| Phase | Items | Expected result | Exit criterion |
|---|---|---|---|
| 0. Measure | split the combined steps (pub get, codegen, analyze, test as separate steps); print per-suite executed-test counts; add `timeout-minutes` | no speed change; answers the main unknown (section 3) | 10 runs of data; counts recorded as the baseline |
| A. Safe parallelism | O1, O2, O3, O10 | critical path 15.7 to about 7.5 min [D] | 10 green runs; counts equal; the drill passes |
| B. Shards and reuse | O4, O5, O6, O7 | branch push about 4 to 5 min without builds, 7 min with them [T]; `main` about 7 min; total compute -39% of runs [D] | counts equal on 5 same-SHA runs; shard balance within 25%; the drill passes |
| C. Caches and deep tier | O8, Deep Validation, O11 | 15 to 60 s per job [T]; platform parity and flakiness checks; a stronger supply chain | cache kept only where the gain is over 15 s; first nightly green |
| D. Optional | O9 documents-only skip in shadow mode; further selection only if the shadow data justify it | 18% of pushes skip tests | zero disagreements in 4 weeks |

Measures to track after each phase, from the same GitHub data used here: median and p90 wall time of a branch push; median `main` time; runner minutes a day (now about 205); executed-test count per suite; failure count by gate; number of reruns needed because of a flaky test.

Decisions for the owner:

- **[D1]** Release builds on every branch push (today), or on build-relevant paths only, and always on `main`, tags and nightly (O7).
- **[D2]** Reuse a green result for an identical tree on `main` (O6).
- **[D3]** Accept splitting `app_integration_test.dart` and `profile_directory_test.dart` into more files (O4). No test is removed or changed; the tests move.
- **[D4]** A nightly Deep Validation run (free on a public repository).
- **[D5]** Pin actions by hash and add Dependabot for them (O11); whether branch protection and required checks are, or will be, in use.

## 10. Limits of this audit

- Step times come from GitHub's step timestamps. Logs were not read, so the inside of the combined steps is unknown [M].
- The sample is 28 days of one developer's work, 200 runs; the release-build job exists in only the last 5.
- Local timings come from a 12-core Windows PC with antivirus active and do not transfer to the CI runner; they are used only for relative weights and for the list of slow test files.
- Shard semantics (by file), the effect of caches and the shard balance are theoretical until a trial run on a branch.
- The runner's hardware (assumed 4 vCPU for `ubuntu-latest` on a public repository) was not verified.
- Nothing was changed in the repository. The audit created a clean clone and test output under the PC's temporary folder, and the files listed below.

## Appendix: data files (`data/`)

| File | Content |
|---|---|
| `ci-runs-200.csv` | the 200 runs: commit, branch, result, wall minutes, tree hash, changed paths |
| `local-test-timing-infrastructure.txt`, `-ui.txt`, `-app.txt` | per-test-file timing from the JSON reporter [L] |
| `local-cold-step-timing.txt` | pub get, build_runner, analyze and fitness scripts in a clean clone [L] |
| `parse_test_json.ps1`, `analyze_runs.ps1` | the scripts that produced them |

## Addendum (2026-12-21, found while doing phase A)

- **Coupling 11:** FF-ARCH-07 reads the pub cache (fonts and notices of the packages named in the app's lock file, including the Git checkout of the Sketch packages). It passes only after a pub get of the Dart packages. The audit listed ten couplings and missed this one; a selection rule built on that list would have been wrong in the same way. See ADR-0165.
