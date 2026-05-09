---
phase: 4
slug: dashboard
status: draft
nyquist_compliant: true
wave_0_complete: true
created: 2026-05-09
---

# Phase 4 - Validation Strategy

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter test |
| **Config file** | `analysis_options.yaml`, `l10n.yaml` |
| **Quick run command** | `flutter test test/features/dashboard/dashboard_models_test.dart test/features/dashboard/dashboard_repository_test.dart test/features/dashboard/dashboard_controller_test.dart` |
| **Full suite command** | `flutter test test/features/dashboard && flutter test` |
| **Estimated runtime** | ~90 seconds for dashboard tests, project-dependent for full suite |

## Sampling Rate

- **After every task commit:** Run the focused test named in that plan.
- **After every plan wave:** Run `flutter test test/features/dashboard`.
- **Before `$gsd-verify-work`:** Run code generation, analysis, dashboard tests, and full Flutter tests.
- **Max feedback latency:** one plan wave.

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 04-01-01 | 04-01 | 1 | DASH-01 | T-04-01 | Backend JSON parsed into immutable models without raw maps leaking upward | unit | `flutter test test/features/dashboard/dashboard_models_test.dart` | yes | pending |
| 04-02-01 | 04-02 | 2 | DASH-02 | T-04-02 | Repository calls only authenticated, scoped backend endpoints | unit | `flutter test test/features/dashboard/dashboard_repository_test.dart` | yes | pending |
| 04-03-01 | 04-03 | 3 | DASH-03 | T-04-03 | Partial failures preserve successful section data | unit | `flutter test test/features/dashboard/dashboard_controller_test.dart` | yes | pending |
| 04-04-01 | 04-04 | 4 | DASH-04 | T-04-04 | Dashboard copy is localized and stats remain read-only | widget | `flutter test test/features/dashboard/dashboard_screen_test.dart` | yes | pending |
| 04-05-01 | 04-05 | 5 | DASH-04 | T-04-05 | Recent rows and maintenance rows do not navigate or edit | widget | `flutter test test/features/dashboard/dashboard_screen_test.dart` | yes | pending |
| 04-06-01 | 04-06 | 6 | DASH-05, INTG-05 | T-04-06 | Refresh keeps usable data visible and verification commands pass | widget/full | `flutter test test/features/dashboard && flutter analyze --no-fatal-infos` | yes | pending |

## Wave 0 Requirements

Existing infrastructure covers Phase 4 requirements:
- Flutter test is already configured.
- Fake Dio adapter tests already exist in auth repository tests.
- Provider override widget tests already exist in router and smoke tests.
- L10n generation is already configured.

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Linux smoke run | INTG-05 | Requires local desktop runtime | Run `flutter run -d linux`, authenticate or use the available local flow, and confirm `/dashboard` renders without layout overflow. |

## Validation Sign-Off

- [x] All tasks have automated verification or existing infrastructure.
- [x] Sampling continuity: no 3 consecutive tasks without automated verify.
- [x] Wave 0 covers all missing references.
- [x] No watch-mode flags.
- [x] Feedback latency stays within one plan wave.

**Approval:** draft 2026-05-09
