---
phase: 2
slug: networking-and-authentication
status: approved
shadcn_initialized: false
preset: none
created: 2026-05-09
reviewed_at: 2026-05-09T00:51:01+02:00
---

# Phase 2 - UI Design Contract

Visual and interaction contract for Phase 2: Networking and Authentication. Generated inline by `gsd-ui-phase`, verified against the `gsd-ui-checker` dimensions.

## Design System

| Property | Value |
|----------|-------|
| Tool | Flutter Material 3 theme extensions |
| Preset | not applicable |
| Component library | Flutter Material 3 plus Hoomi core widgets |
| Icon library | Flutter Material Icons |
| Font | Plus Jakarta Sans via `google_fonts`; fallback to system sans if unavailable |

Source decisions:
- Use the Phase 1 Terracotta Material 3 theme and Hoomi core widgets.
- Match the `screens-auth.jsx` visual language without copying social login controls.
- Auth screens are the only substantial user-facing screens in Phase 2.
- The post-login destination is a localized authenticated placeholder/profile summary with logout, not the Phase 3 navigation shell or dashboard.
- English and Arabic ARB strings are required for every new user-facing label, helper text, error, and status message.

## Phase UI Scope

Phase 2 must build:
- Login screen with server URL, connection status, email, password, password visibility toggle, keep-signed-in, forgot-password link, top-level backend error banner, register navigation, and loading state.
- Register screen with name, email, password, optional group token, field validation, loading state, error banner, and login navigation.
- 2FA verification screen with authenticator-code mode, recovery-code mode, loading state, backend error banner, and pending-token handling.
- Temporary authenticated placeholder/profile-summary screen with user name/email when available and a logout action.
- Session-check loading state while stored-token validation runs.

Phase 2 must not build:
- Social/OAuth/OIDC login buttons.
- Full GoRouter auth redirects, tab shell, dashboard, module drawer, or profile/settings screens.
- Self-host purchase gating for the server URL.
- Token-refresh UI.

## Layout Contract

Screen structure:
- Use `Scaffold` plus `SafeArea` on all auth screens.
- Use `SingleChildScrollView` for every form screen so keyboard and small desktop windows do not hide controls.
- Constrain form content to `maxWidth: 420` on tablet/desktop and center it horizontally.
- Mobile layout uses full-width form content with `HoomiSpacing.lg` page padding.
- Desktop layout may place the constrained form inside one `HoomiCard`, but mobile should remain a direct form surface, not a card inside a card.

Auth screen header:
- Top visual anchor is a compact Hoomi mark: use the official mark asset if added; otherwise use `Icons.home_rounded` inside a primary-container tile.
- Login heading: `Welcome back`.
- Login body: `Sign in to your Hoomi server. Your data stays where you host it.`
- Register heading: `Create your Hoomi account`.
- Register body: `Set up access to your home inventory server.`
- 2FA heading uses localized `Two-Factor Verification`.

Form field structure:
- Server, email, password, name, group token, recovery code, and 2FA code inputs use Material 3 form fields with outlined or filled styling from the theme.
- Field labels sit in the field label slot; do not invent custom uppercase micro-labels unless implemented as a reusable auth field component.
- Password field has a semantic icon button for show/hide password.
- Connection status sits beside or below the server field as a small status chip.

## Spacing Scale

Declared values (must be multiples of 4):

| Token | Value | Usage |
|-------|-------|-------|
| xs | 4px | Icon gaps, inline helper spacing, chip icon gaps |
| sm | 8px | Compact vertical gaps, checkbox-to-label gap, field helper gap |
| md | 16px | Default field gap, default card padding, banner padding |
| lg | 24px | Page padding, form section gap, dialog padding |
| xl | 32px | Header-to-form gap, desktop page padding |
| 2xl | 48px | Major screen section breaks |
| 3xl | 64px | Large empty/loading vertical inset |

Exceptions:
- Minimum touch target: 44px for icon-only controls and tappable text links.
- Primary form buttons use 52px height to match the auth reference and remain a valid fixed hit target.
- `pinput` boxes use 44px by 52px minimum boxes with `sm` or `md` gaps; do not use non-4px spacing.

Density contract:

| Preset | Padding Token | Gap Token | List Height |
|--------|---------------|-----------|-------------|
| compact | sm | sm | 56px |
| comfortable | md | md | 64px |
| cozy | lg | lg | 72px |

## Typography

Exactly two weights are allowed in Phase 2: regular 400 and semibold 600.

| Role | Size | Weight | Line Height |
|------|------|--------|-------------|
| Label | 14px | 600 | 1.43 |
| Body | 16px | 400 | 1.50 |
| Heading | 20px | 600 | 1.30 |
| Display | 28px | 600 | 1.20 |

