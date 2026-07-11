# Phase 36: Auth UI Restyling - Pattern Map

**Mapped:** 2026-05-19
**Files analyzed:** 9 (7 modified + 1 new + 1 supporting)
**Analogs found:** 8 / 9

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/core/widgets/hoomi_mark.dart` | widget | request-response | `lib/core/widgets/hoomi_card.dart` | role-match (stateless widget + HoomiColors) |
| `lib/features/auth/ui/auth_form_shell.dart` | widget/shell | request-response | itself (v1 → v2 in-place) | self (delta documented) |
| `lib/features/auth/ui/login_screen.dart` | component | request-response | itself (field restyle) | self + `hoomi_card.dart` for token pattern |
| `lib/features/auth/ui/register_screen.dart` | component | request-response | `lib/features/auth/ui/login_screen.dart` | exact (same ConsumerStatefulWidget + Form pattern) |
| `lib/features/auth/ui/two_factor_screen.dart` | component | request-response | `lib/features/auth/ui/login_screen.dart` | role-match |
| `lib/features/auth/ui/forgot_password_screen.dart` | component | request-response | `lib/features/auth/ui/login_screen.dart` | role-match |
| `lib/features/auth/ui/blocked_screen.dart` | component | request-response | `lib/features/auth/ui/login_screen.dart` | role-match |
| `lib/features/payments/ui/widgets/tier_card.dart` | widget | CRUD | itself (colorScheme → HoomiColors migration) | self |
| `lib/features/payments/ui/screens/paywall_screen.dart` | screen | CRUD | itself (header restyle) | self |

---

## Pattern Assignments

### `lib/core/widgets/hoomi_mark.dart` (new widget, stateless)

**Analog:** `lib/core/widgets/hoomi_card.dart`

**Imports pattern** (hoomi_card.dart lines 1-9):
```dart
import 'package:flutter/material.dart';

import '../theme/hoomi_colors.dart';
import '../theme/hoomi_spacing.dart';
```

**HoomiColors token access pattern** (hoomi_card.dart lines 27-28):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**Core pattern — Container with accent tokens** (hoomi_card.dart lines 34-37):
```dart
// flat style: color:colors.surfaceAlt, borderRadius: HoomiSpacing.radiusMd
// For HoomiMark: color:colors.accentSoft, radius: size * 0.28
BoxDecoration(
  color: colors.surfaceAlt,
  borderRadius: radius,
)
```

**Full HoomiMark implementation** (from RESEARCH.md Q2 — icon fallback required):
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
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(Icons.home_rounded, color: colors.accent, size: size * 0.56),
    );
  }
}
```

**Note:** `assets/hoomi-logo.png` does NOT exist in the repo. Icon fallback is the only valid path.

---

### `lib/features/auth/ui/auth_form_shell.dart` (v1 → v2 restyle)

**Analog:** itself (in-place delta)

**Current imports** (lines 1-4) — ADD hoomi_colors import:
```dart
import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';   // ADD
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/hoomi_card.dart';
```

