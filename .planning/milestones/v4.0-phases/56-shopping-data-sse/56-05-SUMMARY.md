---
phase: 56-shopping-data-sse
plan: "05"
subsystem: shopping
tags: [stores, aisles, crud, websocket, riverpod]
dependency_graph:
  requires: [56-01, 56-03]
  provides: [shoppingStoresControllerProvider, ShoppingStoresController, ShoppingStoresState]
  affects: [lib/core/websocket/websocket_provider.dart]
tech_stack:
  added: []
  patterns: [StateNotifier, _runMutation guard, aisles cache-on-demand]
key_files:
  created:
    - lib/features/shopping/data/shopping_stores_controller.dart
  modified:
    - lib/core/websocket/websocket_provider.dart
decisions:
  - Import ShoppingMutationStatus from shopping_lists_controller.dart rather than redefining it
  - loadAisles uses forceRefresh bool to bust per-storeId cache after mutations
metrics:
  duration: ~8 minutes
  completed: 2026-05-21
---

# Phase 56 Plan 05: ShoppingStoresController + WS wiring Summary

**Status:** Complete
**Commits:** ef7881f, 4e697ab

## What was built

`ShoppingStoresController` providing full CRUD for stores (create/update/delete) plus demand-loaded aisle sub-CRUD with per-storeId caching, following the `_runMutation` guard pattern from `supplies_categories_controller.dart`. The `shoppingMutated` WS dispatcher stub in `websocket_provider.dart` was wired to invalidate `shoppingListsControllerProvider` on any backend push.

## WebSocket wiring

Added import `../../features/shopping/data/shopping_lists_controller.dart` to `websocket_provider.dart` and replaced the empty `shoppingMutated: (_) {}` stub with:
```dart
shoppingMutated: (_) {
  ref.invalidate(shoppingListsControllerProvider);
},
```

## Files modified

- lib/features/shopping/data/shopping_stores_controller.dart (created — 197 lines)
- lib/core/websocket/websocket_provider.dart (4-line change: import + handler body)

## Deviations from Plan

None — plan executed exactly as written.

## Self-Check: PASSED

- lib/features/shopping/data/shopping_stores_controller.dart: FOUND
- lib/core/websocket/websocket_provider.dart: modified with shoppingMutated wired
- Commits ef7881f and 4e697ab: FOUND
- flutter analyze lib/features/shopping/data/ lib/core/websocket/websocket_provider.dart: No issues found
