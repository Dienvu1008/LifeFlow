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
