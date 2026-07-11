# Phase 36: Auth UI Restyling — Research

**Researched:** 2026-05-19
**Domain:** Flutter UI — AuthFormShell v2, FieldGroup inputs, HoomiMark widget, OIDC grid, PaywallScreen tier cards
**Confidence:** HIGH (all findings from direct codebase inspection + prototype source)

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **Logo:** `ColorFiltered` + `Image.asset('assets/hoomi-logo.png')` masked to accent color; fall back to `Icons.home_rounded` with accent color if asset absent
- **Heading:** Left-aligned, raw `TextStyle(fontSize:28, fontWeight:FontWeight.w800, letterSpacing:-0.8, color:colors.ink)`
- **Padding:** `EdgeInsets.fromLTRB(22, 28, 22, 16)`
- **Wide screens (≥720px):** Keep `HoomiCard` wrapper with `ConstrainedBox(maxWidth:420)`
- **Input decoration:** `filled:true`, `fillColor:colors.surfaceAlt`, `OutlineInputBorder(borderRadius:BorderRadius.circular(16), borderSide:BorderSide(color:colors.hairlineSoft))`
- **Label:** Stacked `Text` above `TextFormField` (10.5/w700 uppercase, `colors.inkMuted`); `floatingLabelBehavior:FloatingLabelBehavior.never`
- **"Remember me" + "Forgot?":** Login screen only — shell stays generic
- **OIDC buttons:** `Row([Expanded(OutlinedButton), Expanded(OutlinedButton)])` — 2-col grid
- **TierCard:** Restyle in-place replacing `colorScheme.*` with `HoomiColors` tokens
- **Feature list:** `Row(Icon check in accent, Text in inkSoft)` per feature
- **CTA:** `FilledButton` for recommended tier, `OutlinedButton` for others
- **Paywall header:** Standalone HoomiMark + title/subtitle in `paywall_screen.dart` — NOT wrapped in `AuthFormShell`

### Claude's Discretion
- HoomiMark asset path verification → use `Icons.home_rounded` fallback if not found
- "Keep me signed in" checkbox → `Checkbox` with `colors.accent` fill color
- Divider between form and OIDC → `Row([Expanded(Divider), Text("or continue with"), Expanded(Divider)])` pattern
- OIDC providers → Google + GitHub (prototype, 2-col grid); runtime providers from `fetchOidcProviders()`

### Deferred Ideas (OUT OF SCOPE)
- Dark/light mode toggle on auth screens
- Animated logo entrance
- Biometric auth button
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| AUTHU-01 | Login screen: HoomiMark logo, 28/w800 heading, FieldGroup inputs, OIDC 2-col grid, AuthFormShell v2 | Shell v1 diff documented; all tokens verified in HoomiColors; OIDC runtime model confirmed |
| AUTHU-02 | Register screen: FieldGroup input style, HoomiMark header via shell | Same shell propagation; 4 fields identified |
| AUTHU-03 | 2FA, Forgot Password, Blocked screens: AuthFormShell v2 shell update (auto-propagated) | All 3 screens confirmed using `AuthFormShell(title:, subtitle:, child:)` — shell update covers all |
| AUTHU-04 | PaywallScreen tier cards: rounded card, feature list with check icon rows, per-tier CTA | `tier_card.dart` fully audited; `feature_row.dart` and `purchase_loading_button.dart` structure documented; colorScheme migration map provided |
</phase_requirements>

---

## Summary

Phase 36 is a pure UI restyling phase — no new data models, no new routes, no backend changes. All six auth screens already use `AuthFormShell(title:, subtitle:, child:)` as their root widget, so updating the shell propagates heading/logo/padding changes to `TwoFactorScreen`, `ForgotPasswordScreen`, and `BlockedScreen` automatically. `LoginScreen` and `RegisterScreen` need additional per-screen field decoration changes.

The `HoomiMark` widget must be created from scratch — `assets/hoomi-logo.png` does **not** exist in the repo (only `assets/icons/` subdirectories with brand/loyalty/tab PNGs). The fallback `Icons.home_rounded` path must be used, implemented as a `ColorFiltered` wrapper around the icon or a plain `Container` with the icon. The prototype's CSS mask technique (`mask: url(assets/hoomi-logo.png)`) maps to Flutter's `ColorFiltered(colorFilter: ColorFilter.mode(colors.accent, BlendMode.srcIn), child: Image.asset(...))` — but since the PNG is absent, the fallback is the implementation target.

`TierCard` currently uses `theme.colorScheme.*` exclusively. All calls must migrate to `HoomiColors` tokens. `FeatureRow` already imports `HoomiColors` but falls back to `colorScheme.primary` — the `colors?.success` path is correct and can be tightened to `colors!.accent` per the locked decision. `PurchaseLoadingButton` always renders a `FilledButton` — the per-tier CTA split (FilledButton for recommended, OutlinedButton for others) requires moving the button widget inline into `TierCard` and removing `PurchaseLoadingButton`.

