# CI gate drill: b0-baseline

Base commit `a01c67021c57874d45e0681505815f82109a9072`. Date 2026-12-21 13:29. 21 of 21 defects caught.

| Defect | Expected failure (job / step) | Observed | Also failed | Run | Verdict |
|---|---|---|---|---|---|
| ff01 | fitness-static / FF-ARCH-01 | step failed: FF-ARCH-01 (pure domain import scan) | pure-packages | 50734089866 | **CAUGHT** |
| ff04 | fitness-static / FF-ARCH-04 | step failed: FF-ARCH-04 (ui depends on application ports only) | ui | 50734101484 | **CAUGHT** |
| ff07 | fitness-static / FF-ARCH-07 | step failed: FF-ARCH-07 (license scan of every shipped package and Android library; ADR-0018/0035) |  | 50734113005 | **CAUGHT** |
| ff10 | fitness-static / FF-ARCH-10 | step failed: FF-ARCH-10 (UI strings come from the ARB file; ratchet, ADR-0045) |  | 50734126124 | **CAUGHT** |
| ff06-09 | infrastructure / FF-ARCH-06 + FF-ARCH-09 | step failed: FF-ARCH-06 + FF-ARCH-09 (atomic set per handler; authorize before domain) |  | 50734136374 | **CAUGHT** |
| ff08 | infrastructure / FF-ARCH-08 | step failed: FF-ARCH-08 (no Restricted item toward cloud AI; the egress checkpoint; ADR-0081) |  | 50734147336 | **CAUGHT** |
| analyze-foundation | pure-packages / Foundation analyze + test | step failed: Foundation analyze + test |  | 50734159129 | **CAUGHT** |
| analyze-time_kernel | pure-packages / Time Kernel analyze + test | step failed: Time Kernel analyze + test (DST, schedules; GS-04) |  | 50736545231 | **CAUGHT** |
| analyze-domain | pure-packages / Domain analyze + test | step failed: Domain analyze + test (Task rules, hierarchy, transitions) |  | 50736556323 | **CAUGHT** |
| analyze-application | pure-packages / Application analyze + test | step failed: Application analyze + test (command gateway contract) |  | 50736568349 | **CAUGHT** |
| analyze-infrastructure | infrastructure / Infrastructure analyze | step failed: Infrastructure analyze |  | 50736579326 | **CAUGHT** |
| analyze-ui | ui / UI analyze | step failed: UI analyze | supabase-db | 50736590366 | **CAUGHT** |
| analyze-app | app / App analyze | step failed: App analyze |  | 50736603010 | **CAUGHT** |
| test-foundation | pure-packages / Foundation analyze + test | step failed: Foundation analyze + test |  | 50736614368 | **CAUGHT** |
| test-time_kernel | pure-packages / Time Kernel analyze + test | step failed: Time Kernel analyze + test (DST, schedules; GS-04) |  | 50738742269 | **CAUGHT** |
| test-domain | pure-packages / Domain analyze + test | step failed: Domain analyze + test (Task rules, hierarchy, transitions) |  | 50738752255 | **CAUGHT** |
| test-application | pure-packages / Application analyze + test | step failed: Application analyze + test (command gateway contract) |  | 50738762018 | **CAUGHT** |
| test-infrastructure | infrastructure / Infrastructure test | step failed: Infrastructure test (Drift store, FTS, governance kernel) |  | 50738772474 | **CAUGHT** |
| test-ui | ui / UI widget tests | step failed: UI widget tests (adaptive shell, flows, storage banner) |  | 50738783120 | **CAUGHT** |
| test-app | app / App integration tests | step failed: App integration tests (real store + gateway behind the UI) |  | 50738794399 | **CAUGHT** |
| rls | supabase-db / Database tests | step failed: Database tests (pgTAP, supabase/tests/database) |  | 50738805937 | **CAUGHT** |

Notes:

- Every defect failed the job and step the catalog names: 21 of 21. The `Also failed` column lists other jobs that failed in the same run. ff01 (a Flutter import in a pure package) also fails that package's analyze, and ff04 (an infrastructure import in ui) also fails ui's analyze: both expected, since the import cannot resolve.
- `analyze-ui` shows `supabase-db` as failed too. Its step `Sync server contract` ended with exit code 69 after 134 s (it takes 28 to 40 s), with no failing test named, in a run that touched no code that job reads. It is treated as an environment failure (seven runs were running at once), not a result of the defect. It is the first such failure of this step in the 20 runs seen since 19 December; if it comes back it must be looked at.
- The drill ran against the workflow of phases 0 and A (commit `a01c670`): it is the baseline for the packages that follow.
