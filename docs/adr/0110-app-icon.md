# ADR-0110: The app icon: the owner's artwork, the year, and the clock at the real time (UX3)
- Status: Accepted (UX3, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0018](0018-dependency-license-policy.md) (licenses; no new dependency here)

## Context
The app still had Flutter's default icon. The owner asked for the icon of his earlier project (`my_time_manager`, `res/ic_launcher.png`): a person pointing at a clock. He drew it himself, so it carries no attribution and needs no license-inventory row. He also asked for the year in the empty space below the clock and for the hands to follow the time.

The feasibility check found the following:
- **The Android launcher icon cannot be redrawn by an app.** The only way to change it at run time is to switch between `activity-alias` entries. The owner has seen that approach cause duplicate or missing icons, the app closing, and the app leaving the recents list, so he **excludes it**.
- **A home-screen widget can show the real time.** The system redraws `AnalogClock` and `TextClock` itself.
- **On Windows, a running app can replace its window icon** with `WM_SETICON`. That icon shows in the title bar, the taskbar and Alt+Tab. The exe, its shortcuts and the Start menu keep the icon compiled into the exe.

The owner chose steps 1 to 3:
1. static icons, with the year on Android;
2. a live window icon on Windows;
3. an Android widget.

On Android he wants one static icon per year. **The build checks the current year and uses that year's icon**, and he rebuilds and uploads to the store each year. The year is written with **four digits**.

## Decision
1. **The artwork.** `apps/lifeflow_app/assets/app_icon/clock_person.png` is the owner's 512 × 512 PNG with the hands removed. Inside a radius of 96 px around the clock centre, every pixel that is not blue was cleared. That keeps the fist and the centre dot. Its geometry was measured on the PNG and is kept in `IconArt`:
   - the clock centre is (348.5, 164.5) and the outer radius of the ring is 161.5;
   - the year goes in the empty box from (190, 336) to (507, 506);
   - the colours are orange `#FF7F27`, blue `#00A8F3` and the grey-blue hub `#35729A`.
2. **One drawing, in Dart** (`lib/app_icon/app_icon_art.dart`). `paintAppIcon` draws:
   - the artwork;
   - an orange minute hand 80 px long and an hour hand 56 px long, both 14 px wide with round ends. The hour hand moves with the minutes;
   - the orange hub with its grey-blue centre;
   - optionally the year, in blue.

   The **digits are drawn from lines and arcs, not from a font**, so they look the same everywhere and involve no font license. They are 88 px tall and centred under the clock. With a solid colour, everything is drawn in that one colour, which is what Android's monochrome layer needs.
3. **Static icons are generated and committed.** `test/app_icon/generate_app_icons_test.dart` is skipped in normal runs. Run it with `--dart-define=LIFEFLOW_WRITE_ICONS=true` to write the following, all with the hands at 10:10:
   - per year from 2026 to 2050, under `android/app/src/icons/<year>/res`:
     - the legacy `mipmap-*/ic_launcher.png` for Android 7, 48 to 192 px;
     - the adaptive foreground and monochrome `drawable-nodpi`, 432 px. The ink is scaled so the pixel farthest from the centre lies on the 66 dp safe circle of the 108 dp layer, so no launcher mask cuts it;
     - `play_store_512.png`, opaque and white, for the store listing;
   - `windows/runner/resources/app_icon.ico`, holding 9 PNG sizes from 16 to 256 px. **It has no year**, because the exe icon is not rebuilt each year and the running window shows the year;
   - the widget's copy of the artwork.

   `src/main/res` holds the shared parts:
   - `mipmap-anydpi-v26/ic_launcher.xml`, the adaptive icon on a white background, with the monochrome layer used for themed icons on Android 13 and later;
   - no launcher PNG of its own.
4. **The build picks the year** in `android/app/build.gradle.kts`:
   - It adds `src/icons/<year>/res` as a resource folder, where `<year>` is `Year.now()`, or `-Plifeflow.iconYear=<year>` when given.
   - A year without a set uses the newest set before it, so after 2050 the build keeps using 2050. A year before the first set uses the first set.
   - The build logs "LifeFlow launcher icon year: N".
   - `gradlew :app:printIconYear` prints the year it picked.

   There is no `activity-alias`.
5. **The Windows live icon.**
   - In Dart, `WindowIcon` (`lib/app_icon/window_icon.dart`, started from `main` on Windows) draws a small and a big icon: 16 and 32 px multiplied by the display scale. They show the current hour and minute and the year. It draws them at start and again at the start of every minute.
   - It sends them as PNG bytes on the channel `app.lifeflow/window_icon`, method `set`.
   - The runner (`flutter_window.cpp`) turns the bytes into `HICON`s with `CreateIconFromResourceEx`. It sets them with `WM_SETICON` (`ICON_SMALL` and `ICON_BIG`) and destroys the icons it set before. When the window closes, it destroys the last ones.
   - If anything fails (no artwork, no channel), the log says so and the static icon stays.
6. **The Android widget** (`ClockWidgetProvider`, `layout/clock_widget.xml`, 2 × 2 cells, not resizable):
   - a white rounded card, with the artwork without hands in a 110 dp square;
   - an `AnalogClock` laid over the clock, with the same hands as vector drawables;
   - a `TextClock` with the format "yyyy" in the year box, in bold blue.

   The system keeps the hands and the year current. The app runs no timer or service, and the widget has no periodic update (`updatePeriodMillis="0"`). A tap opens the app.

## Consequences
- **Each year the owner rebuilds** to ship that year's icon, as he planned. The sets run to 2050. A later year needs a new run of the generator after raising `lastIconYear`.
- **The committed sets take about 2.5 MB:** 25 years × 8 PNGs.
- **Small sizes have limits.** At 32 px and below the year is only a few pixels tall; it reads on the 48 px launcher icon and larger. In the adaptive icon the drawing uses about half of the layer, because the artwork is wide and must stay inside the safe circle on every mask.
- **Windows 11 can keep a pinned shortcut's icon** (the exe's static icon) on the taskbar instead of the window's icon. Alt+Tab and the title bar always show the live one.
- **The widget's year** uses the system font (TextClock), while the launcher icon uses the drawn digits.
- **On Android 7** (API 24 to 25) the launcher shows the legacy icon with a transparent background, as the old project did.

## Tests
`test/app_icon/app_icon_test.dart` has 14 tests:
- the hand angles and tips;
- every digit, the digit layout for 2026, 2031, 2050, 7 and 9999 (inside the box, centred, as large as the box allows), and refused input;
- rendering: the hands at 10:10 and at 3:00 (the hour hand is shorter), the year present or absent, the monochrome layer in one colour, scale, focus and background;
- the committed files: every year from 2026 to 2050 complete and at the right sizes, the years different from each other, no launcher PNG in `src/main/res`, the adaptive XML, the 9 PNG entries of the `.ico`, and the widget's artwork, hand lengths and positions matching `IconArt`;
- the live icon: the time to the next minute, the sizes for each display scale, and a redraw when the minute turns and none after stop.

Builds: `flutter build windows --release` and `flutter build apk --release --split-per-abi`. `aapt2` confirmed the adaptive layers, the widget and its receiver in the APK. The running exe was checked through `WM_GETICON`: its icon differs from the class icon and shows the time.

`printIconYear` gave 2026 with no property (the build year), 2026 for 2025, 2031 for 2031, and 2050 for 2051. Mutation results are in the commit.
