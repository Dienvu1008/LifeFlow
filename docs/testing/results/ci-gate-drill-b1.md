# CI gate drill: b1

Base commit `09ade3b29cff49e02533ac281542ad1f655c094a`. Date 2026-12-21 14:50. 10 of 12 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| b1-docs | release-builds: skipped | release-builds (windows-latest, windows): success; release-builds (ubuntu-latest, apk): success |  | 50749680352 | **NOT AS EXPECTED** |
| b1-dart | release-builds: skipped | release-builds (windows-latest, windows): success; release-builds (ubuntu-latest, apk): success |  | 50749690693 | **NOT AS EXPECTED** |
| b1-arb | release-builds: success | release-builds (windows-latest, windows): success; release-builds (ubuntu-latest, apk): success |  | 50749702622 | **AS EXPECTED** |
| b1-build-yaml | release-builds: success | release-builds (ubuntu-latest, apk): success; release-builds (windows-latest, windows): success |  | 50749714459 | **AS EXPECTED** |
| b1-l10n-yaml | release-builds: success | release-builds (ubuntu-latest, apk): success; release-builds (windows-latest, windows): success |  | 50749725990 | **AS EXPECTED** |
| b1-assets | release-builds: success | release-builds (windows-latest, windows): success; release-builds (ubuntu-latest, apk): success |  | 50749738929 | **AS EXPECTED** |
| b1-pubspec | release-builds: success | release-builds (ubuntu-latest, apk): success; release-builds (windows-latest, windows): success |  | 50752182820 | **AS EXPECTED** |
| b1-android-break | release-builds (ubuntu-latest, apk) / Release build (apk) | step failed: Release build (apk) |  | 50752196029 | **CAUGHT** |
| b1-windows-break | release-builds (windows-latest, windows) / Release build (windows) | step failed: Release build (windows) |  | 50752209132 | **CAUGHT** |
| ff01 | fitness-static / FF-ARCH-01 | step failed: FF-ARCH-01 (pure domain import scan) | pure-packages | 50752221867 | **CAUGHT** |
| ff10 | fitness-static / FF-ARCH-10 | step failed: FF-ARCH-10 (UI strings come from the ARB file; ratchet, ADR-0045) |  | 50752234819 | **CAUGHT** |
| test-app | app / App integration tests | step failed: App integration tests (real store + gateway behind the UI) |  | 50752247556 | **CAUGHT** |

Notes:

- **b1-docs and b1-dart built, where the catalog expects a skip. This is the rule working, not failing.** The drill branches are made from the B1 branch, which is not on `main` yet and itself changes `.github/workflows/ci.yml`: against the merge base with `main` every one of those runs has a build path (`.github/**`) in its list, so it must build. The two scenarios can only show a skip from a base that is already on `main`. They are to be run again right after B1 is merged. Until then the skip is shown only by the rules' self-test and by runs in a clone (docs only: `build=false`; an Android file added: `build=true`; no `origin/main`: `build=true`).
- Every build path tested built (arb, build.yaml, l10n.yaml, assets, pubspec), and a build broken on a build path failed its job (Android and Windows).
- ff01, ff10 and test-app, run as related gates, were caught as in the baseline.
