# CI gate drill: b3

Base commit `b160d31a086eaa45d824dfd48f4eaf403e6ed972`. Date 2026-12-22 09:06. 6 of 6 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| generated-edited | generated-files / generated files are current | step failed: Check that the committed generated files are current |  | 50947409141 | **CAUGHT** |
| generated-stale | generated-files / generated files are current | step failed: Check that the committed generated files are current |  | 50947422727 | **CAUGHT** |
| generated-crlf | generated-files: success | generated-files: success |  | 50947436310 | **AS EXPECTED** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) |  | 50947449881 | **CAUGHT** |
| analyze-infrastructure | infrastructure / Infrastructure analyze | step failed: Infrastructure analyze |  | 50947462635 | **CAUGHT** |
| ff06-09 | infrastructure / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) |  | 50947475334 | **CAUGHT** |

Notes:

- `generated-edited` (a comment added to a generated file) and `generated-stale` (a column added to `schema.dart` with no regeneration) both failed only the new job, at its check step; no other job failed. `generated-crlf` (the same generated file with CRLF line endings, committed byte for byte) **passed** the job: line endings are not a false positive.
- The drill ran on the workflow of B3 (base `b160d31`, not on `main`).
