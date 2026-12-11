# ADR-0130: Colours for Saturday, Sunday and the Timeline's day headers (UX14)
- Status: Accepted (UX14, 2026-12-08; the owner's request and choices)
- Date: 2026-12-08
- Deciders: the owner; implementation
- Related: [ADR-0128](0128-device-time-and-open-sheets.md) (UX12), [ADR-0129](0129-item-cards.md) (UX13), [ADR-0018](0018-dependency-license-policy.md) (no new dependency)
## Context
The owner (2026-12-08) asked for a red (or a colour of one's own) for Saturday and Sunday in the Calendar and the Timeline's calendar. His choices:
- Saturday and Sunday can have their own colours or the same one, as each person sets it.
- The Timeline's day headers take the weekend colours too.
- The day headers had the colour of the items' text and did not stand out, so they get a colour setting of their own.
- A free colour picker, written in the app.
## Decision
1. **Three device settings** (part of the appearance, `DayColours`; keys `ui.colour.saturday`, `ui.colour.sunday`, `ui.colour.dayHeader`, an ARGB number or empty for none), in **Settings > Calendar > Colours**:
   - **Saturday** and **Sunday**, each its own. When one day's colour is chosen, it is the first ready colour in the other day's picker, so one colour for both is one tap.
   - **Day headers on the Timeline**.
   - None by default: the calendars and the headers look as before until a colour is chosen. "No colour" goes back to the theme's.
2. **Where they show**:
   - The Calendar: the month's weekday names and day numbers; the week and day views' headers; the year's mini months (weekday letters and day numbers). Days outside the month stay greyed out.
   - The Timeline's month calendar: weekday names and day numbers.
   - The Timeline's day headers: Saturday's and Sunday's colour on their days. Otherwise today keeps the theme's primary colour, and the other days take the day headers' colour.
   - A today circle keeps its colours.
3. **The colour picker** (`widgets/colour_picker.dart`):
   - a square of saturation (left to right) and brightness (top to bottom) for the hue chosen;
   - a bar of hues;
   - ten ready colours (red first), with the other day's colour before them when there is one;
   - the hex code (`#RRGGBB`, also `#RGB`), kept in step;
   - a sample of day names in the colour, on the screen's background, to judge how it reads;
   - No colour, Cancel, Use.
   It is touch- and mouse-friendly (tap or drag) and needs no new dependency.
4. **Strings**: 13 new messages in 14 languages.
## Consequences
- The colours are read at the app's root (`DayColoursScope`), so every calendar follows a change at once.
- A colour that is too light or too dark for the theme is the person's choice; the picker's sample shows how it reads first.
## Tests
- `ui/day_colours_test.dart` (11):
  - hex codes;
  - the picker: a ready colour, a hex code typed, the square and the hue bar, no colour and cancel, the other day's colour first;
  - Settings: Saturday chosen, Sunday the same from Saturday's, Saturday back to none;
  - the Calendar's month (Saturday's and Sunday's numbers and name, a weekday as before);
  - the Timeline's headers (weekend colours, the headers' colour, today's own);
  - the Timeline's month calendar;
  - none chosen, as before.
- `infrastructure/overview_test.dart`: the colours as a device setting, none, an unreadable one.
- `ui/navigation_flow_test.dart`: the measured-tasks setting is brought to the middle of the screen before it is tapped (Settings is longer).
Mutation results are in the commit.
