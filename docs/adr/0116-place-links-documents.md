# ADR-0116: A place with a map point, web links, and documents on task and event pages (UX5)
- Status: Accepted (UX5, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0115](0115-item-complete-box-path-and-colour.md) (UX4), [ADR-0072](0072-encrypted-attachments.md) (attachments), [ADR-0071](0071-document-links-and-search.md) (document links), [ADR-0023](0023-per-profile-stores-and-registry.md) (per-profile stores), [ADR-0018](0018-dependency-license-policy.md) (licences), the plan [ux4-ux9-plan.md](../roadmap/ux4-ux9-plan.md)

## Context
The owner (2026-12-05), point 1 of the UX request:
- an event's or a task's location should carry coordinates, and a tap should show the map;
- it should carry details beyond what the map shows, for example the map shows building A and the person adds "gate B" or "floor 10, room 1016";
- an item should hold several https links;
- documents could not be chosen from the task or event page.

The owner's answers: paste a map link or coordinates; the map opens outside the app (no map inside the app for now). Files and media are UX7; they will not be synced.

Before UX5 an event had a `location` text and a task had no place. Documents were linked to items only from the document's page.

## Decision
1. **The place** (`application/places.dart`, `PlaceInput`): a name (at most 200 characters), details (at most 500, several lines) and optionally coordinates (WGS 84, 6 decimals).
   - **Stored as one JSON value** in a new `place` column on tasks and events: `{name, detail, lat, lng}`. Sync merges field by field, so separate columns could pair one device's name with another device's coordinates. One value keeps them together.
   - An event keeps its `location` column, written with the place's name in the same command, so older readers of `location` (search, export, the calendar) keep working.
2. **The map point is typed or pasted** (`parseCoordinates`):
   - two numbers ("21.0285, 105.8542", "21.0285 N, 105.8542 E");
   - a `geo:` link;
   - a Google Maps link (its pin `!3d…!4d…` before the view's centre `@…`), Apple Maps or OpenStreetMap.
   - Text that gives no point is said under the field, and Save waits.
3. **Short map links** (`maps.app.goo.gl`, `goo.gl/maps`) hide the point behind redirects.
   - The app reads one **only when the person taps "Read this short link"**; nothing is sent before.
   - `resolveShortMapLink` (`apps/lifeflow_app/lib/maps/short_link.dart`) follows redirects itself, without reading any page: https only, a fixed list of Google map hosts, at most 5 hops, 10 s timeouts. Anything else gives "This short link could not be read…", which tells the person to open it in the browser and copy the full address.
   - The UI gets the reader through `shortLinkResolverProvider`. It is null by default (no button), and the app provides it.
4. **The map opens outside the app**: `https://www.google.com/maps/search/?api=1&query=lat,lng`, or the name searched when there are no coordinates. On a phone this opens the map app; on a computer, the browser.
5. **Web links** (`LinkInput`, a new `links` JSON column `[{url, title}]` on tasks and events):
   - at most 20, each at most 2048 characters, titles at most 200;
   - **only http and https** (no `javascript:`, `file:`, …); a bare host gets `https://`; an address with user info ("https://bank@evil.example") is refused, because it can hide the real host;
   - opened outside the app with `url_launcher` (BSD-3, already in the app), through `linkOpenerProvider`.
6. **Reading is lenient, writing is checked.** A damaged stored value reads as no place, and links that are not valid are dropped. Writes are checked in the command handlers (`DomainRejection`) and the services (`validationFailed`). Imported and pulled rows are capped (`maxStoredPlaceLength` 4000).
7. **The pages.**
   - Task page: Notes, then **Location** (a tile; a tap opens the place dialog; a button opens the map), Plan, …, Subtasks, **Links**, **Documents** (link a document, remove a link).
   - Event editor: the place fields inline (the name field is the old location field), "Open in map", Links, and Documents for a saved event.
   - Timeline and Calendar items show "name · details" under the title, and their menu has "Open in map".
8. **One time of a repeating event renamed** keeps the place's name only for that time (no coordinates). Per-time places are UX8.
9. **Purge** blanks `place` and `links` with the rest of the item.
10. **Store version 22** (`currentSchemaVersion`, `recordSchemaVersion`). The upgrade adds the four columns. An export from an older version is read with no places or links. A device on an older build says "update needed" for rows from this one. The server keeps sealed blobs only, so it needs no change.
11. **Strings:** 24 new messages in 14 languages.

## Consequences
- The person pastes links; there is no map inside the app to pick a point.
- Reading a short link sends that link to Google, only on a tap.
- Older builds must be updated before they sync with this one.
- Files and media on items are UX7; they will stay on the device.

## Tests
- `application/places_test.dart` (12): the parse forms and their order, `normalizeLink` (schemes, user info, length), limits, the map address, lenient reading.
- `infrastructure/place_links_test.dart` (13): tasks and events store, read and clear place and links; refusals by the services and the handler; a damaged value reads as none; purge; a renamed time has the name only; an export keeps them, one of schema 21 reads with none, an oversized one is refused; a merge keeps one whole place; a pulled record of schema 21. The upgrade from 21 is in `profile_directory_test.dart`.
- `ui/place_links_flow_test.dart` (13): the place dialog (pasted link, two numbers, text with no point, the short link read only on a tap, a failed read, remove, a name alone); links (refused `javascript:`, https added, open, change, remove, a link that cannot open); documents link and unlink; the event editor; the Timeline and Calendar lines and menus.
- `app/short_link_test.dart` (5): one redirect, a chain, a consent page, another site or http or a loop refused, offline.

Mutation results are in the commit.
