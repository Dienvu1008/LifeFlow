# ADR-0107: The vocabulary model and the review schedule (P07 T1)
- Status: Accepted (P07 T1, 2026-12-03; the owner's D7, D8, D9, D12 of [p07-plan.md](../roadmap/p07-plan.md))
- Date: 2026-12-03
- Deciders: the owner; implementation
- Related: [vocabulary-learning.md](../domains/vocabulary-learning.md), [dictionary-translation.md](../domains/dictionary-translation.md), [ADR-0010](0010-time-model.md) (LocalDate), [ADR-0016](0016-data-classification-and-egress-policy.md), [ADR-0080](0080-ai-egress-and-approvals.md) (the egress rule reused), [ADR-0106](0106-data-license-rule.md)
## Context
P07 needs, before any storage or screen, the pure rules: what a language is, what a dictionary entry and a translation are, what a saved word keeps, how the review schedule moves, how two devices that reviewed offline agree, and what a lookup may send. They are in `foundation` and `domain`, with no clock, no database and no Flutter (FF-ARCH-01).
## Decision
1. **Language primitives (`foundation`).** `LanguageCode` is the lower-case primary subtag (`en`, `vi`, `fil`); a region or script is dropped (`en-US` is `en`). `LanguagePair` is two different languages with a key `en>vi`. A package, a provider and a setting are keyed by a pair.
2. **An entry and a translation are two models.** `LexicalEntry` always has a `LexicalSource` (name, license, attribution, kind, version, url) and at least one sense, and cannot be made from a machine source: a machine's text is a `TranslationResult` (provider, site, never authoritative). There is no conversion from one to the other (LF-INV-DICT-002, 003).
3. **A saved word owns its data.** `SavedVocabulary` holds its text, language, the sentence it was read in and that sentence's class, the person's `meaning` and `note`, its collections, and an optional `LexicalSnapshot` (the entry's reference, the sense the person chose, its source) so that it reads without the package. Nothing in the model takes a `LexicalEntry` to change a saved word (LF-INV-VOCAB-001, 002).
4. **Class (D7).** `vocabularyClassOf`: Personal when typed by hand or read in Personal or Public text; Confidential or Restricted as the sentence's source is. A Restricted source's sentence is not kept (`captureContextAllowed`).
5. **The review schedule (D8, LF-INV-VOCAB-003): a documented SM-2 variant over integers.** Ease in thousandths (start 2.500, 1.300 to 3.500), intervals in days (1 to 3650), no floating point, no clock:
   - new card: due the day it was saved;
   - *again*: repetitions 0, a lapse if it had any, ease −0.200, due the next day;
   - *hard*: ease −0.150, interval ×1.2 and at least a day more;
   - *good*: 1 day, then 3 days, then interval × ease and at least a day more;
   - *easy*: ease +0.150, 3 days, then 6 days, then interval × ease × 1.3 and at least a day more;
   - the interval counts from the day of the review, not from the old due date; rounding is half up.
6. **The state is derived from the log (D12).** A `ReviewRecord` is an id, a day and an answer. `stateFromLog` reads the log in order (day, then id) from the day the card was saved. `mergeReviewLogs` is the union by id (the same review seen on two devices is one record; the same id with different content keeps the smaller (day, answer)). Merging is commutative, associative and idempotent, so devices that reviewed offline have the same state after they exchange logs, and no review is lost. Two reviews of one day are both read.
7. **What a lookup may send (LF-INV-DICT-004).** `lookupEgressOf` is the assistant's matrix (`aiEgressOf`) applied to the class of the text being looked up or translated, with the request "about that text by its nature": on the device Confidential goes and Restricted needs consent; online, a provider that is off gets nothing, Personal goes, Confidential needs consent for the request, Restricted never.
## Consequences
- The schedule can be replaced (FSRS, for example) by another pure function over the same log; the log keeps every answer.
- A card's progress is never stored as a number to overwrite: it is recomputed, which costs a fold over its log (a few hundred records at most).
- A review made on a device with a wrong date is still read, in the order of the dates it carries; the person can see the date of each review.
- `TtsPort`, the selection and the package formats are not here; they come with T2 and T4.
## Tests
Worked examples of every answer; property runs of 200–300 random histories (due after the review, ease and interval in range, counts that add up, order independence, merge laws, two devices agree); the class and egress tables; the entry and translation refusals. 42 mutations were run one at a time (see the commit).