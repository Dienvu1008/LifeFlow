# ADR-0112: Create an email account and reset a forgotten password with a 6-digit code (AUTH2)
- Status: Accepted (AUTH2, 2026-12-05; the owner's request and choices)
- Date: 2026-12-05
- Deciders: the owner; implementation
- Related: [ADR-0008](0008-guest-first-with-optional-account-binding.md) (guest first, optional binding), [ADR-0111](0111-sign-in-providers.md) (sign-in providers), [ADR-0103](0103-app-language.md) (14 languages)

## Context
Email sign-in needed an account made somewhere else, and a forgotten password had no way back. The owner asked for both (2026-12-05).

Supabase can confirm an email with a link or with a code. On Windows a link opens the browser, and nothing brings the person back to the app: the loopback that OAuth uses only lives during a sign-in. A **6-digit code typed into the app** works the same on Windows and Android, and the owner chose it.

The hosted project's built-in mail sender has two limits ([Supabase: custom SMTP](https://supabase.com/docs/guides/auth/auth-smtp)):
- it sends about 2 emails an hour;
- it only sends to members of the project's team.

## Decision
1. **Create an account.** "Create an account" in the sign-in dialog asks for:
   - a name (optional; Supabase keeps it as `full_name` and `name`, for AUTH3);
   - the email;
   - a password of at least 8 characters, typed twice.
   
   The app checks all of these before anything is sent. Supabase then emails a code, and the next dialog asks for it.
   - The right code signs in and binds like any sign-in: an empty guest at once, a guest with data after the move-or-new choice (ADR-0008).
   - A wrong or expired code stays in the dialog with a message. "Send a new code" asks for another one.
   - A project that confirms nothing (the local test stack) answers at once with a session. The app then signs in with the new password, so the binding takes the usual path.
2. **Forgot password.** "Forgot password?" carries over the email already typed and sends a reset code. The next dialog asks for the code and the new password (typed twice). Supabase verifies the code, the new password is set, and the person is signed in.
   - If setting the password fails after the code was accepted, the session is ended at once, so no half-finished sign-in remains.
3. **Accounts stay private.** For an email that already has an account, Supabase answers a sign-up the same way as for a new one. For an email without an account, it answers a reset request the same way as for an existing one. The dialogs say so ("If this email already has an account, no code comes…").
4. **Checks before the provider.**
   - The account service refuses an implausible email (`isPlausibleEmail`), a password under `minPasswordLength` (8), and a code that is not 6 digits. None of these reach Supabase.
   - The email and code are trimmed before sending; passwords are passed unchanged.
   - Codes and passwords never appear in a request's text.
5. **Errors by Supabase error code** (`authFailureOf`):

   | Supabase code | App failure |
   |---|---|
   | `otp_expired` | wrong code |
   | the rate limits, or HTTP 429 | too many requests |
   | `weak_password`, `same_password` | weak password |
   | `user_already_exists`, `email_exists` | account exists |
   | `email_address_invalid` | invalid email |

   A bare HTTP 400 still means "wrong email or password", but only for a password sign-in. The dialogs translate these failures into the 14 languages; other errors show the provider's message.
6. **Email templates with the code.** `supabase/templates/confirmation.html` and `recovery.html` show `{{ .Token }}` in English and Vietnamese, with no link. `supabase/config.toml` uses them in the local stack. The owner pastes the same templates into the hosted project.
7. **Owner setup** (in [sign-in-providers-setup.md](../security/sign-in-providers-setup.md)):
   - Confirm email: on;
   - minimum password length: 8;
   - email OTP length: 6;
   - the two templates;
   - **a custom SMTP sender**. Without it, no one outside the team receives a code.

## Consequences
- **No email account can be made or reset** for people outside the team until the hosted project has a custom SMTP sender.
- **A used code cannot be used again.** Supabase limits how many codes can be tried per IP address (the local stack allows 30 in 5 minutes; the hosted project has its own setting under Rate Limits).
- **A new account that is never confirmed stays unconfirmed in Supabase.** Signing in with it says to confirm the email first. Sending a new code, from the create-account flow again, fixes it.
- The 30 new messages are in 14 languages. The older sign-in messages (the snackbars) are still English, as before.

## Tests
- `infrastructure/account_service_test.dart` (8 tests):
  - input checked before the provider;
  - trimming, and a blank name treated as no name;
  - the no-confirmation answer;
  - refusals keep their kind;
  - codes for both purposes;
  - a code that binds, and a wrong one that does not;
  - 6 digits and the password length checked first;
  - nothing sent when sign-in is not configured;
  - no secret in a request's text.
- `ui/email_account_flow_test.dart` (10 tests):
  - the dialog's two new buttons;
  - creating an account with a wrong and then a right code;
  - digits only in the code field;
  - sending a new code;
  - validation;
  - a translated refusal;
  - a project that confirms nothing;
  - the whole reset flow, with the email carried over;
  - a bad email refused;
  - cancelling.
- `app/auth_providers_test.dart`: the error-code mapping.
- `infrastructure/auth_email_code_e2e_test.dart` (CI, local Supabase with Mailpit and the project's templates):
  - the reset email carries the code in the template;
  - a wrong code is refused as `otp_expired`;
  - the right code signs in, and the new password replaces the old;
  - a used code is refused;
  - an unknown email gets the same answer and no email.

Mutation results are in the commit.
