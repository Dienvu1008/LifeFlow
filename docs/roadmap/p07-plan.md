# P07 plan: dictionary, translation and vocabulary

- Status: **PAUSED by the owner on 2026-12-04.** The dictionary and translation features do not yet meet what he wants; he will build another dictionary package to embed in the app, and P07 resumes after that. Done and merged: the plan, S-10 stage 1 (ADR-0106, permissive data only) and T1 (the pure model and schedule, ADR-0107). Not merged, kept on branch `p07/t2-packages`: the dictionary ports and router, the package format, the WN-LMF builder, the download service and the OEWN build tool (T2 in progress, not run in the full suite, no ADR yet). When P07 resumes, the owner's own package replaces the data side of T2 (the ports, router and format may stay); the permissive-only rule (ADR-0106) still applies to what he embeds.
- Earlier status: **Decisions taken by the owner 2026-12-03** (§3): D1–D3 and D5–D12 as proposed; **D3 chosen: permissive licenses only** (ADR-0106 accepted; no share-alike data) and **D4 changed: offline first, with the online design ready** (Google Translate and other online providers can be added later without redesign). S-10 stage 1 (licenses) done 2026-12-03 ([spike-results.md](../spikes/spike-results.md), [ADR-0106](../adr/0106-data-license-rule.md) proposed); stage 2 (quality, size, runtime) open. Next: the owner's decision on ADR-0106, then T1.
- Date: 2026-12-03
- Inputs:
  - [phase-breakdown.md](phase-breakdown.md) P07;
  - [dictionary-translation.md](../domains/dictionary-translation.md) and [vocabulary-learning.md](../domains/vocabulary-learning.md) (the designs: provider ports and ACL, the selection adapter, the commands and invariants);
  - [domain-model.md](../architecture/domain-model.md) (LF-INV-DICT-001…004, LF-INV-VOCAB-001…004), [policy-catalog.md](../invariants/policy-catalog.md) (POL-REVIEW-SCHED), [sync-protocol.md](../data/sync-protocol.md) (learning progress merges to the most advanced state);
  - [golden-scenarios.md](../testing/golden-scenarios.md) GS-09; [risk-register.md](risk-register.md) R-DICT-LICENSE and R-EXTERNAL-API;
  - [personas-and-use-cases.md](../product/personas-and-use-cases.md) UC-09, UC-10, UC-11;
  - [ADR-0016](../adr/0016-data-classification-and-egress-policy.md) and [data-classification.md](../data/data-classification.md) (the egress matrix); [ADR-0018](../adr/0018-dependency-license-policy.md) (licenses);
  - [p06-exit-gate.md](../testing/p06-exit-gate.md) (the AI platform this phase may use);
  - [effort-estimation.md](effort-estimation.md) (P07: 15–35 person-days, low confidence).
- Estimate: about 20–35 person-days after S-10, depending on D1, D4 and D5, plus a 30 % risk buffer.

## 1. Goal and exit gate

Goal: a person reading in LifeFlow can look a word up, see where the answer comes from, save it with the sentence it came from, and learn it with flashcards on a schedule that never loses progress. The person may also translate a passage, with the same privacy rules as the assistant.

Exit gate (P07):
- **Look up from where you read** (UC-09, UC-10): select text in a document or a PDF, open the lookup, see the senses, the pronunciation and the source with its license, on both platforms, **offline** once the package is on the device; an online provider can be added behind the same port without changing the model (tested with a fake second provider).
- **A looked-up word is not a saved word** (LF-INV-VOCAB-001): saving is an explicit action; it keeps the sentence it came from (the capture context) and a reference to the entry.
- **Provenance and licenses** (LF-INV-DICT-002): every entry shows its source and license; each package's attribution is in the app; every source passes ADR-0018 (and its data-license rule, D3).
- **AI is not a dictionary** (LF-INV-DICT-003): an AI explanation is shown as AI content and never stored as dictionary data.
- **Learning progress is never lost** (LF-INV-VOCAB-002, GS-09): refreshing or replacing a dictionary package changes nothing in saved words, their notes, their capture context or their review state.
- **Review is deterministic** (LF-INV-VOCAB-003): the same history and parameters give the same next date, on any device and in any time zone (`LocalDate`); two devices that reviewed offline merge to the most advanced state and never go back.
- **Review tasks only through the Task contract** (LF-INV-VOCAB-004): the daily "review N words" task, if the person turns it on, is an ordinary task made by `CreateTask`.
- **Translation obeys the egress matrix** (LF-INV-DICT-004): text from a Confidential document goes to an online translator (a cloud AI model or Google Cloud Translation) only with that provider on and a per-request consent that shows what would be sent; Restricted never; a local or offline path always works for what online may not receive.
- **Dictionary and translation are separate** (their own models), and the vocabulary is the person's data: synced, exported, restored, in the trash and purged like the rest.
- Every new library, model and data package is in the license inventory with an accepted license (FF-ARCH-07, ADR-0018 and D3).
- Works in Vietnamese and English on both platforms (D2). P01–P06 properties still hold.

