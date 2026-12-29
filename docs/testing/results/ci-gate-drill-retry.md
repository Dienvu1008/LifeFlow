# CI gate drill: retry

Base commit `1e66e189d73fa2d8ff022061a6d6695661877b6a`. Date 2026-12-23 12:32. 4 of 4 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| retry-missing-package | ui-analyze / UI pub get | step failed: UI pub get | ui (shard 0 of 3), ui (shard 2 of 3), ui (shard 1 of 3), app, release-builds (ubuntu-latest, apk), release-builds (windows-latest, windows), ci-required | 51255204158 | **CAUGHT** |
| rls | supabase-db / Database tests | step failed: Database tests (pgTAP, supabase/tests/database) | ci-required | 51255217683 | **CAUGHT** |
| b1-windows-break | release-builds (windows-latest, windows) / Release build (windows) | step failed: Release build (windows) | ci-required | 51255232531 | **CAUGHT** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) | ci-required | 51255246572 | **CAUGHT** |
