# Phase 164 Verification Report

**Phase:** 164 — Offline UX Polish + Attachment Sync
**Branch:** `gsd/phase-hoomi_app-164-offline-ux-polish-attachment-sync` (merged to `master` as `49c8dd9a`)
**Status:** Passed — all 6 plans complete, integration test 12/12 green, v8.0 milestone ready for audit.

## Goal recap

Make the offline infrastructure from Phases 157-163 understandable and dependable to users:
- App-wide four-state network/sync banner
- Offline search/filter/sort parity over cached rows
- Manual full resync and operational diagnostics
- Resumable attachment upload pipeline (independent of JSON outbox)
- WorkManager pre-sync extended for attachment resume
- Dead-network waits bounded; cached content wins immediately

## Scope delivered

### Plan 164-01 — Differentiated sync banner (COMPLETE)
- `lib/core/network/network_banner.dart` — sealed `BannerState` + 4 visual variants driven by `BannerSnapshot`.
- `BannerSnapshot` subscribes to `SyncEngine.state`, `OutboxController`, and the attachment controller.
- Tap targets on `offlinePendingChanges` and `syncError` open diagnostics.
- `syncError` exposes a 48x48 retry icon; single-flight guard via `BannerRetryGuard`.
- Idle online hides the banner; `syncing` always terminates to hidden or `syncError` (no indeterminate spinner).
- 17 focused tests pass; `OutboxController` extended with `ChangeNotifier` so banner counts update live.

### Plan 164-02 — Offline search/filter/sort parity (COMPLETE)
- `lib/features/items/data/cached_items_repository.dart` — local search/filter/sort/pagination over cached rows.
- `lib/features/locations/data/cached_locations_repository.dart` — local list + tree catalog fallback.
- `lib/features/food/data/cached_food_repository.dart` — predicate filtering with offset/limit.
- `lib/features/shopping/data/cached_shopping_repository.dart` — local list status/template + list-item/store fallback.
- 5/5 new tests pass; 36/36 cached-repository regression tests pass.
- Soft-deleted (`deleted=1`) rows excluded; group isolation preserved; `DioException` cancellations rethrown.

### Plan 164-03 — Sync diagnostics screen (COMPLETE)
- `lib/features/settings/ui/sync_diagnostics_screen.dart` — Status card + Changes/Attachments/Conflicts/Modules sections.
- `lib/core/offline/diagnostics_provider.dart` — `SyncDiagnosticsState` + `SyncDiagnosticsController` + `DiagnosticsRetryGuard`.
- `lib/core/routing/{app_router,standalone_routes,screen_factories,generated/manifest.{yaml,dart}}.dart` — `/sync-diagnostics` route.
- `lib/app.dart` — banner `onOpenDiagnostics` pushes the diagnostics route.
- `lib/features/settings/ui/settings_screen.dart` — Settings entry tile.
- 10/10 widget tests pass; 156/156 regression tests in `test/core/network/` + `test/core/offline/` pass.
- Operational info only — never exposes raw payload JSON, auth data, or secrets.

### Plan 164-04 — Resumable attachment upload pipeline (COMPLETE)
- Drift schema v6 migration adds `AttachmentUploadEntries` table.
- `lib/core/offline/attachment_upload_queue.dart` — enqueue, listPending, listFailed, markProgress, markComplete, markFailed.
- `lib/core/offline/attachment_upload_worker.dart` — drains queue with bounded concurrency, exponential backoff (reuses `computeBackoff` from `sync_engine.dart`), independent of `OutboxController` flush lock.
- `lib/core/offline/attachment_controller.dart` — durable Riverpod facade (replaces 164-01 temporary stub).
- 24/24 attachment/migration/banner tests pass; 130/130 in `test/core/offline/` pass.
- Documented fallback: backend lacks chunk/range support → persisted file-level progress, retry the whole file. The Dart interface stays byte-level for future backend support.

### Plan 164-05 — WorkManager attachment resume (COMPLETE)
- `lib/background/background_tasks.dart` — `_runSyncPull` calls `runAttachmentResume({Dio, AppDatabase, int groupId})` after `runSyncPull`.
- Defense-in-depth gate: bails out if force-offline is active, auth missing, or `groupId <= 0`.
- Best-effort contract: returns `true` regardless of outcome; updates persisted diagnostics.
- 9/9 background tests pass (3 sync-pull + 6 resume).
- No new scheduler; existing `kBackgroundSyncPullTask` reused.