**Current token access** (line 20) — replace `theme.colorScheme.*` with HoomiColors:
```dart
// REMOVE:
final theme = Theme.of(context);
// ADD:
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**Current Column children** (lines 35-67) — full v1 → v2 delta:

| v1 (current) | v2 (target) |
|---|---|
| `CrossAxisAlignment.stretch` + `Center(Container(56x56, primaryContainer, radiusMd))` | `CrossAxisAlignment.start` + bare `HoomiMark(size: 48)` |
| `SizedBox(HoomiSpacing.xl)` = 32dp after logo | `SizedBox(28)` |
| `Text(title, theme.textTheme.displaySmall, TextAlign.center)` | `Text(title, TextStyle(fontSize:28, fontWeight:w800, letterSpacing:-0.8, color:colors.ink), TextAlign.start)` |
| `SizedBox(HoomiSpacing.sm)` = 8dp | `SizedBox(6)` |
| `Text(subtitle, theme.textTheme.bodyLarge, TextAlign.center)` | `Text(subtitle, TextStyle(fontSize:14, color:colors.inkSoft, height:1.5), TextAlign.start)` |
| `SizedBox(HoomiSpacing.xl)` = 32dp | `SizedBox(26)` |

**Current padding** (lines 28-31) — replace symmetric with LTRB:
```dart
// REMOVE:
padding: EdgeInsets.symmetric(
  horizontal: useCard ? HoomiSpacing.xl : HoomiSpacing.lg,
  vertical: HoomiSpacing.xl,
),
// ADD:
padding: const EdgeInsets.fromLTRB(22, 28, 22, 16),
```

**v2 target Column**:
```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    const HoomiMark(size: 48),
    const SizedBox(height: 28),
    Text(
      title,
      style: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
        color: colors.ink,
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

**Warning:** Do NOT use `theme.textTheme.displaySmall` for the heading — it is NOT 28/w800. `hoomi_typography.dart` maps it to a different size. Use the raw `TextStyle` above.

**Wide screen wrapper** (lines 78-83) — keep as-is, no change needed:
```dart
// Keep existing HoomiCard wrapper for wide screens (useCard = constraints.maxWidth >= 720)
return Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 520),
    child: HoomiCard(child: content),
  ),
);
```

---

### `lib/features/auth/ui/login_screen.dart` (FieldGroup inputs + OIDC grid)

**Analog:** itself + RESEARCH.md Q3/Q4

**Imports to add** (after line 8):
```dart
import '../../../core/theme/hoomi_colors.dart';   // ADD for colors token
```

**ConsumerStatefulWidget pattern** (lines 18-30) — keep exactly:
```dart
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key, required this.onCreateAccount, this.onResetPassword});
  final VoidCallback onCreateAccount;
  final VoidCallback? onResetPassword;
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}
```

**State fields** (lines 32-42) — keep all, add colors access in build:
```dart
// ADD at top of build():
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**FieldGroup decoration helper** — define as a private function or inline. Pattern from RESEARCH.md Q3:
```dart
InputDecoration _fieldDecoration(HoomiColors colors, {Widget? suffixIcon}) {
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

**Stacked label + field pattern** (replaces bare `TextFormField` calls at lines 106-125, 152-164, 165-193):
```dart
// For each field:
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      'SERVER URL',   // uppercase label
      style: TextStyle(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: colors.inkMuted,
      ),
    ),
    const SizedBox(height: 4),
    TextFormField(
      controller: _serverController,
      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: colors.ink),
      decoration: _fieldDecoration(colors),
      // ... keep all existing textInputAction, validator, onChanged
    ),
  ],
)
```

**Connected Chip** (replaces generic `Chip` at line 148, keep after server field):
```dart
Chip(
  label: Text(
    l10n.connected,
    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: colors.success),
  ),
  backgroundColor: colors.success.withValues(alpha: 0.15),
  padding: EdgeInsets.zero,
  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
)
```

**OIDC grid** (replaces vertical `..._oidcProviders.map(Padding(OutlinedButton))` at lines 235-244):
```dart
if (_oidcProviders.isNotEmpty) ...[
  const SizedBox(height: HoomiSpacing.md),
  _OrContinueWithDivider(label: l10n.orContinueWith),
  const SizedBox(height: 14),
  if (_oidcProviders.length == 2)
    Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: isSubmitting ? null : () => _launchOidc(_oidcProviders[0].redirectUrl),
            child: Text(_oidcProviders[0].name),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: OutlinedButton(
            onPressed: isSubmitting ? null : () => _launchOidc(_oidcProviders[1].redirectUrl),
            child: Text(_oidcProviders[1].name),
          ),
        ),
      ],
    )
  else
    Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _oidcProviders.map((p) => FractionallySizedBox(
        widthFactor: 0.48,
        child: OutlinedButton(
          onPressed: isSubmitting ? null : () => _launchOidc(p.redirectUrl),
          child: Text(p.name),
        ),
      )).toList(),
    ),
]
```

**Keep unchanged:** `_OrContinueWithDivider` widget (lines 329-349), `_checkConnection`, `_submit`, `_launchOidc`, `AuthErrorBanner`, `CheckboxListTile` for keep-signed-in, `obscureText: _obscurePassword` on password field.

---

### `lib/features/auth/ui/register_screen.dart` (FieldGroup input style)

**Analog:** `lib/features/auth/ui/login_screen.dart` (exact same ConsumerStatefulWidget + Form + HoomiColors pattern)

**Pattern to copy from login_screen.dart:**
- Add `import '../../../core/theme/hoomi_colors.dart';`
- Add `final colors = Theme.of(context).extension<HoomiColors>()!;` in `build()`
- Replace each bare `TextFormField(decoration: InputDecoration(labelText: ...))` with stacked label Column + FieldGroup `InputDecoration`
- Use same `_fieldDecoration(colors)` helper or inline the same four-border `InputDecoration`

**Fields in register screen** (4 fields expected): display name, email, password, confirm password — each gets stacked label + FieldGroup decoration.

---

### `lib/features/auth/ui/two_factor_screen.dart` (Pinput restyle, shell auto-updated)

**Analog:** `lib/features/auth/ui/login_screen.dart`

**Shell update:** Automatic — once `auth_form_shell.dart` is updated, this screen gets HoomiMark + v2 heading for free.

**Pinput restyle** — replace existing `Pinput(...)` decoration with FieldGroup-aligned `PinTheme`:
```dart
// Add import:
import '../../../core/theme/hoomi_colors.dart';

// In build():
final colors = Theme.of(context).extension<HoomiColors>()!;

Pinput(
  controller: _totpController,
  length: 6,
  defaultPinTheme: PinTheme(
    width: 48,
    height: 52,
    decoration: BoxDecoration(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: colors.hairlineSoft),
    ),
    textStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: colors.ink,
    ),
  ),
  focusedPinTheme: PinTheme(
    width: 48,
    height: 52,
    decoration: BoxDecoration(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: colors.accent, width: 1.5),
    ),
    textStyle: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: colors.ink,
    ),
  ),
)
```

---

### `lib/features/auth/ui/forgot_password_screen.dart` (shell auto-update only)

**Analog:** `lib/features/auth/ui/login_screen.dart`

**Shell update:** Automatic. The only change needed is FieldGroup decoration on any `TextFormField` in this screen. Same stacked label + `InputDecoration` pattern as login_screen.

---

### `lib/features/auth/ui/blocked_screen.dart` (shell auto-update only)

**Analog:** `lib/features/auth/ui/login_screen.dart`

**Shell update:** Automatic. This screen likely has no form fields — verify. If it has any `TextFormField`, apply same FieldGroup pattern.

---

### `lib/features/payments/ui/widgets/tier_card.dart` (colorScheme → HoomiColors migration + CTA split)

**Analog:** itself (in-place migration)

**Import change** (line 1 area) — add HoomiColors, remove PurchaseLoadingButton:
```dart
// ADD:
import '../../../../core/theme/hoomi_colors.dart';
// REMOVE (after CTA split):
import 'purchase_loading_button.dart';
```

**Token access** (replace `final theme = Theme.of(context);`):
```dart
final theme = Theme.of(context);              // keep for textTheme/priceStyle
final colors = Theme.of(context).extension<HoomiColors>()!;   // ADD
```

**BoxDecoration migration** (lines 45-59) — replace `theme.colorScheme.*`:
```dart
final decoration = switch (tier) {
  SubscriptionTier.free => BoxDecoration(
    color: colors.surface,                    // was: theme.colorScheme.surface
    border: Border.all(color: colors.hairlineSoft),  // was: theme.colorScheme.outlineVariant
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
  SubscriptionTier.premium => BoxDecoration(
    color: colors.accentSoft,                 // was: theme.colorScheme.primaryContainer
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
  SubscriptionTier.selfHost => BoxDecoration(
    color: colors.surfaceAlt,                 // was: theme.colorScheme.secondaryContainer
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
};
```

**Recommended Chip migration** (lines 83-90):
```dart
Chip(
  label: Text(recommendedLabel!),
  backgroundColor: colors.accent,             // was: theme.colorScheme.primary
  labelStyle: theme.textTheme.labelMedium?.copyWith(
    color: colors.accentInk,                  // was: theme.colorScheme.onPrimary
  ),
  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
),
```

**CTA button split** (lines 106-110 — replace `PurchaseLoadingButton`):
```dart
SizedBox(
  height: 44,
  width: double.infinity,
  child: isLoading
    ? FilledButton(
        onPressed: null,
        child: SizedBox(
          width: 16, height: 16,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: colors.accentInk,
          ),
        ),
      )
    : (recommendedLabel != null
        ? FilledButton(
            onPressed: isCurrent ? null : onTap,
            child: Text(ctaLabel),
          )
        : OutlinedButton(
            onPressed: isCurrent ? null : onTap,
            child: Text(ctaLabel),
          )),
),
```

**Note on HoomiCard flat style** — verified in `lib/core/widgets/hoomi_card.dart` lines 35-38: `flat` style applies `color: colors.surfaceAlt` + `borderRadius`. This conflicts with the external `DecoratedBox` which also sets background color. The `DecoratedBox` sits OUTSIDE `HoomiCard`, so the `HoomiCard` flat fill will paint ON TOP of `DecoratedBox`. **Fix:** Pass `style: HoomiCardStyle.flat` but override with `padding` only, OR switch to `HoomiCardStyle.outlined` (transparent-ish) OR wrap in plain `Padding` instead of `HoomiCard`. Recommended: replace `HoomiCard(style: flat)` with `Padding(padding: EdgeInsets.all(appearance.density.cardPad))` to avoid the color conflict. If keeping `HoomiCard`, the tier-specific background from `DecoratedBox` will be covered by `surfaceAlt`.

---

### `lib/features/payments/ui/screens/paywall_screen.dart` (header restyle)

**Analog:** itself (in-place delta)

**Import change** — add HoomiColors:
```dart
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/widgets/hoomi_mark.dart';   // ADD
```

**Token access** (in `data:` branch inside `build`):
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

**AppBar decision** — locked decision says "standalone HoomiMark + title/subtitle". PaywallScreen is navigated to via `context.push(AppRoutes.selfHostPurchase)` (seen at paywall_screen.dart line 186), so back navigation exists via router. Options:
- Keep `AppBar` and restyle its title, OR
- Remove `AppBar` and add `IconButton(Icons.arrow_back_ios_new, onPressed: context.pop)` inline

**v2 header Column** (replace `AppBar` title + opening `Text` at lines 52-65):
```dart
// Inside the data: Scaffold body Column, before tier cards:
Row(
  children: [
    HoomiMark(size: 40),
    const SizedBox(width: 12),
    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.payChoosePlan,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ).copyWith(color: colors.ink),
          ),
          Text(
            l10n.payPaywallSubheading,
            style: TextStyle(fontSize: 13, color: colors.inkSoft),
          ),
        ],
      ),
    ),
  ],
),
const SizedBox(height: HoomiSpacing.lg),
```

**Error text migration** (lines 125-132):
```dart
// REMOVE: color: Theme.of(context).colorScheme.error
// ADD:    color: colors.danger
Text(
  _purchaseError!,
  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: colors.danger),
  textAlign: TextAlign.center,
),
```

---

### `lib/features/payments/ui/widgets/feature_row.dart` (icon color migration)

**Analog:** itself

**Current** (line 31): `colors?.success ?? theme.colorScheme.primary`
**v2 target** (per locked decision "check icon in accent color"):
```dart
// CHANGE included icon color:
color: included ? colors!.accent : colors!.hairline,
// Remove null-safety on colors (use ! not ?) since HoomiColors is always registered
```

**Import already present** (line 3): `import '../../../../core/theme/hoomi_colors.dart';` — no change needed.

---

## Shared Patterns

### HoomiColors Token Access
**Source:** `lib/core/widgets/hoomi_card.dart` line 27
**Apply to:** ALL files in this phase
```dart
final colors = Theme.of(context).extension<HoomiColors>()!;
```

### Deprecated colorScheme Aliases to Replace
**Source:** `lib/core/theme/hoomi_colors.dart` lines 236-293
**Apply to:** `tier_card.dart`, `paywall_screen.dart`, `feature_row.dart`

| colorScheme call (REMOVE) | HoomiColors token (USE) |
|---------------------------|------------------------|
| `theme.colorScheme.surface` | `colors.surface` |
| `theme.colorScheme.outlineVariant` | `colors.hairlineSoft` |
| `theme.colorScheme.primaryContainer` | `colors.accentSoft` |
| `theme.colorScheme.secondaryContainer` | `colors.surfaceAlt` |
| `theme.colorScheme.primary` | `colors.accent` |
| `theme.colorScheme.onPrimary` | `colors.accentInk` |
| `theme.colorScheme.onSurfaceVariant` | `colors.inkSoft` |
| `theme.colorScheme.error` | `colors.danger` |

### ConsumerStatefulWidget Structure
**Source:** `lib/features/auth/ui/login_screen.dart` lines 18-71
**Apply to:** All auth screen modifications
```dart
class XxxScreen extends ConsumerStatefulWidget {
  const XxxScreen({super.key, ...});
  @override
  ConsumerState<XxxScreen> createState() => _XxxScreenState();
}
class _XxxScreenState extends ConsumerState<XxxScreen> {
  // TextEditingController, GlobalKey<FormState>, bool flags
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) { ... }
}
```

### Form + Validation Pattern
**Source:** `lib/features/auth/ui/login_screen.dart` lines 33, 97-98, 300-302
**Apply to:** Login, Register (keep unchanged — only decoration changes)
```dart
final _formKey = GlobalKey<FormState>();
// In build():
Form(key: _formKey, child: Column(...))
// In submit:
if (!_formKey.currentState!.validate()) return;
```

### FieldGroup InputDecoration (v2 standard)
**Source:** RESEARCH.md Q3 — verified against prototype spec
**Apply to:** `login_screen.dart`, `register_screen.dart`, `forgot_password_screen.dart`
```dart
InputDecoration(
  filled: true,
  fillColor: colors.surfaceAlt,
  floatingLabelBehavior: FloatingLabelBehavior.never,
  labelText: null,
  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: colors.hairlineSoft)),
  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: colors.hairlineSoft)),
  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: colors.accent, width: 1.5)),
  errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: colors.danger)),
  focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: colors.danger, width: 1.5)),
)
```
**Critical:** All 5 border variants must be set. Setting only `border:` leaves Material defaults (blue focus, red error) overriding the FieldGroup style.

### Stacked Label Pattern (v2 standard)
**Source:** RESEARCH.md Q3 — prototype spec
**Apply to:** All `TextFormField` instances in auth screens
```dart
Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text('FIELD LABEL', style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, letterSpacing: 0.6, color: colors.inkMuted)),
    const SizedBox(height: 4),
    TextFormField(
      style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: colors.ink),
      decoration: InputDecoration(...FieldGroup decoration...),
      // preserve all existing: validator, textInputAction, obscureText, onChanged
    ),
  ],
)
```

---

## No Analog Found

None. All files have direct codebase analogs.

---

## Key Pitfalls (from RESEARCH.md)

1. **`displaySmall` ≠ 28/w800** — use raw `TextStyle(fontSize:28, fontWeight:FontWeight.w800, letterSpacing:-0.8, color:colors.ink)` directly
2. **All 5 InputDecoration border variants required** — `border`, `enabledBorder`, `focusedBorder`, `errorBorder`, `focusedErrorBorder`
3. **`HoomiCard(style:flat)` sets `colors.surfaceAlt` background** — conflicts with external `DecoratedBox` tier-specific color; handle by replacing HoomiCard with plain Padding in TierCard
4. **OIDC count != 2** — branch on `_oidcProviders.length`; use `Wrap` fallback for != 2
5. **PaywallScreen AppBar removal** — add manual back button (`context.pop`) if AppBar removed
6. **`assets/hoomi-logo.png` absent** — `HoomiMark` must use `Icons.home_rounded` icon fallback

---

## Metadata

**Analog search scope:** `lib/features/auth/ui/`, `lib/features/payments/ui/`, `lib/core/widgets/`, `lib/core/theme/`
**Files read:** 7 (auth_form_shell, login_screen, tier_card, feature_row, paywall_screen, hoomi_card, hoomi_colors)
**Pattern extraction date:** 2026-05-19
