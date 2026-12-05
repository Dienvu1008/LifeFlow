# Setting up the sign-in providers (owner)
LifeFlow signs in through Supabase Auth ([ADR-0111](../adr/0111-sign-in-providers.md)). For each provider, the app only names it; Supabase talks to the provider. Each provider therefore needs an OAuth app on the provider's side, with its client ID and secret entered in Supabase. **No secret goes into the app or the repository.**

A provider that is not set up still shows its button. Tapping it then ends in an error page from Supabase ("provider is not enabled"). Set up every provider before a release, or tell the agent which buttons to hide.

## Common to every provider
1. **The callback URL** each provider must allow is the project's own:
   `https://<project-ref>.supabase.co/auth/v1/callback`.
   You can copy it from Supabase > Authentication > Sign In / Providers, inside any provider's panel.
2. **The app's redirect URLs.** In Supabase > Authentication > URL Configuration > Redirect URLs, these must be listed. They are already there for GitHub, so check them once:
   - `lifeflow://callback` (Android);
   - `http://127.0.0.1:*/callback` (Windows: a loopback on a port chosen at each sign-in).
3. **The client ID and secret** go into the provider's panel in Supabase, with "Enabled" switched on. Never paste them into a chat, a commit or the app.
4. **One account per email.** Supabase links sign-ins that share a verified email to the same account, so Google and email/password with the same address open the same LifeFlow profile.

## Google (Gmail)
1. Go to [Google Cloud Console](https://console.cloud.google.com/), create or choose a project, and open **Google Auth Platform**.
2. **Branding:** set the app name "LifeFlow", a support email, and optionally the logo. A logo makes Google review the branding.
3. **Audience:** choose External, then **Publish app** (In production). While it is "Testing", only the test users you list can sign in.
4. **Data access:** the default scopes are `openid`, `email` and `profile`. They are not sensitive, so Google needs no app verification for them.
5. **Clients > Create client:** type **Web application**. Under Authorized redirect URIs, add the Supabase callback URL.
6. Copy the client ID and secret into Supabase > Providers > **Google**, and enable it.

## Microsoft (Outlook, Hotmail, work and school accounts)
These steps follow [Supabase: Sign in with Azure](https://supabase.com/docs/guides/auth/social-login/auth-azure).
1. Go to [Azure portal](https://portal.azure.com/), then **Microsoft Entra ID > App registrations > New registration**.
2. **Supported account types:** "Accounts in any organizational directory and personal Microsoft accounts", so both personal and work accounts can sign in.
3. **Redirect URI:** platform **Web**, set to the Supabase callback URL.
4. **Certificates & secrets > New client secret.** Copy the **Value**, not the Secret ID. **Note the expiry date** in your calendar: when the secret expires, Microsoft sign-in stops until you make a new one.
5. Recommended by Supabase: in **Manifest**, add the optional claims `xms_edov` and `email` (idToken), and `xms_edov` (accessToken). This lets Supabase tell whether Microsoft verified the email.
6. In Supabase > Providers > **Azure**, enter the Application (client) ID and the secret value. Leave the Azure Tenant URL empty (the "common" tenant) and enable it.
7. The app asks Microsoft for the `email` scope itself, because Supabase refuses a Microsoft account without an email.

## Discord
1. Go to [Discord Developer Portal](https://discord.com/developers/applications) > **New Application**, named "LifeFlow".
2. **OAuth2 > Redirects:** add the Supabase callback URL and save.
3. Copy the **Client ID**. Use **Reset Secret** and copy the client secret.
4. In Supabase > Providers > **Discord**, enter both and enable it.

## Facebook
1. Go to [Meta for Developers](https://developers.facebook.com/apps/) > **Create app**. Choose the use case for Facebook Login: authenticate users and request their data.
2. **Use cases > Facebook Login > Customize:** add the **email** permission next to public_profile.
3. **Facebook Login > Settings > Valid OAuth Redirect URIs:** add the Supabase callback URL.
4. **App settings > Basic:** copy the App ID and App Secret. Fill in the **Privacy Policy URL**, the **User data deletion** instructions URL and the category. These pages must be public; Meta asks for them before the app goes Live.
5. **Publish** the app (Live). In Development mode, only people with a role on the app can sign in.
6. In Supabase > Providers > **Facebook**, enter the App ID and secret, and enable it.

## GitHub (already set up, spike S-03a)
GitHub > Settings > Developer settings > OAuth Apps. The callback is the Supabase callback URL, and the client ID and secret are in Supabase > Providers > GitHub.

## Checking a provider
Sign in on Windows and on Android with each button (checklist [ux-device-check.md](../testing/ux-device-check.md), steps 24 to 29). If the browser shows an error from the provider, its message names what is missing: most often the redirect URI, or an app still in testing or development mode.
