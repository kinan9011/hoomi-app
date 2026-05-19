---
phase: 27
plan: "00"
subsystem: admin
tags: [tdd, red-baseline, controllers, subscriptions, collections, branding]
requires: [26-08-SUMMARY.md]
provides: [stub-controllers-27, test-baseline-27]
affects: []
tech-stack:
  added: []
  patterns:
    - StateNotifier<XState> with .initial() const constructor
    - copyWith with clearXxx booleans
    - sectionError + isSubmitting pattern
    - load() auto-called on provider construction via ..load()
key-files:
  created:
    - lib/features/admin/controllers/subscription_tiers_controller.dart
    - lib/features/admin/controllers/user_subscriptions_controller.dart
    - lib/features/admin/controllers/collections_controller.dart
    - lib/features/admin/controllers/branding_controller.dart
    - test/features/admin/subscription_tiers_controller_test.dart
    - test/features/admin/user_subscriptions_controller_test.dart
    - test/features/admin/collections_controller_test.dart
    - test/features/admin/branding_controller_test.dart
    - test/features/admin/admin_repository_27_test.dart
  modified: []
key-decisions:
  - "4 stub controllers reference missing model types (SubscriptionTier, UserSubscription, AdminCollection, BrandingSettings, SubscriptionTierInput, BrandingInput) and missing AdminRepository methods — compile-time RED gate"
  - "5 test files cover: 5 STR (tiers CRUD), 5 USR-SUB (pagination + bulk + select), 3 COL (load/error/delete), 5 BRD (load/save/logo), 3 REPO27 (fetch methods) = 21 tests total"
  - "admin_repository_27_test.dart tests AdminRepository directly with MockDio for fetchTiers, fetchCollections, fetchBranding"
requirements-completed: []
duration: "8 min"
completed: "2026-05-17"
---

# Phase 27 Plan 00: RED Baseline — Stub Controllers + Failing Tests Summary

4 stub controller files + 5 test files creating 21 compile-time-failing tests as the TDD RED gate for Phase 27 admin subscriptions, collections, and branding controllers.

**Duration:** 8 min | **Start:** 2026-05-17T00:08:25Z | **End:** 2026-05-17T00:16:00Z
**Tasks:** 1 completed | **Files:** 9 created

## What Was Built

### Stub Controllers (4 files)

All follow Phase 26 patterns exactly:

- `subscription_tiers_controller.dart` — `SubscriptionTiersState` + `SubscriptionTiersController` with `load()`, `createTier()`, `updateTier()`, `deleteTier()`. References `SubscriptionTier`, `SubscriptionTierInput` (not yet in models).
- `user_subscriptions_controller.dart` — `UserSubscriptionsState` + `UserSubscriptionsController` with `load()`, `loadMore()`, `assignTier()`, `bulkAssign()`, `toggleSelect()`, `clearSelection()`. References `UserSubscription`, `PaginatedUserSubscriptions` (not yet in models). Mirrors `UsersController` pagination pattern.
- `collections_controller.dart` — `CollectionsState` + `CollectionsController` with `load()`, `deleteCollection()`. Uses `deletingId` action-in-flight pattern. References `AdminCollection` (not yet in models).
- `branding_controller.dart` — `BrandingState` + `BrandingController` with `load()`, `save()`, `pickLogo()`, `deleteLogo()`. References `BrandingSettings`, `BrandingInput` (not yet in models).

### Test Files (5 files, 21 tests)

| File | Tests | IDs |
|------|-------|-----|
| `subscription_tiers_controller_test.dart` | 5 | STR-01..05 |
| `user_subscriptions_controller_test.dart` | 5 | USR-SUB-01..05 |
| `collections_controller_test.dart` | 3 | COL-01..03 |
| `branding_controller_test.dart` | 5 | BRD-01..05 |
| `admin_repository_27_test.dart` | 3 | REPO27-01..03 |

## RED Gate Verification

All 21 tests fail at compile-time:
- `subscription_tiers_controller_test.dart` — `Error: Type 'SubscriptionTier' not found`
- `user_subscriptions_controller_test.dart` — `Error: Type 'UserSubscription' not found`
- `collections_controller_test.dart` — `Error: Type 'AdminCollection' not found`
- `branding_controller_test.dart` — `Error: Type 'BrandingSettings' not found`
- `admin_repository_27_test.dart` — `Error: 'SubscriptionTier' isn't a type` + missing repo methods

Result: `00:00 +0 -5: Some tests failed` — RED confirmed.

## Commits

| Hash | Message |
|------|---------|
| 299ce18 | test(27-00): RED baseline — 4 stub controllers + 5 test files (21 failing tests) |

## Deviations from Plan

None - plan executed exactly as written.

## Next Step

Ready for 27-01: Add new model classes to `admin_models.dart` (GREEN for models). After models exist, controller tests will advance from compile-error to runtime failures — full GREEN requires repo methods in 27-03.

## Self-Check: PASSED

- `lib/features/admin/controllers/subscription_tiers_controller.dart` — EXISTS
- `lib/features/admin/controllers/user_subscriptions_controller.dart` — EXISTS
- `lib/features/admin/controllers/collections_controller.dart` — EXISTS
- `lib/features/admin/controllers/branding_controller.dart` — EXISTS
- `test/features/admin/subscription_tiers_controller_test.dart` — EXISTS
- `test/features/admin/user_subscriptions_controller_test.dart` — EXISTS
- `test/features/admin/collections_controller_test.dart` — EXISTS
- `test/features/admin/branding_controller_test.dart` — EXISTS
- `test/features/admin/admin_repository_27_test.dart` — EXISTS
- Commit 299ce18 — EXISTS (git log verified)
- All 21 tests FAIL (RED gate confirmed)
