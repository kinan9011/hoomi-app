---
phase: 68-architecture-memory
plan: "01"
subsystem: routing
tags: [arch, riverpod, router, refactor]
requirements: [ARCH-03, ARCH-05]
dependency_graph:
  requires: []
  provides: [clean-router-redirects]
  affects: [lib/core/routing/app_router.dart]
tech_stack:
  added: []
  patterns: [ref-captured-in-outer-closure]
key_files:
  modified:
    - lib/core/routing/app_router.dart
  created: []
decisions:
  - "Use ref captured in outer Provider<GoRouter>((ref) closure for all redirect callbacks — eliminates BuildContext dependency on Riverpod"
metrics:
  duration: "5 minutes"
  completed: "2026-06-13"
  tasks_completed: 2
  files_modified: 1
---

# Phase 68 Plan 01: Router ProviderScope.containerOf Removal Summary

**One-liner:** Replaced 5 illegal `ProviderScope.containerOf(context)` calls in premium route redirect callbacks with `ref.read(subscriptionStatusNotifierProvider)` using the `ref` already captured in the outer `Provider<GoRouter>((ref)` closure.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Replace ProviderScope.containerOf with ref.read (ARCH-05) | 7afb670 | lib/core/routing/app_router.dart |
| 2 | Verify ARCH-03 — dioProvider watches serverConfigProvider | N/A (no change) | lib/core/api/dio_provider.dart |

## ARCH-03 Verification

`dioProvider` in `lib/core/api/dio_provider.dart` line 18:
```dart
final baseUrl = ref.watch(currentBaseUrlProvider);
```
`currentBaseUrlProvider` is imported from `server_config_provider.dart` and derives from `serverConfigControllerProvider`. ARCH-03 is satisfied — no code change required.

## ARCH-05 Fix Detail

Five premium route redirects previously used:
```dart
final container = ProviderScope.containerOf(context, listen: false);
final tier = container.read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
```

Replaced with:
```dart
final tier = ref.read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
```

Routes fixed: `/pantry`, `/shopping`, `/recipes`, `/3d-printing`, `/subscription-tracker`.

The `context` parameter remains in each `redirect: (context, state)` signature — required by GoRouter's redirect callback type.

## Deviations from Plan

None - plan executed exactly as written.

## Threat Flags

None — no new network endpoints, auth paths, file access patterns, or schema changes introduced.

## Self-Check: PASSED

- [x] 0 `containerOf` occurrences in app_router.dart (`grep -c` returns 0)
- [x] 5 `ref.read(subscriptionStatusNotifierProvider)` occurrences (`grep -c` returns 5)
- [x] `flutter analyze` reports zero errors (2 pre-existing `info` warnings unrelated to this change)
- [x] Commit 7afb670 exists
- [x] ARCH-03 verified: `ref.watch(currentBaseUrlProvider)` present at dio_provider.dart:18