**Primary recommendation:** Update `AuthFormShell` first (one file, cascades to 5 screens), then style `LoginScreen` fields + OIDC grid, then `RegisterScreen` fields, then `TierCard` + `PaywallScreen` header.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| AuthFormShell v2 shell (logo, heading, padding) | Frontend widget | — | Pure presentation; all screens compose via child slot |
| FieldGroup input decoration | Frontend widget | — | `InputDecoration` at call site per field; no new widget needed |
| HoomiMark widget | Frontend widget | — | New reusable stateless widget, no state/data dependency |
| OIDC 2-col grid | LoginScreen UI | AuthRepository (data) | Layout in UI; provider list fetched from `authRepositoryProvider` at runtime |
| TierCard HoomiColors migration | Frontend widget | — | Token substitution only; data model unchanged |
| PaywallScreen header | PaywallScreen UI | — | Standalone header section; does not reuse AuthFormShell |

---

## Standard Stack

No new packages required. All needed libraries are already declared in `pubspec.yaml`. [VERIFIED: codebase]

### Already Available
| Library | Version in pubspec | Purpose | Role in Phase 36 |
|---------|-------------------|---------|-----------------|
| `flutter` SDK | bundled | Core widgets | All widget construction |
| `pinput` | ^6.0.2 | PIN input widget (2FA) | Restyle pin boxes to FieldGroup style in `TwoFactorScreen` |
| `url_launcher` | ^6.3.1 | OIDC browser launch | Already used in `LoginScreen._launchOidc` — no change |
| `flutter_riverpod` | (existing) | State management | Auth/subscription providers — no change |
| `google_fonts` | (existing) | Plus Jakarta Sans | Font already applied via `HoomiTypography.buildTextTheme` |

### Not Available (confirmed absent)
| Capability | Package | Status | Decision |
|------------|---------|--------|----------|
| SVG rendering | `flutter_svg` | Not in pubspec | Not needed — no SVG logo asset exists; PNG+ColorFiltered or Icon fallback |
| PNG logo | `assets/hoomi-logo.png` | **Does not exist** [VERIFIED: filesystem] | Use `Icons.home_rounded` fallback per Claude's Discretion |

### Installation
```bash
# No new packages — all dependencies already present
```

---

## Package Legitimacy Audit

No new packages to install in this phase. Audit skipped — all libraries are existing project dependencies already vetted in prior phases.

---

## Architecture Patterns

### System Architecture Diagram

```
AuthFormShell v2
  ├── Scaffold → SafeArea → LayoutBuilder
  ├── [narrow] SingleChildScrollView(padding: LTRB(22,28,22,16))
  │     └── ConstrainedBox(maxWidth:420)
  │           └── Column(crossAxisAlignment: start)
  │                 ├── HoomiMark(size:48, colors)        ← NEW
  │                 ├── SizedBox(28)
  │                 ├── Text(title, 28/w800, left)         ← CHANGED
  │                 ├── SizedBox(6)
  │                 ├── Text(subtitle, 14/w400, inkSoft)   ← CHANGED
  │                 ├── SizedBox(26)
  │                 └── child (form content)
  └── [wide ≥720] Center → ConstrainedBox(maxWidth:520) → HoomiCard → [same Column]

HoomiMark widget (new, reusable)
  Container(size:48, borderRadius:48*0.28≈13.4, color:colors.accentSoft)
    └── Icon(Icons.home_rounded, color:colors.accent, size:48*0.72≈34.5)
    [OR if asset exists: ColorFiltered(BlendMode.srcIn, accent) → Image.asset]

LoginScreen (field layout)
  Column
    ├── [stacked label] Text("SERVER", 10.5/w700/uppercase, inkMuted)
    │   TextFormField(FieldGroup decoration) + trailing Connected chip
    ├── [stacked label] Text("EMAIL", ...)
    │   TextFormField(FieldGroup decoration)
    ├── [stacked label] Text("PASSWORD", ...)
    │   TextFormField(FieldGroup decoration, suffixIcon eye)
    ├── Row(CheckboxListTile[keep signed in], TextButton[Forgot?])
    ├── FilledButton[Sign in]
    ├── _OrContinueWithDivider
    └── Row([Expanded(OutlinedButton[Google]), Expanded(OutlinedButton[GitHub])])
        [runtime: map _oidcProviders → 2-col Row or wrap]

TierCard v2 (migration)
  DecoratedBox(HoomiColors tokens)
    HoomiCard(flat)
      Column
        ├── Row(label, [recommendedChip in colors.accent])
        ├── price Text
        ├── ...features.map → FeatureRow v2 (icon in colors.accent/inkMuted, text in colors.inkSoft)
        └── [recommended] FilledButton / [others] OutlinedButton   ← CHANGED
```

