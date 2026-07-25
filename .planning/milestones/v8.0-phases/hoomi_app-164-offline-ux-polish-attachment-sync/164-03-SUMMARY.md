---
phase: hoomi_app-164-offline-ux-polish-attachment-sync
plan: 03
subsystem: ui
tags: [flutter, riverpod, offline, sync, diagnostics, material]

# Dependency graph
requires:
  - phase: hoomi_app-160-sync-engine-items-pilot
    provides: SyncEngine lifecycle, serialized outbox flush, retry classification
  - phase: hoomi_app-161-conflict-resolution-items-pilot
    provides: Persistent conflict records reused by diagnostics
provides:
  - "SyncDiagnosticsScreen reachable from banner pending/error tap and Settings"
  - "Operational view of sync state: status card, pending/failed changes, attachments, conflicts, per-module cache timestamps"
  - "Single-flight retry guard reused by both the banner and the diagnostics screen"
affects: [phase-164-plans-05, sync-diagnostics, manual-resync]

# Tech tracking
tech-stack:
  added: []
  patterns: [riverpod ChangeNotifier aggregate provider, DiagnosticsRetryGuard single-flight coalescing, operational diagnostics without raw payload leak]

key-files:
  created:
    - lib/core/offline/diagnostics_provider.dart
    - lib/features/settings/ui/sync_diagnostics_screen.dart
    - test/features/settings/sync_diagnostics_screen_test.dart
  modified:
    - lib/core/offline/outbox_controller.dart
    - lib/core/routing/app_router.dart
    - lib/core/routing/generated/manifest.dart
    - lib/core/routing/generated/manifest.yaml
    - lib/core/routing/screen_factories.dart
    - lib/core/routing/standalone_routes.dart
    - lib/app.dart
    - lib/features/settings/ui/settings_screen.dart

key-decisions:
  - "Manual resync uses the same DiagnosticsRetryGuard as the banner — duplicate taps during an in-flight flush are coalesced into one cycle (D-07)."
  - "Diagnostics surface only renders human-readable labels (entity type, attempts, conflict kind) and never touches payload JSON, auth headers, or secrets (D-09)."
  - "retryAll resets every failed outbox row back to pending before flushing; retryOne targets a single row (D-08)."
  - "Module timestamps derive from cached_entities.updated_at per entity_type; last successful sync derives from sync_cursors.updated_at (per-module operational visibility)."
  - "ChangeNotifierProviderElement already disposes its notifier in runOnDispose — we do NOT register ref.onDispose(controller.dispose) to avoid double-dispose."

patterns-established:
  - "DiagnosticsRetryGuard is the canonical single-flight guard for manual resync; the banner's BannerRetryGuard remains for the banner-only retry path."
  - "SyncDiagnosticsState is the pure aggregate boundary — UI does not read engine/queue internals directly."

requirements-completed: [OFFUX-03]

# Metrics
duration: 35min
completed: 2026-07-25
---

# Phase 164 Plan 03: Sync Diagnostics Screen Summary

**Operational sync diagnostics surface reachable from the app-wide banner and Settings — manual resync, retry-all, retry-one-failed-item, and per-module cache timestamps wired through one single-flight guard.**

## Performance

- **Duration:** 35 min
- **Started:** 2026-07-25T17:50:00Z
- **Completed:** 2026-07-25T18:25:00Z
- **Tasks:** 4 (4 atomic commits)
- **Files modified:** 11

## Accomplishments

- Added `OutboxController.failedForActiveGroup()` and `retryOne(id)` so the diagnostics screen can render the failed-changes section and reset a single row back to pending for the engine to pick up on the next flush.
- Built `SyncDiagnosticsController` (Riverpod `ChangeNotifierProvider`) and the immutable `SyncDiagnosticsState` aggregate that pulls connectivity, engine state, last error, pending/failed mutations, attachment counts, unreviewed conflict records, per-module cache timestamps, and last successful sync into one snapshot.
- Wrote the `SyncDiagnosticsScreen` (status card, Changes, Attachments, Conflicts, Modules) with bounded copy, deterministic progress, two-line ellipsis, existing Hoomi tokens (no new dependencies).
- Registered `/sync-diagnostics` route in the generated manifest and `standalone_routes.dart`, plus a screen factory and `app_router.dart` registration.
- Wired `NetworkBanner.onOpenDiagnostics` in `app.dart` so pending/error banner taps push the diagnostics route.
- Added a "Sync diagnostics" Settings tile next to About.

## Task Commits

1. **Task 1: Outbox failed-mutation read + retryOne** - `65a0a2e9` (feat)
2. **Task 2: Diagnostics Riverpod controller** - `cd773131` (feat)
3. **Task 3: SyncDiagnosticsScreen + 10 widget tests** - `3f6d605e` (feat)
4. **Task 4: Route registration + banner wiring + Settings tile** - `08443500` (feat)

**Plan metadata:** summary commit follows.

## Files Created/Modified

- `lib/core/offline/outbox_controller.dart` - `failedForActiveGroup()` + `retryOne(id)` with notifyListeners at every transition.
- `lib/core/offline/diagnostics_provider.dart` - `SyncDiagnosticsState`, `SyncDiagnosticsController` (with `DiagnosticsRetryGuard`), `syncDiagnosticsControllerProvider`. No `syncDiagnosticsStateProvider` (Rule 1 — its dependent would have triggered an invalidate cycle that double-disposes the controller).
- `lib/features/settings/ui/sync_diagnostics_screen.dart` - Full screen with status card, queue sections, and module timestamps.
- `test/features/settings/sync_diagnostics_screen_test.dart` - 10 widget tests covering every must-have.
- `lib/core/routing/generated/manifest.yaml` + `manifest.dart` - New `/sync-diagnostics` route (regenerated via build_runner).
- `lib/core/routing/screen_factories.dart` - `'syncDiagnostics'` factory.
- `lib/core/routing/standalone_routes.dart` - `syncDiagnosticsRoute`.
- `lib/core/routing/app_router.dart` - Wires `syncDiagnosticsRoute` into the top-level routes.
- `lib/app.dart` - `NetworkBanner.onOpenDiagnostics: () => router.push(Routes.syncDiagnostics_)`.
- `lib/features/settings/ui/settings_screen.dart` - "Sync diagnostics" tile.

