# CI gate drill: b1-from-main

Base commit `b6a72bb99bc31f13aecf53f64e7f7ebc7af29473`. Date 2026-12-21 16:00. 4 of 4 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| b1-docs | release-builds: skipped | release-builds: skipped |  | 50756703790 | **AS EXPECTED** |
| b1-dart | release-builds: skipped | release-builds: skipped |  | 50758105074 | **AS EXPECTED** |
| b1-arb | release-builds: success | release-builds (ubuntu-latest, apk): success; release-builds (windows-latest, windows): success |  | 50761766692 | **AS EXPECTED** |
| b1-pubspec | release-builds: success | release-builds (ubuntu-latest, apk): success; release-builds (windows-latest, windows): success |  | 50763439145 | **AS EXPECTED** |

Notes:

- Run from a base that is on `main` (`b6a72bb`, the merge of B1): the docs-only and the Dart-only changes **skipped both builds**; an ARB file and a pubspec change **ran both builds, green**. This closes the two scenarios the first B1 drill could not show.
- The script split its single wave into waves of one defect each (the loop's output was unwrapped); fixed in B2 (`@(for ...)`). The result is unaffected; it only took longer.
