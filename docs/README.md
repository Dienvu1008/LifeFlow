# LifeFlow Documentation

- Status: **Design phase complete (Batches 1–5).** See [FINAL-REPORT.md](FINAL-REPORT.md) for the stakeholder summary and the preconditions to start P01 (implementation).
- Date: 2026-11-04

LifeFlow is a Personal and Collaborative Life Operating System (Flutter, local-first, modular monolith). This folder holds design documents only. No application code exists yet.

## Label legend

Every non-trivial statement carries one of these labels.

| Label | Meaning |
|---|---|
| Existing Fact | True of the legacy repo or environment, observed but not independently re-verified by this team |
| Verified Finding (Verified) | Checked directly in source code or an official document during this work, with the evidence cited |
| Assumption | Believed true, not verified; has a risk if wrong |
| Proposal | Recommended design, not yet a decision |
| Open Question | Unresolved; names who/what decides it |
| Decision | Agreed by the owner or recorded in an accepted ADR |

## Reading order

1. [product/product-vision.md](product/product-vision.md)
2. [product/product-scope.md](product/product-scope.md) (MVP boundary)
3. [assessment/legacy-repo-assessment.md](assessment/legacy-repo-assessment.md), then [legacy-component-matrix.md](assessment/legacy-component-matrix.md)
4. [architecture/architecture-principles.md](architecture/architecture-principles.md), [bounded-contexts.md](architecture/bounded-contexts.md), [context-map.md](architecture/context-map.md)
5. [product/requirements.md](product/requirements.md), [product/personas-and-use-cases.md](product/personas-and-use-cases.md)
6. [research/verified-sources.md](research/verified-sources.md)
7. [architecture/domain-model.md](architecture/domain-model.md), then [domains/](domains/) per context
8. [governance/governance-kernel.md](governance/governance-kernel.md), [authorization-model.md](governance/authorization-model.md), [ai-action-governance.md](governance/ai-action-governance.md), [audit-and-provenance.md](governance/audit-and-provenance.md)
9. [data/data-architecture.md](data/data-architecture.md), [local-storage.md](data/local-storage.md), [sync-protocol.md](data/sync-protocol.md), [data-classification.md](data/data-classification.md)
10. [security/threat-model.md](security/threat-model.md), [privacy-model.md](security/privacy-model.md), [security-requirements.md](security/security-requirements.md)
11. [architecture/technical-stack.md](architecture/technical-stack.md), [ai-architecture.md](architecture/ai-architecture.md), [ui-ux-architecture.md](architecture/ui-ux-architecture.md), [repository-structure.md](architecture/repository-structure.md)
12. [invariants/invariant-catalog.md](invariants/invariant-catalog.md), [policy-catalog.md](invariants/policy-catalog.md), [invariant-test-matrix.md](invariants/invariant-test-matrix.md)
13. [testing/test-strategy.md](testing/test-strategy.md), [golden-scenarios.md](testing/golden-scenarios.md), [architecture-fitness-functions.md](testing/architecture-fitness-functions.md), [definition-of-done.md](testing/definition-of-done.md)
14. [roadmap/master-roadmap.md](roadmap/master-roadmap.md), [phase-breakdown.md](roadmap/phase-breakdown.md), [dependency-map.md](roadmap/dependency-map.md), [effort-estimation.md](roadmap/effort-estimation.md), [risk-register.md](roadmap/risk-register.md), [spikes/spike-plan.md](spikes/spike-plan.md)
15. ADRs in [adr/](adr/)
16. [FINAL-REPORT.md](FINAL-REPORT.md) (summary + P01 preconditions)

## Batch 1 documents

| Document | Purpose |
|---|---|
| [assessment/legacy-repo-assessment.md](assessment/legacy-repo-assessment.md) | Evidence-based review of `my_time_manager` |
| [assessment/legacy-component-matrix.md](assessment/legacy-component-matrix.md) | Reuse/Refactor/Replace/Rewrite per component |
| [product/product-vision.md](product/product-vision.md) | Positioning and principles |
| [product/product-scope.md](product/product-scope.md) | MVP, deferred list, non-goals |
| [product/personas-and-use-cases.md](product/personas-and-use-cases.md) | 20 use cases, MVP ones in full |
| [product/requirements.md](product/requirements.md) | Functional and non-functional requirements |
| [architecture/architecture-principles.md](architecture/architecture-principles.md) | Principles and layering |
| [architecture/bounded-contexts.md](architecture/bounded-contexts.md) | Preliminary contexts and ownership |
| [architecture/context-map.md](architecture/context-map.md) | Relationships and contracts |
| [research/verified-sources.md](research/verified-sources.md) | Official-source claims with check dates |
| [adr/0001-record-architecture-decisions.md](adr/0001-record-architecture-decisions.md) | ADR process |
| [adr/0002-greenfield-repo-selective-port.md](adr/0002-greenfield-repo-selective-port.md) | New repo, selective porting |
| [adr/0003-backend-decision-deferred-to-spike.md](adr/0003-backend-decision-deferred-to-spike.md) | Backend choice via spike |
| [adr/0004-modular-monolith-and-bounded-contexts.md](adr/0004-modular-monolith-and-bounded-contexts.md) | Architecture style |
| [adr/0005-mvp-scope-personal-first.md](adr/0005-mvp-scope-personal-first.md) | Narrow MVP, amended |
| [adr/0006-habit-is-a-task-capability.md](adr/0006-habit-is-a-task-capability.md) | Habit modeled as a Task capability |
| [adr/0007-single-schedule-with-derived-occurrences.md](adr/0007-single-schedule-with-derived-occurrences.md) | One schedule per Task/Event, derived occurrences |
| [adr/0008-guest-first-with-optional-account-binding.md](adr/0008-guest-first-with-optional-account-binding.md) | Guest-first profile, optional account, bind-or-new-profile |

## Batch 2 documents

| Document | Purpose |
|---|---|
| [architecture/domain-model.md](architecture/domain-model.md) | Cross-context aggregates, shared value objects, event catalog, canonical invariant IDs |
| [domains/README.md](domains/README.md) | Domain doc template and index |
| [domains/workspace-and-access.md](domains/workspace-and-access.md) | LocalProfile, Workspace, AccountBinding |
| [domains/task-management.md](domains/task-management.md) | Task, Subtask, capabilities, Habit-as-capability |
| [domains/planning-scheduling.md](domains/planning-scheduling.md) | Time Kernel: schedule, recurrence, occurrences, DST, reminder ownership |
| [domains/calendar-events.md](domains/calendar-events.md) | Event, Calendar, conflict detection |
| [domains/execution-measurement.md](domains/execution-measurement.md) | FocusSession, ExecutionRecord, Measurement, health seam |
| [domains/goals-projects.md](domains/goals-projects.md) | Goal, Project, Milestone, derived progress |
| [domains/deferred-contexts.md](domains/deferred-contexts.md) | Contract stubs for P05+ contexts |
| [governance/governance-kernel.md](governance/governance-kernel.md) | Command gateway, idempotency, concurrency, outbox |
| [governance/authorization-model.md](governance/authorization-model.md) | Actors, authority, MVP policy, P04 extension |
| [governance/ai-action-governance.md](governance/ai-action-governance.md) | AI proposal/approval lifecycle, threats |
| [governance/audit-and-provenance.md](governance/audit-and-provenance.md) | Audit entry, measurement and AI provenance |
| ADRs 0009–0014 | IDs/versioning, time model, command gateway, AI approval binding, Time Kernel packaging, transactional outbox and atomic side effects |

## Batch 3a documents

| Document | Purpose |
|---|---|
| [data/data-architecture.md](data/data-architecture.md) | Local store (Drift), source-of-truth map, whole-file encryption, backup, profile isolation |
| [data/local-storage.md](data/local-storage.md) | Shared column set, table ownership, migrations, FTS |
| [data/sync-protocol.md](data/sync-protocol.md) | Outbox/inbox, idempotency, per-type conflict resolution, tombstones (P04 contract) |
| [data/data-classification.md](data/data-classification.md) | Four classes + default-deny egress matrix |
| [security/threat-model.md](security/threat-model.md) | Assets, trust boundaries, STRIDE threats, mitigations |
| [security/privacy-model.md](security/privacy-model.md) | No-telemetry decision + debugging path, consent, revocation, export/delete |
| [security/security-requirements.md](security/security-requirements.md) | Testable security requirements |
| ADRs 0015–0016 | Per-type conflict resolution; data classification and egress policy |

