---
phase: 24
slug: settings-roles-notifiers-shared-links
status: draft
nyquist_compliant: false
wave_0_complete: false
created: 2026-05-16
---

# Phase 24 — Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

---

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | flutter_test |
| **Config file** | pubspec.yaml |
| **Quick run command** | `flutter test test/features/settings/ --no-pub` |
| **Full suite command** | `flutter test test/features/settings/ test/core/routing/ --no-pub` |
| **Estimated runtime** | ~15 seconds |

---

## Sampling Rate

- **After every task commit:** Run `flutter test test/features/settings/ --no-pub`
- **After every plan wave:** Run `flutter test test/features/settings/ test/core/routing/ --no-pub`
- **Before `/gsd-verify-work`:** Full suite must be green
- **Max feedback latency:** 30 seconds

---

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Test Type | Automated Command | Status |
|---------|------|------|-------------|-----------|-------------------|--------|
| 24-01-01 | 01 | 1 | models + repo | unit | `flutter analyze lib/ --no-fatal-infos` | ⬜ pending |
| 24-01-02 | 01 | 1 | RED stubs | unit | `flutter test test/features/settings/ --no-pub` | ⬜ pending |
| 24-02-01 | 02 | 2 | ROL-01/02 | unit | `flutter test test/features/settings/roles_controller_test.dart` | ⬜ pending |
| 24-03-01 | 03 | 2 | NOT-01/02 | unit | `flutter test test/features/settings/notifiers_controller_test.dart` | ⬜ pending |
| 24-04-01 | 04 | 2 | SHR-01/02 | unit | `flutter test test/features/settings/shares_controller_test.dart` | ⬜ pending |
| 24-05-01 | 05 | 3 | RolesScreen | unit | `flutter analyze lib/ --no-fatal-infos` | ⬜ pending |
| 24-06-01 | 06 | 3 | NotifiersScreen | unit | `flutter analyze lib/ --no-fatal-infos` | ⬜ pending |
| 24-07-01 | 07 | 3 | SharesScreen | unit | `flutter analyze lib/ --no-fatal-infos` | ⬜ pending |
| 24-08-01 | 08 | 4 | routing + l10n | widget | `flutter test test/core/routing/ --no-pub` | ⬜ pending |

*Status: ⬜ pending · ✅ green · ❌ red · ⚠️ flaky*

---

## Wave 0 Requirements

- [ ] `test/features/settings/roles_controller_test.dart` — RED stubs for ROL-01, ROL-02
- [ ] `test/features/settings/notifiers_controller_test.dart` — RED stubs for NOT-01, NOT-02
- [ ] `test/features/settings/shares_controller_test.dart` — RED stubs for SHR-01, SHR-02
- [ ] `test/core/routing/settings_roles_route_test.dart` — RED stub for RTE-02

*Existing infrastructure (flutter_test + mocktail) covers all phase requirements.*

---

## Manual-Only Verifications

| Behavior | Why Manual | Test Instructions |
|----------|------------|-------------------|
| Role permission toggles render correctly | Widget rendering | Navigate to /settings/roles, create role, verify checkboxes grouped by category |
| Notifier test fire shows result SnackBar | Network call | Navigate to /settings/notifiers, create notifier, tap test button |
| Share link copy works | Clipboard | Navigate to /settings/shares, create share, tap copy, verify clipboard |

---

## Validation Sign-Off

- [ ] All tasks have `<automated>` verify or Wave 0 dependencies
- [ ] Sampling continuity: no 3 consecutive tasks without automated verify
- [ ] Wave 0 covers all MISSING references
- [ ] No watch-mode flags
- [ ] Feedback latency < 30s
- [ ] `nyquist_compliant: true` set in frontmatter

**Approval:** pending
