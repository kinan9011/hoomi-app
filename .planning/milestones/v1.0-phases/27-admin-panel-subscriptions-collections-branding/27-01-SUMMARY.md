---
phase: 27-admin-panel-subscriptions-collections-branding
plan: "01"
subsystem: admin
tags: [freezed, json_serializable, dart, build_runner, models]

requires:
  - phase: 26-admin-panel-shell-users-unblock-requests
    provides: AdminUser, PaginatedUsers, UnblockRequest @freezed models and admin_models.dart base file

provides:
  - AdminSubscriptionTier @freezed model (no collision with enum SubscriptionTier in payments)
  - AdminSubscriptionTierInput @freezed model for POST/PUT body
  - PaginatedSubscriptionTiers @freezed model
  - UserSubscription @freezed model
  - PaginatedUserSubscriptions @freezed model
  - AdminCollection @freezed model with DateTime createdAt
  - BrandingSettings @freezed model with nullable logoUrl
  - BrandingInput @freezed model for PUT /branding
  - Stub methods fetchTiers/fetchCollections/fetchBranding on AdminRepository (TDD RED)

affects:
  - 27-02-subscriptions-tiers-controller
  - 27-03-collections-controller
  - 27-04-branding-controller
  - 27-05-admin-repository-extension

tech-stack:
  added: []
  patterns:
    - "@freezed with fromJson factory following existing admin_models.dart pattern"
    - "Named AdminSubscriptionTier to avoid conflict with enum SubscriptionTier in payments feature"
    - "Stub methods throw UnimplementedError for TDD RED phase"

key-files:
  created: []
  modified:
    - lib/features/admin/models/admin_models.dart
    - lib/features/admin/models/admin_models.freezed.dart
    - lib/features/admin/models/admin_models.g.dart
    - lib/features/admin/data/admin_repository.dart
    - test/features/admin/admin_repository_27_test.dart

key-decisions:
  - "Named AdminSubscriptionTier (not SubscriptionTier) to avoid collision with enum SubscriptionTier in lib/features/payments/models/subscription_models.dart"
  - "Added UnimplementedError stubs to AdminRepository so TDD RED tests fail at runtime not compile-time"
  - "Fixed test file type name from SubscriptionTier to AdminSubscriptionTier (Rule 1 bug fix)"

patterns-established:
  - "Admin model naming: prefix 'Admin' when public name would collide with existing enum/class"
  - "TDD RED via stub methods: throw UnimplementedError with plan reference for traceability"

requirements-completed: [ADM-01]

duration: 15min
completed: 2026-05-17
---

# Phase 27 Plan 01: Admin Models Summary

**7 @freezed admin models added to admin_models.dart (10 total), generated clean with build_runner, TDD RED tests verified at runtime**

## Performance

- **Duration:** ~15 min
- **Started:** 2026-05-17T00:00:00Z
- **Completed:** 2026-05-17T00:15:00Z
- **Tasks:** 1
- **Files modified:** 5

## Accomplishments

- Appended AdminSubscriptionTier, AdminSubscriptionTierInput, PaginatedSubscriptionTiers, UserSubscription, PaginatedUserSubscriptions, AdminCollection, BrandingSettings, BrandingInput to admin_models.dart (0 analyze errors)
- build_runner regenerated admin_models.freezed.dart and admin_models.g.dart without conflicts
- TDD RED tests (admin_repository_27_test.dart) now fail at runtime (UnimplementedError) instead of compile-time

## Task Commits

1. **Task 1: Append 7 @freezed models + build_runner** - `2c02463` (feat)

## Files Created/Modified

- `lib/features/admin/models/admin_models.dart` - 7 new @freezed models appended after existing 3
- `lib/features/admin/models/admin_models.freezed.dart` - Regenerated covering all 10 models
- `lib/features/admin/models/admin_models.g.dart` - Regenerated JSON serialization for all 10 models
- `lib/features/admin/data/admin_repository.dart` - 3 stub methods added (fetchTiers, fetchCollections, fetchBranding)
- `test/features/admin/admin_repository_27_test.dart` - Fixed type name SubscriptionTier → AdminSubscriptionTier

## Decisions Made

- Used `AdminSubscriptionTier` name to avoid collision with `enum SubscriptionTier` in payments feature
- Added `UnimplementedError` stubs to `AdminRepository` so TDD RED tests compile and fail at runtime

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed wrong type name in test file**
- **Found during:** Task 1 (verify done criteria)
- **Issue:** test/features/admin/admin_repository_27_test.dart used `SubscriptionTier` instead of `AdminSubscriptionTier`, causing compile error
- **Fix:** Replaced `List<SubscriptionTier>` with `List<AdminSubscriptionTier>` in the test assertion
- **Files modified:** test/features/admin/admin_repository_27_test.dart
- **Verification:** Test now compiles and fails at runtime (UnimplementedError) as expected for TDD RED
- **Committed in:** 2c02463

**2. [Rule 2 - Missing Critical] Added stub methods to AdminRepository for TDD RED compliance**
- **Found during:** Task 1 (running flutter test)
- **Issue:** Tests called `fetchTiers`, `fetchCollections`, `fetchBranding` which didn't exist on AdminRepository — tests failed with compile errors, not RED test failures
- **Fix:** Added 3 stub methods throwing `UnimplementedError` with plan references (27-02, 27-03, 27-04)
- **Files modified:** lib/features/admin/data/admin_repository.dart
- **Verification:** flutter test shows 3 RED failures (UnimplementedError at runtime), 8 existing tests still GREEN
- **Committed in:** 2c02463

---

**Total deviations:** 2 auto-fixed (1 bug, 1 missing critical)
**Impact on plan:** Both auto-fixes required for TDD RED compliance. No scope creep.

## Issues Encountered

None beyond the auto-fixed deviations above.

## Known Stubs

| File | Method | Reason |
|------|--------|--------|
| lib/features/admin/data/admin_repository.dart | fetchTiers() | TDD RED stub — implemented in plan 27-02 |
| lib/features/admin/data/admin_repository.dart | fetchCollections() | TDD RED stub — implemented in plan 27-03 |
| lib/features/admin/data/admin_repository.dart | fetchBranding() | TDD RED stub — implemented in plan 27-04 |

## Next Phase Readiness

- All 7 new @freezed models available for plans 27-02 through 27-05
- TDD RED tests established for AdminRepository Phase 27 methods
- No blockers

---
*Phase: 27-admin-panel-subscriptions-collections-branding*
*Completed: 2026-05-17*