Typography rules:
- Use `Theme.of(context).textTheme`; do not hardcode font sizes in auth widgets.
- Use Display only for the main screen heading.
- Use Heading for card titles, authenticated placeholder title, and error/empty headings.
- Use Body for helper text, field descriptions, and banner copy.
- Use Label for buttons, links, chips, and form labels.
- Letter spacing is 0 unless Material controls apply their default internally.
- Arabic uses the same role mapping and must respect RTL layout and text alignment.

## Color

| Role | Value | Usage |
|------|-------|-------|
| Dominant (60%) | `#FBFAF6` | App background and broad auth screen surface |
| Secondary (30%) | `#FFFFFF`, `#F3F1EC` | Form fields, cards, status chip backgrounds, temporary placeholder surface |
| Accent (10%) | `#B86B45` | Hoomi mark, primary auth buttons, active checkbox, focused field border, active 2FA mode, key link text |
| Destructive | `#C62828` | Session/sign-out danger treatment only if a destructive variant is needed |
| Success | `#2E7D32` | Connected status and successful session check |
| Warning | `#F9A825` | Insecure `http://` warning and degraded reachability |
| Info | `#1565C0` | Neutral pending/checking connection status if needed |

Accent reserved for:
- Primary auth actions: `Sign In to Hoomi`, `Create Account`, `Verify Login Code`.
- Hoomi mark foreground or tile accent.
- Active/focused form controls.
- Active keep-signed-in checkbox.
- Main navigation links between auth screens.

Do not use accent for every text button, every icon, or every border. Secondary and neutral controls use surface, outline, and on-surface tokens.

Status colors:
- Connected: success foreground on success container.
- Checking connection: info foreground on info container, or neutral foreground on surface variant.
- Not reachable: warning or danger depending on severity.
- Insecure HTTP URL: warning foreground with explicit warning copy.
- Backend/auth errors: danger/error container plus readable danger/error text.

## Visual Hierarchy

Login focal point:
- First focal point is the Hoomi mark plus `Welcome back`.
- Second focal point is the server connection field and status, because Phase 2 supports custom/self-host URLs.
- Third focal point is the primary `Sign In to Hoomi` button.

Register focal point:
- First focal point is the account creation heading.
- Second focal point is the name/email/password field group.
- Third focal point is the primary `Create Account` button.

2FA focal point:
- First focal point is the 6-digit code input when authenticator mode is active.
- Recovery-code mode makes the recovery-code text field the focal point and visually de-emphasizes the PIN boxes.
- The pending-token state should feel contained and calm; no dashboard preview or navigation shell appears behind it.

Temporary authenticated placeholder:
- First focal point is the user identity summary: name first, email second.
- Second focal point is a short setup-progress message.
- Third focal point is `Sign Out of Hoomi`.

Shape and surface:
- Default card radius: 8px.
- Form fields and banners use 8px radius.
- Dialogs and sheets use 16px maximum radius.
- Avoid decorative gradients, blobs, illustrations, nested cards, and marketing-style hero sections.

## Interaction Contract

Login:
- Server URL field defaults to `Env.defaultBaseUrl` unless a custom URL is saved.
- Server URL changes are validated as absolute `http://` or `https://` URLs before connection checks.
- `http://` is allowed for local/dev use and must show the insecure-connection warning.
- Connection status is based on a real unauthenticated `GET /api/v1/status` check.
- The connection check must have loading, connected, unreachable, and invalid-url states.
- Login submission validates server URL, email, and password before calling the repository.
- Failed login keeps server URL, email, password visibility preference, and keep-signed-in value intact.
- A backend error appears in a top-level banner above the first form field and field-level errors remain next to fields.
- Keep-signed-in controls token persistence exactly as locked in Phase 2 context.
- Forgot-password link may be visually present only if it has a clear disabled/not-yet-available state or implemented route; do not navigate to a missing screen.

Register:
- Name, email, and password are required.
- Group token is optional and must not block submission when empty.
- Registration failure preserves all entered fields except password only if security policy requires clearing it; otherwise preserve input for correction.
- Successful registration returns users to login or logs in only if the auth controller explicitly supports that behavior; the UI must show a localized success message if returning to login.

2FA:
- Authenticator mode uses `pinput` for a 6-digit code.
- Recovery-code mode uses a normal text field with paste support and a clear toggle back to authenticator-code mode.
- Failed verification keeps the user on the 2FA screen and preserves pending token until backend rejection/expiry.
- Successful verification immediately loads `/users/self`; authenticated UI appears only after profile load succeeds.
- App restart during pending 2FA requires the user to sign in again.

Temporary authenticated placeholder:
- Shows `LoadingView` during session check/profile load.
- Shows a concise profile summary when authenticated.
- Logout clears local token state, returns to login, and does not require confirmation because no remote data is deleted.

Accessibility:
- Every icon-only button has a semantic label.
- Status chips expose text labels, not color alone.
- Loading states include localized semantics labels.
- Form errors are readable by screen readers and visually adjacent to their fields.
- Tap targets are at least 44px.
- Arabic mirrors direction-sensitive alignment, field order, links, and icon placement where applicable.