### Recommended Project Structure
No new directories needed. Files modified in-place:
```
lib/features/auth/ui/
├── auth_form_shell.dart          # v2 restyle (primary change)
├── login_screen.dart             # field decoration + OIDC grid
├── register_screen.dart          # field decoration
├── two_factor_screen.dart        # Pinput restyle (shell auto-updated)
├── forgot_password_screen.dart   # shell auto-updated only
└── blocked_screen.dart           # shell auto-updated only

lib/features/payments/ui/
├── widgets/tier_card.dart        # colorScheme → HoomiColors migration + CTA split
├── widgets/feature_row.dart      # icon color: colors.accent (not colors.success per decision)
├── widgets/purchase_loading_button.dart  # may become unused after CTA split
└── screens/paywall_screen.dart   # header restyle (HoomiMark + title)
```

New file to create:
```
lib/core/widgets/hoomi_mark.dart  # HoomiMark reusable widget
```

---

## Q1: AuthFormShell v1 vs v2 — Exact Delta

### v1 Structure (current)
```dart
// auth_form_shell.dart — current v1
Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
  Center(
    child: Container(
      width: 56, height: 56,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,          // ← deprecated token
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),  // radius 8
      ),
      child: Icon(Icons.home_rounded, color: theme.colorScheme.primary),  // ← deprecated
    ),
  ),
  SizedBox(height: HoomiSpacing.xl),   // 32dp gap after icon
  Text(title, style: theme.textTheme.displaySmall, textAlign: TextAlign.center),  // centered
  SizedBox(height: HoomiSpacing.sm),   // 8dp
  Text(subtitle, style: theme.textTheme.bodyLarge, textAlign: TextAlign.center),  // centered
  SizedBox(height: HoomiSpacing.xl),   // 32dp before child
  child,
])
// Outer padding: horizontal (xl=32 card / lg=24 mobile), vertical xl=32
```

### v2 Target Changes
| Property | v1 | v2 |
|----------|----|----|
| Logo widget | `Container(56×56, radiusMd=8, primaryContainer)` + centered icon | `HoomiMark(size:48, colors)` — `Container(48×48, radius≈13.4, accentSoft)` + `Icon(home_rounded, accent)` |
| Logo alignment | `Center(...)` | `Align(alignment: AlignmentDirectional.centerStart)` or bare (column is start-aligned) |
| Logo→heading gap | `SizedBox(HoomiSpacing.xl)` = 32dp | `SizedBox(28)` — prototype `marginTop:28` |
| Heading style | `theme.textTheme.displaySmall`, `TextAlign.center` | `TextStyle(fontSize:28, fontWeight:w800, letterSpacing:-0.8, color:colors.ink)`, `TextAlign.start` |
| Heading→subtitle gap | `SizedBox(HoomiSpacing.sm)` = 8dp | `SizedBox(6)` — prototype `marginTop:6` |
| Subtitle style | `theme.textTheme.bodyLarge`, centered | `TextStyle(fontSize:14, color:colors.inkSoft)`, left-aligned |
| Subtitle→child gap | `SizedBox(HoomiSpacing.xl)` = 32dp | `SizedBox(26)` — prototype `marginTop:26` |
| Outer padding | `EdgeInsets.symmetric(h: xl/lg, v: xl)` | `EdgeInsets.fromLTRB(22, 28, 22, 16)` (locked decision) |
| Token source | `theme.colorScheme.*` | `Theme.of(context).extension<HoomiColors>()!` |

**Note:** `displaySmall` in the current textTheme is NOT 28/w800 — `hoomi_typography.dart` maps `displayMedium` and `displayLarge` both to 28/w700. The prototype requires w800 with letterSpacing -0.8, which is NOT in the current textTheme. Must use raw `TextStyle(fontSize:28, fontWeight:FontWeight.w800, letterSpacing:-0.8)` directly. [VERIFIED: codebase]

---

## Q2: HoomiMark Widget Implementation

**Asset `assets/hoomi-logo.png` does NOT exist.** [VERIFIED: filesystem — `find assets -name "hoomi*"` returned no results]

Assets present: `assets/icons/` subdirectories (brands, logins, loyalty, payment, tabs — all .png/.svg icon sheets).

**Implementation: Icon fallback (required)**

```dart
// lib/core/widgets/hoomi_mark.dart
import 'package:flutter/material.dart';
import '../theme/hoomi_colors.dart';

class HoomiMark extends StatelessWidget {
  const HoomiMark({super.key, this.size = 48});
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final radius = size * 0.28;          // prototype: borderRadius: size * 0.28
    final iconSize = size * 0.56;        // inner icon ≈ 56% of container

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Icon(
        Icons.home_rounded,
        color: colors.accent,
        size: iconSize,
      ),
    );
  }
}
```

