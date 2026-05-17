---
phase: 27-admin-panel-subscriptions-collections-branding
plan: "03"
subsystem: api
tags: [dio, flutter, admin, repository, subscription, collections, branding, multipart]

requires:
  - phase: 27-02
    provides: "7 new @freezed models in admin_models.dart (AdminSubscriptionTier, AdminSubscriptionTierInput, PaginatedUserSubscriptions, UserSubscription, AdminCollection, BrandingSettings, BrandingInput)"
  - phase: 26-admin-panel-shell-users-unblock-requests
    provides: "_guard() pattern and AdminRepository base with 8 existing methods"

provides:
  - "13 new AdminRepository methods covering subscription tiers CRUD, user subscription assignment, collections, and branding"
  - "uploadLogo using FormData + MultipartFile.fromFileSync for multipart upload"

affects:
  - 27-04-subscription-tiers-controller
  - 27-05-collections-branding-controllers
  - 27-06-admin-shell-extension
  - 27-07-subscriptions-screen
  - 27-08-collections-branding-screens

tech-stack:
  added: []
  patterns:
    - "Dual-shape list parsing: data is List ? data : (data as Map)['items'] as List? ?? []"
    - "FormData.fromMap + MultipartFile.fromFileSync for logo upload"
    - "All methods wrap Dio calls in _guard() for unified error mapping"

key-files:
  created: []
  modified:
    - lib/features/admin/data/admin_repository.dart

key-decisions:
  - "Replaced 3 UnimplementedError stubs with 13 full implementations — plan 27-00 had only 3 stub placeholders, all 13 methods now fully implemented"
  - "Used MultipartFile.fromFileSync (sync) instead of fromFile (async) to match Dio 5.x API"
  - "fetchTiers() signature changed from ({page, pageSize}) to () — stubs had pagination params not in the plan spec"

patterns-established:
  - "Subscription tier CRUD via /api/v1/admin/subscription/tiers endpoints"
  - "User tier assignment via PUT /api/v1/admin/subscription/users/{userId}"
  - "Bulk assign via POST /api/v1/admin/subscription/users/bulk with {userIds, tierId} body"
  - "Branding: text save then logo upload sequentially"

requirements-completed: [ADM-03]

duration: 10min
completed: 2026-05-17
---

# Phase 27 Plan 03: AdminRepository — 13 New Methods Summary

**AdminRepository extended with full Dio implementations for subscription tiers CRUD, user tier assignment, bulk assign, collections list/delete, and branding load/save/logo — replacing all UnimplementedError stubs.**

## Performance

- **Duration:** ~10 min
- **Started:** 2026-05-17T00:00:00Z
- **Completed:** 2026-05-17T00:10:00Z
- **Tasks:** 1
- **Files modified:** 1

## Accomplishments

- Replaced 3 stub methods and added 10 net-new methods — total 13 new methods on AdminRepository
- All 13 methods use `_guard()` wrapper with proper typed return values from admin_models.dart
- `uploadLogo` uses `FormData.fromMap({'file': MultipartFile.fromFileSync(filePath)})` for multipart upload
- `flutter analyze` reports 0 errors

## Task Commits

1. **Task 1: Append 13 new methods to AdminRepository** - `bca3dd5` (feat)

**Plan metadata:** (docs commit follows)

## Files Created/Modified

- `lib/features/admin/data/admin_repository.dart` - 13 new methods added (122 insertions, 15 deletions of stubs)

## Decisions Made

- Used `MultipartFile.fromFileSync` (synchronous) rather than async `fromFile` — matches Dio 5.x API where `fromFile` is async and would require `await` inside `FormData.fromMap`; `fromFileSync` fits cleanly in the lambda passed to `_guard()`
- `fetchTiers()` given no pagination params (matches plan spec) — the stub had `{page, pageSize}` params which were removed
- Both `fetchTiers` and `fetchCollections` use dual-shape list parsing (same as `fetchUnblockRequests`) to handle either `List` or `{items: [...]}` response envelopes

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] fetchTiers stub had wrong signature**
- **Found during:** Task 1
- **Issue:** Existing stub had `fetchTiers({int page = 1, int pageSize = 20})` — paginated params not in plan spec
- **Fix:** Replaced with `fetchTiers()` matching plan's exact signature
- **Files modified:** lib/features/admin/data/admin_repository.dart
- **Verification:** flutter analyze 0 errors
- **Committed in:** bca3dd5

---

**Total deviations:** 1 auto-fixed (signature mismatch in existing stub)
**Impact on plan:** Signature correction ensures controllers calling `fetchTiers()` without params compile correctly.

## Issues Encountered

None.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- All 13 repository methods available for consumption by controllers in plans 27-04 and 27-05
- `flutter analyze` clean on admin_repository.dart
- Controllers can call: `fetchTiers()`, `createTier()`, `updateTier()`, `deleteTier()`, `fetchUserSubscriptions()`, `assignUserTier()`, `bulkAssignTier()`, `fetchCollections()`, `deleteCollection()`, `fetchBranding()`, `saveBranding()`, `uploadLogo()`, `deleteLogo()`

---
*Phase: 27-admin-panel-subscriptions-collections-branding*
*Completed: 2026-05-17*
