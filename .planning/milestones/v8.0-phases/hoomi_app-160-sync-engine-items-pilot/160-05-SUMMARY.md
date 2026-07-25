---
phase: hoomi_app-160-sync-engine-items-pilot
plan: 05
subsystem: infra
tags: [dart, workmanager, background-sync, isolate, force-offline, items]

# Dependency graph
requires:
  - phase: hoomi_app-160-sync-engine-items-pilot plan 04
    provides: "SyncReconciler (Riverpod-free class reused directly by the background isolate)"
  - phase: hoomi_app-160-sync-engine-items-pilot plan 01
    provides: "computeBackoff (available but unused — background pull has no inline retry, next 15-min tick is the fallback)"
provides:
  - "lib/background/background_tasks.dart: kBackgroundSyncPullTask constant, runSyncPull(dio, db, groupId) testable core, _runSyncPull() isolate wrapper, callbackDispatcher branch dispatching to it"
  - "lib/main.dart: Workmanager().registerPeriodicTask(kBackgroundSyncPullTask, frequency: 15min, NetworkType.connected, ExistingPeriodicWorkPolicy.keep)"
  - "ios/Runner/Info.plist: 'hoomi.background.sync_pull' added to BGTaskSchedulerPermittedIdentifiers"
affects: []

# Tech tracking
tech-stack:
  added: []
  patterns:
    - "Top-level runSyncPull(dio, db, groupId) is unit-testable without a WorkManager/platform-channel harness — matches the existing _runExpiryNotifications isolation pattern but closes its testability gap"
    - "Raw dio.get (not ItemsRepository.fetchItems) inside the isolate so the 401/403 swallow can read the status code before the ItemsRepository._guard wrapper maps it to SessionExpiredException"

key-files:
  created:
    - test/background/background_tasks_sync_pull_test.dart
  modified:
    - lib/background/background_tasks.dart
    - lib/main.dart
    - ios/Runner/Info.plist

key-decisions:
  - "runSyncPull uses raw dio.get<Map<String, dynamic>> + ItemsPage.fromJson rather than ItemsRepository.fetchItems — the latter's _guard wrapper maps DioException to SessionExpiredException before our 401/403 swallow can read the status code."
  - "_runSyncPull reads kForceOfflinePrefKey from SharedPreferences first; if true it returns immediately without constructing Dio/AppDatabase — honors the developer force-offline override (DEVTEST-02)."
  - "_runSyncPull hashes the persisted active group id string via groupIdHash (imported from lib/features/items/data/group_id_hash.dart — background directory may import feature helpers per existing _runExpiryNotifications precedent)"

patterns-established:
  - "Background isolate workflows can reuse the foreground's pure reconciler classes (SyncReconciler) by direct construction; the Riverpod-free discipline established in plan 160-04 is what makes this possible."

requirements-completed: [SYNCENG-04]

coverage:
  - id: D1
    description: "runSyncPull upserts CachedEntities rows from a multi-item server response, returns cleanly on 401 with zero rows written, and excludes a pending outbox row from the reconciliation."
    requirement: "SYNCENG-04"
    verification:
      - kind: unit
        ref: "test/background/background_tasks_sync_pull_test.dart (3 tests: upsert from server response, 401 silent return, pending-outbox exclusion)"
        status: pass
      - kind: grep
        ref: "grep -c 'kBackgroundSyncPullTask' lib/background/background_tasks.dart >= 3"
        status: pass
    human_judgment: false
  - id: D2
    description: "The 15-minute WorkManager periodic task is registered with NetworkType.connected and ExistingPeriodicWorkPolicy.keep; iOS BGTaskSchedulerPermittedIdentifiers matches."
    requirement: "SYNCENG-04"
    verification:
      - kind: grep
        ref: "grep -c 'kBackgroundSyncPullTask' lib/main.dart >= 1; grep -c 'NetworkType.connected' lib/main.dart >= 1; grep -c 'hoomi.background.sync_pull' ios/Runner/Info.plist == 1"
        status: pass
      - kind: analyzer
        ref: "flutter analyze lib/main.dart lib/background/background_tasks.dart reports zero new errors"
        status: pass
    human_judgment: false

duration: 15min
completed: 2026-07-25
status: complete
---
# Phase 160 Plan 05: Background Sync-Pull Task Summary

**Wired the periodic background delta-pull task (SYNCENG-04): a WorkManager task running every 15 minutes while the device is online reuses plan 160-04's `SyncReconciler` from inside the background isolate, so the local `items` cache stays fresh even when the app is not open. This is the phase's terminal plan — all five SYNCENG requirements (SYNCENG-01..05) are now implemented.**

## Performance

- **Duration:** ~15 min
- **Tasks:** 2
- **Files modified:** 4 (1 created, 3 modified)

## Accomplishments

