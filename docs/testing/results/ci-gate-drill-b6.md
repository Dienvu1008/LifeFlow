# CI gate drill: b6

Base commit `84fbb85ac9073977d86e037b2ad5cc64ecbe5214`. Date 2026-12-22 12:31. 4 of 4 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| test-ui | ui / UI widget tests | step failed: UI widget tests (adaptive shell, flows, storage banner) | ci-required | 50979049690 | **CAUGHT** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) | ci-required | 50979063151 | **CAUGHT** |
| ff06-09 | infrastructure-checks / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) | ci-required | 50979074996 | **CAUGHT** |
| b5-new-file | ui: success | ui (shard 1 of 3): success; ui (shard 0 of 3): success; ui (shard 2 of 3): success |  | 50979086614 | **AS EXPECTED** |

Skip check after merge: a docs-only branch (`ci/b6-skip-check`).
