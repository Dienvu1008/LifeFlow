# Invariant Test Matrix

- Status: Draft (Batch 4)
- Date: 2026-11-04
- Related: [invariant-catalog.md](invariant-catalog.md), [../testing/golden-scenarios.md](../testing/golden-scenarios.md), [../testing/architecture-fitness-functions.md](../testing/architecture-fitness-functions.md)

Maps every invariant to its verification method, golden scenario(s) and/or fitness function. Any invariant with no verification is a **critical gap** (none remain). Layers: U=unit, P=property, SM=state-machine, I=integration, C=contract, A=architecture/FF, Sec=security, Sync=sync, Crash=crash/recovery.

| Invariant | Layers | Golden scenarios | Fitness fn | Gap? |
|---|---|---|---|---|
| LF-INV-ID-001 | U, P, I | GS-22 | — | no |
| LF-INV-ID-002 | I, A | GS-11, GS-22 | FF-ARCH-02 | no |
| LF-INV-WA-001 | U | — | — | no |
| LF-INV-TASK-001 | U, P | GS-18 | — | no |
| LF-INV-TASK-002 | U, P | GS-18 | — | no |
| LF-INV-TASK-003 | P | GS-18 | — | no |
| LF-INV-TASK-004 | SM | — | — | no |
| LF-INV-TASK-010 | U, I | GS-01, GS-02 | — | no |
| LF-INV-TASK-011 | U, I | GS-20 | — | no |
| LF-INV-ORDER-001 | P, I | GS-20 | — | no |
| LF-INV-ORDER-002 | U, P | — | — | no |
| LF-INV-ORDER-003 | I, P | — | — | no |
| LF-INV-ORDER-004 | I | — | — | no |
| LF-INV-PLAN-004 | U, P, I | GS-04 | — | no |
| LF-INV-PLAN-010 | P, U, I | GS-03 | — | no |
| LF-INV-PLAN-011 | U, I | GS-03 | — | no |
| LF-INV-PLAN-012 | P | GS-03 | — | no |
| LF-INV-PLAN-013 | table/U, P, I | GS-04 | — | no |
| LF-INV-CAL-001 | U, I | — | — | no |
| LF-INV-CAL-002 | U, P, I | GS-04(adjacent) | — | no |
| LF-INV-EXEC-001 | U, I | GS-20 | — | no |
| LF-INV-EXEC-002 | U, Crash | GS-13 | — | no |
| LF-INV-EXEC-003 | Crash | GS-13 | — | no |
| LF-INV-EXEC-004 | I | GS-13 | — | no |
| LF-INV-GOAL-001 | U, I | GS-21 | — | no |
| LF-INV-GOAL-002 | I | GS-21 | — | no |
| LF-INV-GOAL-003 | U | GS-11(analogue) | — | no |
| LF-INV-DOC-001 | P, I, Sync | — | — | no |
| LF-INV-DOC-002 | I, Sync | GS-08 | — | no |
| LF-INV-DOC-003 | U, I, UI | GS-27 | — | no |
| LF-INV-DOC-004 | U, A | — | — | no |
| LF-INV-DOC-005 | Sync | GS-08 | — | no |
| LF-INV-DOC-006 | I, Sync | GS-08 | FF-ARCH-06 | no |
| LF-INV-SEARCH-001 | I, device | GS-28, GS-29 | — | no |
| LF-INV-FILE-001 | I, UI, device | GS-29 | — | no |
| LF-INV-DICT-001 | U | — | — | no |
| LF-INV-DICT-002 | U | — | — | no |
| LF-INV-DICT-003 | U | — | — | no |
| LF-INV-DICT-004 | U, I | GS-16(analogue) | FF-ARCH-08 | no |
| LF-INV-VOCAB-001 | U | — | — | no |
| LF-INV-VOCAB-002 | I | GS-09 | — | no |
| LF-INV-VOCAB-003 | P | — | — | no |
| LF-INV-VOCAB-004 | C | — | — | no |
| LF-INV-HEALTH-001 | I | GS-10 | — | no |
| LF-INV-HEALTH-002 | U, I | GS-05 | — | no |
| LF-INV-HEALTH-003 | I | GS-10 | — | no |
| LF-INV-HEALTH-004 | U | GS-05 | — | no |
| LF-INV-HEALTH-005 | U, I | GS-05 | — | no |
| LF-INV-HEALTH-006 | C, I | GS-01 | — | no |
| LF-INV-GOV-001 | A, I | GS-11 | FF-ARCH-03 | no |
| LF-INV-GOV-002 | I, A | GS-11 | FF-ARCH-09 | no |
| LF-INV-GOV-003 | Crash, A | GS-06, GS-07 | FF-ARCH-06 | no |
| LF-INV-OUTBOX-001 | Crash | GS-07 | FF-ARCH-06 | no |
| LF-INV-OUTBOX-002 | Crash | GS-06 | FF-ARCH-06 | no |
| LF-INV-AUDIT-001 | Crash, I | GS-07 | FF-ARCH-06 | no |
| LF-INV-VER-001 | Conc | GS-12 | — | no |
| LF-INV-SYNC-001 | Sync | GS-17 | — | no |
| LF-INV-SYNC-002 | Sync | GS-12(analogue) | — | no |
| LF-INV-SYNC-003 | Sync | GS-08 | — | no |
| LF-INV-SYNC-004 | Sync | GS-14 | — | no |
| LF-INV-SHARE-001 | I, U(UI) | GS-25 | FF-ARCH-06 | no |
| LF-INV-SHARE-002 | Sec, C, Sync | GS-23, GS-24 | FF-ARCH-09 | no |
| LF-INV-SHARE-003 | Sec, C | GS-23 | — | no |
| LF-INV-SHARE-004 | Sec, Sync, C | GS-23 | — | no |
| LF-INV-SHARE-005 | C, I, U(UI) | — | — | no |
| LF-INV-SEC-001 | Sec | GS-19, GS-22 | — | no |
| LF-INV-SEC-002 | I | GS-22 | — | no |
| LF-INV-SEC-010 | I | GS-20 | — | no |
| LF-INV-SEC-011 | Sec | GS-19 | — | no |
| LF-INV-PRIV-001 | I | GS-16 | FF-ARCH-08 | no |
| LF-INV-PRIV-002 | Sec, I | GS-16 | FF-ARCH-08 | no |
| LF-INV-PRIV-003 | I | GS-16 | FF-ARCH-08 | no |
| LF-INV-AI-001 | I, A | GS-15(context), GS-31 (ai_assistant_test, P06 T6); the assistant actor refused (ai_history_test, T3) | FF-ARCH-06 guard 2, FF-ARCH-08 guard 4 | no |
| LF-INV-AI-002 | I | GS-15 (ai_history_test T3, ai_assistant_test T6) | — | no |
| LF-INV-AI-003 | I | ai_history_test T3 (the audit row says where the change came from) | — | no |

