# S5-5c: device checks of the sketches (rows 228 to 278 of [ux-device-check.md](ux-device-check.md))
The order to do them in, grouped by what each needs. Tell the agent the row number and what you saw; the agent writes it into the checklist. A row marked **auto** has also passed in the test suite; the check on the device is for how it feels and for what a headless test cannot reach.

**Before you start**
- The release build of `main` (S5-5b2, `043e556`) is on the phone and in `build\windows\x64\runner\Release\lifeflow_app.exe`.
- Back up first: Settings, Data, Export with the files, on each device.
- Sync is on for the same account on both devices (rows 256 onwards need two).
- The sync server has the migration `20261218000001_sync_files.sql` (applied on 19 Dec).

| Group | Needs | Rows | What to look for |
|---|---|---|---|
| 1. After the update | the phone, your data | 274, 275 | Nothing lost; Sync still works; both builds open and close |
| 2. Drawing | the phone, S Pen, a few minutes | 228, 229, 230, 231, 236, 237, 240, 241 | The touch and pen modes, the Samsung keyboard with accents (Vietnamese), saving, History, the card in the grid |
| 3. Photos | the phone's gallery and camera | 242, 243, 244, 246 | A photo is placed, resized and saved; the refusals say why |
| 4. Large sketches | the phone | 276, 277, 278, 249 | **Budget (ADR-0163):** pan stays smooth; no freeze while it saves; a 2x PNG of a big drawing is saved or says why |
| 5. Export and restore | the phone and the PC | 234, 245, 247, 248, 250, 251, 252, 253, 255 | The `.zip` and the PNG are saved where you choose and open; nothing is left behind |
| 6. Two devices | both, sync on | 256, 257, 258, 259, 260, 261, 264, 265 | The sketch, its photo and its older versions reach the other device; a conflict keeps both drawings; "Drawings on the server" is about right |
| 7. Links and search | both | 269, 270, 271, 272, 273 | A sketch takes links and a pin, is found by search and `[[`, and is never offered "Move to a space" |
| 8. Sync problems | both | 262, 266, 267, 263 | When the server does not take drawings, or the network drops, the notice says so and everything else still syncs; "Delete my data" clears the bucket |
| 9. Heavy, only if you want | the phone, a big `.zip` | 235, 239, 254 | A nearly full phone; a restore of 1 to 2 GB (note the time) |
| 10. Needs a month | both | 268 | Files of a sketch deleted for good leave the server after 30 days |

**Rows the build has changed since they were written** (updated in the checklist): 228, 231, 232, 233, 240 and 256 spoke of a sketch that stays on its device; since S5-4 it syncs and "This device only" shows only with sync off.

**What the agent can do for you during the checks:** read the phone's log while you try a row (`adb logcat`), take a screenshot, measure memory, and install a new build over the app (your data stays). The agent does not touch the app with taps while you are using the phone.
