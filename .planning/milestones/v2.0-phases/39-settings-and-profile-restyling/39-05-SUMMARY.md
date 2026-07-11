---
phase: 39
plan: "05"
subsystem: profile/security
tags: [ui, restyling, flutter, material3, hoomi-colors]
dependency_graph:
  requires: []
  provides: [SecurityTotpSection-card, SecurityWebAuthnSection-card]
  affects: [security_screen.dart]
tech_stack:
  added: []
  patterns: [Pattern-E-48dp-icon-header, Pattern-F-FilledButton, surfaceAlt-card]
key_files:
  modified:
    - lib/features/profile/ui/widgets/security_totp_section.dart
    - lib/features/profile/ui/widgets/security_webauthn_section.dart
  created: []
decisions:
  - HoomiSpacing.radiusSm does not exist; used HoomiSpacing.radiusMd (8dp) for both icon container and card border radius — consistent with Phase 38/39 codebase
  - HoomiTypography.body does not exist as static getter; used inline TextStyle(fontSize: 14, fontWeight: FontWeight.w400) for description text
  - WebAuthn FilledButton onPressed uses SnackBar('Coming soon') — per plan spec, registration flow not yet implemented
metrics:
  duration: "3 minutes"
  completed: "2026-05-19"
  tasks_completed: 2
  files_modified: 2
---

# Phase 39 Plan 05: Security Section Card Restyling Summary

Wrapped `SecurityTotpSection` and `SecurityWebAuthnSection` each in surfaceAlt Card with Pattern E 48dp accentSoft icon header and Pattern F FilledButton primary action, replacing bare Cards and outer section Text headers.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 39-05-T1 | Add card wrap + Pattern E header + Pattern F FilledButton to SecurityTotpSection | 6a48827 |
| 39-05-T2 | Add card wrap + Pattern E header + Pattern F FilledButton to SecurityWebAuthnSection | 31cb503 |

## What Was Built

**SecurityTotpSection** (`security_totp_section.dart`):
- `_buildDisabledCard`: Card(surfaceAlt, elevation 0, radiusMd) → Padding(md) → Column with Pattern E header (phone_iphone_outlined, "Authenticator App"), description text (inkMuted), Pattern F FilledButton (accent bg, "Set Up Authenticator")
- `_buildEnabledCard`: same Card structure, Pattern E header, enabled status row (check_circle icon), recovery codes text, OutlinedButton for Regenerate, Pattern F FilledButton (danger bg, "Remove Authenticator")
- `_buildQrView` and `_buildPinInputView`: updated existing Cards to surfaceAlt color
- Removed outer `Text(l10n.securityTotpSection)` header from `build()` — Pattern E card header replaces it
- Added HoomiColors import; removed unused ThemeData in `build()`

**SecurityWebAuthnSection** (`security_webauthn_section.dart`):
- Replaced ListTile/bare Card with Card(surfaceAlt, elevation 0, radiusMd) → Padding(md) → Column
- Pattern E header: Icons.fingerprint, "Passkey / WebAuthn"
- Description text: count-aware ("Use a passkey..." or "You have N passkey(s) registered.")
- Pattern F FilledButton: "Register Passkey" (count==0) or "Manage Passkeys" (count>0)
- Removed "Coming Soon" Chip and outer section Text header
- Added HoomiColors import

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Bug] HoomiSpacing.radiusSm does not exist**
- **Found during:** Task 1 (flutter analyze)
- **Issue:** UI-SPEC references `HoomiSpacing.radiusSm` for icon container radius, but the actual `HoomiSpacing` class has no `radiusSm` constant
- **Fix:** Used `HoomiSpacing.radiusMd` (8dp) for icon container border radius — consistent with Phase 38 card implementations (maintenance_entry_card.dart, more_menu_screen.dart both use `radiusMd` for containers)
- **Files modified:** security_totp_section.dart, security_webauthn_section.dart

**2. [Rule 3 - Bug] HoomiTypography.body static getter does not exist**
- **Found during:** Task 1 (plan analysis before writing)
- **Issue:** Plan and UI-SPEC reference `HoomiTypography.body` as a static TextStyle, but `HoomiTypography` has no such static getter
- **Fix:** Used inline `TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: colors.inkMuted)` for description text — matches the 14sp/w400 spec from UI-SPEC typography table

## Known Stubs

| Stub | File | Line | Reason |
|------|------|------|--------|
| `SnackBar(content: Text('Coming soon'))` | security_webauthn_section.dart | 88 | WebAuthn registration flow not yet implemented. Plan spec (Task 2, step 5) explicitly permits SnackBar placeholder. Intentional — matches original "Coming Soon" Chip behavior |

## Verification

```
flutter analyze lib/features/profile/ui/widgets/
```
Result: No issues found.

SecurityAuthLinksSection and SecurityDangerZone files are unchanged.

## Self-Check: PASSED

- [x] security_totp_section.dart exists and was committed (6a48827)
- [x] security_webauthn_section.dart exists and was committed (31cb503)
- [x] flutter analyze lib/features/profile/ui/widgets/ — No issues found
- [x] _buildDisabledCard returns Card(colors.surfaceAlt, elevation 0, radiusMd)
- [x] Pattern E header: Icons.phone_iphone_outlined, "Authenticator App" (16/w700/ink)
- [x] Pattern E header: Icons.fingerprint, "Passkey / WebAuthn" (16/w700/ink)
- [x] Pattern F FilledButton: accent bg for TOTP setup, danger bg for TOTP remove
- [x] Pattern F FilledButton: accent bg for WebAuthn register/manage
- [x] "Coming Soon" Chip removed from WebAuthn section
- [x] 48dp Container: accentSoft background, radiusMd radius, Icon(size:24, color:colors.accent)