**If asset becomes available later** (PNG added to `assets/`): replace `Icon` with:
```dart
ColorFiltered(
  colorFilter: ColorFilter.mode(colors.accent, BlendMode.srcIn),
  child: Image.asset('assets/hoomi-logo.png', width: size * 0.72, height: size * 0.72),
)
```
The `pubspec.yaml` already declares `assets/` as a wildcard folder, so any file added there is auto-included. [VERIFIED: pubspec.yaml line 69]

---

## Q3: FieldGroup → Flutter InputDecoration Mapping

### Prototype FieldGroup CSS Spec
```
borderRadius: 16
padding: '10px 14px'
background: theme.surfaceAlt
border: 1px solid theme.hairlineSoft
label: fontSize:10.5, fontWeight:700, textTransform:uppercase, letterSpacing:0.6, color:inkMuted
value: fontSize:15, color:theme.ink, fontWeight:500
```

### Flutter InputDecoration Mapping
```dart
// Stacked label ABOVE the field (not floating Material label)
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      'LABEL TEXT',
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: colors.inkMuted,
      ),
    ),
    const SizedBox(height: 4),
    TextFormField(
      style: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w500,
        color: colors.ink,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: colors.surfaceAlt,
        labelText: null,                                   // no floating label
        floatingLabelBehavior: FloatingLabelBehavior.never,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14, vertical: 10,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.hairlineSoft),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.hairlineSoft),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.accent, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: colors.danger),
        ),
      ),
    ),
  ],
)
```

**Important:** Must set all four border variants (`border`, `enabledBorder`, `focusedBorder`, `errorBorder`). Setting only `border` leaves Material defaults on focus/error states. [ASSUMED — Flutter InputDecoration behavior]

**Pitfall:** `InputDecoration.contentPadding` does not map 1:1 to CSS `padding` — Flutter's content padding excludes the border width. The 10/14 values are correct starting points but may need visual adjustment.

**Pinput (TwoFactorScreen) mapping:**
```dart
Pinput(
  controller: _totpController,
  length: 6,
  defaultPinTheme: PinTheme(
    width: 48, height: 52,
    decoration: BoxDecoration(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: colors.hairlineSoft),
    ),
    textStyle: TextStyle(
      fontSize: 20, fontWeight: FontWeight.w600, color: colors.ink,
    ),
  ),
  focusedPinTheme: PinTheme(
    // same but border color: colors.accent
    decoration: BoxDecoration(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: colors.accent, width: 1.5),
    ),
  ),
)
```

---

## Q4: OIDC Button Identifiers

**OIDC provider data is runtime-fetched, not hardcoded.** [VERIFIED: codebase]

`OidcProvider` model (`auth_models.dart` line 87-95):
```dart
class OidcProvider {
  final String name;        // display name — e.g. "Google", "GitHub"
  final String redirectUrl; // OAuth redirect URL
}
```

`LoginScreen` already:
- Calls `authRepositoryProvider.fetchOidcProviders()` in `initState`
- Stores result in `_oidcProviders` list
- Renders one `OutlinedButton` per provider vertically (current v1 behavior)

**v2 change needed:** Replace the `...map((p) => Padding(OutlinedButton))` vertical list with a 2-col `Row`:
```dart
if (_oidcProviders.isNotEmpty) ...[
  const SizedBox(height: HoomiSpacing.md),
  _OrContinueWithDivider(label: l10n.orContinueWith),
  const SizedBox(height: 14),  // prototype marginTop:14
  if (_oidcProviders.length == 2)
    Row(
      children: [
        Expanded(child: OutlinedButton(onPressed: ..., child: Text(_oidcProviders[0].name))),
        const SizedBox(width: 10),
        Expanded(child: OutlinedButton(onPressed: ..., child: Text(_oidcProviders[1].name))),
      ],
    )
  else
    Wrap(spacing: 10, runSpacing: 10,
      children: _oidcProviders.map((p) =>
        FractionallySizedBox(widthFactor: 0.48,
          child: OutlinedButton(...))).toList()),
]
```

**Provider icons:** Prototype shows `Icon.google` and `Icon.github` icons. No icon packages for these exist in pubspec. Options: use text-only buttons (safe), or prefix brand text with first-letter avatar. Brand SVGs exist in `assets/icons/brands/` — check that directory for google/github icons before defaulting to text-only. [ASSUMED — need to verify brands subfolder contents]

**`_OrContinueWithDivider`** is already implemented in `login_screen.dart` (lines 329-349) and used correctly. The `l10n.orContinueWith` string exists (confirmed line 3492 of localization file).

---

## Q5: TierCard Current Structure → HoomiColors Migration Map