Out of scope for P07:
- speech recognition and pronunciation scoring (ASR);
- a course or lesson structure (P09 Learning Studio);
- mind maps, flowcharts and a drawing board (a later "visual documents" phase, after a spike);
- AI that writes the dictionary, or that acts without approval;
- sharing vocabulary into a shared space;
- handwriting or camera (OCR) lookup;
- paid cloud services run by LifeFlow.

## 2. Starting point (checked 2026-12-03)

- **Designed, not built.** The domain docs define the aggregates, ports, commands, events and invariants. No dictionary, translation or vocabulary code exists. The sources are not chosen (S-10 not run).
- **Reusable today:**
  - the selection in a PDF (`PdfViewControls.selectedText()`) and in the document editor, as the source of "look this up";
  - the one search, the document and PDF text, for "find where I read this word";
  - `TtsPort` (flutter_tts, the device's voices, Vietnamese included) for hearing a word (ADR-0078);
  - `readingLanguageOf` (domain): a document is guessed as Vietnamese or English;
  - the AI platform of P06 (local and cloud engines, the checkpoint, the consent sheet, token counts and the cap) for translation and for an "explain this word" that is labelled as AI;
  - the command gateway, `TaskService.create` and the scheduling commands (for review tasks), reminders, the archive and the trash, sync, export and restore, and the 13-language translation tooling;
  - the download manager that gets models (size, SHA-256, resume, an agreement first, ADR-0083), a pattern for dictionary packages;
  - FF-ARCH-07 and the data classes (Public: "dictionary packages").
- **Missing:**
  - language primitives beyond `vi`/`en` (language codes, scripts) in `foundation`;
  - a lexical store (an indexed, searchable, device-only table or a read-only database per package);
  - the vocabulary record kinds, their commands, sync, export and class;
  - the scheduler, the lookup UI and the review UI;
  - a license rule for **data** (ADR-0018 covers code dependencies and a model's weights).
- **Candidates (not verified except where stated; each is read in S-10 before use, ADR-0018 rule 4):**
  - **Dictionary data:**
    - Wiktionary and its extracts (Kaikki/Wiktextract). **Verified 2026-12-03:** Wiktionary's own text is dual-licensed CC BY-SA 4.0 and GFDL (en.wiktionary.org, "Wiktionary:Copyrights"): attribution and share-alike apply to the data and to what is derived from it;
    - Princeton WordNet (its own permissive license: to read); Open Multilingual WordNet;
    - CC-CEDICT (Chinese; CC BY-SA, to verify);
    - Vietnamese–English dictionaries from open projects (licenses to read one by one);
    - the Free Dictionary API (a web service built on Wiktionary: terms and rate limits to read).
  - **Translation:**
    - the P06 engines (a local Qwen model, and the person's own cloud key);
    - offline neural models (the OPUS-MT / Bergamot family, Argos Translate): code and model licenses to read, quality in Vietnamese to measure;
    - NLLB-style models with non-commercial licenses are out unless the license says otherwise.
  - **Review algorithm:** SM-2 (documented, simple), Leitner boxes, or FSRS (better retention, more parameters).
- **Package size is unknown.** An English–Vietnamese package may be tens of MB. Like models, packages are downloaded after the person agrees, never bundled (R-APP-SIZE).

## 3. Owner decisions (D1–D12)

| # | Question | Options | Proposed |
|---|---|---|---|
| D1 | **What P07 delivers, and in what order** | (a) dictionary and saving only; (b) (a) plus vocabulary with flashcards and review; (c) (b) plus translation | **(c) in three slices**, each its own branch, merged and checked before the next: **P07a** lookup and save; **P07b** vocabulary, flashcards, review and review tasks; **P07c** translation. The owner can stop after any slice |
| D2 | **Languages** | (a) English ↔ Vietnamese only; (b) a few more (Chinese, Japanese, Korean, French…) by adding packages; (c) every app language | **(a) for the release of each slice**, with the design (language codes, package per language pair) ready for (b). Each new pair is a package, not code |
| D3 | **(Decided 2026-12-03: (a), permissive only, ADR-0106.) Dictionary data and its license.** ADR-0018 covers code. Wiktionary-based data is CC BY-SA 4.0 + GFDL (share-alike) | (a) only data that needs no share-alike (public domain, CC0, MIT, BSD, Apache, WordNet's license); (b) (a) plus share-alike data **kept as a separate downloaded package**, with its attribution in the app, never mixed into the app's code, and our changes to the data shared under the same license; (c) no offline data: an online dictionary API only | Proposed (b); **the owner chose (a)**: permissive licenses only, no share-alike, so no Wiktionary data. **Rule 10 of ADR-0018** (ADR-0106, accepted) records it. Consequence: the offline package holds English data only (Open English WordNet: definitions, examples, synonyms; optional CMUdict pronunciations and Tatoeba example pairs). The **Vietnamese meaning** is a machine translation (D5), labelled, plus the person's own note kept in the saved word. The attribution page is part of the exit gate |
| D4 | **Online or offline** | (a) offline packages only; (b) offline first, and the design ready for online providers; (c) online only | Proposed (a). **Owner's choice: (b)**. Offline packages are the first and default path: a downloaded dataset per language pair, after the person agrees, over Wi-Fi by default. Online is **designed in from the start**, not built for every provider: the dictionary and translation ports take any number of providers, a router tries them in the person's order (offline first), and every online provider is off until the person turns it on and, for what is read from a Confidential document, consents each time (the egress matrix; see §4). P07 builds the router, the settings and tests it with a fake online provider (the ACL swap of R-EXTERNAL-API), and builds **one real online adapter: Google Cloud Translation** (the owner's example), with the person's own key in secure storage. More adapters (an online dictionary, DeepL…) are added later as new adapters, with no change to the model |
| D5 | **Translation** | (a) the P06 engines only: a local model, or the person's own cloud key with the consent sheet; (b) (a) plus an offline translation model if S-10 finds a clean one; (c) a translation web service chosen by LifeFlow | **(a) first**, with Google Cloud Translation added through D4, and **(b) if S-10 finds one that is license-clean and good in Vietnamese**. The website translate.google.com is not an API and is never scraped (its terms); the official Cloud Translation API with the person's own key is used. The person pays Google directly, as with the AI keys (D10 of P06). Quality is measured on the owner's devices before it is offered. A machine translation is labelled as such and never stored as dictionary data |
| D6 | **Where lookup starts, and where it lives** | (a) a "Look up" action on selected text in a document and in a PDF, opening a bottom sheet; plus a search box inside a new **Vocabulary** destination; (b) (a) plus lookup in task notes and anywhere text can be selected; (c) a separate Dictionary destination | **(a)**. One new destination, **Vocabulary** (collections, saved words, review, and the dictionary search). The navigation has ten entries already; (c) would be an eleventh |
| D7 | **Class and sync of vocabulary** | (a) Personal, synced, exported, in the personal space only; (b) Confidential when the capture context comes from a Confidential document or PDF, Personal otherwise (the class follows the source, as for a translation); (c) Confidential always | **(b)**, in the personal space only (not shared into a space in P07). A cloud model gets a saved word only through the checkpoint and its rules. The class is set when the word is saved |
| D8 | **Review algorithm** | (a) a documented SM-2 variant (ease, interval, due date), four answers (again, hard, good, easy); (b) Leitner boxes; (c) FSRS | **(a)**: simple, explainable, deterministic, easy to test (a property run over random histories). FSRS can replace it later behind the same pure function, with the review log kept |
| D9 | **Flashcards beyond saved words** | (a) a card is a saved word only; (b) a card may also be a free card (front and back typed by the person, no dictionary entry) in a collection; (c) a separate flashcard feature | **(b)**. One model (`SavedVocabulary` with an optional entry), so "Guitar terms" and "English B2" are both collections, with one review screen. No images or drawings in P07 |
| D10 | **Review tasks** | (a) none: the person opens Vocabulary to review; (b) an optional daily task "Review N words" (the person chooses the time), made through `CreateTask` and the schedule commands, which opens the review; (c) automatic | **(b), off by default**. It is an ordinary task: the person can edit, move or delete it. No task is made without the person turning it on |
| D11 | **Pronunciation** | (a) the device's voice reads the word (`TtsPort`), and the IPA text from the data; (b) (a) plus recorded audio from the dictionary data when its license allows (S-10); (c) practise by speaking (ASR) | **(a)** in P07; (b) only if S-10 finds audio with a clean license; (c) is out of scope |
| D12 | **Sync of review progress** | (a) the most advanced review state wins and the review log is the union of what each device did; never regress (as the sync protocol says); (b) last writer wins | **(a)**. Each review is an append-only record; the state is computed from the log, so two devices that reviewed offline give the same state after a sync |

## 4. Technical design (no owner input needed; ADRs during the tasks)

- **Foundation and domain (pure):**
  - language codes and scripts (`vi`, `en`, … and Latin/Han/Hangul/Thai), a pair of languages;
  - `LexicalEntry`, `Sense`, `Pronunciation` with `source` and `license` on every entry;
  - the vocabulary model (`VocabularyCollection`, `SavedVocabulary`, `ReviewState`, `ReviewRecord`) and the pure, deterministic scheduler (D8) over a review log and a `LocalDate`;
  - the class rule for a saved word (D7) and the translation routing rule (the egress matrix; AI rule reused).
- **Application (ports):** `DictionaryProvider` (lookup; many providers, each with a site: device or online) and a `DictionaryRouter` that tries the person's providers in their order (offline first), `DictionaryPackages` (list, download, remove, with progress), `TranslationProvider` (the same: many providers, a router, a site each), `VocabularyService` and `VocabularyQueries`, the selection contract (`SelectedText`).
- **Online providers (designed now, D4):**
  - a provider says its **site** (device or online), what it **sends** (the selected text only, never the capture context or the document) and what it **needs** (a key in secure storage, `AiKeyStore`-style, LF-INV-SEC-001);
  - an online request is built only by the same kind of checkpoint as the AI's (FF-ARCH-08 style): the text takes the **class of its source** (a selection from a Confidential document is Confidential, D7), Confidential needs the person's consent for that request with a sheet that shows what would be sent, Restricted never goes, and with the provider off nothing goes;
  - failures (no network, a bad key, a rate limit, a changed API) are said plainly, the router falls back to the next provider the person allowed, and nothing is stored as dictionary data from a translation (LF-INV-DICT-003);
  - each online adapter is one file behind the ACL; a fake second provider proves the swap.
- **Infrastructure:**
  - a package is a read-only file per language pair (indexed, searchable), kept in the app's folder, opened without loading it all into memory; its source, license, version and attribution travel with it;
  - the vocabulary kinds are record kinds (schema v22): sealed, synced, exported, restored, in the trash and purged; the review log merges as a union;
  - the lookup store never writes into a saved word; a saved word keeps a copy of what it needs to be read without the package (the headword, the chosen sense, the capture context), so removing a package breaks nothing (LF-INV-VOCAB-002);
  - review tasks use `TaskService.create` and the scheduling commands.
- **UI:** a "Look up" action in the document and PDF selection menus and a bottom sheet (senses, IPA, a speaker button, "Save", the source and license line); the Vocabulary destination (collections, words, search, review session with flip and four answers, settings for packages and the daily task); a translate sheet that names the engine and the consent as the assistant does. Every string in the 14 languages (the policy of ADR-0103).

## 5. Tasks

| Task | What | Proof | Owner | pd |
|---|---|---|---|---|
| **S-10** Sources and licenses (stage 1 **done**, stage 2 open) | For each candidate: license, redistribution, attribution, share-alike, offline caching, size, freshness, audio; translation models: license, Vietnamese quality on 30 sentences from the owner's own texts, size, speed on the owner's devices. Output: [spike-results.md](../spikes/spike-results.md), an ADR for D3 (rule 10) and the attribution text | a recorded row per source; one chosen per language pair or the contingency | **yes** (a review gate) | 2–4 |
| **T1** Foundation and domain | language primitives; the lexical and vocabulary models; the scheduler (D8); the class and routing rules | domain tests; property tests on the scheduler (determinism, never regress, time zones); mutation checks | no | 3–4 |
| **T2** Packages and lookup | the package format and its builder from the chosen data; download (size and SHA-256, resume, an agreement first); the lookup store; the provider port, the router and the ACL (offline first, online allowed by the person); license and attribution carried | tests on a small fixture package; the same fixture through the ACL; a fake online provider swapped in (R-EXTERNAL-API); FF-ARCH-07 for the data | no | 4–6 |
| **T3** Vocabulary records | record kinds, commands (`SaveVocabulary`, `AddToCollection`, `RemoveFromCollection`, `RecordReview`, `CreateReviewTask`), events, class, sync merge (D12), export and restore, trash and purge; schema v22 and its upgrade test | integration tests on the real store; two-device sync run; GS-09 | no | 4–6 |
| **T4** Lookup in the UI (slice P07a ends here) | "Look up" on a selection in documents and PDFs; the sheet; Save with context; packages in Settings; attribution page | widget tests (fake provider); an app integration test over the real store | no | 3–4 |
| **T5** Vocabulary screens and review (slice P07b) | the Vocabulary destination; collections; free cards; the review session; the optional daily task | widget tests; a deterministic review run across a month on a fake clock | no | 4–6 |
| **T6** Translation (slice P07c) | the provider port and ACL; the router (device engines, the person's cloud AI key, **Google Cloud Translation**); the egress checkpoint and consent for every online provider; the person's key and order in Settings; the translate sheet naming the engine; history | integration tests with a scripted fake engine and a fake Google server (the wire: key in a header, never in the URL, nothing sent without consent); GS-33 | no | 4–6 |
| **T7** On the devices | the owner's Windows and Android: lookup while reading, offline, saving, review across days, translation with and without the cloud | the owner's check (a checklist, the agent first runs what a headless suite can) | **yes** | 1 |
| **T8** P07 exit gate | p07-exit-gate.md, ADRs, invariants, risks; the owner's review | all suites, CI | yes | 1 |

Order: S-10 → T1 → T2 → T3 → T4 → (device check of P07a) → T5 → (P07b) → T6 → T7 → T8. T1 does not need S-10 and can start at once.

## 6. Invariants and scenarios

- Enforced and tested in P07: LF-INV-DICT-001…004, LF-INV-VOCAB-001…004, POL-REVIEW-SCHED; the P06 invariants (LF-INV-AI-001…003, LF-INV-PRIV-001…003) for the translation and "explain" paths; LF-INV-SEC-001 (keys stay in secure storage).
- Golden scenarios: **GS-09** (saved vocabulary is not overwritten by a dictionary update).
- Proposed new:
  - **GS-32**: select a word in a PDF, look it up offline, save it with its sentence; review it on day 1, 3 and 8 on two devices (one offline); after a sync both show the same state and due date, in any time zone;
  - **GS-33**: translate a passage of a Confidential document: nothing goes to a cloud engine without the cloud on and a consent that lists what is sent; the local path works offline; the result is labelled and not stored as dictionary data.
- Proposed new invariant: **LF-INV-DICT-005**: a dictionary package's source, license and attribution are shown wherever its data is shown, and removing or replacing a package never changes a saved word.

## 7. Risks

- **R-DICT-LICENSE**: no source that passes ADR-0018 and D3. Mitigation: S-10 first; the provider port keeps the source swappable. Contingency: fewer languages, or an online provider (D4 (b)).
- **R-EXTERNAL-API**: offline first (D4) means a lookup does not depend on a service; online providers are optional, behind the ACL, each swappable (proved with a fake second provider), and their failures fall back to the next provider. Google Cloud Translation costs money and its terms and prices can change: the person's own key, token-style character counts shown and a monthly cap as for the AI (D10 of P06), proposed for T6.
- **R-PACKAGE-SIZE** (new): a package is large or slow to search on a phone. Mitigation: measured in S-10 and T2; downloaded, never bundled; indexed lookup, not loaded into memory.
- **R-TRANSLATION-QUALITY** (new): small local models translate Vietnamese badly. Mitigation: measured in S-10 on the owner's texts; the engine is named on every result; the cloud with the person's own key for what local cannot do.
- **R-SM2-FIT** (new): the simple scheduler suits some people badly. Mitigation: parameters in one place; the review log keeps everything, so a better algorithm (FSRS) can replay it.
- **R-SCOPE**: flashcards of images, mind maps, flowcharts and drawing stay outside P07.
- R-AI-LEAK and R-MODEL-LICENSE (P06) apply to translation and to any new model.