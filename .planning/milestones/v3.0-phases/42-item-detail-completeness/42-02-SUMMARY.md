---
phase: 42-item-detail-completeness
plan: "02"
subsystem: api
requirements-completed: [ITEM-01, ITEM-09]
tags: [service-layer, cursor-pagination, optimistic-update]
key-files:
  created:
    - lib/features/items/data/move_history_tab_controller.dart
  modified:
    - lib/features/items/data/items_repository.dart
    - lib/features/items/data/item_detail_controller.dart
decisions:
  - fetchMoveHistory uses async/await pattern (same as fetchActivity) not the inline =>/_guard shorthand to keep consistent call-site shape
  - patchQuantity clamps to [1, 9999] before optimistic update and rolls back on any exception
metrics:
  duration: "~10 minutes"
  completed: "2026-05-20"
  tasks: 3
  files: 3
---

# Phase 42 Plan 02: Service Layer Summary

fetchMoveHistory in ItemsRepository, ItemMoveHistoryNotifier with cursor pagination, patchQuantity with optimistic update and rollback in ItemDetailController

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | Add fetchMoveHistory to ItemsRepository | 6ba0c0e |
| 2a | Create move_history_tab_controller.dart | dd4ce22 |
| 2b | Add patchQuantity to ItemDetailController | dd4ce22 |

## Files Created / Modified

- `lib/features/items/data/items_repository.dart` — added `fetchMoveHistory(String itemId, {String? cursor, int limit})` under Phase 42 section
- `lib/features/items/data/move_history_tab_controller.dart` — new file with `MoveHistoryTabStatus`, `MoveHistoryTabState`, `ItemMoveHistoryNotifier`, `itemMoveHistoryProvider`
- `lib/features/items/data/item_detail_controller.dart` — added `patchQuantity(int delta)` with optimistic update + rollback

## Decisions Made

1. **fetchMoveHistory pattern**: Used async/await + `_guard` consistent with all other repository methods. Returns `ItemMovesPage` (type from Plan 01).
2. **Cursor pagination in notifier**: `load()` resets items+cursor; `loadMore()` appends and advances cursor. Guard: `if (!state.hasMore || state.isLoadingMore) return`.
3. **patchQuantity clamp**: `(current + delta).clamp(1, 9999)` — matches UX constraint, prevents server rejections.
4. **No `..load()` on provider**: Tab widget triggers load in initState, consistent with activityTabControllerProvider pattern.

## Deviations from Plan

None — plan executed exactly as written. `_guard` signature confirmed as `Future<Response<T>> _guard<T>(Future<Response<T>> Function() request)` — used async/await wrapper consistent with fetchActivity.

## Known Stubs

None.

## Self-Check: PASSED

- `lib/features/items/data/items_repository.dart` — exists, contains `fetchMoveHistory`
- `lib/features/items/data/move_history_tab_controller.dart` — exists, contains `itemMoveHistoryProvider`
- `lib/features/items/data/item_detail_controller.dart` — exists, contains `patchQuantity`
- Commits 6ba0c0e and dd4ce22 present in git log

Note: `flutter analyze` will report unresolved type errors for `ItemMoveEvent` and `ItemMovesPage` — this is expected. Plan 01 adds these types and both plans merge before Wave 2.
