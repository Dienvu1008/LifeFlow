# CI gate drill: c3 (nightly Deep Validation)
Base commit `bd64e03`. Date 2026-12-23. 1 of 1 defect caught.

| Defect | Expected failure | Observed | Run | Verdict |
|---|---|---|---|---|
| a test that fails only on Windows (`packages/foundation/test/zz_drill_windows_test.dart`) | nightly: `tests (pure, windows-latest)` and `nightly-result`; `ci` green | `ci` run `51238094670` success; nightly run `51238094673`: `tests (pure, windows-latest)` failure, `nightly-result` failure, the 10 other jobs success | 51238094673 | **CAUGHT** |

The branch `nightly/drill-c3-windows` was deleted after the run.