### Current colorScheme Usage in tier_card.dart
| Location | Current token | v2 HoomiColors token | Notes |
|----------|--------------|---------------------|-------|
| `free` tier `BoxDecoration.color` | `theme.colorScheme.surface` | `colors.surface` | direct |
| `free` tier `Border.all color` | `theme.colorScheme.outlineVariant` | `colors.hairlineSoft` | outlineVariant = hairlineSoft (deprecated alias) |
| `premium` tier `BoxDecoration.color` | `theme.colorScheme.primaryContainer` | `colors.accentSoft` | primaryContainer = accentSoft (deprecated alias) |
| `selfHost` tier `BoxDecoration.color` | `theme.colorScheme.secondaryContainer` | `colors.surfaceAlt` | secondaryContainer = surfaceAlt (deprecated alias) |
| Recommended Chip `backgroundColor` | `theme.colorScheme.primary` | `colors.accent` | |
| Recommended Chip `labelStyle.color` | `theme.colorScheme.onPrimary` | `colors.accentInk` | |
| Tier label `Text style` | `theme.textTheme.headlineSmall` | keep (or `TextStyle(fontSize:20, fontWeight:w600, color:colors.ink)`) | headlineSmall is 20/w600 per hoomi_typography |
| Price `Text style` | `theme.textTheme.headlineMedium/Large/displaySmall` | keep responsive sizing | no token change needed |

### CTA Button Split (locked decision)
Current: `PurchaseLoadingButton` always renders `FilledButton`.
v2: Inline the button in `TierCard`, check `recommendedLabel != null` to pick style:
```dart
// in TierCard.build:
if (recommendedLabel != null)
  FilledButton(onPressed: isCurrent ? null : onTap, child: Text(ctaLabel))
else
  OutlinedButton(onPressed: isCurrent ? null : onTap, child: Text(ctaLabel))
```
Loading state: wrap in `isLoading ? FilledButton(child: CircularProgressIndicator...) : FilledButton(child: Text(...))`.

`PurchaseLoadingButton` will become unused — remove import from `tier_card.dart`.

### FeatureRow Migration
Current: `colors?.success ?? theme.colorScheme.primary` for included icon.
Per locked decision ("check icon in accent color"): change to `colors!.accent`.
Not-included icon: keep `theme.colorScheme.outlineVariant` → change to `colors!.hairline`.

---

## Q6: PaywallScreen Header Structure

### Current Header (v1)
```dart
// paywall_screen.dart — inside Scaffold.body
AppBar(title: Text(l10n.payChoosePlan))   // ← Material AppBar
body: SafeArea(
  child: SingleChildScrollView(
    padding: EdgeInsets.all(HoomiSpacing.md),   // 16 all sides
    child: Column(children: [
      Text(l10n.payPaywallSubheading,            // body text only, no logo
           style: textTheme.bodyMedium?.copyWith(
             color: colorScheme.onSurfaceVariant)),  // ← deprecated token
      SizedBox(HoomiSpacing.lg),
      // tier cards...
    ]),
  ),
)
```

### v2 Target Header
Replace `AppBar` title + opening `Text` with:
```dart
// Keep AppBar or remove? Prototype shows no AppBar on paywall — standalone layout.
// Per locked decision: "Standalone HoomiMark + title/subtitle in paywall_screen.dart header"
// Recommendation: remove AppBar, add header inline in Column:

Column(children: [
  Row(children: [
    HoomiMark(size: 40),
    const SizedBox(width: 12),
    Expanded(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(l10n.payChoosePlan,
             style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800,
                              letterSpacing: -0.5, color: colors.ink)),
        Text(l10n.payPaywallSubheading,
             style: TextStyle(fontSize: 13, color: colors.inkSoft)),
      ]),
    ),
  ]),
  const SizedBox(height: HoomiSpacing.lg),
  // tier cards...
])
```
Also migrate `colorScheme.onSurfaceVariant` → `colors.inkSoft` and `colorScheme.error` → `colors.danger` in the purchase error text.

---

## Q7: Localization String Audit

### Strings Required by Phase 36 — All Verified Present [VERIFIED: codebase]

| Screen | l10n key | Value |
|--------|---------|-------|
| Login | `loginHeading` | `'Welcome back'` ✅ |
| Login | `loginBody` | `'Sign in to your Hoomi server...'` ✅ |
| Login | `orContinueWith` | `'Or continue with'` ✅ |
| Login | `keepMeSignedIn` | `'Keep me signed in'` ✅ |
| Login | `resetPassword` | `'Reset Password'` ✅ |
| Login | `newToHoomi` | `'New to Hoomi?'` ✅ |
| Login | `createAccount` | `'Create Account'` ✅ |
| Login | `signInToHoomi` | `'Sign In to Hoomi'` ✅ |
| Login | `connected` | `'Connected'` ✅ (for server chip) |
| Register | `registerHeading` | `'Create your Hoomi account'` ✅ |
| Register | `registerBody` | `'Set up access to your home inventory server.'` ✅ |
| 2FA | `twoFactorTitle` | `'Two-Factor Verification'` ✅ |
| 2FA | `twoFactorSubtitle` | `'Enter the 6-digit code from your authenticator app.'` ✅ |
| Forgot PW | `forgotPasswordHeading` | `'Forgot your password?'` ✅ |
| Forgot PW | `forgotPasswordBody` | (confirmed line 3438) ✅ |
| Blocked | `blockedHeading` | `'Account Blocked'` ✅ |
| Blocked | `blockedBody` | (confirmed line 3465) ✅ |
| Paywall | `payChoosePlan` | (confirmed existing) ✅ |
| Paywall | `payPaywallSubheading` | (confirmed existing) ✅ |

