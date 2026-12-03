# ADR-0106: A license rule for data (rule 10 of ADR-0018): permissive only
- Status: Accepted (owner decision, P07, 2026-12-03; replaces the first, share-alike draft of this ADR)
- Date: 2026-12-03
- Deciders: the owner
- Related: [ADR-0018](0018-dependency-license-policy.md) (code dependencies; rules 7–9 are the earlier amendments), [p07-plan.md](../roadmap/p07-plan.md) D3, [spike-results.md](../spikes/spike-results.md) S-10
## Context
ADR-0018 says which licenses a **code** dependency may have. P07 adds **data** the app shows: dictionary packages. The best free English ↔ Vietnamese source, English Wiktionary, is CC BY-SA 4.0 and GFDL (share-alike); the Free Vietnamese Dictionary Project is GPL with a non-commercial grant. The owner decided (2026-12-03) to use **permissive licenses only**, and to take no share-alike data, to remove the legal doubt about a closed-source app.
## Decision
10. **Data licenses: permissive only.** A dataset the app shows or searches may be used when:
    - its license is read at its **source** and recorded (ADR-0018 rule 4 applies: unknown means rejected);
    - it is public domain, CC0, CC BY, MIT, BSD, Apache-2.0, ISC, or a plain permissive notice license (Princeton WordNet's, CMUdict's), with its notice and the attribution it asks for kept in the app and in the source line of every lookup that uses it;
    - it is **not** share-alike (CC BY-SA, GFDL), copyleft (GPL, AGPL, LGPL), non-commercial (any NC), or no-derivatives; and not a merge in which any part is one of those;
    - a merged database (for example Cygnet, whose code is MIT but whose data merges many wordnets, each with its own license) is used **only through its permissive parts, each read and recorded**, never as a whole on the strength of the tool's license.
    Each package records its source, license, version and attribution in its manifest (LF-INV-DICT-002), and FF-ARCH-07 is extended to check that every package in the list has them.
## Consequences
- Usable: Open English WordNet (CC BY 4.0), Princeton WordNet (its notice license), Moby Thesaurus II (public domain, by the author's grant), CMUdict (its notice: use unrestricted), Tatoeba sentences (CC BY 2.0 FR as reported by the projects that reuse them; read at tatoeba.org before use).
- Not usable: English and Vietnamese Wiktionary data, Kaikki extracts, the Free Vietnamese Dictionary Project, and the parts of Cygnet and Open Multilingual Wordnet that are share-alike or non-commercial.
- **No permissive English ↔ Vietnamese dictionary has been found** (S-10). A Vietnamese meaning of an English word therefore comes from a **translation engine** (an offline Opus-MT model if it proves good enough, the local Qwen model, or Google Cloud Translation with the person's own key), shown as machine translation and never stored as dictionary data (LF-INV-DICT-003), plus **the person's own note**, which the saved word keeps. This is a product consequence of the decision, recorded in the P07 plan (D2, D3).
- The legal question of share-alike in a closed-source app does not arise.