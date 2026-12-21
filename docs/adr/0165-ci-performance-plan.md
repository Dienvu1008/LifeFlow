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