## Copywriting Contract

All copy must be localized through ARB files. Existing generic common action keys must not be used as primary auth CTA labels.

| Element | Copy |
|---------|------|
| Login heading | Welcome back |
| Login body | Sign in to your Hoomi server. Your data stays where you host it. |
| Server label | Server URL |
| Server helper | Use your Hoomi cloud or self-hosted server URL. |
| Connection action | Check Server Connection |
| Connection checking | Checking server connection... |
| Connected status | Connected |
| Unreachable status | Server Not Reachable |
| Invalid URL error | Enter a valid server URL starting with http:// or https://. |
| Insecure HTTP warning | This server uses HTTP. Use it only for local or trusted development servers. |
| Email label | Email |
| Password label | Password |
| Show password label | Show Password |
| Hide password label | Hide Password |
| Keep-signed-in label | Keep me signed in |
| Forgot link | Reset Password |
| Primary login CTA | Sign In to Hoomi |
| Register link prompt | New to Hoomi? |
| Register link | Create Account |
| Login loading | Signing in... |
| Login backend error | Hoomi could not sign you in. Check your details and try again. |
| Register heading | Create your Hoomi account |
| Register body | Set up access to your home inventory server. |
| Name label | Name |
| Group token label | Group Token |
| Group token helper | Optional invitation token from your household. |
| Primary register CTA | Create Account |
| Register loading | Creating account... |
| Register success | Account created. Sign in to continue. |
| Register backend error | Hoomi could not create the account. Review the highlighted fields and try again. |
| Login link prompt | Already have an account? |
| Login link | Sign In Instead |
| 2FA title | Two-Factor Verification |
| 2FA subtitle | Enter the 6-digit code from your authenticator app. |
| 2FA code label | Authentication Code |
| Recovery toggle | Use Recovery Code |
| TOTP toggle | Use Authenticator Code |
| Recovery code label | Recovery Code |
| Primary 2FA CTA | Verify Login Code |
| 2FA loading | Verifying code... |
| 2FA backend error | Hoomi could not verify that code. Check it and try again. |
| Session loading | Checking your Hoomi session... |
| Authenticated heading | You are signed in |
| Authenticated body | Hoomi is connected. The app shell will be added in the next phase. |
| Logout action | Sign Out of Hoomi |
| Destructive confirmation | none - logout clears local session state only and does not delete server data |

Localization guidance:
- Add missing English and Arabic keys before rendering any new copy.
- Keep Arabic translations meaning-equivalent, not word-for-word if that harms clarity.
- Avoid generic one-word CTA labels; auth actions must use a specific verb plus noun.

## Component Contracts

| Component | Required States | Visual Contract |
|-----------|-----------------|-----------------|
| Auth form shell | login, register, 2FA, scroll overflow | SafeArea, centered max-width 420, `lg` page padding, no nested cards |
| Hoomi auth mark | asset present, asset absent | Official mark when available; otherwise home icon in primary-container tile |
| Server URL field | idle, invalid, checking, connected, unreachable, insecure HTTP | Field plus status chip/helper below or trailing; status text is visible |
| Auth text field | idle, focused, invalid, disabled | Material 3 field, 8px radius, label slot, field-level localized error |
| Password field | hidden, visible, invalid | Semantic visibility toggle, no layout shift when toggled |
| Error banner | auth error, validation summary, network/server error | Error container, danger icon optional, body text plus recovery path |
| Keep-signed-in row | checked, unchecked, disabled during submit | Checkbox uses accent only when active; label remains readable |
| Primary auth button | enabled, disabled, loading | 52px height, full width, spinner replaces leading icon only if label remains understandable |
| Auth navigation link | enabled, disabled/not implemented | Text button style; label includes destination noun |
| 2FA mode switch | authenticator, recovery code | Segmented/toggle control, active segment uses accent, inactive uses surface |
| Pinput code entry | empty, partial, filled, invalid, disabled | Six boxes, 44px min width, focused border uses accent, invalid border uses danger |
| Temporary profile summary | loading, authenticated, logout pending, error | Single surface/card at max-width 420, user identity first, logout second |

## Registry Safety

| Registry | Blocks Used | Safety Gate |
|----------|-------------|-------------|
| none | none | not required |

No shadcn or third-party component registry is used. Flutter widgets are implemented locally under `lib/core/widgets/` and `lib/features/auth/ui/`.

## Checker Sign-Off

- [x] Dimension 1 Copywriting: PASS
- [x] Dimension 2 Visuals: PASS
- [x] Dimension 3 Color: PASS
- [x] Dimension 4 Typography: PASS
- [x] Dimension 5 Spacing: PASS
- [x] Dimension 6 Registry Safety: PASS

**Approval:** approved 2026-05-09
