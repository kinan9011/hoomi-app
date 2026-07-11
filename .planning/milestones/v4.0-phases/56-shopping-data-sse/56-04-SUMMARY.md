---
phase: 56-shopping-data-sse
plan: "04"
subsystem: shopping
tags: [controller, sse, riverpod, state-management]
dependency_graph:
  requires: [56-01, 56-02]
  provides: [shoppingDetailControllerProvider, ShoppingDetailController, ShoppingDetailState]
  affects: [lib/features/shopping/data/shopping_detail_controller.dart]
tech_stack:
  added: []
  patterns: [StateNotifier.autoDispose.family, ref.listen SSE subscription, optimistic update with revert]
key_files:
  created:
    - lib/features/shopping/data/shopping_detail_controller.dart
  modified: []
decisions:
  - autoDispose.family provider per D-01 locked decision
  - ShoppingMutationStatus imported from shopping_lists_controller.dart (not redefined)
  - isSseConnected set true on first event receipt, never reset to false in controller (per plan spec)
  - toggleItemChecked uses optimistic update; reverts to server state on API failure
metrics:
  duration: ~8 min
  completed: 2026-05-21
  tasks: 1
  files: 1
---

# Phase 56 Plan 04: ShoppingDetailController Summary

**Status:** Complete
**Commit:** d04f905

## What was built

`ShoppingDetailController` — a `StateNotifier.autoDispose.family` controller that loads a single shopping list with its items, exposes item CRUD mutations (add/update/toggle/remove/upload photo) and list delete, and subscribes to the `shoppingSSEProvider(listId)` stream via `ref.listen` in the provider body.

## SSE integration notes

`isSseConnected` is managed entirely through `_onSseEvent`: any received `ShoppingSSEEvent` (of any type) sets `isSseConnected = true` — confirming the stream is live. The controller never sets it to `false`; the spec keeps that responsibility outside the controller (e.g., a UI layer reading `shoppingSSEProvider` async error state). On `itemAdded`, `itemUpdated`, `itemToggled`, or `listCompleted` events, `_loadDetail(refreshing: true)` is called to sync the latest server state. `memberJoined` events mark connection confirmed but skip the re-fetch.

## Files modified

- lib/features/shopping/data/shopping_detail_controller.dart (created, 405 lines)

## Self-Check: PASSED

- File exists at `lib/features/shopping/data/shopping_detail_controller.dart`
- Commit d04f905 confirmed
- `flutter analyze` passes zero errors
- All required symbols present: `shoppingDetailControllerProvider`, `autoDispose`, `isSseConnected`, `shoppingSSEProvider`, `toggleItemChecked`, `removeItem`
