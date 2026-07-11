---
phase: 41-auth-and-public-flows
plan: "05"
subsystem: payments
tags: [paywall, loading-indicator, subscription, riverpod]
dependency_graph:
  requires: [41-01]
  provides: [AUTH-04]
  affects: [lib/features/payments/ui/screens/paywall_screen.dart]
tech_stack:
  added: []
  patterns: [ref.listen auto-clear, inline LinearProgressIndicator, mounted guard]
key_files:
  modified:
    - lib/features/payments/ui/screens/paywall_screen.dart
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - D-11: No new screen — modification to existing PaywallScreen only
  - D-12: _isPurchasing set true after _purchasePremium() succeeds; cleared via ref.listen on premium tier
  - D-13: Indicator is full-width LinearProgressIndicator + centered text; tier buttons stay enabled
metrics:
  duration: ~10m
  completed: "2026-05-20"
  tasks_completed: 1
  tasks_total: 1
---

# Phase 41 Plan 05: PaywallScreen Purchase Processing Indicator Summary

**One-liner:** Inline LinearProgressIndicator + "Activating your subscription…" text activates after IAP succeeds and auto-clears when subscriptionStatusNotifierProvider resolves to premium tier.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add _isPurchasing state and inline loading indicator | e377969 | paywall_screen.dart, app_localizations*.dart |

## What Was Built

- `_isPurchasing = false` bool added to `_PaywallScreenState`
- `_purchasePremium()` success path sets `_isPurchasing = true` via mounted-guarded setState (before finally block)
- `ref.listen(subscriptionStatusNotifierProvider, ...)` in `build()` watches for `SubscriptionTier.premium` and clears `_isPurchasing = false`
- Scaffold body restructured: SafeArea wraps a Column; `if (_isPurchasing)` block prepends `LinearProgressIndicator` (accent/accentSoft colors) + Padding/Text with `l10n.payActivating`; existing SingleChildScrollView wrapped in `Expanded`
- Tier card buttons remain enabled during `_isPurchasing` (D-13)
- `flutter gen-l10n` run to expose `payActivating` getter — key existed in ARB from plan 41-01 but generated dart had not been regenerated

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Regenerated app_localizations to expose payActivating getter**
- **Found during:** Task 1 verification (flutter analyze)
- **Issue:** `payActivating` key existed in `app_en.arb` (added by plan 41-01) but `AppLocalizations.payActivating` getter was missing in generated dart files
- **Fix:** Ran `flutter gen-l10n` to regenerate all localizations; staged all four affected files
- **Files modified:** lib/l10n/app_localizations.dart, app_localizations_en.dart, app_localizations_ar.dart
- **Commit:** e377969 (included in same task commit)

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- [x] `lib/features/payments/ui/screens/paywall_screen.dart` exists and modified
- [x] `flutter analyze` reports no issues
- [x] `_isPurchasing` appears 7 times in paywall_screen.dart
- [x] Commit e377969 exists