**No new l10n strings needed** for Phase 36. All heading/subtitle strings exist.

**Potential addition:** Prototype shows "New here? Create an account" as a single styled inline `TextSpan` with accent-colored CTA part. Current `login_screen.dart` renders this as `Row([Flexible(Text(l10n.newToHoomi)), TextButton(l10n.createAccount)])`. This is functionally equivalent — no l10n change needed, just the `TextButton` styling updates automatically from theme.

---

## Q8: Asset Availability

### pubspec.yaml Asset Declarations (lines 68-70)
```yaml
flutter:
  assets:
    - assets/
    - assets/images/
```
The `assets/` wildcard covers all files directly under `assets/`. Subdirectory `assets/icons/` is NOT explicitly declared but is covered by the `assets/` entry IF Flutter's asset system resolves it — actually, Flutter requires explicit subfolder declarations. The icons subdirectory works because individual icon PNGs are referenced elsewhere (or the `assets/` glob covers it).

**Key finding: `assets/hoomi-logo.png` does not exist.** The `assets/` root only contains the `icons/` subdirectory. No PNG or SVG logo file named "hoomi" exists anywhere in the repo. [VERIFIED: filesystem]

**`flutter_svg` is NOT in pubspec** — no SVG rendering capability. Even if a logo SVG were added, it couldn't be loaded without adding the package.

**Conclusion:** `HoomiMark` must use the `Icons.home_rounded` fallback. This is already the icon used in `AuthFormShell` v1 — the change is purely in container styling (accentSoft background, accent icon color, correct radius per prototype formula).

---

## Common Pitfalls

### Pitfall 1: displaySmall ≠ 28/w800
**What goes wrong:** Using `theme.textTheme.displaySmall` for the heading produces 28/w700 (from `buildTextTheme`), NOT 28/w800 with -0.8 letterSpacing.
**Why it happens:** `hoomi_typography.dart` sets `displayLarge` and `displayMedium` to 28/w700; `displaySmall` is not overridden and keeps Material3 default (~45sp).
**How to avoid:** Use raw `TextStyle(fontSize:28, fontWeight:FontWeight.w800, letterSpacing:-0.8, color:colors.ink)` directly per locked decision.

### Pitfall 2: InputDecoration border variants
**What goes wrong:** Setting only `border:` leaves Material's default `focusedBorder` (blue) and `errorBorder` (red) overriding the FieldGroup style.
**How to avoid:** Explicitly set `border`, `enabledBorder`, `focusedBorder`, `focusedErrorBorder`, `errorBorder` on every `InputDecoration`.

### Pitfall 3: Stacked label layout breaks validator UX
**What goes wrong:** Moving the label above the field as a plain `Text` means the validator error appears below the field (correct), but the label no longer turns red on error like Material's floating label does.
**How to avoid:** This is acceptable per prototype design (label is static); no fix needed. Ensure `validator` still shows error text below field.

### Pitfall 4: TierCard padding conflict
**What goes wrong:** `TierCard` wraps `HoomiCard(style:flat)` which applies its own internal padding. Adding `DecoratedBox` outside `HoomiCard` is correct, but the `HoomiCard`'s `flat` style must not add a conflicting border.
**How to avoid:** Verify `HoomiCard(style:flat)` does not add a border — `flat` should be no-border/no-elevation. Check `hoomi_card.dart` before implementation.

### Pitfall 5: OIDC providers count != 2
**What goes wrong:** Hardcoding a 2-column `Row` breaks if the server returns 1, 3, or 0 providers.
**How to avoid:** Use a `Wrap(spacing:10, runSpacing:10)` with `IntrinsicWidth` children, or check `_oidcProviders.length` and branch to single-column if not exactly 2. The `Wrap` approach is most robust.

### Pitfall 6: PaywallScreen AppBar removal changes back navigation
**What goes wrong:** Removing the `AppBar` removes the default back button.
**How to avoid:** Either keep the `AppBar` and just restyle it, or add a manual back button (`IconButton(Icons.arrow_back_ios_new)`) in the custom header. Check the paywall route — it's pushed via `context.push(AppRoutes.selfHostPurchase)` from other screens, so back navigation must be preserved.

---

## Code Examples

### HoomiMark Widget (Icon fallback)
```dart
// Source: prototype HoomiMark component + locked decision
class HoomiMark extends StatelessWidget {
  const HoomiMark({super.key, this.size = 48});
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(Icons.home_rounded, color: colors.accent, size: size * 0.56),
    );
  }
}
```

