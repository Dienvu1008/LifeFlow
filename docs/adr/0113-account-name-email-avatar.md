# ADR-0113: The signed-in account's name, email and picture (AUTH3)
- Status: Accepted (AUTH3, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0023](0023-per-profile-stores-and-registry.md) (per-profile stores, the device registry), [ADR-0111](0111-sign-in-providers.md) (sign-in providers), [ADR-0112](0112-email-sign-up-and-password-reset.md) (email accounts), LF-INV-SEC-002 (no network on the read path)

## Context
After sign-in, the drawer header showed only the profile's own name and initials. A bound profile's name is empty, so it showed "?". The owner asked for the account's name, its **email under the name**, and the **picture from the account** (Gmail, GitHub, Facebook…), with the initials when there is none (2026-12-05).

Supabase passes on what each provider sends, in the user's metadata:
- Google, GitHub, Discord and Facebook send `full_name` or `name`, and `avatar_url` or `picture`;
- Microsoft sends a name and an email, but no picture;
- an email account's name is the one typed at sign-up (`full_name`, AUTH2).

## Decision
1. **What is kept.** For each bound profile, the device keeps the account's **name, email and picture** as they were at its **last sign-in**:
   - the name comes from `full_name`, then `name`, then GitHub's `user_name`, then `preferred_username`;
   - the email is the user's email, else the metadata's;
   - the picture comes from `avatar_url`, else `picture`, and only over https.
   
   Text is trimmed and kept to one line. A name is cut at 200 characters and an email at 320. Blank text counts as none.
2. **Where it is kept: the device registry, not the profile store.**
   - The registry is encrypted and holds one row per profile. Registry schema v3 adds `account_name`, `account_email` and `account_avatar`.
   - This is presentation from the provider, not the person's content, so it is never exported, restored or synced.
   - It goes away when the profile is deleted. A restored profile is a guest, and a guest view never shows an account's identity.
   - The registry's header now says it holds this personal data.
3. **When it is fetched.** Only at an interactive sign-in, on every path:
   - an empty guest;
   - "Move my data" or "New space";
   - an account returning to its profile, including after a sign-out.
   
   Reading the profile, or opening the drawer, never touches the network (LF-INV-SEC-002). A name or email changed at the provider shows after the next sign-in.
4. **The picture.**
   - It is downloaded once, at sign-in (`fetchAvatarOverHttps`): https only, with a 10-second timeout. The response must be 200 with an image content type, and at most 1 MB; reading stops past that.
   - The account service then checks the bytes' signature (PNG, JPEG, GIF or WebP, `isAvatarImage`). Anything else is no picture.
   - If the download fails (offline, refused), the picture from an earlier sign-in stays. If the provider has no https picture, the old one is removed.
   - The picture is drawn decoded at the size of the circle. If it does not decode, the initials show behind it.
   - The download goes to the provider's image host (for example googleusercontent.com or avatars.githubusercontent.com). It sends no user content, only the request itself.
5. **Shown.**
   - **Drawer header:** the picture or initials; the account's name (else the profile's name); the email; "Signed in with {provider}"; and the sync line. The screen-reader label includes the email.
   - **Rail button:** the picture or initials, with the name and email in its tooltip.
   - **Profiles list:** the account's name, "{email} · Signed in with {provider}", and the picture; a locked profile keeps its lock icon.

## Consequences
- A locked (signed-out) profile still shows its account's name and email in the chooser and the drawer of this device. This is the device that signed in, and it makes the profile easy to recognise.
- Microsoft accounts show initials, because Supabase passes no picture for them.
- A picture changed at the provider shows after the next sign-in, not before.
- The registry grows by one picture per bound profile: usually 5–100 KB, at most 1 MB.

## Tests
- `infrastructure/account_service_test.dart`, "account identity" (7 tests):
  - the identity is kept and shown;
  - an offline download keeps the old picture, and a non-image is none;
  - an http picture is not fetched, and the old one is cleared;
  - "New space" and a returning account get the identity;
  - blank text, a cut name, and a guest that never shows an identity;
  - a failed sign-in stores nothing;
  - the image signatures and the 1 MB limit.
- `infrastructure/profile_directory_test.dart`: a v2 registry upgrades to v3; set, keep the picture, clear. The v1 → v2 test now also starts from a v1 registry.
- `ui/account_identity_test.dart` (6 tests):
  - the header order (name, email, provider), with the email in the screen-reader label;
  - the picture at the circle's size, with the initials behind it;
  - the fallbacks when there is no account name or no email;
  - the rail's picture and tooltip;
  - `shownName`;
  - the profile list.
- `app/auth_providers_test.dart`:
  - the metadata fields and their order;
  - only https pictures;
  - the download against a local server: an image comes back; a page, a 404, and too large (declared or streamed) give nothing; plain http is refused outside tests.

Mutation results are in the commit. Real provider pictures are the owner's check (steps 37 to 41).