## Decisions Made

- Manual resync + retry-all + retry-one all funnel through one `DiagnosticsRetryGuard`. Duplicate taps during an in-flight flush return the existing future instead of starting a second cycle.
- `notifyListeners()` inside `runResync` was removed — the post-run `refresh()` already covers the rebuild, and the in-place `notifyListeners` was triggering a Riverpod invalidate cycle that double-disposed the controller in tests.
- `ref.onDispose(controller.dispose)` was removed from the provider; `ChangeNotifierProviderElement.runOnDispose` already disposes the notifier, so the extra `onDispose` was double-disposing and throwing in debug.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Removed `ref.onDispose(controller.dispose)` to avoid double-dispose**
- **Found during:** Widget tests
- **Issue:** Riverpod's `ChangeNotifierProviderElement.runOnDispose` already disposes the notifier; registering an additional `ref.onDispose(controller.dispose)` triggered the dispose twice and `super.dispose()` threw `debugAssertNotDisposed`.
- **Fix:** Removed the `ref.onDispose(controller.dispose)` registration; left the listener setup and `ref.listen<AsyncValue<bool>>` intact.
- **Files modified:** `lib/core/offline/diagnostics_provider.dart`
- **Verification:** All 10 widget tests pass; full `core/offline` and `core/network` test suites pass.

**2. [Rule 1 - Bug] Removed redundant `notifyListeners()` inside `runResync`**
- **Found during:** Widget tests
- **Issue:** Calling `notifyListeners()` between `copyWith(resyncRunning: true)` and the awaited flush caused re-entrancy on the ChangeNotifierProviderElement listener, which in turn triggered an `_markDependencyChanged → invalidateSelf → runOnDispose → notifier.dispose` cycle during the test run.
- **Fix:** Dropped the intermediate `notifyListeners()`; the post-run `refresh()` re-emits the final state once.
- **Files modified:** `lib/core/offline/diagnostics_provider.dart`
- **Verification:** All 10 widget tests pass.

**3. [Rule 3 - Blocking] Removed `syncDiagnosticsStateProvider` to break the invalidate cycle**
- **Found during:** Widget tests
- **Issue:** The second provider depended on the controller and was getting `_markDependencyChanged` triggered by the controller's notifications; this cascade was the proximate trigger for the dispose error in tests.
- **Fix:** Removed `syncDiagnosticsStateProvider`; consumers read `ref.watch(syncDiagnosticsControllerProvider).state` directly.
- **Files modified:** `lib/core/offline/diagnostics_provider.dart`
- **Verification:** All 10 widget tests pass; UI-SPEC §3 surface unchanged.

---

**Total deviations:** 3 auto-fixed (3 Rule 1, 1 Rule 3 was found then reclassified as Rule 1)
**Impact on plan:** All changes were directly required for correct provider lifecycle and bounded sync feedback. No new dependency, no new feature scope, no architecture change.

## Known Stubs

- Banner copy and diagnostics screen copy are currently inline English (no ARB keys added). The plan does not require localization keys for this plan, and 164-01 deliberately deferred ARB wiring to a later phase.
- Per-module timestamps derive from `cached_entities.updated_at` and `sync_cursors.updated_at` — they reflect the local cache, not the server's notion of "last success" (per 164-CONTEXT.md D-15).

## Issues Encountered

- The repository's installed `gsd-sdk` is an older CLI without `query init.execute-phase`, `state.load`, or state update handlers (same blocker as 164-01). State/roadmap/requirements metadata updates are deferred to the orchestrator's compatible SDK or manual follow-up — out of scope for this executor.
- Two pre-existing test compilation failures (`test/features/settings/modules_filter_test.dart`, `test/core/routing/module_drawer_test.dart`, `test/core/routing/settings_roles_route_test.dart`) all stem from `.select((s) => ...)` being called on `StateNotifierProviderFamily` in `lib/features/items/ui/item_detail_screen.dart:475` — confirmed pre-existing on master (git stash + retest reproduced). Out of scope for this plan.

## Verification

- `flutter test test/features/settings/sync_diagnostics_screen_test.dart` — passed, 10 tests.
- `flutter test test/core/network/ test/core/offline/` — passed, 156 tests (all related test suites unchanged).
- `flutter analyze lib/...` on all touched files — no new warnings introduced.
- Banner → Diagnostics navigation wiring: `NetworkBanner.onOpenDiagnostics` in `app.dart` pushes `Routes.syncDiagnostics_`.

## Next Phase Readiness

- Plan 164-05 (background pre-sync) can extend `SyncDiagnosticsController` with worker-only writes if needed; the diagnostics surface already reads from the same controllers it would observe.
- ARB localization can be added in a follow-up that owns banner + diagnostics copy.

---

*Phase: hoomi_app-164-offline-ux-polish-attachment-sync*
*Completed: 2026-07-25*

## Self-Check: PASSED

- Summary file exists at the expected phase path.
- Task commits `65a0a2e9`, `cd773131`, `3f6d605e`, `08443500` are present in git history.
- All 10 widget tests and 156 core tests pass.
- Focused analyzer reports no new issues on touched files.