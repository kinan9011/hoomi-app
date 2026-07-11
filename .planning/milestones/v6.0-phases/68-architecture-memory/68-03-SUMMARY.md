---
phase: 68-architecture-memory
plan: 03
subsystem: core-architecture
tags: [arch, websocket, event-bus, dependency-inversion, riverpod]
dependency_graph:
  requires: [68-01]
  provides: [ARCH-01, ARCH-04]
  affects: [lib/core/websocket, lib/core/theme, lib/core/routing, lib/features/*/data]
tech_stack:
  added: [EventBus<T> abstract interface]
  patterns: [self-subscription via ref.listen, ref.invalidateSelf(), controller.method() direct call]
key_files:
  created:
    - lib/core/events/event_bus.dart
    - lib/core/theme/appearance_notifier.dart
    - lib/app.dart
  modified:
    - lib/core/websocket/websocket_provider.dart
    - lib/core/routing/adaptive_shell.dart
    - lib/core/theme/app_theme.dart
    - lib/core/widgets/hoomi_card.dart
    - lib/main.dart
    - lib/features/settings/data/theme_mode_notifier.dart
    - lib/features/items/data/items_controller.dart
    - lib/features/dashboard/data/dashboard_controller.dart
    - lib/features/locations/data/taxonomy_controller.dart
    - lib/features/maintenance/data/maintenance_controller.dart
    - lib/features/calendar/data/calendar_controller.dart
    - lib/features/notifications/controllers/notifications_controller.dart
    - lib/features/food/data/food_controller.dart
    - lib/features/recipes/data/recipe_list_controller.dart
    - lib/features/supplies/data/supplies_controller.dart
    - lib/features/shopping/data/shopping_lists_controller.dart
    - 22 feature UI files (appearance_notifier import path)
  deleted:
    - lib/core/app.dart
    - lib/features/settings/data/appearance_notifier.dart
decisions:
  - "ref.invalidateSelf() instead of ref.invalidate(xProvider) to avoid Dart top_level_cycle type inference errors"
  - "notifications self-subscription calls controller.fetchUnreadCount() directly (notifier already in scope) instead of ref.read(notificationsControllerProvider.notifier) to avoid cycle"
  - "appearance_notifier.dart content copied verbatim to core/theme/ with relative imports adjusted (3 levels stripped)"
metrics:
  duration: ~45min
  completed: "2026-06-13"
  tasks_completed: 2
  files_changed: 44
---

# Phase 68 Plan 03: Event Bus and WebSocket Decoupling Summary

Core-to-features dependency cycle eliminated. WebSocket event dispatch decentralized from a single core listener into 10 self-subscribing feature controllers.

## What Was Built

**ARCH-01: EventBus interface + structural moves**
- Created `lib/core/events/event_bus.dart` — abstract `EventBus<T>` with `Stream<T> get events`
- Moved `appearance_notifier.dart` from `lib/features/settings/data/` to `lib/core/theme/` — fixed cross-layer violations in `app_theme.dart` and `hoomi_card.dart`
- Moved `lib/core/app.dart` to `lib/app.dart` — removes payment/locale feature imports from core/
- Updated `main.dart` import, 22 feature UI files, and `theme_mode_notifier.dart` re-export

**ARCH-04: WebSocket decoupling**
- Deleted `wsEventListenerProvider` from `websocket_provider.dart` — eliminated all 10 feature imports from core/websocket/
- Removed `ref.watch(wsEventListenerProvider)` and its import from `adaptive_shell.dart`
- Added `ref.listen<AsyncValue<WsEvent>>(wsEventStreamProvider, ...)` to each of the 10 feature list controllers with `ref.invalidateSelf()` for cache invalidation

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Dart top_level_cycle errors from self-referencing providers**
- **Found during:** Task 2 — `flutter analyze` showed 10 `top_level_cycle` errors
- **Issue:** Using `ref.invalidate(xControllerProvider)` inside the factory of `xControllerProvider` creates a circular type inference dependency the Dart analyzer cannot resolve
- **Fix:** Replaced all `ref.invalidate(xControllerProvider)` with `ref.invalidateSelf()` — semantically equivalent but breaks the self-reference cycle. For notifications, used `controller.fetchUnreadCount()` directly (the controller instance is already in scope as a local variable in the factory)
- **Files modified:** All 10 feature controller files
- **Commit:** 81e834c

## Verification Results

All checks passed after completion:

```
grep -n "import.*features/" lib/core/websocket/websocket_provider.dart  → CLEAN
grep -n "import.*features/" lib/core/theme/app_theme.dart lib/core/widgets/hoomi_card.dart  → CLEAN
grep -rn "features/settings/data/appearance_notifier" lib/  → CLEAN
ls lib/app.dart  → exists
ls lib/core/app.dart  → not found (deleted)
grep "import.*app.dart" lib/main.dart  → import 'app.dart';
grep -rn "wsEventListenerProvider" lib/  → CLEAN
ref.listen wsEventStreamProvider count in lib/features/  → 10
flutter analyze lib/ errors  → 0 errors
```

## Known Stubs

None.

## Threat Flags

None — this plan performs structural refactoring only. No new network endpoints, auth paths, or trust boundaries introduced.

## Self-Check

- [x] `lib/core/events/event_bus.dart` exists — FOUND
- [x] `lib/core/theme/appearance_notifier.dart` exists — FOUND
- [x] `lib/app.dart` exists — FOUND
- [x] `lib/core/app.dart` deleted — CONFIRMED
- [x] `lib/features/settings/data/appearance_notifier.dart` deleted — CONFIRMED
- [x] Commit 6f8e7f7 exists — CONFIRMED
- [x] Commit 81e834c exists — CONFIRMED

## Self-Check: PASSED
