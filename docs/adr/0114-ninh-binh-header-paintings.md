# ADR-0114: Paintings of Ninh Bình behind the navigation header (AUTH4)
- Status: Accepted (AUTH4, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0113](0113-account-name-email-avatar.md) (the header's name, email and picture), [ADR-0044](0044-navigation-drawer-on-phones.md) (the drawer), [ADR-0018](0018-dependency-license-policy.md) (licences)

## Context
The navigation drawer's header was a plain colour. The owner asked for peaceful paintings of Ninh Bình's landmarks behind it: Tràng An, Tam Cốc, Bái Đính pagoda and the old capital Hoa Lư. He wanted:
- a new painting at each start of the app;
- on Windows, the painting also at the top of the rail, but only when the rail is wide enough to show its labels.

The first sample was drawn entirely in code (flat layers of towers, mist, water). The owner did not recognise the places in it. He asked to start from real photos and turn them into paintings, so the landmarks keep their real shapes. He approved the second sample, made that way (2026-12-05).

## Decision
1. **Four photos from Wikimedia Commons.** Each licence allows use in a commercial app and asks only for credit (CC BY) or nothing (CC0):

   | Painting | Photo | Author | Licence |
   |---|---|---|---|
   | Tràng An | limestone cliffs, a sampan with its rower | Jakub Hałun | CC BY 4.0 |
   | Tam Cốc | the view from Hang Múa: a river through golden rice between the towers | Tuấn Mai | CC BY 2.0 |
   | Bái Đính | the tower, the halls and the mountains, from the air | Felix Nagel | CC BY 2.0 |
   | Hoa Lư | the gate of the old capital | lumoplank | CC0 1.0 |

   The Commons files and links are in `packages/ui/assets/paintings/SOURCES.md`.
2. **Turned into paintings by a filter.** The generator is `packages/ui/test/paint_photos_test.dart`, skipped in a normal run.
   - It crops each photo to 16:9 and makes it 960 × 540. The Tam Cốc crop leaves out a watermark in the corner. The Bái Đính crop is closer, so the tower shows.
   - It applies an **oil-paint filter**: inside a round brush, each pixel takes the mean colour of the most common brightness level. A second, smaller pass follows. Bái Đính uses a smaller brush to keep the tower.
   - Then it adds a little more colour, soft ink on the strongest edges, and a faint warm paper grain.
   - The result is saved as JPEG at quality 82: 85–135 KB each, about 420 KB in all, as assets of the `ui` package.
   - The filter keeps the places' shapes: the karst cliffs, the rice and river, the 13-tier tower, the gate's curved roofs.
3. **Credits.** CC BY asks for the author, the licence and a note that changes were made. `paintingCredits()` lists them, and the licenses page shows them as "Ninh Bình paintings (photos from Wikimedia Commons)" (Settings > Open-source licenses), registered by `ui` like its fonts. The paintings stay under their photos' licences.
4. **A new painting at each start.** `headerPaintingProvider` picks one of the four at random once per run. Tests override it: the UI fake has none unless a test sets one.
5. **Where the painting shows.**
   - **Drawer header (phones and narrow windows):** the painting covers the header, at least 172 px tall. A scrim darkens it towards the bottom. The name, email, provider and sync line are white with a soft shadow; the avatar keeps its own colours.
   - **Wide rail (Windows, the extended layout from 840 px, labels shown):** the same header, 240 px wide with rounded corners, replaces the round profile button. It keeps the `rail-profile` key and opens Profiles.
   - **Narrow rail (icons only):** the round button, as before.
   - The painting is painted with `Ink`, so a tap's ripple shows above it.
   - In the dark theme the painting is darkened by 25 %.
   - If the asset is missing, the header still works.
6. **Decorative.** The painting is not announced. The header's screen-reader label stays the profile's name, email and status.

## Consequences
- The app grows by about 420 KB.
- Changing or adding a painting means downloading the photo, running the generator, converting to JPEG, and updating `SOURCES.md` and the enum. The steps are in `SOURCES.md`.
- The Hoa Lư photo has a few visitors and two blue signs under the gate. The bottom of the header, where the scrim and the text are, covers most of them.
- The code-drawn first sample was dropped.

## Tests
`ui/paintings_test.dart` (11 tests):
- the files: JPEG, under 200 KB, listed in `SOURCES.md` with author, licence and link, and in the pubspec;
- the credits: each photo, author, licence and the change;
- the credits on the licenses page;
- the random choice reaches all four;
- the dark-theme dimming, and the asset's package;
- the drawer with a painting (the painting, the scrim, white text with a shadow, the least height, a transparent Material) and without one (as before);
- the wide rail (the painted header, its width, the tap opens Profiles);
- the narrow rail and the wide rail without a painting (the round button);
- the app passes its painting to the shell.

Mutation results are in the commit.
