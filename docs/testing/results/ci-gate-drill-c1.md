# CI gate drill: c1

Base commit `e02cf80ef6d25d39c2072a7d24bd20f2f017fcfc`. Date 2026-12-22 15:42. 4 of 4 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| c1-unpinned | fitness-static / Every action is pinned to a commit | step failed: Every action is pinned to a commit | ci-required | 51010791555 | **CAUGHT** |
| ff07 | fitness-static / FF-ARCH-07 | step failed: FF-ARCH-07 (license scan of every shipped package and Android library; ADR-0018/0035) | ci-required | 51010808087 | **CAUGHT** |
| rls | supabase-db / Database tests | step failed: Database tests (pgTAP, supabase/tests/database) | ci-required | 51010823298 | **CAUGHT** |
| test-ui | ui / UI widget tests | step failed: UI widget tests (adaptive shell, flows, storage banner) | ci-required | 51010837709 | **CAUGHT** |
