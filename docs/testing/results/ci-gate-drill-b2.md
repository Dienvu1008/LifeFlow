# CI gate drill: b2

Base commit `c7479c726d4ac76c880d8a60c1a84492119c123e`. Date 2026-12-21 16:44. 7 of 7 defects caught or as expected.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| tag-ff06 | infrastructure / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) |  | 50769254985 | **CAUGHT** |
| tag-ff09 | infrastructure / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) |  | 50769271688 | **CAUGHT** |
| tag-ff08 | infrastructure / FF-ARCH-08 | step failed: FF-ARCH-08 (no Restricted item toward cloud AI; the egress checkpoint; ADR-0081) |  | 50769288839 | **CAUGHT** |
| ff06-09 | infrastructure / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) |  | 50769305236 | **CAUGHT** |
| ff08 | infrastructure / FF-ARCH-08 | step failed: FF-ARCH-08 (no Restricted item toward cloud AI; the egress checkpoint; ADR-0081) |  | 50769321272 | **CAUGHT** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel; without the fitness-tagged tests) |  | 50769337564 | **CAUGHT** |
| analyze-infrastructure | infrastructure / Infrastructure analyze | step failed: Infrastructure analyze |  | 50769352322 | **CAUGHT** |

Notes:

- The three `tag-*` defects are failing tests that carry a fitness tag. The infrastructure run now leaves those tags out, so only the gate can catch them; it did, each time, and the failed test's name showed in the annotation.
- Run on the workflow of B2 (`2208b33` plus the catalog commit); the base is not on `main`.
