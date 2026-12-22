# CI gate drill: b5

Base commit `51a941a840729f81b6afb5ccb7e820e3ef763a4d`. Date 2026-12-22 11:09. 9 of 9 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| test-ui | ui / UI widget tests | step failed: UI widget tests (adaptive shell, flows, storage banner) |  | 50965680114 | **CAUGHT** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) |  | 50965693068 | **CAUGHT** |
| analyze-ui | ui-analyze / UI analyze | step failed: UI analyze |  | 50965706719 | **CAUGHT** |
| analyze-infrastructure | infrastructure-checks / Infrastructure analyze | step failed: Infrastructure analyze | app | 50965720369 | **CAUGHT** |
| ff06-09 | infrastructure-checks / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) | supabase-db | 50965734656 | **CAUGHT** |
| tag-ff06 | infrastructure-checks / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) |  | 50965747904 | **CAUGHT** |
| b4-slice-lost | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) | infrastructure-checks | 50965761409 | **CAUGHT** |
| b5-new-file | ui: success | ui (shard 2 of 3): success; ui (shard 0 of 3): success; ui (shard 1 of 3): success |  | 50965774317 | **AS EXPECTED** |
| b5-no-weights | infrastructure: success | infrastructure (shard 0 of 2): success; infrastructure (shard 1 of 2): success |  | 50965787805 | **AS EXPECTED** |
