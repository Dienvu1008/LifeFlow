# ADR-0106: A license rule for data (rule 10 of ADR-0018)
- Status: **Proposed, waiting for the owner** (P07, S-10 stage 1, 2026-12-03)
- Date: 2026-12-03
- Deciders: the owner (a license policy); implementation
- Related: [ADR-0018](0018-dependency-license-policy.md) (code dependencies; rules 7–9 are the earlier amendments), [p07-plan.md](../roadmap/p07-plan.md) D3, [spike-results.md](../spikes/spike-results.md) S-10
## Context
ADR-0018 says which licenses a **code** dependency may have. Its rules 8 and 9 let in the libraries bundled in PDFium and the llama.cpp runtime. A model's weights were handled by reading each model's license (R-MODEL-LICENSE). P07 adds a third kind of thing: **data** the app shows, a dictionary. The best free English ↔ Vietnamese source, English Wiktionary, is CC BY-SA 4.0 and GFDL (share-alike). WordNet has its own permissive license, Open English WordNet is CC BY 4.0. The Free Vietnamese Dictionary Project is GPL with a non-commercial grant. None of that is covered by rules 1–9.
## Decision (proposed)
10. **Data licenses.** A dataset the app shows or searches (a dictionary package) may be used when:
    - its license is read at its source and recorded (ADR-0018 rule 4 applies: unknown means rejected);
    - it is **permissive**: public domain, CC0, CC BY, MIT, BSD, Apache-2.0, or WordNet's license, with the notice kept wherever the data is shown or copied; **or**
    - it is **share-alike** (CC BY-SA 4.0; for a dual license such as Wiktionary's, the CC BY-SA 4.0 option is the one chosen) **and** it is shipped only as a **separate downloaded package**, never inside the app's binary or its code; the app reads it and does not adapt it; the package we build from it (an adaptation) is itself published under the same license, with the changes stated; the attribution (authors or project, the license and a link) is in the app and in the source line of every lookup that uses it;
    - GPL, AGPL and non-commercial data are **not** used, and neither is data whose origin is only partly known (the Vietnamese Wiktionary's imported parts).
    Each package records its source, license, version and attribution in its manifest (LF-INV-DICT-002); FF-ARCH-07 is extended to check that every package in the list has them.
## Consequences
- English Wiktionary (CC BY-SA 4.0) and Open English WordNet (CC BY 4.0) can be used; the Free Vietnamese Dictionary Project and the Vietnamese Wiktionary cannot.
- The package must be hosted by LifeFlow (or another place the owner chooses) as a CC BY-SA download with its license text; that is a distribution, with the duties of the license.
- The app's own code and its other data stay under the owner's terms: share-alike is confined to the package, **if** the legal reading holds. The owner should have it read by someone qualified before a public release (the plan's R-DICT-LICENSE).
- If the owner prefers D3 (a), only permissive data: then Open English WordNet gives English definitions with no Vietnamese, and English ↔ Vietnamese lookup needs an online provider or a source the owner obtains with permission.