## Batch 3b documents

| Document | Purpose |
|---|---|
| [domains/health-integration.md](domains/health-integration.md) | Health & Activity (Android Health Connect, P08); evidence-only via RecordMeasurement |
| [domains/dictionary-translation.md](domains/dictionary-translation.md) | Dictionary + Translation: separate models, provider ports/ACL, selection adapter |
| [domains/vocabulary-learning.md](domains/vocabulary-learning.md) | Saved vocabulary, flashcards, deterministic spaced repetition |
| [domains/document-knowledge.md](domains/document-knowledge.md) | Document aggregate, block/revision model, links, viewers, collaboration maturity |
| ADR-0017 | Document collaboration maturity (single-user + revision sync; CRDT deferred) |

## Batch 3c documents

| Document | Purpose |
|---|---|
| [architecture/technical-stack.md](architecture/technical-stack.md) | Stack choices (chosen now / candidate+spike / port only) with licenses |
| [architecture/ai-architecture.md](architecture/ai-architecture.md) | AI platform contract: context-builder scoping, provider routing, threats (consumes ADR-0012/0016) |
| [architecture/ui-ux-architecture.md](architecture/ui-ux-architecture.md) | Adaptive layout, navigation, cross-cutting interactions, state boundary |
| [architecture/repository-structure.md](architecture/repository-structure.md) | Monorepo, package dependency table, fitness-function IDs FF-ARCH-01..08 |
| ADRs 0018–0020 | License policy; Riverpod + go_router; editor decision/spike |
| [adr/0021-encryption-at-rest-platform-posture.md](adr/0021-encryption-at-rest-platform-posture.md) | P01/T5: encryption injectable — Android encrypted, Windows MVP plain + tracked exception (amended by 0022) |
| [adr/0022-windows-encryption-at-rest.md](adr/0022-windows-encryption-at-rest.md) | P01/T5a: Windows encrypted too; plain Windows only as an explicit fallback build flag |
| [adr/0023-per-profile-stores-and-registry.md](adr/0023-per-profile-stores-and-registry.md) | P01/T6c: one DB file + key per profile, encrypted registry, cross-store ordering |
| [adr/0024-sign-out-locks-the-account-profile.md](adr/0024-sign-out-locks-the-account-profile.md) | P01/T6c: sign-out keeps the binding and locks the profile until the same account signs in |
| [adr/0025-profile-export-and-restore.md](adr/0025-profile-export-and-restore.md) | P01/T7–T7c: decrypted, versioned, checksummed export; restore into the same profile, or the same account's profile on another device (overwrite or merge, undo), or as a new profile; closes OQ-DATA-3 (a) |
| [adr/0026-reopen-and-trash-with-subtasks.md](adr/0026-reopen-and-trash-with-subtasks.md) | P01/T7c: reopen a done task; trash a parent with or without its subtasks (ask, or a device setting) |
| [adr/0027-delete-a-profile-on-this-device.md](adr/0027-delete-a-profile-on-this-device.md) | P01/T7d: delete a profile that is not open (file, key, registry entry), finished on next open if interrupted |
| [adr/0028-time-types-and-dst-resolution.md](adr/0028-time-types-and-dst-resolution.md) | P02/T1–T2: time data in foundation, zone database and DST rule in time_kernel; ScheduleSpec; recurrence engine, bounded window query, exceptions, conflicts |
| [adr/0029-planning-storage-schema-v4.md](adr/0029-planning-storage-schema-v4.md) | P02/T3: schema v4 for schedules, exceptions, completions, events, calendars, reminders; one registry of record tables for export and restore |
| [adr/0030-task-scheduling-and-agenda.md](adr/0030-task-scheduling-and-agenda.md) | P02/T4: task schedule commands (set, clear, only this occurrence, occurrence done) and the agenda queries (Today, Upcoming, range) |
| [adr/0031-events-calendars-conflicts.md](adr/0031-events-calendars-conflicts.md) | P02/T5: event and calendar commands, the calendar range query, conflicts between events and tasks |
| [adr/0032-task-schedule-ui-and-device-settings.md](adr/0032-task-schedule-ui-and-device-settings.md) | P02/T6a: task schedule editor, Tasks filters All/Today/Upcoming, Settings → Calendar, device zone wiring |
| [adr/0033-calendar-tab-and-event-editor.md](adr/0033-calendar-tab-and-event-editor.md) | P02/T6b: Calendar tab (day, week, month), event editor, only-this-time actions, conflict badges, calendars |
| [adr/0034-reminders.md](adr/0034-reminders.md) | P02/T7: reminders of tasks and events (kernel trigger times across DST, rolling 14-day horizon, device adapter, permissions) |
| [adr/0056-sync-engine.md](adr/0056-sync-engine.md) | P04/T3: the sync engine: sealed push with replay-safe operation ids, paged pull, per-type merges (domain, pure), each page one ApplySyncChanges command of actor sync, Changes to review (schema v11), purge, update-needed stop, backoff |
| [adr/0057-joining-and-leaving-sync.md](adr/0057-joining-and-leaving-sync.md) | P04/T4: turning sync on (recovery key confirmed or passphrase, key fingerprint), joining the account's workspace with ids kept (merge, or use the account's data after an export), undo of a join, turning off, deleting the server copy; sign-out does not turn sync off |
| [adr/0058-sync-ui-and-scheduler.md](adr/0058-sync-ui-and-scheduler.md) | P04/T5: sync status under the profile, Settings → Sync (setup with recovery key or passphrase, join, undo, delete server copy), Changes to review (keep / take the other), When to sync and the scheduler (D8), app wiring of the server and keys; no QR scanner |
| [adr/0059-sync-egress-classification.md](adr/0059-sync-egress-classification.md) | P04/T7: the sync egress checks the data classification before sealing; Restricted (health-sourced) data and unknown kinds never leave the device; Confidential (notes) syncs, encrypted (OQ-CLASS-1 for P04) |
| [adr/0060-shared-spaces-in-one-store.md](adr/0060-shared-spaces-in-one-store.md) | P04b/T8: a profile store holds its personal workspace and shared spaces (schema v13); views follow the shown space, sync/export/restore/reminders/focus stay personal; the member actor (account id) with roles from a server cache; "changed by" stamped by the gateway |
| [adr/0061-shared-spaces-on-the-server.md](adr/0061-shared-spaces-on-the-server.md) | P04b/T9: migration for spaces, members, invitations and account keys; set-based RLS, writes only through role-checked functions, refusals with a reason hint; the SpaceGateway port with one contract on memory and Supabase |
| [adr/0062-space-keys.md](adr/0062-space-keys.md) | P04b/T10: account X25519 key pairs sealed with the personal key (published, opened, resealed, replaced), space keys wrapped per member, both invitation kinds and codes/links, rotation with key ids on records (old-key pushes refused, old rows dropped at the end) |
| [adr/0063-space-sync.md](adr/0063-space-sync.md) | P04b/T11: shared spaces sync with P04a's engine in a space mode (key named on push, viewers pull only, only B2 kinds, foreign rows not taken, rows of old/unknown keys), the space sync service (refresh, sync of the shown space, the owner's device finishes a rotation), every minute while a space is shown |
| [adr/0064-sharing-commands.md](adr/0064-sharing-commands.md) | P04b/T12: the sharing commands (create and name, move in/out asked first with ids kept, invite/join/approve/remove/leave, roles, hand over, rules notices, assign, export by rule), "moved away" across the account's devices, the leaving rules, schema v14 |
| [adr/0065-sharing-ui-and-member-names.md](adr/0065-sharing-ui-and-member-names.md) | P04b/T13: the sharing UI (spaces in the drawer/rail, the space bar, details with members, invitations with QR/link, rules and notices, join with a code, move with confirmation, assignee and "Assigned to me", "changed by", view-only); members' names end to end (sealed for the owner, then member cards; schema v15) |
| [adr/0066-document-record-model.md](adr/0066-document-record-model.md) | P05a/T1: a document is one record with a body in LifeFlow's own block format (deterministic JSON; marks, `[[…]]` and web links, attachments by hash), limits, block ids not promised (Quill), DOC-001/003/004 as pure rules, backlink snippets, the exact-spelling search query |
| [adr/0067-document-store-and-exact-search.md](adr/0067-document-store-and-exact-search.md) | P05a/T2: schema v16: documents, revisions (written once) and document links as record kinds (Confidential bodies); search by the exact spelling for documents and tasks (marks kept, NFC in Dart, triggers note changed rows, catch-up before each query); the backlink index from the bodies; answers OQ-LS-1 |
| [adr/0068-document-commands.md](adr/0068-document-commands.md) | P05a/T3: the document commands (create, save with exactly one revision, restore a revision, move with DOC-001, trash/restore of a subtree, links to tasks/events/goals), revisions written once, the DocumentService/DocumentQueries port with the body types re-exported, files checked like commands |
| [adr/0069-document-sync.md](adr/0069-document-sync.md) | P05a/T4: documents in sync: a body changed on both kept as the newer with a review item, both sides already revisions (GS-08, DOC-005); revisions append-only; "Take the other" writes a conflict revision; unreadable bodies never edited over; merged loops shown deterministically |
| [adr/0070-documents-in-shared-spaces.md](adr/0070-documents-in-shared-spaces.md) | P05a/T5: documents in shared spaces (C2): a move takes subdocuments and every revision (C8), links stay behind, a revision names its author once; the personal export lists the ids it points to in a space (`inSpaces`), fixing P04b's unrestorable export |
| [adr/0071-document-links-and-search.md](adr/0071-document-links-and-search.md) | P05a/T6: `[[…]]` link targets (current title, in the trash, missing; never across workspaces), link texts follow a rename at the next save, backlinks with sentences, what `[[` offers (titles), one search over documents (with passages) and tasks (SearchQueries), linked items with their states |
| [adr/0072-encrypted-attachments.md](adr/0072-encrypted-attachments.md) | P05a/T7 (answers OQ-DATA-2): attachment files on the device only (C3), always AES-256-GCM with a key of their own per profile in secure storage, named by an HMAC of the hash, "here / elsewhere / unreadable" never breaking a document, 25 MB limit, sweep of unnamed files, deleted with the profile |
| [adr/0073-documents-ui-and-editor-adapter.md](adr/0073-documents-ui-and-editor-adapter.md) | P05a/T8: the Documents destination after Calendar (C10: tree, one search, trash), flutter_quill behind an adapter (our block format stored, Quill only in the UI), saving by itself (C7), `[[` picker and links with current titles, backlinks and linked items, history and restore, files attached, read-only cases; 26 more licensed packages (VS-47) |
| [adr/0074-export-with-documents-and-files.md](adr/0074-export-with-documents-and-files.md) | P05a/T9 (C11): documents and all revisions in the export; a `.zip` (stored entries only) with the files beside the JSON when documents have files on this device, else plain JSON; the zip read as untrusted (names, sizes, hashes); files kept encrypted in the restored profile; archive 4.0.9 (VS-48) |
| [adr/0075-pdfium-bundled-licenses.md](adr/0075-pdfium-bundled-licenses.md) | P05b D10 (owner decision): the permissive licenses bundled in the PDFium binary (FTL, IJG, libpng, zlib, Unicode v3, AGG) accepted for it only, notices shipped; ADR-0018 rule 8 |
| [adr/0076-pdf-viewer.md](adr/0076-pdf-viewer.md) | P05b/T1 (D8, D9): a PDF in a document opens inside the app with pdfrx behind an adapter (`PdfViewControls`), from memory only; find, zoom, pages, copy, password; the last page a device setting by hash; `fileViewOf`; the PDFium notices shipped and checked by FF-ARCH-07 |
| [adr/0077-pdf-text-in-search.md](adr/0077-pdf-text-in-search.md) | P05b/T2 (D3): the text of this device's PDFs in the one search ("file.pdf, page 2"), read with pdfrx_engine when kept and at session start, NFC in device-only tables (schema v17, not synced or exported), found only through a live document of the shown space; the hit opens at its page |
| [adr/0078-reading-aloud.md](adr/0078-reading-aloud.md) | P05b/T4 (D4-D7): a document read aloud with the device's voices (flutter_tts behind `TtsPort`), sentence by sentence (domain `readingOf`), the sentence selected in the editor; pause, stop, previous/next, speed 0.5-2x; voice per language remembered on the device; no voice for the language said with how to add one; stops on leaving, pauses in the background; C++/WinRT notice shipped |
| [adr/0079-pdf-read-aloud.md](adr/0079-pdf-read-aloud.md) | P05b/T5 (D4): a PDF read aloud from the page shown to the end, its lines joined (domain `pdfReadingText`), the sentence shown in the reader bar and the page turned with it; the same reader, voices and settings as documents |
| [adr/0080-ai-egress-and-approvals.md](adr/0080-ai-egress-and-approvals.md) | P06/T1: the AI egress rule (`aiEgressOf`: allow, needs consent, deny by class and engine site; Restricted never to the cloud) and version-bound approvals of each proposed change (ADR-0012) as pure domain rules |
| [adr/0081-ai-context-and-egress-checkpoint.md](adr/0081-ai-context-and-egress-checkpoint.md) | P06/T2: the context builder (named items, a document and its PDFs, search hits; the shown space and live records only; bounded) and the egress checkpoint (`checkAiEgress`, the only maker of `CheckedAiRequest`, untrusted tagging); FF-ARCH-08 runnable (GS-16) |
| [adr/0082-ai-history-and-approved-changes.md](adr/0082-ai-history-and-approved-changes.md) | P06/T3 (D7, D8): the assistant's sessions, messages and proposals as synced Confidential records (schema v18, personal space only); an approved change runs through the gateway as the person, re-checked in its transaction and marked applied in the same commit, stale when anything moved (GS-15); `audit_log.ai_provenance` (LF-INV-AI-003); applied wins a merge |
| [adr/0083-local-model-engine.md](adr/0083-local-model-engine.md) | P06/T4 (D3, D4, S-17): the `AiEngine` port (only a request checked for its own site), the local engine over llama.cpp through llamadart (load once, stream, stop, JSON retried once), the pinned model list (Windows Qwen 3.5 2B default, 4B, 0.8B; Android 0.8B only, marked slow), downloads checked by SHA-256 with resume, "Use a model file"; native runtime trimmed |
| [adr/0084-llama-cpp-runtime-licenses.md](adr/0084-llama-cpp-runtime-licenses.md) | P06/T4 (owner decision): ADR-0018 rule 9, public domain / MIT-0 code vendored in llama.cpp and the Visual C++ runtime DLLs shipped app-locally; notices fetched at pinned commits, checked by FF-ARCH-07 |
| [adr/0085-cloud-model-engine.md](adr/0085-cloud-model-engine.md) | P06/T5 (D2, D5, D10): one cloud engine for OpenAI, Groq and any OpenAI-compatible address, Anthropic and Gemini (streamed; each provider's JSON Schema mode, retried once); only cloud-checked requests (GS-16 at the wire); keys in secure storage per profile, never in a URL or message; tokens recorded and a monthly cap; models listed from the provider; S-18 probe |
| [adr/0086-assistant-orchestrator.md](adr/0086-assistant-orchestrator.md) | P06/T6 (D1, D6, D8, D9): the assistant's turns (plan my day, fix conflicts, ask about a document) in the personal space; routing by the egress rule (consent asked, decline: OQ-AI-2), FF-ARCH-08 guard 4; the day plan's times decided by code (`fitDayPlan`); the `SetTaskSchedule` tool (one-off slots only); GS-31 |
| [adr/0087-assistant-ui.md](adr/0087-assistant-ui.md) | P06/T7: the assistant on screen: from the Calendar (plan the day, fix conflicts), a document or a PDF (ask), Settings → Assistant (models with the phone warning before a download, cloud off by default, the key never shown again, the token limit, hours, language); proposals approved each or all, stale with Regenerate; the consent sheet (D6); the history with Undo |
| [adr/0088-assistant-destination-and-free-chat.md](adr/0088-assistant-destination-and-free-chat.md) | P06b: the owner changed D1: an Assistant destination in the navigation and a free chat that reads all spaces and may propose changes (approved each); egress and consent unchanged |
| [adr/0089-app-bar-options-and-one-search.md](adr/0089-app-bar-options-and-one-search.md) | P06b W1/W2: app-bar titles in one size; every main screen ends with one options menu whose first entry is Search; one search page (documents, PDF pages, tasks); Search first in the Overview's +; the field left the Documents app bar |
| [adr/0090-document-page-app-bar.md](adr/0090-document-page-app-bar.md) | P06b W3: the document title fills the app bar (slides when long) with an expand/collapse button to edit it below; the save state is an icon; read aloud and backlinks/linked items moved into the options menu (a sheet) |
| [adr/0091-free-chat.md](adr/0091-free-chat.md) | P06b W4: the free chat: one checked request per turn (JSON reply and changes); reads the earlier turns (private, through the checkpoint), the next 7 days and any-word search hits in every space; cloud never tried when off; proposes creating, renaming or scheduling personal-space tasks, one change per task, each approved |
| [adr/0092-document-drag-and-drop.md](adr/0092-document-drag-and-drop.md) | P06b W5: documents dragged in the tree (handle on desktop, long press on touch) before, into or after a row; never under itself; the Overview's drag pieces shared |
| [adr/0093-chat-events.md](adr/0093-chat-events.md) | P06b W4b: the chat proposes a new event, a one-off event moved, or one occurrence of a repeating event moved; the code builds the commands from three catalog tools; day-long and shared-space events are only read |
| [adr/0094-archive-and-trash.md](adr/0094-archive-and-trash.md) | P06b W6: archive (archivedAt) and delete for good (purgedAt, schema v19) for lists, tasks, events and documents; Archive and Trash destinations; a list archives what is in it; archived items hidden (scheduled ones by a setting); delete for good blanks the content and keeps the tombstone; retention 30 days by default, a setting |
| [adr/0102-documents-grid.md](adr/0102-documents-grid.md) | P06g: Documents as a list or a grid of cards (a device setting): title, formatted start of the text, date, a chip into the subdocuments one level at a time |
| [adr/0103-app-language.md](adr/0103-app-language.md) | P06h: app language, 14 languages (device setting), in Settings and the options menu; amends U-D11; policy of 13 translations per message |
| [adr/0104-shelf-contents.md](adr/0104-shelf-contents.md) | P06i: the Archive and the Trash open an entry to show what went with it; one item can be unarchived or restored on its own (to the top) |
| [adr/0105-shelf-live.md](adr/0105-shelf-live.md) | P06j: the Archive and the Trash are streams of the store, so an item trashed or archived anywhere shows at once |
| [adr/0106-data-license-rule.md](adr/0106-data-license-rule.md) | P07: rule 10 of ADR-0018 for data: permissive licenses only (no share-alike, copyleft or non-commercial); a merged database only through its permissive parts |
| [adr/0107-vocabulary-model-and-schedule.md](adr/0107-vocabulary-model-and-schedule.md) | P07 T1: language primitives; entry and translation as two models; the saved word and its class; the integer SM-2 schedule derived from a mergeable review log; the lookup egress rule |
| [adr/0108-app-bar-date-first.md](adr/0108-app-bar-date-first.md) | UX1: the Calendar and Timeline bars give their room to the date first; buttons by priority, pairs whole, the rest in the options menu; the Timeline month keeps its place |
| [adr/0109-focus-statistics.md](adr/0109-focus-statistics.md) | UX2: focus statistics (today, 7 days, all time, 14 days, by task) in a Focus destination and on a task's page; the focus page centred |
| [adr/0110-app-icon.md](adr/0110-app-icon.md) | UX3: the owner's icon; Android icons per year (2026–2050), the build picks the current year; a live Windows window icon (time and year); an Android clock widget |
| [adr/0111-sign-in-providers.md](adr/0111-sign-in-providers.md) | AUTH1: sign in with Google, Microsoft, GitHub, Discord, Facebook (one OAuth path; the provider's own name on the card and in the drawer); owner setup in [security/sign-in-providers-setup.md](security/sign-in-providers-setup.md) |
| [adr/0112-email-sign-up-and-password-reset.md](adr/0112-email-sign-up-and-password-reset.md) | AUTH2: create an email account and reset a forgotten password with a 6-digit code typed in the app; email templates with the code; custom SMTP needed on the hosted project |
| [adr/0113-account-name-email-avatar.md](adr/0113-account-name-email-avatar.md) | AUTH3: the account's name, email and picture in the drawer header, the rail and the profile list; kept in the encrypted registry, refreshed at each sign-in, the picture checked (https, image, 1 MB) |
| [adr/0114-ninh-binh-header-paintings.md](adr/0114-ninh-binh-header-paintings.md) | AUTH4: paintings of Tràng An, Tam Cốc, Bái Đính and Hoa Lư (from Commons photos, CC BY / CC0, an oil-paint filter) behind the drawer header and the wide rail's header; a new one at each start; credits on the licenses page |
| [adr/0115-item-complete-box-path-and-colour.md](adr/0115-item-complete-box-path-and-colour.md) | UX4: Timeline and Calendar task items show their parents' titles; subtasks show the level-1 task's colour; the complete box on items can be hidden (the menu offers it). Plan of UX4–UX9: [roadmap/ux4-ux9-plan.md](roadmap/ux4-ux9-plan.md) |
| [adr/0116-place-links-documents.md](adr/0116-place-links-documents.md) | UX5: a task's or event's place (name, details, a map point from a pasted map link or two numbers; a short link read on request) opens the map outside the app; web links (http/https only); documents linked from the item's page. Store version 22 |
| [adr/0117-task-checklists.md](adr/0117-task-checklists.md) | UX6: a checklist on a task, under its notes; a repeating task (and an extra time) is ticked for each time, a time's list can be changed for that time only or copied from an earlier time; merged line by line. Store version 23 |
| [adr/0118-item-files.md](adr/0118-item-files.md) | UX7: files and pictures on tasks and events, kept encrypted on the device that added them (other devices show the name); thumbnails, the whole picture, PDFs in the app, save a copy; the references sync and merge file by file; the sweep and the .zip export include them. Store version 24 |
| [adr/0119-per-time-variations.md](adr/0119-per-time-variations.md) | UX8: notes, place, checklist and subtasks can differ per time in three layers (the task, every time of one repeat, one time); the task page opened from a time has a bar "Changes apply to"; Timeline items show their time's place. Store version 25 |
| [adr/0120-tree-times-and-subtask-lock.md](adr/0120-tree-times-and-subtask-lock.md) | UX9: a time's item carries its task's subtree (folded; a subtask with its own time is its own item); subtasks ticked for one time; a direct subtask taken off one time; the subtask lock in the Overview; a field an older build lacks is kept in a merge. Store version 26 |
| [adr/0121-time-sheets-and-pages.md](adr/0121-time-sheets-and-pages.md) | UX10: a tap on a Timeline or Calendar item shows its time's sheet; the time's page shows and changes that time only (or its repeat), and leads to the whole task or event; an item that happens once has its one time too |
| [adr/0122-event-notes.md](adr/0122-event-notes.md) | UX11: notes on events, in the editor for every time and on a time's page for that time only (in the time's change, with its title and place); notes changed on both sides go to review. Store version 27 |
| [adr/0123-workspace-tabs.md](adr/0123-workspace-tabs.md) | WS1: on a window of 840 or more, a resizable, foldable sidebar and tabs: screens and pages (task, time, event, document, goal, PDF) open as tabs, each page in its own navigator (its pop closes its tab). A setting turns it off |
| [adr/0124-split-panes.md](adr/0124-split-panes.md) | WS2: panes side by side from a window of 1100 (3 on a computer, 2 on a tablet): open to the side (Ctrl+click, the split button, a tab's menu), drag the border, drag tabs between panes or to the right edge; narrower, the focused pane alone |
| [adr/0125-workspace-memory-and-keys.md](adr/0125-workspace-memory-and-keys.md) | WS3: the workspace's layout (tabs, panes, widths, sidebar) kept on the device for each profile and made again at start (pages from their keys; not PDFs); Ctrl+W, Ctrl+Tab, Ctrl+\ and Ctrl+P (search tabs, screens and items) |
| [adr/0126-wide-panes-and-touch.md](adr/0126-wide-panes-and-touch.md) | WS4a: lists, forms and pages at a readable width (840) in the middle of wide panes, the margins scrolling them; each pane measures itself (the Calendar's view); on a tablet a taller tab bar, wider borders, a long press drags a tab; tooltips tell the keys |
| [adr/0127-two-columns.md](adr/0127-two-columns.md) | WS4b: from a pane of 1080, a task's and a time's page in two columns (what it is; when, where and what goes with it), Settings as its parts and the chosen part; from 900, the goals as cards in a grid |
| [adr/0128-device-time-and-open-sheets.md](adr/0128-device-time-and-open-sheets.md) | UX12: Timeline rows as tall as their tile (no longer over the next day); the device's clock without a zone in the Timeline, the Calendar's lists and the Overview (the item's own time only in its sheet and page, when it differs); the drawer's spaces closed; a sheet's checklist and subtasks open; subtasks under the name |
| [adr/0129-item-cards.md](adr/0129-item-cards.md) | UX13: items in cards (a list's large card holding its items' cards; a level-1 task and its subtasks in one; each Timeline time a card), in two styles (a side bar, the default, or filled with a readable tone); the Overview's complete box follows the shared setting |
| [adr/0130-day-colours.md](adr/0130-day-colours.md) | UX14: colours of one's own for Saturday and Sunday (each, or one for both) in the Calendar, the Timeline's calendar and its day headers, and for the Timeline's day headers; a colour picker written in the app |
| [adr/0131-calendar-dot-colours.md](adr/0131-calendar-dot-colours.md) | UX15: the Calendar's month (narrow) and year dots in their items' own colours (a subtask in its level-1 task's; an event's, else its calendar's), at most three and a + |
| [adr/0132-timeline-labels-card-and-docs-dial.md](adr/0132-timeline-labels-card-and-docs-dial.md) | UX16: no Repeats/Moved/Another time on the Timeline's items (their sheet keeps them); the Timeline's month calendar in a card; a shared speed dial for the +, the Documents' with New document, Add a PDF and kinds to come (mind map, flowchart, sketch, flashcards) |
| [adr/0133-time-selection-on-the-grid.md](adr/0133-time-selection-on-the-grid.md) | UX17: a span chosen on the Calendar's day/week grid (a frame with two dots, an hour by default, 15-minute steps) and a dial to add there; a tapped item's sheet beside the grid and its frame changing its times (one time of a repeat only); a moved time's own length in the move's patch, no schema change |
| [adr/0134-timeline-time-grid.md](adr/0134-timeline-time-grid.md) | UX18: the Timeline as a time grid ("Lưới thời gian"), switched in its app bar and kept on the device: days side by side without end, 0–23 down the left, the month in the corner pushed out by the next, the all-day row under the dates, pinch on the hours or in the days, skipping empty days; items and spans as on the Calendar |
| [adr/0135-pdf-documents.md](adr/0135-pdf-documents.md) | UX19: "Add a PDF" makes a PDF document of its own, in one command, opening on its pages with the document's menu; it can have subdocuments; its kind kept in the body (no schema change, older builds see a document holding the PDF); documents that held a PDF before stay as they are |
| [adr/0136-link-preview-style.md](adr/0136-link-preview-style.md) | UX20: Settings → Documents: a linked document's preview at the bottom (a sheet) or in a popup, kept on the device; the spike for collapsing part of a document (toggle blocks, [research/ux20-toggle-blocks-spike.md](research/ux20-toggle-blocks-spike.md)) |
| [adr/0137-toggle-blocks.md](adr/0137-toggle-blocks.md) | UX21: toggles: a paragraph holding the blocks after it with a greater indent (no new block type or format); closed and opened by its arrow, what it holds behind a "3 more lines" bar (undo kept); closed ones kept per device; the toolbar makes chosen lines a toggle |
| [adr/0138-small-fixes-ux22.md](adr/0138-small-fixes-ux22.md) | UX22: "New task" on the Overview's +; a plain tap on a [[link]] shows its preview (no caret or keyboard); "Schedule … here" picks from a sheet with the search beside its title; day and week open with the hours fitting the height |
| [adr/0139-add-sheet.md](adr/0139-add-sheet.md) | UX23: one sheet from the bottom to add a task or an event everywhere (title, when, due, repeat, place, notes; a Task/Event switch keeping what was typed; Open the full page for the rest) |
| [adr/0140-schedule-on-grid.md](adr/0140-schedule-on-grid.md) | UX24: choose a task's or an event's times on the time grid in its editor (a switch right of When; others faded; the first span its own time, the others extra times; a repeat's occurrences moved alone), and its times on its page as a grid (first) or a list |
| [adr/0141-document-pins.md](adr/0141-document-pins.md) | UX25: pin a document to a time span (no repeat; a new synced kind, schema 28): a block on the Calendar's day and week grids and the Timeline's grid (open, remove, drag), a row in the Timeline's list, and "Pin a document here" on a chosen span |
| [adr/0142-nav-arrange.md](adr/0142-nav-arrange.md) | UX26: arrange the navigation on this device (drag to reorder, untick to hide; Settings always shown; the drawer and the rail follow it; from the drawer and from Settings) |
| [adr/0143-add-sheet-keyboard.md](adr/0143-add-sheet-keyboard.md) | UX27: on a phone the add sheet (and the picker) makes room for the keyboard once, so the title is never under the Add bar |
| [adr/0144-document-folders.md](adr/0144-document-folders.md) | UX28: one level of folders for documents, as the Overview's lists (a new synced kind, schema 29): one flat list to drag in (into a folder, between documents, the level by the sideways move), a folder's menu, Move to folder…, folder cards in the grid |
| [adr/0145-mind-maps-in-documents.md](adr/0145-mind-maps-in-documents.md) | UX29: mind maps in Documents, a kind of document edited with the owner's Mindmap packages (MIT, git tag v0.1.0): New mind map, the editor with undo, saved after a pause, exports (PNG, PDF, SVG, OPML, Markdown); folders, trash, revisions and sync as documents |
| [adr/0146-flowcharts-in-documents.md](adr/0146-flowcharts-in-documents.md) | UX30: flowcharts in Documents, a kind of document edited with the owner's Flowchart packages (MIT, git tag v0.1.0): New flowchart (Start joined to End), shapes, toolbar, properties (sheets on a phone), search, auto layout, the check; saved after a pause; exports (PNG, JSON); folders, trash, revisions and sync as documents |
| [adr/0147-map-thumbnails-in-the-grid.md](adr/0147-map-thumbnails-in-the-grid.md) | UX31: in the Documents grid a mind map's and a flowchart's card draws its map small with its editor's own painter (fitted, centred, never enlarged) instead of its text; the text again when the map cannot be read |
| [adr/0148-flowchart-subprocesses.md](adr/0148-flowchart-subprocesses.md) | UX32: a flowchart's subprocess step is a flowchart document under the current one: Create subprocess makes, links and opens it, Open subprocess opens it; Back returns |
| [adr/0149-sketch-packages-and-font-assets.md](adr/0149-sketch-packages-and-font-assets.md) | S5-1: the owner's Sketch packages (Apache-2.0) pinned to one full commit in ui and infrastructure; rule 11 of ADR-0018: OFL-1.1 font files, only the 16 listed by SHA-256, with their OFL.txt; FF-ARCH-07 checks fonts; nothing user-visible yet |
| [adr/0150-sketches-in-documents.md](adr/0150-sketches-in-documents.md) | S5-2: sketches in Documents: a catalog entry (a document of kind sketch) and a content aggregate of its own (`sketch_documents`, `sketch_revisions`, schema v30, one SKCH file per save in the file store); New sketch, the editor in 14 languages, saved at the contract's boundaries; Restricted, so never synced, moved or read by the assistant; This device only |
| [adr/0151-restore-keeps-files-first.md](adr/0151-restore-keeps-files-first.md) | S5-3a: a restore keeps the files in the profile's store before it writes the data; a file that cannot be kept stops it with nothing changed (it was ignored); a failure after the files frees a new profile's folder and key |
| [adr/0152-sketch-history-and-retention.md](adr/0152-sketch-history-and-retention.md) | S5-3b: the history of a sketch (list, view as it was, restore as a new version), the retention of autosaves (the latest 20, none older than 30 days, as a value) and the command that trims them; a restore takes a file up to 1 GB |
| [adr/0153-sketch-card-thumbnail.md](adr/0153-sketch-card-thumbnail.md) | S5-3c: a sketch's card on the Documents grid draws the sketch (the Sketch package's scene painter, fitted, low detail, no stored image); the card is read again on a save through a change signal of the sketch queries |
| [adr/0154-images-in-sketches.md](adr/0154-images-in-sketches.md) | S5-3d: images in a sketch: kept in the store under the id the Sketch packages give them, named by each revision, read back through an `AssetSource`; the editor's image button; a save that would lose an image asks first (Save anyway / Cancel with a banner); 25 MB and 8,192 px |
| [adr/0155-sketch-export.md](adr/0155-sketch-export.md) | S5-3e: a sketch is exported as a PNG (the size worked out first; sizes over the limits shown as too large and refused, never lowered) or as a Sketch file with its images (confirmed above 100 MB, refused above 1 GB); the limits are provisional and not measured |
| [adr/0156-streaming-export-zip.md](adr/0156-streaming-export-zip.md) | S5-3f: the export's `.zip` is written and read on disk one file at a time (measured on Windows: +82 MB to export and +150 MB to restore 600 MB); saved as a stream (Android: the app's own "save as" copy); a restore takes up to 2 GB; above 100 MB an export says its size first |
| [adr/0157-sketch-rows-sync.md](adr/0157-sketch-rows-sync.md) | S5-4a: a sketch's rows sync (Confidential, sealed), stay personal and out of AI; changed on two devices, the newer drawing stays whole and the other is a `conflict` revision, never trimmed; "Take the other"; pulled rows checked. Files come in S5-4b |
| [adr/0158-export-with-purged-documents.md](adr/0158-export-with-purged-documents.md) | Fix: an export of a profile with a document (or sketch) deleted for good restores; the tombstone is accepted only as a purge leaves it |
| [adr/0159-sketch-file-sync.md](adr/0159-sketch-file-sync.md) | S5-4b: a sketch's files (SKCH and images) sync through a `RemoteFiles` port: sealed with the workspace key under keyed ids, files put before the records that name them, the drawing shown taken at once and older ones when opened; in-memory server only until S5-4c |
| [adr/0160-sketch-files-in-storage.md](adr/0160-sketch-files-in-storage.md) | S5-4c: sketch files in a private Supabase Storage bucket (migration 20261218000001, policies per workspace, written once); the HTTP adapter; wired in the app; a sketch waits for its files while everything else syncs; "Delete my data" takes the files first |
| [adr/0161-sketch-files-room-and-cleaning.md](adr/0161-sketch-files-room-and-cleaning.md) | S5-4d: why sketches wait (no room: 402, 413, 507; out of reach; refused) said in Settings → Sync; the room the files take, with "Nearly full" from 90% of the free plan's 1 GB; files no record names removed after 30 days, looked at once a day; "This device only" only while sync is off; schema v31 |
| [adr/0162-sketch-links-and-pins.md](adr/0162-sketch-links-and-pins.md) | S5-5a: a sketch takes links and pins as any document (they sync with it since S5-4); its menus no longer offer "Move to a space…"; search, `[[` links and backlinks checked for sketches |
| [adr/0163-release-builds-and-sketch-costs-on-device.md](adr/0163-release-builds-and-sketch-costs-on-device.md) | S5-5b: Windows and Android release builds in CI; the release APK installed over the app on the Note10+; a measuring build under its own package (`.perf`) and `tools/perf/run_sketch_perf.ps1`; what a sketch of 2,000 and 10,000 strokes costs there (save, open, pan, PNG) and what to improve |
| [adr/0164-sketch-work-off-the-ui-isolate.md](adr/0164-sketch-work-off-the-ui-isolate.md) | S5-5b2: a sketch's long work (encode, check, hash, AES-GCM, decode, card) on another isolate from 256 KB or 300 elements; the UI held during an autosave goes from 0.4–0.5 s to under 0.05 s at 2,000 strokes and from 2.1–2.9 s to 0.1–0.2 s at 10,000 (Note10+) |
| [adr/0165-ci-performance-plan.md](adr/0165-ci-performance-plan.md) | CI performance plan from the audit ([testing/ci-performance-audit-phase1.md](testing/ci-performance-audit-phase1.md)): the owner's decisions D1 to D5; phase 0 (split steps, test counts, timeouts); phase A (parallel jobs) |
| [adr/0101-add-pdf.md](adr/0101-add-pdf.md) | P06f: the Documents button offers "New document" and "Add a PDF" (a document made from the file, named after it, opened on its viewer) |
| [adr/0100-text-colours-and-link-preview.md](adr/0100-text-colours-and-link-preview.md) | P06e: text colour and highlight in documents (a palette by name, body format 2 only when used); tapping a [[…]] link shows a preview sheet with Open / Keep reading |
| [adr/0099-polish-reveal-drag-spaces.md](adr/0099-polish-reveal-drag-spaces.md) | P06d: the Timeline's calendar slides open and closed (AnimatedReveal); drag a block of the day/week grid to reschedule it (shift on the wall clock; one time of a repeat; extra times); the drawer's spaces collapse ("Space: <name>") |
| [adr/0098-schedule-here.md](adr/0098-schedule-here.md) | P06c E4: on the Calendar, "Schedule a task here" lists every task (done ones struck through, opened again first) and gives a scheduled task another time; "Schedule an event here" gives a live event another time |
| [adr/0097-repeating-extra-times.md](adr/0097-repeating-extra-times.md) | P06c E3: an extra time may repeat on its own rule (schema v21); its changes are exceptions of subjectType extraTime, its ticks completions with an extraId; keys task:<id>#<extraId>@<date>; commands, reads, purge/move/export/sync; UI: Other times, Add another time |
| [adr/0096-extra-times-shown.md](adr/0096-extra-times-shown.md) | P06c E2: extra times are read wherever the plan is read (agenda, Calendar, Timeline, conflicts, reminders, assistant busy time); extraId on AgendaItem/EventItem; keys 	ask:<id>#<extraId>; done and conflict rules |
| [adr/0095-extra-times.md](adr/0095-extra-times.md) | P06c E1: "Add another time": an extra time is a record of its own (schema v20) belonging to a task or an event, independent of its rule, with its own tick for a task; no limit; commands on the item's handler; goes with its item (sync, export, purge, space move) |
| [adr/0055-sync-server-port-and-contract.md](adr/0055-sync-server-port-and-contract.md) | P04/T2: RemoteGateway port (sealed records only), pull_records under RLS, HTTP and in-memory servers with one contract test run against both (CI on a local Supabase) |
| [adr/0054-sync-keys-recovery-key-and-passphrase.md](adr/0054-sync-keys-recovery-key-and-passphrase.md) | P04/T1b: the keys of end-to-end sync: workspace key in secure storage, recovery key (24 words, checksum, QR text, two words typed back) or passphrase (12+ characters, not common; Argon2id), re-wrapping, reset |
| [adr/0053-sync-storage-contract-schema-v10.md](adr/0053-sync-storage-contract-schema-v10.md) | P04/T1: schema v10: every written record has its own outbox row (checked for every operation), workspace settings as a synced record (the result policy moves off the profile), sync_base and sync_state as device bookkeeping |
| [adr/0052-sync-backend-and-end-to-end-encryption.md](adr/0052-sync-backend-and-end-to-end-encryption.md) | P04: data half of ADR-0003: Supabase stores end-to-end encrypted records (opaque ids, versions, change numbers), push/purge functions with owner checks and RLS, per-type merges on the devices, recovery key or passphrase (S-03, S-04, S-15) |
| [adr/0036-execution-measurement-goal-rules.md](adr/0036-execution-measurement-goal-rules.md) | P03/T1: focus session rules and recovery, targets and evaluation, periods from the repeat, habit tracking, goal progress (pure domain); amends ADR-0006 (habit is its own flag) |
| [adr/0035-gpl-classpath-exception-for-android-desugaring.md](adr/0035-gpl-classpath-exception-for-android-desugaring.md) | P02/T8: GPL-2.0 + Classpath Exception accepted only for Android desugaring (ADR-0018 rule 7); notices shipped; FF-ARCH-07 license scan in CI |
| [adr/0045-ui-foundation-theme-density-i18n.md](adr/0045-ui-foundation-theme-density-i18n.md) | P03 UX U1: one theme module (neutral, less chrome, meaning colours, 12-colour item palette, System/Light/Dark), density by platform, i18n infrastructure (gen_l10n, English ARB, intl), FF-ARCH-10 |
| [adr/0046-lists-colours-and-order-keys.md](adr/0046-lists-colours-and-order-keys.md) | P03 UX U2: schema v7 (colours, fractional order keys, event lists), list commands, one-row drops, depth with the moved subtasks, list trash/restore with its contents, expand state as a device setting |
| [adr/0047-overview-screen.md](adr/0047-overview-screen.md) | P03 UX U3: the Overview (lists, task tree, events, colour bar), collapse remembered as collapsed ids, drag and drop by handle or long press with menu equivalents (WCAG 2.5.7), + speed dial |
| [adr/0048-timeline.md](adr/0048-timeline.md) | P03 UX U4: the Timeline replaces Today and Upcoming: both-way list with sticky day headers, 21-day windows, time column and colour bar, overdue group at today, month calendar under the app bar (flutter_sticky_header, table_calendar) |
| [adr/0049-calendar-time-grid.md](adr/0049-calendar-time-grid.md) | P03 UX U5: day/week time grid (gutter, all-day row, side-by-side overlaps, now line, folded night hours U-D5, zoom by pinch/Ctrl+wheel/buttons, slot taps), year view U-D6, bottom view switcher, device-zone times from the Time Kernel |
| [adr/0050-navigation-habits-and-manual-results.md](adr/0050-navigation-habits-and-manual-results.md) | P03 UX U6: six destinations (Overview, Timeline, Calendar, Habits, Goals, Settings) with the profile on top of the drawer and rail; Habits on its own (U-D2); result policy of measured tasks completed by hand, a profile setting (U-D13, schema v8) |
| [adr/0051-dogfooding-pass-1.md](adr/0051-dogfooding-pass-1.md) | Dogfooding pass 1 (F1–F5): fewer buttons, slot sheet with all-day events, separate view buttons, coloured day marks; drag handles, drag feedback, type and fonts; task page with notes; Timeline app bar and calendar heights; calendar paging |
| [adr/0044-navigation-drawer-on-phones.md](adr/0044-navigation-drawer-on-phones.md) | Phones: a navigation drawer instead of the bottom bar, the profile (picture, name, status) as its header; rails unchanged |
| [adr/0043-goals-ui.md](adr/0043-goals-ui.md) | P03/T6c: the Goals tab (active, archived, trash), the goal page (status, milestones, links, progress), a task's "Goals…" |
| [adr/0042-focus-ui-bar-notification-recovery.md](adr/0042-focus-ui-bar-notification-recovery.md) | P03/T6b: focus page, focus bar on every screen, pomodoro-end notification through the reminder adapter, recovery question at start (D1–D5) |
| [adr/0041-habits-ui.md](adr/0041-habits-ui.md) | P03/T6a: Habits filter, habit page (switch, target, completion, measurements, history, rate, streak), closed-period confirmation, derived automatic checkboxes |
| [adr/0040-goals-and-projects.md](adr/0040-goals-and-projects.md) | P03/T5: goals and projects, milestones by hand, links to tasks/habits/events (same workspace), trash keeps links and tasks, progress derived on read (D11, GOAL-001/002/003) |
| [adr/0039-habits-targets-measurements-period-results.md](adr/0039-habits-targets-measurements-period-results.md) | P03/T4: habit flag, targets and completion policy, measurements and corrections, closed period results with their target (D6–D10); automatic completion derived; schema v6 `tasks.trackedSince` |
| [adr/0038-focus-commands-and-recovery.md](adr/0038-focus-commands-and-recovery.md) | P03/T3: focus commands through the gateway (D2 one active session, D5 one record), recovery on launch (D1 resume / overdue / unrecoverable), exact session instants in ms (amends ADR-0037) |
| [adr/0037-storage-v5-execution-measurement-goals.md](adr/0037-storage-v5-execution-measurement-goals.md) | P03/T2: schema v5 (focus sessions, execution records, measurements, period results, goals, milestones, goal links; task aggregation and habit flag), upgrade v1–v4, export/restore with required and optional references |

## Batch 4 documents

| Document | Purpose |
|---|---|
| [invariants/invariant-catalog.md](invariants/invariant-catalog.md) | Single source of truth for all 67 `LF-INV-*` |
| [invariants/policy-catalog.md](invariants/policy-catalog.md) | Named policies (completion, conflict, egress, retention, AI approval, license...) |
| [invariants/invariant-test-matrix.md](invariants/invariant-test-matrix.md) | Invariant × verification × golden scenario / fitness fn (0 gaps) |
| [testing/test-strategy.md](testing/test-strategy.md) | Layers, tooling, performance targets, crash/sync approach |
| [testing/golden-scenarios.md](testing/golden-scenarios.md) | GS-01..31 incl. crash-window/concurrency, sharing (GS-23..26, P04b), documents (GS-27..30) and AI (GS-31, P06) |
| [testing/architecture-fitness-functions.md](testing/architecture-fitness-functions.md) | FF-ARCH-01..09, provisional-name reconciliation |
| [testing/definition-of-done.md](testing/definition-of-done.md) | Per-phase DoD + template |

## Batch 5 documents

| Document | Purpose |
|---|---|
| [FINAL-REPORT.md](FINAL-REPORT.md) | Stakeholder entry point; answers the brief's final questions; P01 preconditions |
| [roadmap/master-roadmap.md](roadmap/master-roadmap.md) | Phase sequence, MVP, critical path (ordinal) |
| [roadmap/phase-breakdown.md](roadmap/phase-breakdown.md) | Per-phase detail P00–P10 (references DoD/matrix) |
| [roadmap/dependency-map.md](roadmap/dependency-map.md) | Phase + spike dependency graph, human review gates |
| [roadmap/effort-estimation.md](roadmap/effort-estimation.md) | Person-day ranges (dev+agent), critical path, out-of-scope |
| [roadmap/risk-register.md](roadmap/risk-register.md) | Full risk register; defer/not-build/buy summary |
| [spikes/spike-plan.md](spikes/spike-plan.md) | All spikes, time-boxed, escalate-as-Open |

The design phase is complete. The next step is implementation starting at P01, gated by the preconditions in [FINAL-REPORT.md](FINAL-REPORT.md) section 19.

## Spike phase (MVP-blocking spikes)
Results: [spikes/spike-results.md](spikes/spike-results.md). Throwaway POC code lives on `spike/*` and `scaffold/p01-skeleton` branches (not merged to `main`).
- **S-03a (auth):** PASS on Windows — Supabase Auth, GitHub, PKCE S256, offline session. ADR-0003 auth half Accepted. Android/email follow-up.
- **S-01 (Flutter + Drift):** PASS on Windows — CRUD + transaction + persistence + rollback. Finding OQ-STACK-2 (resolved stack is sqlite3 2.x, not 3.x hooks). Android follow-up.
- **S-02 (migrations + FTS5 + encryption):** plain build PASS (FTS5 + migrations); **encryption-at-rest on Windows is Open, escalated to an early P01 task** (both SQLCipher/OpenSSL and sqlite3mc/3.x-hook failed to build on Windows). Risk R-ENCRYPTION-WINDOWS.
| 4 | Invariant catalog, policy catalog, invariant test matrix, fitness functions, test strategy, golden scenarios, definition of done |
| 5 | Master roadmap, phase breakdown, dependency map, spike plan, effort estimation, risk register |

Conventions for later batches:
- Spike numbers follow the order in the original brief: S-01 Flutter+Drift, S-02 SQLite migrations/offline, S-03a auth only (new, must precede P01 exit), S-03 Supabase RLS for shared workspaces, S-04 offline sync and conflicts, S-05 background/notification on Windows and Android, S-10 dictionary dataset licensing, S-13 Health Connect, S-14 HealthKit.
- Invariant IDs shown in Batch 1 (`LF-INV-*`) and event names are provisional until Batch 4 and Batch 2.

## Preconditions before starting Batch 3

1. Owner reviews the domain model ([architecture/domain-model.md](architecture/domain-model.md)) and the governance kernel, and confirms or edits the in-batch decisions: subtask depth = 4 (OQ-R1), parent-completion prompt (OQ-R3), time model (ADR-0010), Time Kernel as its own package (ADR-0013), command gateway (ADR-0011), AI approval binding (ADR-0012), reminder ownership (OQ-B4).
2. Owner confirms ADR-0002 (port rules). ADR-0003 stays Proposed until spike S-03a runs.
3. Non-blocking: OQ-S7 (sign-out), and the per-context open questions listed below, can be answered in their phase.

Resolved in Batch 2: OQ-B1 (Time Kernel package, ADR-0013), OQ-R1 (subtask depth 4), OQ-R2 (time model, ADR-0010), OQ-R3 (explicit parent-completion choice), OQ-B4 (reminder is an owner capability).

Resolved 2026-11-04 (pre-spike): OQ-S7 (sign-out → profile chooser, data stays on device), OQ-DATA-1 (random 256-bit key in secure storage, no passphrase). New non-blocking: OQ-DATA-3 (key/data backup).

Resolved in P01: OQ-R4 (encryption at rest on Android and Windows, ADR-0021/0022), OQ-DATA-3 option (a) (user export as the backup, ADR-0025). **P01 done 2026-11-07** ([testing/p01-exit-gate.md](testing/p01-exit-gate.md)). P02 plan: [roadmap/p02-plan.md](roadmap/p02-plan.md). **P02 done 2026-11-10** ([testing/p02-exit-gate.md](testing/p02-exit-gate.md); license decision L-1: ADR-0035). P03 plan (accepted 2026-11-10): [roadmap/p03-plan.md](roadmap/p03-plan.md). P03 UX plan (accepted 2026-11-11): [roadmap/p03-ux-plan.md](roadmap/p03-ux-plan.md). Dogfooding fixes: [roadmap/p03-dogfood-1.md](roadmap/p03-dogfood-1.md). **P03 done 2026-11-14: the MVP is complete** ([testing/p03-exit-gate.md](testing/p03-exit-gate.md)). P04 plan (accepted 2026-11-14): [roadmap/p04-plan.md](roadmap/p04-plan.md). **P04a done 2026-11-16: sync of one account's devices** ([testing/p04a-exit-gate.md](testing/p04a-exit-gate.md)). P04b plan (accepted 2026-11-16): [roadmap/p04b-plan.md](roadmap/p04b-plan.md). P04b T14, two people on real devices: [testing/p04b-two-person-run.md](testing/p04b-two-person-run.md). **P04b done 2026-11-04: sharing with other people** ([testing/p04b-exit-gate.md](testing/p04b-exit-gate.md)); resolved in P04b: OQ-AUTHZ-1 (roles, B4), OQ-V5 (membership RLS, spike S-16). P05 plan (accepted 2026-11-04): [roadmap/p05-plan.md](roadmap/p05-plan.md). P05a T10, the owner's device check: [testing/p05a-device-check.md](testing/p05a-device-check.md). **P05a done 2026-11-04: documents** ([testing/p05a-exit-gate.md](testing/p05a-exit-gate.md)); resolved in P05a: OQ-LS-1, OQ-DATA-2, OQ-DOC-1, OQ-DOC-2. P05b plan (D1–D10 decided 2026-11-04; D1 changed after S-09: no DOCX view): [roadmap/p05b-plan.md](roadmap/p05b-plan.md). P05b T6, the owner's device check: [testing/p05b-device-check.md](testing/p05b-device-check.md). **P05b done 2026-11-04: viewers and reading aloud** ([testing/p05b-exit-gate.md](testing/p05b-exit-gate.md)); resolved in P05b: OQ-DOC-3. P06 plan (decisions D1–D10 taken 2026-11-04): [roadmap/p06-plan.md](roadmap/p06-plan.md). P06 T8, the owner's device check: [testing/p06-device-check.md](testing/p06-device-check.md). **P06 done 2026-12-03: the assistant** ([testing/p06-exit-gate.md](testing/p06-exit-gate.md)). P07 plan: [roadmap/p07-plan.md](roadmap/p07-plan.md) (**paused by the owner 2026-12-04**). Improvements after P06, the owner's device check: [testing/ux-device-check.md](testing/ux-device-check.md).

## Unresolved decisions (summary)

| ID | Question | Doc |
|---|---|---|
| OQ-DATA-3 (b)/(c) | Passphrase-wrapped key export or cloud escrow, and passphrase-encrypted export file (option (a), the plain export, is resolved by ADR-0025) | data-architecture |
| OQ-S8 | Binding a profile to an account that already has cloud data (P04) | product-scope |
| OQ-S9 | Move all or part of a guest profile's data into an account profile (P04, owner 2026-11-07) | ADR-0024 |
| ADR-0003 | Backend choice (auth before P01 exit via spike S-03a; data/sync P04) | adr |
| OQ-GOV-2/3 | Dedupe/event-log retention; one table or two for outbox+event log | governance-kernel/data batch |
| OQ-PLAN-2 (rest) | "This and following" series split (deferred to after P03, as recorded at the P02 exit; OQ-PLAN-1 resolved by D1, ADR-0028) | planning-scheduling |
| OQ-EXEC-1/2 | `no data` storage; health idempotency key | execution-measurement |
| OQ-AUTHZ-2 | AI usage limits as policy (OQ-AUTHZ-1, the roles, resolved in P04b: p04b-plan B4) | authorization-model |
| OQ-AI-1/2 | Multi-command approval; offline cloud-only model | ai-action-governance |
| OQ-DICT-1..3 | Dictionary/translation sources+licenses (spike S-10), language detection, audio | dictionary-translation |
| OQ-VOCAB-1/2 | Spaced-repetition algorithm; TTS/ASR ports | vocabulary-learning |
| OQ-DOC-1..3 | Revision cadence; editor library; viewer feasibility | document-knowledge |
| OQ-HEALTH-1/2 | Read-cursor location; background-read cadence | health-integration |
| OQ-STACK-1 | Confirm SPDX for timezone/secure-storage/file/notification packages before adoption | technical-stack |
| OQ-UI-1/2 | Breakpoint widths; desktop multi-window | ui-ux-architecture |
| OQ-REPO-1/2 | Package-per-context vs folders; fitness-function naming | repository-structure |
| OQ-V1 to OQ-V10 | Unverified external claims (incl. FTS5-under-encryption) | research |

Resolved on 2026-11-04 — Batch 1: OQ-S1 (defer to P04), OQ-S2 (Goals in P03), OQ-S3 (single schedule, ADR-0007), OQ-S4 (sign-in exists in MVP), OQ-S5 (authentication only), OQ-S6 (guest-first, ADR-0008), OQ-B2 (Habit is a Task capability, ADR-0006), OQ-B3 (follows OQ-S2). Batch 2: OQ-B1 (ADR-0013), OQ-R1 (depth 4), OQ-R2 (ADR-0010), OQ-R3 (explicit parent-completion choice), OQ-B4 (reminder is a Task/Event capability).
