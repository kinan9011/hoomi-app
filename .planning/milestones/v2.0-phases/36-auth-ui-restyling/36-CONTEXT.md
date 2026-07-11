# Phase 36: Auth UI Restyling — Context

**Gathered:** 2026-05-19
**Status:** Ready for planning
**Mode:** Smart discuss (all grey areas accepted)

<domain>
## Phase Boundary

**Goal:** All auth screens (login, register, 2FA, forgot password, blocked, paywall) pixel-match the prototype AuthFormShell v2 layout — HoomiMark logo, 28/w800 headings, FieldGroup-style input fields, OIDC 2-column grid, and PaywallScreen tier cards with rounded card + feature list + per-tier CTA.

**Requirements:** AUTHU-01, AUTHU-02, AUTHU-03, AUTHU-04

**Success Criteria:**
1. Login screen shows HoomiMark logo (top-left), "Welcome back" at 28/w800 left-aligned, subtitle, server URL + email + password fields with v2 FieldGroup styling, OIDC provider buttons in 2-col grid, AuthFormShell v2 layout
2. Register screen matches prototype field layout and HoomiMark header with v2 input field styling
3. 2FA, Forgot Password, and Blocked screens each use AuthFormShell v2 shell with updated heading and input styling
4. PaywallScreen tier cards display a rounded card, feature list with check icon rows, and per-tier CTA (FilledButton for recommended, OutlinedButton for others)

**Files in scope:**
- `lib/features/auth/ui/auth_form_shell.dart` — v2 restyle (logo, heading, padding)
- `lib/features/auth/ui/login_screen.dart` — FieldGroup input style, remember/forgot row, OIDC grid
- `lib/features/auth/ui/register_screen.dart` — FieldGroup input style, HoomiMark via shell
- `lib/features/auth/ui/two_factor_screen.dart` — shell update (auto via AuthFormShell)
- `lib/features/auth/ui/forgot_password_screen.dart` — shell update
- `lib/features/auth/ui/blocked_screen.dart` — shell update
- `lib/features/payments/ui/widgets/tier_card.dart` — restyle with HoomiColors tokens
- `lib/features/payments/ui/screens/paywall_screen.dart` — header restyle

</domain>

<decisions>
## Implementation Decisions

### AuthFormShell v2 Shell Structure
- **Logo:** Asset-based `HoomiMark` widget using `ColorFiltered` + `Image.asset('assets/hoomi-logo.png')` masked to accent color — matches prototype `mask: url(hoomi-logo.png)` approach
- **Heading:** Left-aligned, raw `TextStyle(fontSize:28, fontWeight:FontWeight.w800, letterSpacing:-0.8, color:colors.ink)` — prototype exact match
- **Padding:** `EdgeInsets.fromLTRB(22, 28, 22, 16)` — matches prototype `28px top, 22px sides, 16px bottom`
- **Wide screens (≥720px):** Keep existing `HoomiCard` wrapper with `ConstrainedBox(maxWidth:420)` — consistent with prior phases

### Input Field & Form Styling
- **Decoration:** `InputDecoration` with `filled:true`, `fillColor:colors.surfaceAlt`, `OutlineInputBorder(borderRadius:BorderRadius.circular(16), borderSide:BorderSide(color:colors.hairlineSoft))`
- **Label:** Stacked layout — `Text` label widget above `TextFormField` (uppercase 10.5/w700, `colors.inkMuted`); use `floatingLabelBehavior: FloatingLabelBehavior.never` with empty `labelText` to hide Material floating label
- **"Remember me" + "Forgot?":** Add directly to `login_screen.dart` only — shell stays generic
- **OIDC buttons:** `Row` with two `Expanded(OutlinedButton(...))` — matches `1fr 1fr` grid

### PaywallScreen Tier Cards
- **Approach:** Restyle existing `tier_card.dart` in-place — replace `colorScheme.*` calls with `HoomiColors` tokens (`surface`, `hairline`, `accent`, `accentSoft`, `ink`, `inkSoft`)
- **Feature list:** `Row(Icon check in accent color, Text in inkSoft)` per feature
- **CTA buttons:** `FilledButton` for recommended/highlighted tier, `OutlinedButton` for others
- **Paywall header:** Standalone HoomiMark + title/subtitle in `paywall_screen.dart` header — NOT wrapped in `AuthFormShell` (paywall has different layout with tier cards)

### Claude's Discretion
- HoomiMark asset path (`assets/hoomi-logo.png`) — verify or fall back to `Icons.home_rounded` with accent color if asset not found
- "Keep me signed in" checkbox — use `Checkbox` with `colors.accent` fill color
- Divider between form and OIDC: `Row([Expanded(Divider), Text("or continue with"), Expanded(Divider)])` pattern
- Which OIDC providers: Google + GitHub (from prototype, 2-col grid)

</decisions>

<code_context>
## Existing Code Insights

### Current AuthFormShell (v1)
- Centered layout: icon (56×56 primaryContainer rounded), centered title (displaySmall), centered subtitle (bodyLarge)
- Responsive: card on ≥720px, otherwise full-width scroll
- All auth screens already use `AuthFormShell(title:, subtitle:, child:)` — updating shell automatically propagates to all screens

### Auth Screen Patterns
- All screens: `ConsumerStatefulWidget` + `TextEditingController` + `GlobalKey<FormState>`
- `AuthErrorBanner` widget: shown conditionally on auth failure — keep as-is
- `authControllerProvider` watches authentication state (AuthStatus enum)
- Form validation: `TextFormField(validator:)` + `_formKey.currentState?.validate()`

### Design Token Access
- `HoomiColors colors = Theme.of(context).extension<HoomiColors>()!`
- Tokens: `colors.surfaceAlt`, `colors.hairlineSoft`, `colors.ink`, `colors.inkSoft`, `colors.inkMuted`, `colors.accent`, `colors.accentSoft`, `colors.accentInk`
- Spacing: `HoomiSpacing.sm/md/lg/xl` from `hoomi_spacing.dart`

### PaywallScreen
- Already has `tier_card.dart` widget in `lib/features/payments/ui/widgets/`
- Uses `colorScheme.*` tokens — needs migration to `HoomiColors`
- Responsive breakpoint logic already in place (compact/medium/expanded)

### Design Prototype Reference
- `docs/design/project/screens-auth.jsx` — full prototype source
- FieldGroup: `borderRadius:16, padding:'10px 14px', background:surfaceAlt, border:1px hairlineSoft`
- Label: `fontSize:10.5, fontWeight:700, textTransform:uppercase, letterSpacing:0.6, color:inkMuted`
- Value: `fontSize:15, color:ink, fontWeight:500`

</code_context>

<specifics>
## Specific Ideas

- Prototype "Connected" chip next to server field: `Chip(label:'Connected', backgroundColor:colors.success.withOpacity(0.15), labelStyle:TextStyle(color:colors.success))` — show when server is reachable
- "New here? Create an account" footer text at bottom of login form: inline `TextSpan` with `colors.accent` for the CTA part
- Pinput widget (already used in `two_factor_screen.dart`) — style pin boxes to match FieldGroup: `PinTheme(decoration:BoxDecoration(borderRadius:16, color:colors.surfaceAlt, border:Border.all(color:colors.hairlineSoft)))`

</specifics>

<deferred>
## Deferred Ideas

- Dark/light mode toggle on auth screens (out of scope — handled by AppearanceNotifier)
- Animated logo entrance on AuthFormShell load (Phase 40 polish)
- Biometric auth button (beyond current OIDC scope)

</deferred>
