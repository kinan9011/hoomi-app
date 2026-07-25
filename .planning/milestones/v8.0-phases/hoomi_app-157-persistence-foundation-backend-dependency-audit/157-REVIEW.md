# Phase 157 Code Review

**Phase:** 157 — Persistence Foundation + Backend-Dependency Audit
**Reviewer:** autonomous (post-execution)
**Date:** 2026-07-25
**Commits reviewed:** 1e076dfe, fc8e6b39, b540c7d3, b32b833b

## Summary

5 commits, 0 Critical, 0 Warning, 0 Info-severity findings in the
phase's net-new code. All tests pass (30/30 in `test/core/offline/` and
`test/core/network/`). The 16 routing test failures observed during
`flutter test test/core/` are pre-existing (v7.7.1 test-mocks debt)
and not introduced by Phase 157.

## Per-file Findings

### `lib/core/offline/hoomi_offline_database.dart`

- **P0 (security)**: none.
- **P0 (correctness)**: none.
- The `group_id` discipline is enforced in the table schema (every table
  has a `groupId` column with `named('group_id')`) and validated by
  `test/core/offline/group_isolation_test.dart`.
- `beforeOpen` correctly sets `journal_mode = WAL` and `foreign_keys = ON`
  pragmas. WAL mode is verified in `hoomi_offline_database_test.dart`
  via a file-backed database.
- `schemaVersion = 2` with a correct `onUpgrade(from < 2)` step.
- The placeholder outbox table is a deliberate schemaVersion=2 addition
  per CONTEXT.md decision; it has a non-`autoIncrement` TEXT primary key
  (ULID-friendly) so Phase 159 can swap in a client-generated id
  without a migration.

### `lib/core/offline/offline_database_provider.dart`

- Provider is intentionally non-`autoDispose` (process-wide resource).
  Throws if not overridden, mirroring the pattern in
  `lib/core/api/server_config_provider.dart:48`.
- Tests that need an in-memory DB override via
  `appDatabaseProvider.overrideWithValue(AppDatabase.forTesting(...))`.

### `lib/main.dart`

- `AppDatabase()` is opened synchronously at startup and passed through
  `ProviderScope.overrides`. Drift's `LazyDatabase` defers the actual
  file open until the first query, so app-launch is not blocked on I/O.
- The `sharedPreferencesProvider.overrideWithValue(sharedPrefs)` and
  `initialServerUrlProvider.overrideWithValue(savedUrl)` patterns are
  preserved.

### `lib/core/network/connectivity_service.dart`

- `composeWithOverride` is a pure static helper. It correctly forwards
  real values when the override is off and emits `false` when the
  override is on, while deduplicating consecutive identical values via
  `distinct()`.
- `onlineStatusProvider` is a `StreamProvider<bool>` that watches both
  `connectivityServiceProvider` and `forceOfflineProvider` and
  re-emits a synthetic event when the override flips.
- The dead `readOverride` field on `ConnectivityService` (rev b32b833b)
  was removed — the override is composed exclusively at the Riverpod
  layer, keeping the service override-free and easy to test in
  isolation.

### `lib/core/network/force_offline_provider.dart`

- `setOverride(value: ...)` throws `StateError` in release builds
  (`kReleaseMode == true`). The tile is also gated by `kReleaseMode`
  at the call site, so the throw is a belt-and-suspenders guard, not
  the primary defence.
- Persistence to `SharedPreferences` is wrapped in `try/catch` and
  surfaces errors via the existing `printLog` channel rather than
  throwing on the UI path.

### `lib/core/network/network_banner.dart`

- `_checkInitial()` short-circuits when `forceOfflineProvider == true`
  so the banner matches the override on the first frame (no flicker
  on cold start when the developer has the toggle on).
- The `StreamBuilder` was replaced with a `StreamProvider`-driven
  `AsyncValue.when` for cleaner loading/error states. The
  `_isOnline` initial state is used as the loading/error fallback.

### `lib/features/settings/ui/widgets/force_offline_tile.dart`

- `kReleaseMode` guard returns `SizedBox.shrink()` so the tile
  compiles to dead code in release builds. The parent
  `SettingsCard` does not gain a 0-height row because
  `SizedBox.shrink()` has zero extent.

### `test/core/offline/migrations_test.dart`

- File-backed open/close/reopen cycle proves the 5-row outbox fixture
  survives a simulated app restart. This is the explicit "outbox
  survives restart" success criterion from the CONTEXT.md.

### `test/core/offline/group_isolation_test.dart`

- Three table-scoped tests (cached_entities, sync_cursors,
  outbox_entries) all seed two groups and assert that
  `WHERE group_id = ?` returns only that group's rows.

### `test/core/offline/hoomi_offline_database_test.dart`

- WAL mode assertion uses a file-backed database (sqlite3's `:memory:`
  does not support WAL; this is a sqlite3 platform limitation, not a
  Drift limitation).

### `test/core/network/force_offline_compose_test.dart`

- Three tests cover the composed stream: override-off + real=true,
  override-on suppressing real events, and `distinct()` deduplication.

### `test/core/network/force_offline_provider_test.dart`

- Four tests cover init from prefs, toggle persistence, and re-toggle.

## Risk Assessment

| Risk | Mitigation |
|------|------------|
| `_openConnection` is a top-level helper that calls `getApplicationDocumentsDirectory` (requires `path_provider`). On web/desktop, this could throw. | Drift's `LazyDatabase` defers the call until first query, so any platform-not-supported error fires only when the DB is first used. Acceptable for v157 scope. |
| `onUpgrade` only handles `from < 2`. A future migration to v3 will need to add `if (from < 3) { ... }`. | Documented in the schema discipline section of CONTEXT.md. |
| `forceOfflineTile` renders `SizedBox.shrink()` in release but the `SettingsCard` still includes it. | `shrink()` has zero extent — no visual or layout impact. The dead code is intentional documentation. |
| `onlineStatusProvider`'s `StreamController` is closed in `ref.onDispose`. The Compose-with-override stream's `onCancel` cancels both inner subscriptions, but the broadcast `overrideCtrl` is closed by Riverpod, not by the compose function — so a stale stream that outlives the provider would still try to write to a closed controller. | The `emit` helper checks `controller.isClosed` before adding, so this is safe. |

## Pre-existing failures (NOT caused by Phase 157)

`flutter test test/core/` reports 16 failures, all in `test/core/routing/`.
The failure count is identical before and after Phase 157 changes
(verified by `git stash` + re-run). These are part of the v7.7.1
test-mocks debt recommended for follow-up.

## Verdict

**PASSED** — no Critical or Warning findings. Phase 157 ships
ready for the next phase (158: Cache-Aware Reads).
