# ADR-0163: Release builds, and what a sketch costs on the Note10+ (S5-5b)
- Status: Accepted (S5-5, 2026-12-19; the owner approved installing over the app on his phone, and measuring with `integration_test` under a separate package name)
- Date: 2026-12-19
- Deciders: the owner; implementation
- Related: [ADR-0149](0149-sketch-packages-and-font-assets.md) (release builds were not in CI), [ADR-0150](0150-sketches-in-documents.md), [ADR-0155](0155-sketch-export.md) (export limits, not measured), the Sketch packages' S4-4 bench on the same phone
## Context
Since S5-3f the app had been built for Android in debug mode only and never run on a phone from this machine. The S5-0 gate for S5-5 asks for release builds of both platforms, the device checks, and a performance budget on the Note10+. The owner turned on wireless debugging on his Note10+ (SM-N975F, Android 12, 1440 x 2980 at DPR 4).
## Decision
1. **Release builds in CI.** A new job, `release-builds`, runs `flutter build windows --release` on `windows-latest` and `flutter build apk --release` on `ubuntu-latest` (Temurin 21) on every push. The first run took 5 and 8 minutes, and both were green. The APK is still signed with the debug key (the template's default); a release key is for publishing, not part of this stage.
2. **Measuring beside the real app.**
   - `integration_test` (Flutter SDK) is a dev dependency of the app. With it come the SDK's own `flutter_driver`, `fuchsia_remote_debug_protocol`, `sync_http` and `webdriver`, in the lock file only; nothing ships in the app.
   - `apps/lifeflow_app/integration_test/sketch_perf_test.dart` measures on LifeFlow's real stores (encrypted, as on Android) and its real sketch page, and prints one line per measure.
   - A measuring build gets its own package (`app.lifeflow.lifeflow_app.perf`, its own data) when `LIFEFLOW_ANDROID_ID_SUFFIX=.perf` is set; unset, the build is the users' app. `tools/perf/run_sketch_perf.ps1` builds it (profile mode), checks the APK's package name before installing it, runs it, saves the results, and uninstalls it.
3. **The owner's phone.** The release APK was installed over his app with `adb install -r`, which keeps the data. It started cold in 2.27 s to the first frame, with nothing in the crash log and 167 MB of memory (PSS). The app's data was upgraded to schema v31. Before running the Windows release build on this PC, the profile data there was copied to `D:\Workspace\LifeFlow-audit\backups\20261219-before-s5-5b\windows`; the build ran and closed cleanly (exit 0).
## Measured (Note10+, profile build, two runs, `docs/testing/results/s5-5b-sketch-perf-note10plus-run{1,2}.jsonl`)
Drawings of handwriting: strokes of 40 samples, 2,000 (1.8 MB file) and 10,000 (9.0 MB). Times in ms (run 1 / run 2); memory is the process RSS.

| | 2,000 strokes | 10,000 strokes |
|---|---|---|
| Encode the file | 80 / 83 | 740 / 774 |
| Save (store: check, seal, write, revision) | 584 / 518 | 2,794 / 4,005 |
| Autosave of one more stroke (encode + save) | 737 / 653 | 3,331 / 3,416 |
| Read the file (open, decrypt) | 570 / 437 | 2,161 / 2,141 |
| Decode | 131 / 80 | 587 / 604 |
| Grid card | 82 / 86 | not drawn (above its 4 MB limit; the icon shows) |
| Open the page, to the canvas | 1,028 / 934 | 3,917 / 3,747 |
| Memory added by the open page | +142 / +151 MB | +347 / +343 MB |
| Pan at 100%: frame p50 / p90 / worst | 10.3–10.7 / 17.3–18.0 / 34–43 | 8.9–11.2 / 24.7–30.1 / 97–111 |
| Pan at "fit": frame p50 / p90 / worst | 10.3–11.3 / 17.8–18.8 / 30–31 | 13.9–16.7 / 24.0–27.0 / 87–105 |
| PNG 1x (about 4,000 px wide) | 1,908 / 2,044 | 3,775 / 3,678 |
| PNG 2x (about 8,000 px wide), memory at the end | 5,738 / 5,355; 620 MB | 9,005 / 9,074; 1,028 / 989 MB |

The phone shows 60 frames a second (16.7 ms a frame).
- **2,000 strokes is within budget.** The median pan frame is 10–11 ms; one frame in ten takes 17–19 ms. The page opens in about 1 s, and a save takes about 0.5–0.7 s.
- **10,000 strokes is usable but not smooth.** Panning ran at about 36 frames a second (108–110 frames in 3 s), with one frame in ten at 24–30 ms and the worst at about 0.1 s. The page draws through the Sketch package's own canvas; these frames were not compared with the package's own bench on this phone.
- **Saving a large sketch takes time the user may feel.** Encoding (0.75 s at 10,000) and the store's check that the file is a sketch (a full decode, 0.6 s) both run on the UI isolate, so an autosave of a 10,000-stroke drawing likely pauses the page for over a second. This was read from the code; the pause itself was not measured. Opening also decodes the file twice (once to find its images, once with them).
- **A 2x PNG of a large drawing needs about 1 GB.** It works on this phone (12 GB). A phone with less memory may close the app; the limits of ADR-0155 allow it.
## Proposed, not done (the owner decides)
- Move encoding, the store's check and the decode off the UI isolate (`compute`), and decode once when a page opens. That would remove the pause on save and shorten the open. A stage of its own, with before and after numbers from `run_sketch_perf.ps1`.
- A budget to hold from then on: at 2,000 strokes, open under 1.5 s, save under 1 s, pan p90 under 20 ms; at 10,000, open under 5 s and no pause on save.
## Tests and checks
- Full suite green, counts unchanged (the measuring test runs only on a device): infrastructure 983, ui 1062, app 73.
- FF-ARCH-07: `sync_http` 0.3.2 (BSD-3-Clause) and `webdriver` 3.2.0 (Apache-2.0) recorded in the license inventory (it lists every package of the app's lock file).
- `flutter analyze` of the app is clean with the measuring test.
- CI: the new release builds green on the first run.
- Device checks: rows 274 to 277.
