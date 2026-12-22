# CI gate drill: b4

Base commit `12f9e21f192e95467413f98a6242c7762f3a37c8`. Date 2026-12-22 10:06. 4 of 4 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| b4-slice-lost | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) |  | 50956452116 | **CAUGHT** |
| test-app | app / App integration tests | step failed: App integration tests (real store + gateway behind the UI) |  | 50956465541 | **CAUGHT** |
| analyze-app | app / App analyze | step failed: App analyze |  | 50956478594 | **CAUGHT** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) |  | 50956490589 | **CAUGHT** |

Notes:

- `b4-slice-lost` removes one version from a slice of the upgrade tests: the infrastructure test step fails because the file does not load (the slices are checked against the original list of 24 versions); `test-app` is a failing test in the new app suite layout; `analyze-app` and `test-infrastructure` are the related gates.
