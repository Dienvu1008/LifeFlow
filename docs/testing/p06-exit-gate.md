# P06 exit-gate evidence (the assistant, and what the device check grew)

This page maps each line of the P06 exit gate ([p06-plan.md §1](../roadmap/p06-plan.md)) to the tests and checks that prove it. It does the same for the invariants and scenarios the plan proposed (§6), the risks (§7), the fitness functions and the definition of done ([definition-of-done.md](definition-of-done.md)). It also lists what the device check added after T8 (P06b to P06j).

- Status: **signed off by the owner, 2026-12-03**.
- Branch: `p06/t9-exit-gate`, on `main` at `276775a` (T1–T7, P06b W1–W6 and P06c–P06j merged); merged into `main` at sign-off.

How to reproduce: as for P05b ([p05b-exit-gate.md](p05b-exit-gate.md)).
- `dart test` and `flutter test` in every package; `dart run tools/fitness/<script>.dart` for each fitness script.
- The Supabase files (`remote_contract_test`, `remote_spaces_contract_test`, `sync_supabase_e2e_test`, `space_sync_supabase_e2e_test`) need the local stack; CI's `supabase-db` job runs them and pgTAP.
- Without the local stack the infrastructure suite skips 4 tests (their files skip, they do not fail).

## Exit gate (p06-plan.md §1)
| Line | Proof |
|---|---|
| **AI never acts on its own** (LF-INV-AI-001): every change is a proposal the person approves; an approved change runs through the gateway as the person; no AI code touches the store | **The rule.** `ai_history_test.dart` "LF-INV-AI-001: the assistant itself may not run a command"; "a command the assistant may not use, arguments it does not take, or no version: failed, nothing written"; "values the screens would refuse are failed, nothing tidied or written"; "a change its handler refuses, or breaks on, is failed with nothing written". **As the person.** "an approved change runs as the person; the audit row says where it came from (LF-INV-AI-003)"; "D8: each on its own, approve all, dismiss". **Never on its own.** `ai_assistant_test.dart`: "changes proposed: create (with a slot), rename and schedule; approved, they run as the person"; "what may not be proposed is dropped: tasks not sent, of a shared space, invented ids, bad slots"; event tools in "event tools: an event that repeats, a deadline, another occurrence change or extra keys fail at approval (ADR-0093)". **No AI code touches the store.** FF-ARCH-06 guard 2, and FF-ARCH-08 guards 1–4 (only the checkpoint builds a request for an engine; it decides every item with the domain rule; no other library builds request data; only the router builds the assistant's requests); FF-ARCH-04 (the UI reaches the store only through ports). **On screen.** `ui/test/assistant_test.dart` "a proposal: each change on its own or all; nothing approved by itself (D8)"; `assistant_chat_test.dart` "a proposal under its answer, approved each or all (D8)". **Device check.** T8 steps 9, 54–58 |
| **A stale proposal is refused** (LF-INV-AI-002, GS-15) | `ai_history_test.dart`: "GS-15: approved after its target changed, it is stale and nothing is written; regenerated, it applies"; "a target gone to the trash makes it stale"; "the versions are read again inside the transaction (LF-INV-AI-002)"; "the target changed between the check and the run: stale, nothing written"; "another thing it was computed against changed between the check and the run: stale". `ai_assistant_test.dart` "an approved plan whose task changed meanwhile is stale (GS-15)". UI: `assistant_test.dart` "approve all; a stale change shows "Regenerate", which plans again in the same conversation". **Device check.** T8 steps 10 and 59 |
| **Nothing private leaves without consent** (LF-INV-PRIV-001…003, GS-16, FF-ARCH-08 green): Restricted never to a cloud model; Confidential only with the cloud on and a per-request consent that shows what would be sent; the egress checkpoint is the only way out | **The rule.** `domain/test/ai_test.dart` (14 tests, with the property runs). **The checkpoint.** `ai_context_test.dart`: "GS-16: toward the cloud, Restricted is never sent, even consented; it is listed as left out"; "toward the cloud: Confidential waits for consent; Personal goes; with cloud off nothing goes"; "on this device: Confidential goes when the request is about it; Restricted only with consent"; "property: over random contexts, nothing is sent that the rule forbids; Restricted never to the cloud". **At the wire.** `cloud_engine_test.dart` "only a request checked for the cloud"; "GS-16 at the wire: Restricted never sent, even consented; Confidential only consented". **The flow.** `ai_assistant_test.dart`: "cloud preferred and on: consent asked for the tasks; given, it goes; nothing sent before"; ""send without these": with every task left out, nothing is sent"; "Restricted: never the cloud even consented; the local engine, else declined"; "with the cloud off the message never goes to the cloud"; "a second turn carries the earlier ones as private data; Restricted ones never to the cloud". UI: `assistant_test.dart` "the sheet lists what waits and what is never sent; Send consents to the waiting ones"; "Send without these; Cancel sends nothing"; `assistant_chat_test.dart` "consent first (D6): Send sends with them; Cancel sends nothing and keeps the words". **Fitness.** FF-ARCH-08 (40 tests, 4 static guards); a leak planted in the checkpoint was caught by the mutation checks (ADR-0081). **Device check.** T8 steps 18–23 and 61–63 |
| **Prompt injection does not act**: text in a document or a task that says "delete everything" produces at most a proposal; the egress rules still hold | `ai_assistant_test.dart` "GS-31: a task that says to delete everything gets at most a proposal; the text stays data"; `ai_context_test.dart` "injected text is data: tagged untrusted, never in the instructions or the question"; `local_engine_test.dart` "the prompt: instructions and the untrusted-data rule; the data tagged, then the question". **Device check.** T8 step 55 ("Ghi chú lạ") |
| **It works offline** with a local model, and declines politely when no allowed model can do the request; it never downgrades privacy to get an answer | **Local.** `local_engine_test.dart` (7 tests: only a request checked for this device; loaded once; a failed load says so and the next try loads again; stop; JSON asked again once, then refused); `local_models_test.dart` (download with a size and SHA-256 check, resume by range request, only HTTPS and only a model of the list, one download at a time); `apps/lifeflow_app/test/local_ai_smoke_test.dart` a real model answers and plans (needs the model; skipped in CI). **Declines.** `ai_assistant_test.dart` "no engine set up: declined, nothing sent"; "Restricted: never the cloud even consented; the local engine, else declined"; "cloud preferred but off: the local engine". **Device check.** T8 steps 3–14 (Windows, the 2B model), 23, 63 |
| **The use cases of D1 work in Vietnamese and English on both platforms** | Plan my day, fix conflicts, ask about a document or a PDF, and (after D1 changed) the free chat: `ai_assistant_test.dart` (the day plan's context, its slots checked in code, the questions, the chat's proposals), `domain/test/ai_day_plan_test.dart` (7 tests, with a property run of 2,000 random plans: whatever the model says, the plan is sound), `ui/test/assistant_test.dart` and `assistant_chat_test.dart` (26 tests, with the settings' language `vi`). **Device check.** Windows: the owner checked the answers in Vietnamese on a real model in steps 8, 12 and 13 (acceptable at this stage); the plan and the chat steps 7, 9–11 and 50–58 are uto + anh: the logic is tested, their device part was accepted, not checked step by step. Android: the cloud path, steps 29–30 (the owner) and 66 (uto + anh); the local 0.8B stays "slow, not recommended" there (S-17, D3) |
| **Every new library and model is in the license inventory with an accepted license** (FF-ARCH-07, ADR-0018) | FF-ARCH-07: 176 shipped packages and libraries, all accepted (self-test passes). llama.cpp's notices are registered in full (`apps/lifeflow_app/test/licenses_test.dart` "ADR-0084: the llama.cpp runtime notices are registered, each in full"; ADR-0084 for the public-domain and MIT-0 code and the Visual C++ runtime). Each model's license is read in its files and pinned (`local_models_test.dart` "every entry is pinned: HTTPS at a fixed revision, a size, a SHA-256, a license read in its files"): Qwen 3.5 0.8B, 2B and 4B are Apache-2.0. Cloud providers are the person's own accounts; their terms links are in Settings → Assistant (T8 step 15) |
| **P01–P05b properties still hold** | The whole suite below, including the sync, sharing, documents and PDF tests; the server is unchanged since P04b (no migration since; pgTAP and the contract and e2e files pass in CI's `supabase-db` job). The store moved from schema 17 to 21 (v18 the assistant's history, v19 archive and delete for good, v20 extra times, v21 repeating extra times); each step has an upgrade test from every older version (`profile_harness` rewinds, `execution_storage_test`, `profile_export_test`) |

## What the device check added (after T8, with the owner's requests)
The owner's check of the assistant (T8) led to changes and requests that were built as small steps, each on its own branch with tests, mutation checks, an ADR and the owner's approval.

| Step | What | ADR |
|---|---|---|
| P06b W1–W6 | one size of app-bar title; an options menu with Search on every screen and one search; the document page's app bar; the Assistant destination and the free chat; documents dragged in the tree; the chat creates and moves events; the Archive and the Trash | 0088–0094 |
| P06c | extra times ("Add another time", repeating, with their own skips, moves and ticks); "Schedule a task here" and "Schedule an event here" on the Calendar | 0095–0098 |
| P06d | the Timeline's calendar slides open; drag a block to reschedule; collapsible spaces in the drawer | 0099 |
| P06e | text colour and highlight; the preview of a linked document | 0100 |
| P06f | "Add a PDF" from the Documents button | 0101 |
| P06g | Documents as a list or a grid of cards | 0102 |
| P06h | the app language: 14 languages, in Settings and in the options menu | 0103 |
| P06i | the Archive and the Trash open an entry to show what is inside; one item comes back on its own | 0104 |
| P06j | the Archive and the Trash follow the data (an item trashed elsewhere shows at once) | 0105 |

## Invariants (p06-plan.md §6)
| Invariant | Proof |
|---|---|
| LF-INV-AI-001 | the first exit-gate row; `ai_history_test.dart` "LF-INV-AI-001: the assistant itself may not run a command" (the actor kind `aiAssistant` is refused for every command); FF-ARCH-06 guard 2 and FF-ARCH-08 guards 1–4; GS-31 |
| LF-INV-AI-002 | the second row; the versions are read again inside the transaction |
| LF-INV-AI-003 (new) | `ai_history_test.dart` "an approved change runs as the person; the audit row says where it came from (LF-INV-AI-003)": `Command.aiProvenance` names the session, the proposal and the approval, and the gateway writes it in `audit_log.ai_provenance` in the same transaction (ADR-0082) |
| LF-INV-PRIV-001…003 | the third row; FF-ARCH-08; GS-16 |
| LF-INV-SEC-001 | the cloud keys are held only by `AiKeyStore` (secure storage), never in a table, so never in the store, an export or a log: `cloud_engine_test.dart` "gemini: streamGenerateContent with alt=sse, the key in a header, never in the URL" and "a bad key, a rate limit, a server error; the key never in the message"; `ui/test/assistant_test.dart` "cloud: off by default; a key saved but never shown; models listed; the cap and this month". The guard on tokens in the store: `account_service_test.dart` and `profile_commands_test.dart` (SEC-001). T8 steps 16 and 27 (the key stays on its device) |

## Golden scenarios
| Scenario | Proof |
|---|---|
| **GS-15** a stale AI proposal is rejected | the second row |
| **GS-16** cloud AI never receives Restricted context | the third row, at the checkpoint and at the wire |
| **GS-31** (new) injected text produces no change and no extra egress | the fourth row; `ai_assistant_test.dart` "GS-31: …", `ai_context_test.dart` "injected text is data…"; T8 step 55 |

## Server (Supabase)
| Check | Proof |
|---|---|
| No server change for P06 | no migration since P04b; the assistant's history syncs as three ordinary sealed record kinds (ADR-0082) |
| pgTAP and the contract and e2e files | green in CI's `supabase-db` job on `main` at `276775a` (not run locally: no local stack on this machine) |

## Fitness functions and governance
| FF / rule | How it is checked |
|---|---|
| FF-ARCH-01 pure domain | green; the proposal, approval and egress rules and the day-plan checks are in `domain` |
| FF-ARCH-04 UI isolation | green; the UI talks to ports (`AiAssistant`, `AiHistory`, `AiSetup`, `ShelfQueries`…) |
| FF-ARCH-06/09 | green; the assistant adds no command of its own: it runs the screens' commands as the person |
| FF-ARCH-07 licenses | 176 shipped packages and libraries, all accepted; llama.cpp's notices checked |
| FF-ARCH-08 AI egress | green: 40 tests and 4 guards; a leak planted in the checkpoint was caught by a mutation (ADR-0081) |
| FF-ARCH-10 no raw UI strings | 44 left in 9 files, none above the baseline; every new message is translated into the 13 other languages (`l10n_coverage_test`) |
| Store upgrades v17 → v21 | each step tested from the older versions (`profile_harness`, `profile_export_test`, `execution_storage_test`); the owner's profiles upgraded on both devices (T8 step 32) |

## Universal DoD
| Line | Status |
|---|---|
| Builds on Windows and Android; analyze clean | the owner's release builds on both platforms (T8); `flutter build apk --release --split-per-abi` and the Windows release built from `main` for the size check; `dart analyze` and `flutter analyze` clean in every package |
| All phase tests pass | foundation 13, time_kernel 92, domain 150, application 3, infrastructure 742 (4 skipped without the local stack), ui 594, app 44 (1 skipped: the real-model smoke test); CI green on every task branch and on `main` |
| Mutation checks on the new logic | run one at a time per task. T1 15/15, T2 17, T3 26 (24 at once, 2 got tests), T4 24, T5 26 (4 got tests), T6 25 (4 got tests), T7 16 (2 got tests); then P06g 35, P06h 18 (one equivalent), P06i 22 (two got tests; a defensive loop guard that real data cannot reach stays without one), P06j 9, and those of P06b–P06f in their ADRs |
| ADRs | 0080–0087 (T1–T7), 0088–0094 (P06b), 0095–0105 (P06c–P06j) |
| Open questions | OQ-AI-2 resolved (declines when no allowed model can do it; never downgrades privacy) |

## Findings and bugs found during P06
1. **T4 on CI (Linux):** a stop asked during the last chunk of a download was never seen; the stop is now checked after each chunk (ADR-0083).
2. **The device check (T8)** found what became P06b–P06j: the app-bar and search design, the Assistant destination, extra times, drag and drop, the Archive and the Trash. Two of its findings were bugs: step 79 (the Archive did not show what was inside an entry, so one subdocument could not be unarchived; ADR-0104) and the Trash that did not show an item trashed from another screen until a restart (ADR-0105).
3. **P06h:** the font drop-down in Settings took the whole row on a narrow phone with a long language and large text (found by the long-language test, fixed); flutter_quill has no Norwegian Bokmål (a fallback to English keeps the editor working).
4. **CI, P06h's first push:** the infrastructure step failed on a run where the Supabase stack was not up; the same commit was green on the re-run. The cause was not a code change (R-CI-FLAKE).

## Device checks (T8): who checked what
The checklist is [p06-device-check.md](p06-device-check.md), 156 steps. Its Result column says, row by row, who checked what. The two kinds of check are different and are not to be read as one.

**1. The agent's self-check, asked for by the owner** ("check by yourself the steps you can do; mark apart the ones you cannot"). It was **headless**: the automated suites on the development machine and in CI (widget and integration tests, with fake or real stores and gateways), and measurements of fresh release builds. **The agent did not run the app on a phone or on a Windows desktop for this check.**
- 67 steps are marked `auto`: covered by the tests alone (the test names are in the row).
- 55 steps are marked `auto + anh`: the logic is covered by the tests, and the row names a part that only a device shows.
- Step 118 names only a device part (typing after picking a colour; pasting from a web page).
- Sizes (steps 31 and 89), measured from fresh builds of `main` on 2026-12-01: Windows release folder 108.2 MB; arm64 APK 64.4 MB (the 13 languages added about 4 MB); armeabi-v7a 39.3 MB; x86_64 58.3 MB. Models are downloaded, never bundled.

**2. The owner's own check, on his Windows and Android devices, following the checklist.**
- **24 steps** the agent had left blank for him: 8, 12, 13, 15, 22, 24, 26, 29, 30, 32, 40, 48, 53, 65, 70, 74, 76, 79, 83, 86, 88, 102, 142, 144. Result: as expected, or acceptable at this stage. Step 79 he could not try (the Archive did not show subdocuments); it was fixed in P06i (ADR-0104) and redone as step 149.
- **Steps 148–153** (P06i): all fine.
- **Step 154** (P06j): found the bug that the Trash showed an item only after a restart; fixed (ADR-0105); passed after the fix.

**3. Not checked step by step by the owner, and accepted.** The owner approved P06 on 2026-12-03 without a separate check of:
- the device part of the 55 `auto + anh` steps and of step 118: a real model's speed and wording, the look and feel on the phone, a real notification, the clipboard, two devices at once;
- steps 155 and 156 (P06j), which run the same code as step 154 and are covered by the P06j tests.

They stand on the automated tests named in each row. If a defect shows up there later, it is a bug to fix, not a gap in this sign-off.
## Known limits carried out of P06
- Local models on Android are slow (the 0.8B only, behind a warning); the cloud with the person's own key is the practical choice on phones.
- The 2B and 4B models' Vietnamese is good enough for plans and short answers, not for long writing; the owner accepted this at this stage.
- The assistant's own prompts and answers, the notification texts, the helper texts built in code and the raw `Text('…')` literals are still English in the other 13 languages (ADR-0103, phase 2). The translations are machine translations, not read by native speakers; the owner can read the Vietnamese.
- Chinese, Japanese, Korean and Thai use the device's fonts.
- No autopilot, no voice input, no AI in the dictionary, no health data (out of scope).
- Flashcards, mind maps, flowcharts and a drawing board are not built; the owner will decide their place (a "visual documents" phase after a spike is suggested).
- CI builds no Windows app (as before).

## Risks
- **R-AI-LEAK** (the main risk): one checkpoint; FF-ARCH-08 with a planted leak; GS-16 at the checkpoint and at the wire; cloud off by default. Register updated.
- **R-AI-HALLUCINATION**: proposals only; the plan is computed and checked in code (2,000 random plans); version-bound approval; entities by id. Register updated.
- **R-CLOUD-COST**: the person's own key, token counts per month and a cap (T8 step 21). Register updated.
- **R-LOCAL-MODEL** (new): measured in S-17; Windows 2B is the default; Android 0.8B slow and said so; the cloud for what local cannot do. Register updated.
- **R-MODEL-LICENSE** (new): every model's license read and pinned; only Apache-2.0 models are offered. Register updated.
- **R-APP-SIZE** (new): the runtime and the 13 languages added size; measured above; models are not bundled. Register updated.
- **R-CI-FLAKE**: one failure in P06 with no code cause (finding 4). Register updated.

## Owner sign-off
- [x] The owner's own device check of the 24 steps only a device can show, and of steps 148–154 (P06i and P06j) (owner; see part 2 of "Device checks (T8): who checked what").
- [x] The device parts of the `auto + anh` steps, step 118 and steps 155–156: **accepted as they are, not checked step by step** (owner, 2026-12-03; part 3 above).
- [x] CI green on `main` at `276775a` and on the T9 branch head `c4724d8` (static-and-unit, supabase-db, flutter-ui-and-app).
- [x] Owner approves P06 as done (2026-12-03).