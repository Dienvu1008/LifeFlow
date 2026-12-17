# ADR-0149: The Sketch packages, and font assets under the OFL (rule 11 of ADR-0018) (S5-1)
- Status: Accepted (S5-1, 2026-12-16; the owner's choices on the S5-0 integration contract and the draft of this rule)
- Date: 2026-12-16
- Deciders: the owner; implementation
- Amends: [ADR-0018](0018-dependency-license-policy.md) (adds rule 11)
- Related: [ADR-0051](0051-dogfooding-pass-1.md) and [verified-sources.md](../research/verified-sources.md) VS-39 and VS-53 (the fonts), [ADR-0145](0145-mind-maps-in-documents.md) and [ADR-0146](0146-flowcharts-in-documents.md) (the same way of depending on the owner's packages); the Sketch repository's ADR-0017 (its font category) and its S5-0 integration contract
## Context
The owner develops a vector sketch engine and editor in his own repository (github.com/Dienvu1008/Sketch: `sketch_engine`, pure Dart; `sketch_flutter`, the editor). Sketches will become a kind of entry in Documents, with their content in an aggregate of their own (the S5-0 contract; later stages S5-2 to S5-5). This stage only brings the packages in; no user sees a change.
Two things needed a decision first:
- **The packages' licenses.** The code is Apache-2.0 (LICENSE in the repository and in each package, from commit `16d4f0b`). It is on rule 2's list.
- **A bundled font.** `sketch_flutter` declares Noto Sans 2.015 (four TTF files, about 1.75 MB) as a package font, so every app that depends on it ships those files. The license is the SIL Open Font License 1.1, which rule 2 does not list. LifeFlow already ships OFL fonts (Inter, Noto Sans, Be Vietnam Pro, 12 files), but only on the strength of a research note (VS-39). No rule of ADR-0018 covers them, and FF-ARCH-07 did not look at fonts.
## Decision
1. **The packages.**
   - `infrastructure` depends on `sketch_engine`; `ui` on `sketch_flutter` and `sketch_engine`. They are git dependencies pinned to the **full commit** `acf2472aa5c9c2fac473938d11906640878e1ce0`, with the same `ref` everywhere because `sketch_flutter` reaches the engine by relative path. Never a branch or a moving tag. No source is copied; there are no `dependency_overrides`.
   - `domain`, `foundation`, `time_kernel` and `application` do not depend on them. A port carries LifeFlow types and bytes, not Sketch types.
   - FF-ARCH-07's inventory lists both as Apache-2.0.
2. **Rule 11 of ADR-0018** (rule 10 is ADR-0106's):
   > 11. **SIL Open Font License 1.1: only for unmodified font files bundled as Flutter font assets, and only for the files listed in the license inventory by their SHA-256.** Each ships with its `OFL.txt`, declared as an asset next to the font and shown on the licenses page. The fonts are not sold on their own and not renamed or modified (a modified or subset font needs a new decision because of the OFL's Reserved Font Name and renaming terms). The name of a font's author or trademark owner is never used to suggest endorsement. OFL-1.1 is **not** accepted for code, data or any other asset, and is **not** added to rule 2. A font not listed needs its own row in the inventory, a verified-sources row and review.
3. **The files** (16, all unmodified upstream files; sources in VS-39 and VS-53, hashes in the license inventory):
   - LifeFlow's own, in `packages/ui/fonts/`: Inter, Noto Sans (2022) and Be Vietnam Pro at 400, 500, 600 and 700, with their `OFL.txt`.
   - Sketch's, in `sketch_flutter`: Noto Sans 2.015, Regular, Bold, Italic and BoldItalic, with `OFL.txt`. Noto Sans 2.015's copyright is "2022 The Noto Project Authors" and it declares no Reserved Font Name; none of LifeFlow's three fonts declares one in its copyright notice either. The name table says "Noto is a trademark of Google LLC": the app does not suggest endorsement.
   - Two Noto Sans builds are shipped on purpose. Sketch fixes one font so that text wraps the same on every device and in exports (its ADR-0017); using LifeFlow's build would save about 1.75 MB and give that up.
4. **Notices.** `ui` calls the package's `registerSketchFontLicenses()` once, beside the registration of its own three fonts, so the licenses page lists "Noto Sans (font, bundled by sketch_flutter)" with the text of the file that ships.
5. **FF-ARCH-07 checks fonts** (`ff_arch_07_licenses.dart`):
   - It reads every pubspec the app ships (the app's, each path package's, each git and hosted package's, at the locked commit or version) and finds the font files they declare.
   - It computes each file's SHA-256 (in pure Dart: the scan runs without packages) and fails if a font is not listed in the inventory as `font <sha256> <owner>:<asset> OFL-1.1`, is listed under another license, has no `OFL.txt` declared as an asset next to it, or is listed while no pubspec declares it any more.
   - `--fonts` prints the lines to add; a person reviews them.
   - The self-test checks SHA-256 against the NIST vectors, each failure, the pubspec and lock readers.
## Tests
- `tools/fitness/ff_arch_07_test.dart` (+11): the cases above.
- `infrastructure/sketch_engine_pin_test.dart` (3): an empty sketch is written as SKCH without image bytes and read back (the same bytes again); a damaged or cut file is refused; ui and infrastructure name the same full commit.
- `ui/sketch_integration_test.dart` (3): the four Noto Sans files and their `OFL.txt` ship with the package at the sizes of the pinned files; the licenses page lists the four fonts' notices; the editor builds and draws an empty sketch.
- **Builds (this machine, once, not in CI):** `flutter build windows --debug` and `flutter build apk --debug` of the app both succeed; the Windows bundle holds the four Noto Sans files at the sizes of the pinned files and the family `packages/sketch_flutter/Noto Sans` in its font manifest.
- **Mutations:** 11 on the font scan and the notices. 9 are killed at once; 1 is killed after a new test (a font line with no license); 1 was redundant code (a comment filter the pubspec reader did not need) and was removed. The scan's wiring in `main` is checked by hand: with one font line taken out of the inventory the real scan fails, and with it back it passes.
- **Baseline** (the suite on this branch): domain 200, application 22, infrastructure 890, ui 978, app 73; every FF-ARCH check OK (FF-ARCH-07 now reports 182 packages and 16 font files).
## Not yet
- Everything user-visible: the SketchDocument aggregate and schema (S5-2), images, the file sweep, backup and restore (S5-3), binary sync (S5-4), the device checks (S5-5). Until S5-4 a sketch is "This device only".
- The `supabase-db` job (database tests) has not run: it needs Docker and the Supabase CLI. It must pass before any stage that touches the database or sync.
- Windows and Android release builds in CI (ci.yml has none yet).
