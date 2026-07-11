---
phase: 75-production-features
plan: 75-04
subsystem: network
tags: [connectivity, offline-banner, dio-cache, offline-first]
dependency_graph:
  requires: []
  provides: [ConnectivityService, NetworkBanner, DioCacheInterceptor]
  affects: [lib/app.dart, lib/core/api/dio_provider.dart]
tech_stack:
  added:
    - connectivity_plus: ^7.1.1
    - dio_cache_interceptor: ^4.0.6
  patterns:
    - TDD (RED/GREEN) for ConnectivityService
    - ConsumerStatefulWidget for NetworkBanner (initial state + stream)
    - Static helper methods on service class for testability without platform plugins
key_files:
  created:
    - lib/core/network/connectivity_service.dart
    - lib/core/network/network_banner.dart
    - test/core/network/connectivity_service_test.dart
  modified:
    - pubspec.yaml
    - lib/core/api/dio_provider.dart
    - lib/app.dart
decisions:
  - "Static mapResults() and buildOnlineStream() on ConnectivityService enable pure-Dart unit tests without platform plugin setup"
  - "NetworkBanner uses ConsumerStatefulWidget (not ConsumerWidget) to call checkOnline() in initState() for initial state without launch flicker"
  - "DioCacheInterceptor positioned LAST in interceptor chain so auth headers are included in cache key hash (prevents T-75-04-01 cross-user collision)"
  - "MemCacheStore chosen (in-memory) — no disk persistence, cleared on restart, mitigates T-75-04-02 stale-data-from-previous-user"
metrics:
  duration: "3m 17s"
  completed: "2026-06-14"
  tasks_completed: 2
  tasks_total: 2
  files_created: 3
  files_modified: 3
---

# Phase 75 Plan 04: Connectivity + Offline Banner + GET Cache Summary

**One-liner:** ConnectivityService (Stream<bool> with distinct()), NetworkBanner widget (animated offline strip), and DioCacheInterceptor (last in chain, hitCacheOnNetworkFailure=true) added via TDD.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 (RED) | Add failing tests for ConnectivityService | 5cfe0cd | test/core/network/connectivity_service_test.dart, pubspec.yaml |
| 1 (GREEN) | Implement ConnectivityService | bc29824 | lib/core/network/connectivity_service.dart |
| 2 | NetworkBanner + DioCacheInterceptor + app.dart wiring | 1126d9e | lib/core/network/network_banner.dart, lib/core/api/dio_provider.dart, lib/app.dart |

## Verification Results

| Criterion | Result |
|-----------|--------|
| connectivity_plus: ^7.1.1 in pubspec.yaml | PASS |
| dio_cache_interceptor: ^4.0.6 in pubspec.yaml | PASS |
| ConnectivityService uses results.any((r) => r != ConnectivityResult.none) | PASS |
| ConnectivityService.isOnline uses .distinct() | PASS |
| flutter test test/core/network/connectivity_service_test.dart (11 tests) | PASS |
| DioCacheInterceptor after ErrorInterceptor in dio_provider.dart | PASS |
| NetworkBanner present in lib/app.dart | PASS |
| flutter analyze lib/core/network/ + dio_provider.dart + app.dart | PASS (0 issues) |
| flutter test test/app_smoke_test.dart | PRE-EXISTING FAILURE (see deviations) |

## Deviations from Plan

### Pre-existing Issues (Out of Scope)

**1. Smoke test pre-existing failures**
- **Found during:** Task 2 verification
- **Issue:** `test/app_smoke_test.dart` imports `lib/core/app.dart` which does not exist (`HoomiApp` lives in `lib/app.dart`). Also has compilation errors with `_MemoryStorage`, `ItemsState`, and other API mismatches.
- **Action:** Not fixed — pre-existing failures in a file not modified by this plan. Logged to deferred-items.
- **Impact:** None on plan deliverables; all new files analyze and test clean.

**2. `flutter analyze lib/` reports 110 pre-existing issues**
- **Found during:** Task 2 verification
- **Issue:** Pre-existing issues in generated `.g.dart` files, deprecated `WillPopScope`, unused imports in shopping screens, etc.
- **Action:** Not fixed — out of scope. New files (connectivity_service.dart, network_banner.dart, dio_provider.dart, app.dart) contribute zero new issues.

## TDD Gate Compliance

| Gate | Commit | Status |
|------|--------|--------|
| RED (test commit) | 5cfe0cd | PASS |
| GREEN (feat commit) | bc29824| PASS |
| REFACTOR | Not needed | N/A |

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced beyond what is in the plan's threat model.

| Flag | File | Description |
|------|------|-------------|
| threat_flag: cache_key_collision | lib/core/api/dio_provider.dart | DioCacheInterceptor placed LAST to ensure auth headers present in cache key — T-75-04-01 mitigated |
| threat_flag: stale_cache_previous_user | lib/core/api/dio_provider.dart | MemCacheStore in-memory only, cleared on restart — T-75-04-02 mitigated |

## Known Stubs

None — ConnectivityService wired to real `Connectivity()` platform plugin; NetworkBanner wired to real `connectivityServiceProvider`; DioCacheInterceptor wired to real `MemCacheStore`.

## Self-Check: PASSED

Files created/exist:
- lib/core/network/connectivity_service.dart: EXISTS
- lib/core/network/network_banner.dart: EXISTS
- test/core/network/connectivity_service_test.dart: EXISTS

Commits verified in git log:
- 5cfe0cd: test(75-04) RED
- bc29824: feat(75-04) GREEN
- 1126d9e: feat(75-04) NetworkBanner + DioCacheInterceptor