- `runSyncPull({required Dio dio, required AppDatabase db, required int groupId})`: top-level, dependency-injected function reusing `SyncReconciler` directly. Queries pending outbox entries from `db.outboxEntries` to build `excludeEntityIds`, paginates raw `dio.get<Map>` calls (decoded into `ItemsPage.fromJson`), and delegates the upsert/soft-delete to `SyncReconciler.reconcileFullRefetch`. Wraps the `dio.get` loop in an `on DioException` catch that swallows 401/403 silently and rethrows other failures.
- `_runSyncPull()`: isolate-bootstrapping wrapper, mirrors `_runExpiryNotifications`'s exact pattern. Reads `kForceOfflinePrefKey` from `SharedPreferences` (returns if true), reads `'active_group_id'` and hashes via `groupIdHash`, reads `auth_token` from `FlutterSecureStorage`, resolves the base URL (custom via prefs or `Env.defaultBaseUrl`), builds a bare `Dio` and `AppDatabase`, and calls `runSyncPull`.
- `callbackDispatcher` gained an `else if (taskName == kBackgroundSyncPullTask)` branch with the same try/catch-swallow-return-true contract as `kBackgroundNotifyTask`.
- `lib/main.dart`: added a second `Workmanager().registerPeriodicTask` call inside the existing `!kIsWeb && (Android||iOS)` block — `kBackgroundSyncPullTask`, `Duration(minutes: 15)`, `ExistingPeriodicWorkPolicy.keep`, `Constraints(networkType: NetworkType.connected)`.
- `ios/Runner/Info.plist`: added `<string>hoomi.background.sync_pull</string>` to `BGTaskSchedulerPermittedIdentifiers` alongside `hoomi.background.notify`.

## Task Commits

1. **Task 1: Testable runSyncPull(dio, db, groupId) reusing SyncReconciler** - `64738efc` (feat)
2. **Task 2: Register the periodic WorkManager task + iOS Info.plist identifier** - `feb87fe7` (feat)

## Files Created/Modified
- `lib/background/background_tasks.dart` - kBackgroundSyncPullTask constant, runSyncPull, _runSyncPull, callbackDispatcher branch
- `lib/main.dart` - Workmanager().registerPeriodicTask(kBackgroundSyncPullTask, ...)
- `ios/Runner/Info.plist` - 'hoomi.background.sync_pull' added to BGTaskSchedulerPermittedIdentifiers
- `test/background/background_tasks_sync_pull_test.dart` - new file (3 tests)

## Decisions Made
- Used raw `dio.get<Map<String, dynamic>>` + `ItemsPage.fromJson` rather than `ItemsRepository.fetchItems` inside `runSyncPull`. The latter's `_guard` wrapper maps `DioException` to `SessionExpiredException` before our 401/403 swallow can read the status code, so the raw call is the only way to honor the auth-exhausted silent-skip contract. Documented inline as a `ponytail:` comment.
- Imported `groupIdHash` from `lib/features/items/data/group_id_hash.dart` — the `lib/background/` directory is not under `lib/core/`, so the existing "core never imports feature" restriction does not apply. This matches `_runExpiryNotifications`'s precedent of reading raw `SharedPreferences` values directly.
- The full 78-test suite (sync_engine + outbox + reconciler + background + cached_items_repository_outbox) is green, satisfying 160-VALIDATION.md's phase-close gate.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - 401 handling contract] Raw dio.get instead of ItemsRepository.fetchItems**
- **Issue:** The plan's `<action>` text specifies `ItemsRepository(dio).fetchItems(...)` for the page loop, but `ItemsRepository._guard` maps any non-cancel `DioException` (including the 401/403 response the plan's `<behavior>` requires us to swallow) into a domain-specific exception (`SessionExpiredException`), stripping the status code. The test that asserts a 401 returns cleanly with zero rows written cannot pass with the wrapped repository — `runSyncPull`'s `on DioException` catch never fires.
- **Fix:** Replaced `ItemsRepository(dio).fetchItems(query)` with raw `dio.get<Map<String, dynamic>>(ItemsApiPaths.items, queryParameters: ...) + ItemsPage.fromJson(response.data ?? {})`. Same network call shape, same parse path — but `DioException` is now intact when it bubbles out, so the 401/403 swallow works as specified. Documented inline as a `ponytail:` comment noting why.
- **Files modified:** `lib/background/background_tasks.dart`
- **Verification:** All 3 tests in `background_tasks_sync_pull_test.dart` pass; in particular, the 401 test now returns without throwing and writes zero rows.

**2. [Rule 1 - Drift API] Combined the outbox-pending query into a single expression**
- **Issue:** Original split `final pending = await db.select(db.outboxEntries)..where(...); final rows = await pending.get();` produced an analyzer warning (`await_only_futures`) because `db.select(...).where(...)` returns a `SimpleSelectStatement`, not a Future.
- **Fix:** Combined into `final rows = await (db.select(...).where(...)).get();`. Behavior unchanged.
- **Files modified:** `lib/background/background_tasks.dart`

## Issues Encountered

None beyond the two deviations. `flutter analyze lib/main.dart lib/background/background_tasks.dart` reports zero issues. The full 78-test suite (`test/core/offline/` + `test/background/` + `test/features/items/cached_items_repository_outbox_test.dart`) passes.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness
- Phase 160 is now complete: SYNCENG-01..05 are all implemented and the full `flutter test` suite is green. Phase 161 (Conflict Resolution, Items Pilot) can begin.
- No blockers identified.

---
*Phase: hoomi_app-160-sync-engine-items-pilot*
*Completed: 2026-07-25*

## Self-Check: PASSED

All 4 created/modified files found on disk; both commit hashes (`64738efc`, `feb87fe7`) found in git log; full suite (78 tests) passes.