### AuthFormShell v2 Column Content
```dart
// Source: locked decision + prototype ScreenSignIn layout
Column(
  crossAxisAlignment: CrossAxisAlignment.start,   // left-align all
  children: [
    const HoomiMark(size: 48),
    const SizedBox(height: 28),
    Text(
      title,
      style: TextStyle(
        fontSize: 28, fontWeight: FontWeight.w800,
        letterSpacing: -0.8, color: colors.ink,
      ),
    ),
    const SizedBox(height: 6),
    Text(
      subtitle,
      style: TextStyle(fontSize: 14, color: colors.inkSoft, height: 1.5),
    ),
    const SizedBox(height: 26),
    child,
  ],
)
```

### FieldGroup InputDecoration (reusable helper)
```dart
// Source: locked decision + prototype FieldGroup CSS
InputDecoration fieldGroupDecoration(HoomiColors colors, {Widget? suffixIcon}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: BorderSide(color: colors.hairlineSoft),
  );
  return InputDecoration(
    filled: true,
    fillColor: colors.surfaceAlt,
    floatingLabelBehavior: FloatingLabelBehavior.never,
    labelText: null,
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    border: border,
    enabledBorder: border,
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.accent, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.danger),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colors.danger, width: 1.5),
    ),
    suffixIcon: suffixIcon,
  );
}
```

### Connected Server Chip
```dart
// Source: CONTEXT.md specifics + l10n.connected verified
Chip(
  label: Text(l10n.connected,
    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: colors.success)),
  backgroundColor: colors.success.withValues(alpha: 0.15),
  padding: EdgeInsets.zero,
  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
)
```

### TierCard CTA Button Split
```dart
// Source: locked decision
SizedBox(
  height: 44, width: double.infinity,
  child: isLoading
    ? FilledButton(
        onPressed: null,
        child: SizedBox(width:16, height:16,
          child: CircularProgressIndicator(strokeWidth:2,
            color: colors.accentInk)),
      )
    : (recommendedLabel != null
        ? FilledButton(onPressed: isCurrent ? null : onTap, child: Text(ctaLabel))
        : OutlinedButton(onPressed: isCurrent ? null : onTap, child: Text(ctaLabel))),
)
```

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| 6-digit PIN input | Custom `Row` of `TextField`s | `Pinput` (already in pubspec) | Focus management, paste, accessibility — all handled |
| Divider with centered label | Custom `Stack` | `Row([Expanded(Divider), Text, Expanded(Divider)])` | Already implemented as `_OrContinueWithDivider` in login_screen.dart — reuse |
| OIDC provider icons | Custom SVG render | Text-only `OutlinedButton` or check `assets/icons/brands/` | `flutter_svg` not in pubspec; brand assets need verification |
| Color lerp/interpolation | Custom color math | `HoomiColors.lerp` | Already implemented in ThemeExtension |

---

## State of the Art

| Old Approach | Current Approach | Impact |
|--------------|------------------|--------|
| `theme.colorScheme.*` token access | `Theme.of(context).extension<HoomiColors>()!` | Phase 33 migrated all design tokens to HoomiColors v2; colorScheme calls are deprecated aliases |
| Floating Material label | Stacked `Text` + `floatingLabelBehavior.never` | v2 FieldGroup style; cleaner alignment with prototype |
| Single `FilledButton` for all tier CTAs | Per-tier `FilledButton`/`OutlinedButton` split | Highlights recommended tier visually |

**Deprecated aliases available (do NOT use in new code):**
- `colors.primary` → use `colors.accent`
- `colors.primaryContainer` → use `colors.accentSoft`
- `colors.onPrimary` → use `colors.accentInk`
- `colors.outlineVariant` → use `colors.hairlineSoft`
- `colors.onSurfaceVariant` → use `colors.inkSoft`
- `colors.error` → use `colors.danger`

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | All four `InputDecoration` border variants must be set explicitly to prevent Material defaults overriding FieldGroup style | Q3: FieldGroup mapping | Low — border will visually revert to Material blue/red on focus/error; easily caught in dev |
| A2 | `HoomiCard(style:flat)` adds no internal border/padding that conflicts with external `DecoratedBox` on TierCard | Q5: TierCard | Medium — visual double-border if flat style adds outline; need to verify `hoomi_card.dart` before implementation |
| A3 | `assets/icons/brands/` contains google/github icons usable for OIDC buttons | Q4: OIDC identifiers | Low — if absent, text-only buttons are the safe fallback |
| A4 | Removing `AppBar` from `PaywallScreen` does not break back navigation given the route push context | Q6: PaywallScreen header | Medium — if paywall is reachable without back gesture, loss of back button is safe; otherwise must keep AppBar or add manual back |

---

## Open Questions