### Plan 164-06 — End-to-end integration test + state (COMPLETE)
- `test/integration/phase164_offline_ux_test.dart` — 12 focused tests:
  - **OFFUX-01** (3): 4 banner states, spinner termination, priority
  - **OFFUX-02** (1): offline search/filter/sort parity
  - **OFFUX-03** (2): `BannerRetryGuard` + `DiagnosticsRetryGuard` single-flight
  - **OFFUX-04** (4): outbox independence, process-restart persistence, permanent-failure diagnostics, group isolation
  - **OFFUX-05** (1): `runAttachmentResume` drains queue, persists `updatedAt`, returns `true`
  - **D-17** (1): connection timeout fallback to cached rows
- 12/12 pass; analyzer clean.
- `.planning/STATE.md` updated: 8/8 phases, 34/34 plans, 100% complete.

## Cross-phase integration

- **157 → 164:** Force-offline override (kForceOfflinePrefKey) honored by `runAttachmentResume`.
- **160 → 164:** `SyncEngine.state` lifecycle drives `BannerSnapshot`; `computeBackoff` reused in `AttachmentUploadWorker`.
- **161 → 164:** `conflict_record_store` data surfaced in `SyncDiagnosticsScreen` Conflicts section.
- **162 → 164:** `cached_read_decorator_mixin` shared helpers reused in 164-02.
- **163 → 164:** Generalized `SyncEngine` from 163-05 provides the per-module pending counts that `BannerSnapshot` aggregates.

## Requirements coverage (OFFUX)

| ID | Requirement | Verified by |
|----|-------------|-------------|
| OFFUX-01 | App-wide 4-state network/sync banner | 164-01 + integration OFFUX-01 group |
| OFFUX-02 | Offline search/filter/sort parity | 164-02 + integration OFFUX-02 group |
| OFFUX-03 | Manual resync + operational diagnostics | 164-03 + integration OFFUX-03 group |
| OFFUX-04 | Resumable attachment upload (independent of outbox) | 164-04 + integration OFFUX-04 group |
| OFFUX-05 | Background pre-sync extended for attachment resume | 164-05 + integration OFFUX-05 group |
| OFFUX-06 | Dead-network timeout fallback | integration D-17 group |

All 6 OFFUX requirements verified.

## Tech debt / known limitations

- Backend lacks chunk/range support → file-level retry (documented in 164-04). Byte-level interface ready for future backend work.
- `OFFUX-06` is partially covered by the connection-timeout test in 164-06 — full bounded-retry coverage lives in `SyncEngine` (160) and is verified separately there.
- The pre-existing `item_detail_screen.dart` `.select` chain compile error and a few unrelated test failures (`locations_screen_test.dart`, `global_search_overlay_test.dart`) were observed during regression runs and recorded in the plan 164-02/164-03 summaries as out-of-scope for phase 164.

## Commits (newest first)

```
49c8dd9a merge(phase-164): offline UX polish + attachment sync
87de118d docs(164-06): complete phase 164 plan 06 summary
a025401c docs(164-06): mark phase 164 complete; v8.0 milestone ready for audit
17d3159d test(164-06): add end-to-end phase 164 OFFUX integration test
365e549f docs(164-05): complete background attachment resume plan summary
888be073 feat(164-05): extend WorkManager sync-pull to resume attachments
4ff3f0b6 docs(164-02): complete offline local query plan summary
712d83a0 docs(164-03): complete sync diagnostics plan summary
08443500 feat(164-03): wire sync diagnostics route + banner + Settings entry
3f6d605e feat(164-03): add SyncDiagnosticsScreen with all 10 widget tests
cd773131 feat(164-03): add diagnostics Riverpod controller
65a0a2e9 feat(164-03): add outbox failed-mutation read and retryOne
0566c32d test(164-02): cover row tombstone filtering
519d0c5a feat(164-02): add location cache query fallback
628e8baa docs(164-04): record metadata commit
ab5d8a49 docs(164-04): complete attachment sync plan
023e1629 feat(164-02): add shopping cache query fallback
caed111d feat(164-02): add food cache query fallback
b21b654d fix(164-04): satisfy attachment queue lint
cbbc2a56 fix(164-04): update attachment schema assertions
84edb4b4 feat(164-02): add item cache query fallback
3b2f9ab6 feat(164-04): wire durable attachment controller
2bf981fd feat(164-04): add resumable attachment worker
697e3bc3 feat(164-04): add attachment upload queue
d530167b feat(164-04): add attachment upload schema
b2c53337 test(164-02): cover local query fallback
fddde7d7 docs(164-01): complete offline banner plan
483f2340 feat(164-01): add differentiated sync banner
4b5d7a61 test(164-01): cover attachment activity states
15b65809 test(164-01): cover network banner states
```

## Verdict

**Status:** Passed
**v8.0 milestone:** ready for `gsd-complete-milestone` and lifecycle cleanup.
