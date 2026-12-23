# CI gate drill: c2

Base commit `e2346a26ca1dd8225f6d702c8c64aa0d0b9d3efb`. Date 2026-12-22 17:35. 4 of 4 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| b1-android-break | release-builds (ubuntu-latest, apk) / Release build (apk) | step failed: Release build (apk) | ci-required | 51032508368 | **CAUGHT** |
| b1-windows-break | release-builds (windows-latest, windows) / Release build (windows) | step failed: Release build (windows) | ci-required | 51032527720 | **CAUGHT** |
| test-app | app / App integration tests | step failed: App integration tests (real store + gateway behind the UI) | ci-required | 51032544343 | **CAUGHT** |
| analyze-ui | ui-analyze / UI analyze | step failed: UI analyze | ci-required | 51032561022 | **CAUGHT** |