1. **`HoomiCard(style:flat)` internal padding and border**
   - What we know: `TierCard` wraps `HoomiCard(style:flat)` + external `DecoratedBox`
   - What's unclear: Whether `flat` style applies its own padding/border that conflicts
   - Recommendation: Read `hoomi_card.dart` in Wave 0 before implementing TierCard

2. **Brand icon assets for OIDC buttons**
   - What we know: `assets/icons/brands/` directory exists; contents not listed
   - What's unclear: Whether google/github PNGs or SVGs are present
   - Recommendation: `ls assets/icons/brands/` in Wave 0; use text-only if absent (no flutter_svg)

3. **PaywallScreen AppBar removal vs. keep**
   - What we know: Current screen has `AppBar(title: Text(l10n.payChoosePlan))`; locked decision says "standalone HoomiMark + title/subtitle in paywall_screen.dart header"
   - What's unclear: Whether to replace AppBar entirely or restyle it
   - Recommendation: Replace with custom header Column; add `IconButton(Icons.arrow_back_ios_new, onPressed: context.pop)` at top-left if paywall is navigated to (not root)

---

## Environment Availability

Step 2.6: SKIPPED — phase is purely widget/style code changes. No external tools, services, databases, or CLI utilities beyond Flutter SDK (confirmed present — repo is active Flutter project with recent commits).

---

## Validation Architecture

### Test Framework
| Property | Value |
|----------|-------|
| Framework | Flutter widget tests (flutter_test) |
| Config file | none — standard Flutter test runner |
| Quick run command | `flutter test test/features/auth/` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map
| Req ID | Behavior | Test Type | Notes |
|--------|----------|-----------|-------|
| AUTHU-01 | AuthFormShell v2 renders HoomiMark + left-aligned heading | Widget test | Verify `find.byType(HoomiMark)`, `find.text('Welcome back')`, alignment |
| AUTHU-01 | Login OIDC grid renders 2-col Row | Widget test | Pump with mock 2 providers; verify `Row` with 2 `OutlinedButton` |
| AUTHU-02 | Register FieldGroup decoration applied | Widget test | Verify `OutlineInputBorder` on TextFormFields |
| AUTHU-03 | TwoFactor/ForgotPassword/Blocked use shell | Widget test | Auto via shell test; smoke test each screen renders without error |
| AUTHU-04 | TierCard recommended shows FilledButton, others OutlinedButton | Widget test | Pump free/premium/selfHost cards; verify button type per tier |

### Wave 0 Gaps
- [ ] `test/features/auth/auth_form_shell_test.dart` — covers AUTHU-01/02/03 shell
- [ ] `test/features/payments/tier_card_test.dart` — covers AUTHU-04

*(Existing test infrastructure: standard Flutter `flutter_test`; no additional framework install needed)*

---

## Security Domain

Security enforcement applies. Auth screens handle credential input.

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | yes | Existing `authControllerProvider` — no change in Phase 36 |
| V3 Session Management | no | Session logic untouched |
| V4 Access Control | no | Route guards unchanged |
| V5 Input Validation | yes | Existing `validator:` on all `TextFormField` — preserve, no removal |
| V6 Cryptography | no | No crypto in UI layer |

### Phase 36 Security Notes
- Phase is styling-only — no auth logic changes. All validators must be preserved exactly as-is.
- `obscureText: true` on password fields must remain — do not remove during field decoration restyle.
- The "Keep me signed in" `CheckboxListTile` must remain functional — only visual styling changes.
- `AuthErrorBanner` conditionals must remain — error display is a security UX requirement.

---

## Sources

### Primary (HIGH confidence)
- Direct codebase inspection: `auth_form_shell.dart`, `login_screen.dart`, `register_screen.dart`, `two_factor_screen.dart`, `forgot_password_screen.dart`, `blocked_screen.dart`, `tier_card.dart`, `feature_row.dart`, `purchase_loading_button.dart`, `paywall_screen.dart` — full file reads
- `hoomi_colors.dart`, `hoomi_typography.dart`, `hoomi_spacing.dart` — full token inventory
- `app_localizations_en.dart` — all auth/paywall strings verified
- `docs/design/project/screens-auth.jsx` — prototype `HoomiMark`, `FieldGroup`, `ScreenSignIn` components read directly
- `pubspec.yaml` — asset declarations and package list verified
- Filesystem: `find assets -name "hoomi*"` — confirmed logo PNG absent

### Secondary (MEDIUM confidence)
- Flutter InputDecoration behavior (all border variants) — training knowledge, not verified against Flutter docs in this session [ASSUMED A1]

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages verified in pubspec.yaml
- Architecture: HIGH — all files read directly; widget trees fully documented
- Pitfalls: HIGH (logo absence, displaySmall mismatch) / MEDIUM (InputDecoration border behavior)
- Localization: HIGH — all strings grep-verified in en.dart

**Research date:** 2026-05-19
**Valid until:** 2026-06-18 (stable domain — Flutter widget API, project tokens)