## P02 status (2026-11-10)
PLAN-004/010/011/012/013 and CAL-001/002 are enforced and tested; the test files for each are listed in [p02-exit-gate.md](../testing/p02-exit-gate.md).

## P03 status (2026-11-14)
EXEC-001/002/003/004, HEALTH-002/004 (manual path), TASK-010, GOAL-001/002/003 and ORDER-001…004 (U2) are enforced and tested; the test files for each are listed in [p03-exit-gate.md](../testing/p03-exit-gate.md). LF-INV-GOAL-003 is proved on the real store (integration), not only by a unit test as its row says. HEALTH-001/003/005/006 stay with P08.

## P04a status (2026-11-16)
SYNC-001/002/003/004 are enforced and tested on the sync harness (two and three devices, property runs), against the in-memory server and local Supabase. GS-17 and GS-14 pass. GS-08's rule (per type, never a global last-writer-wins) is proved on P04a's own types; GS-08 proper (documents) stays with P05. PRIV-001/003 are enforced at the **sync** egress (ADR-0059); the AI egress, GS-16 and FF-ARCH-08 proper stay with P06. OUTBOX-001, GOV-001 and ID-001 also hold for the sync commands (apply, setup, review). The test files are listed in [p04a-exit-gate.md](../testing/p04a-exit-gate.md).
## P04b status (2026-11-04)
SHARE-001…005 are new and enforced: on the server (RLS, role-checked functions: 158 pgTAP assertions for P04b, one contract on the in-memory server and local Supabase) and on the device (the role policy, the move's confirmation and classification check, the rotation). GS-23…26 pass. SYNC-002/003/004 and GS-14/17 hold in a shared space with two people (sync harness and e2e on local Supabase); SYNC-001 holds by the same engine and operation ids, its replay test being P04a's. PRIV-002/003 hold for the share action: no move without confirmation; Restricted is refused by the move set, though no movable kind is Restricted today. WA-001 as refined by ADR-0060. The test files are listed in [p04b-exit-gate.md](../testing/p04b-exit-gate.md).

## P05a status (2026-11-04)
DOC-001…005 are enforced and tested (pure rules, the store, sync, the UI); DOC-006 and SEARCH-001 are new. GS-08 proper (two offline edits of one document) passes on the sync harness and on local Supabase, and on the owner's devices; GS-27 and GS-28 are new and pass. PRIV-002/003 hold for documents: they enter a space only by a confirmed move, and their files never leave the device. The test files are listed in [p05a-exit-gate.md](../testing/p05a-exit-gate.md).
## P05b status (2026-11-04)
FILE-001 is new: a file is decrypted only in memory, to be shown, searched or read aloud; the app integration test finds no clear copy of a PDF's text in the app's folder or the PDF engine's cache, after the PDF is shown, searched and indexed. SEARCH-001 now covers the text of PDFs (NFC, the exact spelling). GS-29 and GS-30 are new and pass headless and on the owner's devices. PRIV-003 holds: the text of PDFs, the last page and the reading settings stay on the device (not synced, not exported). The test files are listed in [p05b-exit-gate.md](../testing/p05b-exit-gate.md).
## P06 status (2026-12-02)
AI-001/002/003 and PRIV-001…003 are enforced and tested: the proposal and approval model, the checkpoint (FF-ARCH-08 with its four guards), the engines (local and cloud, only a checked request), the orchestrator and the screens. AI-003 is new. GS-15 and GS-16 pass at the checkpoint and at the wire; GS-31 is new and passes. SEC-001 holds for the cloud keys (secure storage only). The test files are listed in [p06-exit-gate.md](../testing/p06-exit-gate.md).
## Coverage summary
- 71 invariants (60 harvested + LF-INV-DOC-005 + LF-INV-SEC-011 + LF-INV-SHARE-001…005 at P04b + LF-INV-DOC-006 and LF-INV-SEARCH-001 at P05a + LF-INV-FILE-001 at P05b + LF-INV-AI-003 at P06). Every one has at least one verification method. **0 critical gaps.**
- Invariants with only unit coverage and no golden scenario (for example several Dictionary/Document detail invariants) are lower severity; a golden scenario can be added in their phase if needed.

## Self-check
- [x] Every cataloged invariant appears exactly once.
- [x] No invariant has an empty verification row.
- [x] Governance/transaction/privacy invariants map to both a golden scenario and a fitness function where applicable.
