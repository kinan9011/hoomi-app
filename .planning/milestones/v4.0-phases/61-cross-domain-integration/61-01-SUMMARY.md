---
phase: 61-cross-domain-integration
plan: 01
subsystem: websocket + routing
tags: [websocket, invalidation, routing, premium-gate, riverpod]
dependency_graph:
  requires: []
  provides: [ws-food-invalidation, ws-supplies-invalidation, ws-recipe-invalidation, premium-gate-pantry, premium-gate-shopping, premium-gate-recipes]
  affects: [foodControllerProvider, suppliesControllerProvider, recipeListControllerProvider, app_router]
tech_stack:
  added: []
  patterns: [ref.invalidate, GoRouter redirect, ProviderScope.containerOf]
key_files:
  modified:
    - lib/core/websocket/websocket_provider.dart
    - lib/core/routing/app_router.dart
decisions:
  - Used ProviderScope.containerOf for sync tier read in redirect callback (consistent with existing auth guard pattern)
  - foodMutated also invalidates recipeListControllerProvider (food affects recipes)
metrics:
  duration: ~10 minutes
  completed: 2026-05-21
---

# Phase 61 Plan 01: Cross-Domain Integration Summary

WS event invalidation handlers for food/supplies/recipe mutations wired; premium-gate redirects added to /pantry, /shopping, /recipes parent routes.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Fill WS event handler stubs | 9a9c7c0 | lib/core/websocket/websocket_provider.dart |
| 2 | Add premium-gate redirects | d3d7ea3 | lib/core/routing/app_router.dart |

## What Was Done

### Task 1: WS Invalidation Handlers

Added 3 imports and filled 3 previously empty stubs in `wsEventListenerProvider`:
- `foodMutated` → `ref.invalidate(foodControllerProvider)` + `ref.invalidate(recipeListControllerProvider)`
- `suppliesMutated` → `ref.invalidate(suppliesControllerProvider)`
- `recipeMutated` → `ref.invalidate(recipeListControllerProvider)`

Updated doc-comment to list all 3 new event→provider mappings.

### Task 2: Premium-Gate Redirects

Added payments imports to app_router.dart. Added `redirect` callback to 3 parent GoRoutes:
- `AppRoutes.pantry` (line ~293)
- `AppRoutes.shopping` (line ~343)
- `AppRoutes.recipes` (line ~385)

Each callback reads `subscriptionStatusNotifierProvider` synchronously via `ProviderScope.containerOf` and redirects free-tier users to `AppRoutes.subscriptions`. Added deep-link comment block above pantry route.

## Deviations from Plan

None — plan executed exactly as written.

## Verification

- `flutter analyze lib/core/websocket/websocket_provider.dart` → No issues found
- `flutter analyze lib/core/routing/app_router.dart` → 0 errors (2 pre-existing info-level `unnecessary_underscores` at lines 674/678, unrelated to this plan)

## Self-Check: PASSED

- lib/core/websocket/websocket_provider.dart — exists, 3 new invalidate calls
- lib/core/routing/app_router.dart — exists, 3 redirect callbacks, 3 SubscriptionTier.premium checks
- Commits 9a9c7c0 and d3d7ea3 confirmed in git log
