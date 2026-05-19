---
phase: 36-auth-ui-restyling
plan: "02"
subsystem: auth-ui
tags: [widget, restyle, login-screen, field-group, oidc-grid, footer]
dependency_graph:
  requires:
    - 36-01 (HoomiMark widget, AuthFormShell v2, HoomiColors v2 tokens)
  provides:
    - LoginScreen v2 (lib/features/auth/ui/login_screen.dart)
  affects:
    - lib/features/auth/ui/login_screen.dart
tech_stack:
  added:
    - package:flutter/gestures.dart (TapGestureRecognizer — bundled with Flutter SDK, no new pub dep)
  patterns:
    - _fieldDecoration() private helper for FieldGroup InputDecoration (5 border variants)
    - Stacked label pattern: Text(toUpperCase, 12sp/w700/inkMuted) + SizedBox(4) + TextFormField
    - WidgetStateProperty.resolveWith for Checkbox accent fill
    - TapGestureRecognizer on RichText TextSpan for footer tap
    - OIDC length branch: Row(Expanded) for 2, Wrap(FractionallySizedBox) for other counts
key_files:
  created: []
  modified:
    - lib/features/auth/ui/login_screen.dart
decisions:
  - "Used _fieldDecoration() private method (not top-level function) per PATTERNS.md — keeps colors injected per build call"
  - "Connected chip shown conditionally on _ConnectionState.connected only; other states fallback to generic Chip — consistent with original logic"
  - "Footer uses TapGestureRecognizer with isSubmitting guard (null onTap when submitting) for correct disabled state"
  - "SizedBox(width: double.infinity, height: 44) wraps FilledButton for full-width + min 44dp touch target"
  - "Worktree was branched from old master (pre-36-01); fast-forward merged master to get HoomiColors v2 tokens before implementing"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-19"
  tasks_completed: 2
  files_created: 0
  files_modified: 1
requirements:
  - AUTHU-01
---

# Phase 36 Plan 02: LoginScreen v2 Field Restyling Summary

**One-liner:** LoginScreen restyled with FieldGroup InputDecoration (5 border variants, surfaceAlt fill), stacked uppercase labels, accent Checkbox/Forgot row, full-width FilledButton CTA, RichText footer, and OIDC 2-col Row / Wrap grid.

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Apply FieldGroup decoration to all three fields | aa32988 | lib/features/auth/ui/login_screen.dart |
| 2 | Wire remember/forgot row, OIDC grid, and footer TextSpan | aa32988 | lib/features/auth/ui/login_screen.dart |

Note: Both tasks were implemented atomically in a single commit since they target the same file and were completed in a single editing pass with no re-reads between tasks.

## What Was Built

### Task 1 — FieldGroup decoration + stacked labels

Added `_fieldDecoration(HoomiColors colors, {Widget? suffixIcon})` private method to `_LoginScreenState`:
- `filled: true, fillColor: colors.surfaceAlt`
- `floatingLabelBehavior: FloatingLabelBehavior.never, labelText: null`
- `contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8)`
- 5 border variants: `border` + `enabledBorder` (hairlineSoft), `focusedBorder` (accent/1.5), `errorBorder` (danger), `focusedErrorBorder` (danger/1.5)

Each of SERVER URL, EMAIL ADDRESS, PASSWORD wrapped in stacked Column:
- `Text(label.toUpperCase(), TextStyle(fontSize:12, fontWeight:w700, letterSpacing:0.6, color:colors.inkMuted))`
- `SizedBox(height: 4)`
- `TextFormField(style: TextStyle(fontSize:14, w400, colors.ink), decoration: _fieldDecoration(colors))`

PASSWORD field: eye `IconButton` with `tooltip: showPassword/hidePassword`, `color: colors.inkMuted`, passed as `suffixIcon`. `obscureText: _obscurePassword` preserved.

Connected chip: shown when `_connectionState == _ConnectionState.connected`:
- `backgroundColor: colors.success.withValues(alpha: 0.15)`, label `TextStyle(fontSize:12, w700, colors.success)`

