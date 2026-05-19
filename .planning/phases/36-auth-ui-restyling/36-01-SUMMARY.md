---
phase: 36-auth-ui-restyling
plan: "01"
subsystem: auth-ui
tags: [widget, restyle, hoomi-mark, auth-form-shell]
dependency_graph:
  requires: []
  provides:
    - HoomiMark widget (lib/core/widgets/hoomi_mark.dart)
    - AuthFormShell v2 (lib/features/auth/ui/auth_form_shell.dart)
  affects:
    - lib/features/auth/ui/login_screen.dart
    - lib/features/auth/ui/register_screen.dart
    - lib/features/auth/ui/two_factor_screen.dart
    - lib/features/auth/ui/forgot_password_screen.dart
    - lib/features/auth/ui/blocked_screen.dart
tech_stack:
  added: []
  patterns:
    - HoomiColors extension access via Theme.of(context).extension<HoomiColors>()!
    - Raw TextStyle (no textTheme.*) for precise spec-matched typography
key_files:
  created:
    - lib/core/widgets/hoomi_mark.dart
  modified:
    - lib/features/auth/ui/auth_form_shell.dart
decisions:
  - "Used Icons.home_rounded icon fallback (not asset) per RESEARCH.md Q8 — assets/hoomi-logo.png does not exist in repo"
  - "Applied EdgeInsets.fromLTRB(24, 28, 24, 16) to both narrow and wide layouts; wide layout keeps its HoomiCard+ConstrainedBox(520) wrapper"
  - "CrossAxisAlignment.start on Column eliminates need for explicit textAlign on Text children"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-19"
  tasks_completed: 2
  files_created: 1
  files_modified: 1
requirements:
  - AUTHU-01
  - AUTHU-02
  - AUTHU-03
---

# Phase 36 Plan 01: HoomiMark + AuthFormShell v2 Summary

**One-liner:** HoomiMark icon widget (accentSoft container, home_rounded icon) and AuthFormShell v2 restyle (left-aligned logo, 28/w700/−0.8 heading, inkSoft subtitle, fromLTRB(24,28,24,16) padding).

## Tasks Completed

| # | Name | Commit | Files |
|---|------|--------|-------|
| 1 | Create HoomiMark widget | e6e5ec4 | lib/core/widgets/hoomi_mark.dart (new) |
| 2 | Restyle AuthFormShell to v2 | fb80ce4 | lib/features/auth/ui/auth_form_shell.dart |

## What Was Built

### Task 1 — HoomiMark widget
New `StatelessWidget` at `lib/core/widgets/hoomi_mark.dart`:
- `const HoomiMark({super.key, this.size = 48.0})`
- Container: `width:size, height:size`, `color:colors.accentSoft`, `borderRadius:size*0.28`
- Child: `Icon(Icons.home_rounded, color:colors.accent, size:size*0.56)` wrapped in `Center`

### Task 2 — AuthFormShell v2
Replaced v1 centered layout with spec-compliant v2:
- Removed `theme.colorScheme.*` and `theme.textTheme.*` calls entirely
- Padding: `EdgeInsets.fromLTRB(24, 28, 24, 16)` (was `symmetric(h:xl,v:xl)`)
- Column: `CrossAxisAlignment.start` (was `.stretch`)
- Logo: `const HoomiMark(size: 48)` bare at column start (was `Center(Container(56×56, primaryContainer))`)
- Spacer after logo: `SizedBox(height: 28)` (was `HoomiSpacing.xl = 32`)
- Heading: `TextStyle(fontSize:28, fontWeight:w700, letterSpacing:-0.8, color:colors.ink)` (was `displaySmall` centered)
- Spacer after heading: `SizedBox(height: 8)` (was `HoomiSpacing.sm = 8`)
- Subtitle: `TextStyle(fontSize:14, fontWeight:w400, color:colors.inkSoft, height:1.5)` (was `bodyLarge` centered)
- Spacer after subtitle: `SizedBox(height: 24)` (was `HoomiSpacing.xl = 32`)
- Wide-screen responsive logic (≥720px HoomiCard + ConstrainedBox(520)) preserved unchanged

**Cascade effect:** TwoFactorScreen, ForgotPasswordScreen, and BlockedScreen all compose `AuthFormShell(title:, subtitle:, child:)` — they inherit v2 automatically with zero additional changes.

## Deviations from Plan

None — plan executed exactly as written.

Note: The plan's `must_haves` listed `fontWeight: w700`; the CONTEXT.md decisions listed `w800`. The PLAN.md task action is authoritative per plan hierarchy — `w700` used as specified in the task `<action>` block.

## Verification

```
flutter analyze lib/core/widgets/hoomi_mark.dart lib/features/auth/ui/auth_form_shell.dart
→ No issues found!
```

Grep check — zero matches for old tokens:
```
grep -n "colorScheme|displaySmall|TextAlign.center|HoomiSpacing" auth_form_shell.dart
→ (no output)
```

## Known Stubs

None — widget renders live design tokens from HoomiColors extension.

## Threat Flags

None — purely presentational widget layer, no auth logic, no network calls, no new trust boundaries.

## Self-Check: PASSED

- [x] `lib/core/widgets/hoomi_mark.dart` exists
- [x] `lib/features/auth/ui/auth_form_shell.dart` updated
- [x] Commit e6e5ec4 exists (Task 1)
- [x] Commit fb80ce4 exists (Task 2)
- [x] `flutter analyze` clean on both files
- [x] No colorScheme.*, displaySmall, TextAlign.center remaining in auth_form_shell.dart
