---
phase: 45-reports-tools-shared-links
plan: "04"
subsystem: shared-item-viewer
tags: [shared-links, public-route, unauthenticated-dio, freezed, riverpod]
dependency_graph:
  requires: [45-03]
  provides: [shared-item-viewer-feature, public-shared-route]
  affects: [lib/core/routing/app_router.dart]
tech_stack:
  added: []
  patterns: [StateNotifierProvider.family, unauthenticated-Dio, freezed-model, ConsumerStatefulWidget]
key_files:
  created:
    - lib/features/shared/models/shared_item.dart
    - lib/features/shared/models/shared_item.freezed.dart
    - lib/features/shared/models/shared_item.g.dart
    - lib/features/shared/data/shared_view_repository.dart
    - lib/features/shared/controllers/shared_item_viewer_controller.dart
    - lib/features/shared/ui/shared_item_viewer_screen.dart
  modified:
    - lib/core/routing/app_router.dart
decisions:
  - "Used camelCase JSON keys (no @JsonKey annotations) to match project convention (item_models.dart uses camelCase)"
  - "Mapped HoomiColors old tokens (bg/ink/accent) to worktree tokens (surface/onSurface/primary) — worktree uses Material-style vocabulary"
  - "Wrapped ErrorView + TextButton in Column for back-to-app action (ErrorView has no secondary action slot)"
  - "Used currentBaseUrlProvider from server_config_provider.dart for unauthenticated Dio base URL"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-20T11:23:54Z"
  tasks_completed: 2
  files_created: 6
  files_modified: 1
---

# Phase 45 Plan 04: Public Shared-Item Viewer Summary

Complete public /shared/:token feature — unauthenticated Dio repository, SharedItem freezed model, StateNotifier.family controller, ConsumerStatefulWidget screen, and top-level GoRoute outside auth shell.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | SharedItem model + SharedViewRepository + SharedItemViewerController | 9f39ff5 |
| 2 | SharedItemViewerScreen + app_router.dart route + redirect exclusion | fdaaed1 |

## What Was Built

**SharedItem model** (`lib/features/shared/models/shared_item.dart`): Freezed model with `id`, `name`, `assetId`, `locationName`, `primaryPhotoUrl` fields. Uses camelCase JSON keys per project convention.

**SharedViewRepository** (`lib/features/shared/data/shared_view_repository.dart`): Standalone `Dio` instance with no auth interceptors — no `AuthInterceptor`, no `GroupHeaderInterceptor`. Gets base URL from `currentBaseUrlProvider`. Handles both List and `{items: [...]}` response shapes. `sharedViewRepositoryProvider` wires it.

**SharedItemViewerController** (`lib/features/shared/controllers/shared_item_viewer_controller.dart`): `StateNotifierProvider.family<..., String>` — keyed by token. Loads on construction, exposes `AsyncValue<List<SharedItem>>`. Public `load()` for retry.

**SharedItemViewerScreen** (`lib/features/shared/ui/shared_item_viewer_screen.dart`): `ConsumerStatefulWidget` with three states:
- Loading: `CircularProgressIndicator`
- Error: `ErrorView` with message based on HTTP status (404=invalid, 410=expired, other=network) + "Back to app" `TextButton`
- Data: `ListView` of `_SharedItemCard` tiles (photo, name, assetId, location)

**app_router.dart changes**:
- `AppRoutes.sharedView = '/shared'` constant added
- `GoRoute(path: '/shared/:token', ...)` added as top-level route — outside `StatefulShellRoute` auth shell
- Redirect function: first condition `if (currentLocation.startsWith('/shared')) return null;` prevents any auth redirect for shared paths

## Verification Results

```
dart analyze lib/features/shared/ lib/core/routing/app_router.dart → No issues found
grep -c "/shared/:token|sharedView|SharedItemViewerScreen" app_router.dart → 3
grep -c "shared" app_router.dart → 5 (import + constant + redirect + route + comment)
Route placement: top-level after admin ShellRoute, outside StatefulShellRoute ✓
Redirect exclusion: first condition in redirect function ✓
```

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] HoomiColors token vocabulary mismatch**
- **Found during:** Task 2
- **Issue:** Plan referenced `bg`, `bgRaised`, `ink`, `inkMuted`, `inkSoft`, `accent`, `accentSoft` tokens, but the worktree's `HoomiColors` uses Material-style tokens: `surface`, `surfaceVariant`, `onSurface`, `onSurfaceVariant`, `primary`, `primaryContainer`
- **Fix:** Replaced all token references with correct worktree vocabulary
- **Files modified:** `lib/features/shared/ui/shared_item_viewer_screen.dart`

**2. [Rule 1 - Bug] Wrong relative import path**
- **Found during:** Task 1
- **Issue:** `shared_view_repository.dart` used `../../core/api/server_config_provider.dart` (2 levels up) instead of `../../../core/api/server_config_provider.dart` (3 levels up from `lib/features/shared/data/`)
- **Fix:** Corrected to `../../../core/api/server_config_provider.dart`
- **Files modified:** `lib/features/shared/data/shared_view_repository.dart`

**3. [Rule 2 - Convention] Removed @JsonKey snake_case annotations**
- **Found during:** Task 1
- **Issue:** Plan suggested `@JsonKey(name: 'asset_id')` etc., but the project uses camelCase JSON keys (confirmed from `item_models.dart` which uses `@JsonKey(name: 'thumbnailId')` for camelCase overrides, not snake_case)
- **Fix:** Removed `@JsonKey` annotations; kept camelCase field names which map directly to API response
- **Files modified:** `lib/features/shared/models/shared_item.dart`

## Known Stubs

None — all data is wired to `SharedViewRepository.fetchSharedItems(token)` which calls the real API.

## Threat Surface Scan

All surfaces are within the plan's threat model:
- `/shared/:token` GoRoute is public by design (T-45-04-04 mitigated via redirect guard)
- `SharedViewRepository` uses unauthenticated Dio (T-45-04-05 accepted)
- Screen is read-only with no mutating actions (T-45-04-03 mitigated)

## Self-Check: PASSED

- `lib/features/shared/models/shared_item.dart` — FOUND
- `lib/features/shared/data/shared_view_repository.dart` — FOUND
- `lib/features/shared/controllers/shared_item_viewer_controller.dart` — FOUND
- `lib/features/shared/ui/shared_item_viewer_screen.dart` — FOUND
- Commit 9f39ff5 — FOUND
- Commit fdaaed1 — FOUND
- `/shared/:token` route in app_router.dart outside StatefulShellRoute — VERIFIED
- Redirect `/shared` exclusion as first condition — VERIFIED
