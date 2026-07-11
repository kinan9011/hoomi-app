---
phase: 57-shopping-ui-screens
plan: "06"
subsystem: shopping-ui-routing
tags: [routing, go_router, shopping, flutter]
requires:
  - ShoppingListsScreen (57-01)
  - ShoppingTemplatesScreen (57-01)
  - ShoppingListDetailScreen (57-02)
  - ShoppingTripScreen (57-03)
  - ShoppingAnalyticsScreen (57-04)
  - ShoppingStoresScreen (57-05)
  - ShoppingStoreDetailScreen (57-05)
provides:
  - router wiring for all 9 /shopping/* routes
affects:
  - lib/core/routing/app_router.dart
tech-stack:
  added: []
  patterns:
    - GoRouter redirect for /shopping/new → showCreate=true query param
    - GoRouter redirect for /shopping/stores/new → /shopping/stores
key-files:
  created: []
  modified:
    - lib/core/routing/app_router.dart
key-decisions:
  - ShoppingListsScreen has showCreateSheet param — used showCreate query param approach via redirect
  - ShoppingStoresScreen has no showCreate param — /shopping/stores/new redirects to /shopping/stores
  - redirect() callbacks used for /shopping/new and /shopping/stores/new (no builder needed)
requirements-completed: [SHOP-01, SHOP-02, SHOP-03, SHOP-04, SHOP-05, SHOP-06, SHOP-07, SHOP-08, SHOP-09]
duration: "5 min"
completed: "2026-05-21T14:52:05Z"
---

# Phase 57 Plan 06: Router Wiring — replace all 9 shopping placeholder routes Summary

**One-liner:** Replaced all 9 `_buildPlaceholderScreen()` calls for `/shopping/*` routes with real screen constructors, adding 7 imports and using GoRouter redirect for new-item sheet routes.

**Duration:** ~5 min | **Tasks:** 3 | **Files modified:** 1 | **Commit:** 8b0bcff

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | Add 7 shopping screen imports to app_router.dart | 8b0bcff |
| 2 | Replace all 9 placeholder builders with real constructors | 8b0bcff |
| 3 | flutter analyze — 0 errors confirmed | 8b0bcff |

## Route Wiring Summary

| Route | Widget |
|-------|--------|
| /shopping | ShoppingListsScreen(showCreateSheet: queryParam) |
| /shopping/new | redirect → /shopping?showCreate=true |
| /shopping/stores | ShoppingStoresScreen() |
| /shopping/stores/new | redirect → /shopping/stores |
| /shopping/stores/:id | ShoppingStoreDetailScreen(storeId) |
| /shopping/templates | ShoppingTemplatesScreen() |
| /shopping/analytics | ShoppingAnalyticsScreen() |
| /shopping/:id | ShoppingListDetailScreen(listId) |
| /shopping/:id/trip | ShoppingTripScreen(listId, storeId?) |

## Verification

```
flutter analyze lib/core/routing/app_router.dart → 0 errors (2 pre-existing info warnings)
flutter analyze lib/features/shopping/ → 0 errors (warnings pre-existing from wave-1)
grep -c "_buildPlaceholderScreen.*shopping" lib/core/routing/app_router.dart → 0
7 shopping screen imports present in app_router.dart
```

## Deviations from Plan

**[Rule 1 - Correction] /shopping/stores/new redirect simplified**
- Found during: Task 2 verification
- Issue: Plan suggested `redirect: (c, s) => '${AppRoutes.shoppingStores}?showCreate=true'` but ShoppingStoresScreen has no showCreate constructor param
- Fix: Redirect to `AppRoutes.shoppingStores` (no query param) — user can tap FAB to create store
- Files: app_router.dart
- Impact: Minor UX difference only; store creation sheet not auto-opened on /stores/new

**Total deviations:** 1 auto-fixed. **Impact:** Minimal — /shopping/stores/new still lands on stores screen, just without auto-opening create sheet.

## Self-Check: PASSED

- 7 shopping imports present: CONFIRMED
- 0 _buildPlaceholderScreen for shopping routes: CONFIRMED
- flutter analyze 0 errors: CONFIRMED
- Commit 8b0bcff: FOUND
