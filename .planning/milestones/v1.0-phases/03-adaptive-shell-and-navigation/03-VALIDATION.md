---
phase: 3
slug: adaptive-shell-and-navigation
status: draft
nyquist_compliant: true
wave_0_complete: true
created: 2026-05-09
---

# Phase 3 - Validation Strategy

> Per-phase validation contract for feedback sampling during execution.

## Test Infrastructure

| Property | Value |
|----------|-------|
| **Framework** | Flutter widget tests |
| **Config file** | `analysis_options.yaml`, `pubspec.yaml` |
| **Quick run command** | `flutter test test/core/routing test/core/widgets/feature_placeholder_view_test.dart test/app_smoke_test.dart` |
| **Full suite command** | `flutter test` |
| **Estimated runtime** | ~60-120 seconds |

## Sampling Rate

- **After every task commit:** Run the plan-specific `flutter test ...` command.
- **After every plan wave:** Run `flutter analyze --no-fatal-infos` and `flutter test`.
- **Before `$gsd-verify-work`:** Full suite must be green.
- **Max feedback latency:** 120 seconds for focused widget tests.

## Per-Task Verification Map

| Task ID | Plan | Wave | Requirement | Threat Ref | Secure Behavior | Test Type | Automated Command | File Exists | Status |
|---------|------|------|-------------|------------|-----------------|-----------|-------------------|-------------|--------|
| 03-01-01 | 03-01 | 1 | NAV-01, NAV-02 | T-03-01 | Protected routes redirect by auth state | widget | `flutter test test/core/routing/app_router_test.dart` | yes | pending |
| 03-02-01 | 03-02 | 2 | NAV-03, NAV-04 | T-03-02 | Shell does not expose wrong navigation surface | widget | `flutter test test/core/routing/adaptive_shell_test.dart` | yes | pending |
| 03-03-01 | 03-03 | 2 | NAV-05 | T-03-03 | Sign out uses auth controller logout | widget | `flutter test test/core/routing/module_drawer_test.dart` | yes | pending |
| 03-04-01 | 03-04 | 3 | NAV-04, NAV-06 | T-03-04 | Placeholders do not read future feature data | widget | `flutter test test/core/widgets/feature_placeholder_view_test.dart test/core/routing/app_router_test.dart` | yes | pending |
| 03-05-01 | 03-05 | 4 | NAV-01 to NAV-06 | T-03-05 | App root uses router and preserves auth gating | integration widget | `flutter test test/app_smoke_test.dart test/core/routing` | yes | pending |

## Wave 0 Requirements

Existing Flutter test infrastructure covers this phase. No separate Wave 0 installation is required.

## Manual-Only Verifications

| Behavior | Requirement | Why Manual | Test Instructions |
|----------|-------------|------------|-------------------|
| Linux smoke run | INTG-05 | Host packages or display availability can block local desktop launch | Run `flutter build linux --debug`; if host tooling blocks it, record the exact blocker in the execution summary. |

## Validation Sign-Off

- [x] All tasks have automated verification or a documented manual fallback.
- [x] Sampling continuity: no 3 consecutive tasks without automated verification.
- [x] Wave 0 covers all missing references.
- [x] No watch-mode flags.
- [x] Feedback latency target under 120 seconds for focused tests.
- [x] `nyquist_compliant: true` set in frontmatter.

**Approval:** draft 2026-05-09
