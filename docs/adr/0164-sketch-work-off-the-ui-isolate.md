# ADR-0164: A sketch's long work off the UI isolate (S5-5b2)
- Status: Accepted (S5-5, 2026-12-19; the owner approved this step before S5-5c and the budget of ADR-0163)
- Date: 2026-12-19
- Deciders: the owner; implementation
- Related: [ADR-0163](0163-release-builds-and-sketch-costs-on-device.md) (the measurements and the budget), [ADR-0154](0154-images-in-sketches.md), [ADR-0159](0159-sketch-file-sync.md)
## Context
On the Note10+, the work on a sketch's bytes ran on the UI isolate, so the page could not draw while it ran (ADR-0163). That work was: encoding the drawing, the store's check (a full decode), hashing, sealing with AES-GCM (pure Dart, about 4 MB a second there), opening, and decoding. With the page open, the longest time the UI was held during one autosave was 0.43–0.55 s at 2,000 strokes and 2.1–2.9 s at 10,000.
## Decision
1. **From 256 KB of bytes (`offUiBytes`), or 300 elements for an encode, the work runs on another isolate** (`Isolate.run`). Below that it stays where it is, because starting an isolate costs more than the work. The functions that cross take only bytes, keys and the drawing, never a store or a service:
   - infrastructure (`off_ui.dart`): the hash and AES-GCM sealing and opening used by the file store and by the sync's file sealing; the sketch service's check of a saved file (`sketchFileProblem`);
   - ui: decoding a sketch on open (`loadSketch`), encoding it on save (`planSketchSaveOffUi`), and decoding a card in the grid (`sketchThumbOffUi`).
2. **Leaving the page** no longer encodes there: the drawing is taken as shown, then encoded and saved after the page has gone. The rule that a save that would lose an image is not made without the person's yes is unchanged.
3. **Files are unchanged.** The bytes on disk and on the server are made the same way (format byte, nonce, cipher text, tag), so files kept before open after, and the other way round.
## Measured (Note10+, profile build; before is ADR-0163's code with the same measuring test)
Raw results: `docs/testing/results/s5-5b-sketch-perf-note10plus-{before,after}-s5-5b2-run*.jsonl`.

| | before (2 runs) | after (3 runs) |
|---|---|---|
| UI held during an autosave, 2,000 strokes | 425 / 549 ms | 50 / 34 / 28 ms |
| UI held during an autosave, 10,000 strokes | 2,095 / 2,851 ms | 117 / 124 / 179 ms |
| Open the page, 2,000 | 0.90 / 1.02 s | 1.43 / 1.40 / 0.99 s |
| Open the page, 10,000 | 3.8 / 5.2 s | 5.9 / 5.6 / 4.0 s |
| Save (wall time, in the background), 10,000 | 3.1 / 2.9 s | 4.9 / 4.5 / 4.8 s |
| Pan at 100%, 2,000: frame p90 | 13.7 / 15.5 ms | 14.5 / 15.7 ms |

- **The pause on save is gone at 2,000 strokes and down to about 0.1–0.2 s at 10,000.** What is left is sending the drawing to the other isolate (it is copied, element by element) and receiving the file.
- **A save now finishes about 1.5 s later at 10,000 strokes.** The work runs on a worker thread, likely with a lower priority than the UI thread (not checked). The save is in the background (the page goes on), so nobody waits on it. When the app leaves the front, the save still starts at once.
- **The open time is within the noise between runs.** The same code on the UI isolate (the test's own decode) varied by up to 1.5 times between runs, because the phone was in use and warm. At 10,000 strokes the page opened in under 5 s in one run of three after the change and one of two before.
- One frame of 1.7 s appeared at the start of the first pan of the 10,000-stroke drawing in two runs after the change, and in one run before it. This stage does not cause it. It may be the Sketch package's capture of the scene at the start of a gesture (its ADR-0011); that was not examined here.

Against the budget of ADR-0163:
- **2,000 strokes:** open under 1.5 s, save under 1 s, and pan p90 under 20 ms are all met. The save is 0.6–0.7 s in the runs where the phone was not busy.
- **10,000 strokes:** "no pause on save" is met to about 0.1–0.2 s. "Open under 5 s" is met only sometimes. Most of the open time is opening the file (AES-GCM in pure Dart, 2.2–2.9 s for 9 MB), which no isolate makes shorter. A faster cipher would need a native library, which is a new dependency and the owner's decision.
## Tests
- `infrastructure/off_ui_test.dart` (new, 5):
  - below the threshold the work runs here, and from it elsewhere (seen through a variable each isolate has its own copy of);
  - AES-GCM seals the same on both sides of the threshold, and another key, another aad, a changed byte or garbage give null;
  - the file store keeps and reads back a large file, sealed on disk, and a wrong key or a changed byte is unreadable;
  - the sync seals and opens a large file, and refuses a changed byte or the wrong file;
  - a large sketch is saved (its check on another isolate), and a large file of another sketch or a damaged one is refused.
- `ui/sketch_off_ui_test.dart` (new, 5): a large file decodes to the same drawing; a damaged one throws what the decoder throws here; many elements encode to the same file and plan; a large card is the same drawing.
- `ui/sketch_export_test.dart`: opening a sketch with a 3 MB image now runs on another isolate, which only the real event loop moves, so the test lets it.
- `apps/lifeflow_app/integration_test/sketch_perf_test.dart`: measures the UI held during a save (a timer ticking every 8 ms on the UI isolate; the longest gap).
- Full suite: infrastructure 988, ui 1067, app 73; FF-ARCH all OK.
- **Mutations:** 10, run one at a time, all killed. Not claimed: running a decode or an encode on the UI isolate instead of another gives the same result, so only the device measurement shows it.
## Not yet
- S5-5c: the device checks with the owner (rows 228 to 278).
