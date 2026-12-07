# ADR-0111: Sign in with Google, Microsoft, Discord and Facebook (AUTH1)
- Status: Accepted (AUTH1, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0003](0003-backend-decision-deferred-to-spike.md) (Supabase Auth, spike S-03a), [ADR-0008](0008-guest-first-with-optional-account-binding.md) (guest first, optional binding), [ADR-0024](0024-sign-out-locks-the-account-profile.md) (sign-out), [ADR-0103](0103-app-language.md) (strings in 14 languages)

## Context
Sign-in offered GitHub and email with a password. The owner asked for Gmail, Discord and Facebook, and then Microsoft too (2026-12-05). The same request covers more, each in its own step and ADR:
- AUTH2: registering a new email account and resetting a forgotten password, both confirmed by a 6-digit code;
- AUTH3: the account's name, email and avatar in the drawer;
- AUTH4: paintings of Ninh Bình behind the drawer header.

Supabase Auth supports all four new providers through the same OAuth flow that GitHub already uses:
- the SDK owns PKCE;
- Windows receives the code on a loopback port (`DesktopLoopback`);
- Android receives it on the `lifeflow://callback` deep link.

## Decision
1. **Providers.** The sign-in dialog offers, in this order: **Google, Microsoft, GitHub, Discord, Facebook**. Below them comes email and password, as before.
   - The list is `oauthProviders` in `application`.
   - Each button reads "Continue with {provider}". The phrase is translated into the 14 languages (one message with a placeholder, which replaces "Continue with GitHub"). Brand names are not translated.
   - Each button has a Material icon. No brand artwork is bundled.
2. **One OAuth path for all providers** (`SupabaseAuthGateway`). `oauthTargetOf` maps our name to Supabase's:
   - Microsoft is `azure` and is asked for the `email` scope, because Supabase refuses an Azure account without an email;
   - the others need no extra scope.
   
   An unknown name fails as "Unsupported provider". The desktop and mobile flows are the GitHub ones with the provider as a parameter.
3. **The provider of a binding is the one the person just used.**
   - After an interactive sign-in, the session carries the requested provider.
   - A cached session reads Supabase's `app_metadata.provider`, mapped back by `accountProviderOf`: `azure` becomes `microsoft`, and anything unknown becomes `email`.
   - Profiles are still found by account id, never by provider. Supabase links sign-ins with the same verified email to one account, so signing in with Google after email/password opens the same profile.
4. **Persisted names.** `AccountProvider` gains `google`, `microsoft`, `discord` and `facebook`, appended after `email` and `github`. The stored strings of existing profiles do not change. The server stores no provider.
5. **The provider shows its own name** on the account card ("Signed in with Microsoft.") and in the drawer header. Both use one `providerLabel`.
6. **Setup is the owner's.** Each provider needs an OAuth app, with its client ID and secret in Supabase. No secret goes into the app or the repository. The steps are in [sign-in-providers-setup.md](../security/sign-in-providers-setup.md).

## Consequences
- **A button whose provider is not enabled in Supabase still shows.** It ends on Supabase's "provider is not enabled" page in the browser. All five should be set up before a release; hiding a button would be a small follow-up.
- **Some providers have their own conditions:**
  - Facebook needs public privacy-policy and data-deletion pages before its app can go Live;
  - a Microsoft client secret expires and must be renewed;
  - Google must be published (In production) for anyone outside the test users.
- **Microsoft returns no picture** through Supabase. In AUTH3 it falls back to initials, like email accounts.

## Tests
- `domain/workspace_rules_test.dart`: the persisted names and their order, read back by name, and `azure` refused.
- `infrastructure/account_service_test.dart`: Google binds in place; Microsoft, Discord and Facebook each get their own profile; the registry keeps each name.
- `ui/account_flow_test.dart`: the dialog offers the five providers in order, above email; each new provider is the one requested and the card names it; the labels and the drawer status.
- `app/auth_providers_test.dart`: every offered provider maps to Supabase (Microsoft as `azure` with `email`); Supabase names map back; unknown names become email.

Mutation results are in the commit. The flows against the real providers are the owner's checks (steps 24 to 29), after each provider is set up.