Inter-field gap: `SizedBox(height: 8)` between each stacked Column.

### Task 2 — Remember/forgot row, OIDC grid, footer

**Remember/forgot row:**
- `Checkbox` with `WidgetStateProperty.resolveWith` → `colors.accent` when selected
- "Keep me signed in" label: `TextStyle(fontSize:12, w400, colors.inkSoft)`
- `TextButton("Forgot?")`: `TextStyle(fontSize:12, w700, colors.accent)`
- `SizedBox(height: 20)` before Sign In CTA

**Sign In CTA:**
- `SizedBox(width: double.infinity, height: 44, child: FilledButton(...))` — full-width + 44dp

**Footer (replaces Row+TextButton):**
- `Center(child: RichText(text: TextSpan(...)))` with `TapGestureRecognizer`
- Prefix: `12sp/w400/inkSoft` — `"${l10n.newToHoomi} "`
- CTA span: `12sp/w700/accent` — `l10n.createAccount`, tap guarded by `isSubmitting`

**OIDC grid (replaces vertical map):**
- `if (_oidcProviders.length == 2)` → `Row([Expanded(OutlinedButton), SizedBox(width:8), Expanded(OutlinedButton)])`
- `else` → `Wrap(spacing:8, runSpacing:8, children: [...FractionallySizedBox(widthFactor:0.48, child: OutlinedButton)])`
- Gap before divider: `SizedBox(height: HoomiSpacing.md)` (16dp)
- Gap after divider: `SizedBox(height: 16)`

**Preserved exactly:** `_formKey`, all validators, `authControllerProvider`, `AuthErrorBanner`, `_checkConnection`, `_submit`, `_launchOidc`, `_OrContinueWithDivider`.

## Deviations from Plan

### Deviation: Worktree base out-of-date (fast-forward merge required)

- **Found during:** Task 1 — analyze failed with 16 errors (undefined getters `accent`, `inkSoft`, etc.)
- **Issue:** Worktree was branched from master commit `9331073` (Phase 30 era), before plan 36-01 was merged. `HoomiColors` in worktree had v1 tokens (`primary`, `secondary`, etc.) not v2 tokens (`accent`, `inkSoft`, etc.)
- **Fix:** `git merge master` (fast-forward, 0 own commits, no conflicts) — brought worktree to `735a73e` which includes 36-01 HoomiColors v2
- **Classification:** Rule 3 (blocking issue) — auto-resolved

## Verification

```
flutter analyze lib/features/auth/ui/login_screen.dart
→ No issues found! (ran in 1.6s)
```

Grep checks — all pass:
```
obscureText count: 1    (>= 1 required)
focusedErrorBorder: 1   (>= 1 required)
colorScheme calls: 0    (expected: 0)
toUpperCase() calls: 3  (one per field label — correct)
TapGestureRecognizer: 1
FractionallySizedBox: 1
RichText: 1
```

## Known Stubs

None — all fields are wired to live controllers, all colors from HoomiColors extension, all strings from l10n.

## Threat Flags

None — purely presentational restyle. No new network endpoints, auth paths, file access, or schema changes.
- `obscureText: true` preserved on password field (T-36-02-01 mitigated)
- All validators preserved exactly (T-36-02-02 mitigated)

## Self-Check: PASSED

- [x] `lib/features/auth/ui/login_screen.dart` modified (worktree path)
- [x] Commit `aa32988` exists
- [x] `flutter analyze` clean — no issues found
- [x] `obscureText` present (security)
- [x] `focusedErrorBorder` present (5 border variants)
- [x] 0 `colorScheme.*` calls
- [x] 3 stacked toUpperCase labels (SERVER URL, EMAIL, PASSWORD)
- [x] `TapGestureRecognizer` in footer
- [x] `FractionallySizedBox` in OIDC Wrap fallback
- [x] `RichText` footer present
