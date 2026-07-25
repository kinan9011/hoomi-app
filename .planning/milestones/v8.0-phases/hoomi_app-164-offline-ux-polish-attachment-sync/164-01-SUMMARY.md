---
phase: hoomi_app-164-offline-ux-polish-attachment-sync
plan: 01
subsystem: ui
tags: [flutter, riverpod, offline, sync, material]

# Dependency graph
requires:
  - phase: hoomi_app-160-sync-engine-items-pilot
    provides: SyncEngine lifecycle state, serialized outbox flush, and reconnect orchestration
provides:
  - Four-state app-wide NetworkBanner derivation and presentation
  - Observable sync failure state and single-flight manual retry guard
  - Attachment count seam for the upcoming durable attachment controller
affects: [phase-164-plans-03-04, offline-ux, sync-diagnostics]

# Tech tracking
tech-stack:
  added: []
  patterns: [sealed banner state model, ChangeNotifier-derived snapshot controller, single-flight retry guard]

key-files:
  created:
    - test/core/network/network_banner_states_test.dart
  modified:
    - lib/core/network/network_banner.dart
    - lib/core/offline/sync_engine.dart
    - lib/core/offline/outbox_controller.dart

key-decisions:
  - "Banner state priority is syncError, active syncing, offline pending work, offline cache, then hidden online idle."
  - "OutboxController emits ChangeNotifier updates so queue counts refresh immediately after enqueue and status transitions."
  - "AttachmentController remains an in-file ChangeNotifier seam until plan 164-04 supplies durable attachment persistence."

patterns-established:
  - "BannerSnapshot is the pure derived-state boundary; UI rendering does not inspect engine or queue internals directly."
  - "BannerRetryGuard coalesces duplicate retry taps and exposes running state for the 48x48 progress affordance."

requirements-completed: [OFFUX-01]

# Metrics
duration: 20min
completed: 2026-07-25
---

# Phase 164 Plan 01: Offline UX Banner States Summary

**NetworkBanner now presents distinct cache, pending-work, syncing, and sync-error states from live connectivity, engine lifecycle, and queue counts, with bounded retry feedback.**

## Performance

- **Duration:** 20 min
- **Started:** 2026-07-25T15:19:00Z
- **Completed:** 2026-07-25T15:39:32Z
- **Tasks:** 1
- **Files modified:** 4

## Accomplishments

- Added sealed `BannerState` variants and `BannerSnapshot` derivation for offline cache, offline pending changes, active syncing, sync errors, and hidden idle online state.
- Replaced the red connectivity strip with a compact Material 3/Hoomi-token banner using state-specific icons, live-region semantics, determinate progress when work totals are known, diagnostics callbacks, and a 48x48 retry action.
- Added `BannerRetryGuard` single-flight behavior and observable `SyncEngine.lastError`; sync attempts now terminate in idle or error instead of silently resetting to idle.
- Added attachment count/uploading seam and outbox notifications so pending work updates the banner without requiring a screen refresh.

## Task Commits

Each task was committed atomically:

1. **Task 1: Add state tests and implement differentiated NetworkBanner** - `15b65809` (test)
2. **Task 1: Refine attachment activity and engine error coverage** - `4b5d7a61` (test)
3. **Task 1: Add differentiated sync banner** - `483f2340` (feat)

**Plan metadata:** pending summary commit.

## Files Created/Modified

- `lib/core/network/network_banner.dart` - Sealed state model, derived snapshot/controller, attachment seam, provider wiring, visual variants, semantics, diagnostics action, and guarded retry.
- `lib/core/offline/sync_engine.dart` - Persisted-in-memory latest error notifier and error lifecycle transitions for flush/pull attempts.
- `lib/core/offline/outbox_controller.dart` - ChangeNotifier notifications for enqueue, sync, failure, and retry-attempt transitions.
- `test/core/network/network_banner_states_test.dart` - Four visible states, idle hiding, priority, transitions, attachment activity, engine errors, and retry single-flight coverage.

## Decisions Made

- Active attachment work is separate from queued attachments: queued offline attachments show `offlinePendingChanges`, while only `isUploading` produces `syncing`.
- The banner accepts `onOpenDiagnostics` and `onResync` callbacks so later diagnostics routing and durable attachment work can be wired without coupling this root widget to a route that does not yet exist.
- Existing Hoomi semantic colors, spacing tokens, Material Icons, and minimum touch targets are reused; no dependency or design token was added.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing critical functionality] Made outbox queue changes observable**
- **Found during:** Task 1 implementation
- **Issue:** The existing `OutboxController` had no notification mechanism, so the app-wide banner could not reliably reflect a newly queued mutation or a completed/failed transition.
- **Fix:** Extended the existing controller with `ChangeNotifier` notifications at queue/status mutation boundaries and subscribed the banner snapshot controller.
- **Files modified:** `lib/core/offline/outbox_controller.dart`
- **Verification:** Focused sync-engine and banner test suite passed; targeted analyzer reported no issues.
- **Committed in:** `483f2340`

**2. [Rule 1 - Bug] Preserved queued attachment state separately from active upload state**
- **Found during:** Task 1 test verification
- **Issue:** Treating every pending attachment as active syncing incorrectly rendered offline queued attachments as `syncing` instead of `offlinePendingChanges`.
- **Fix:** Added an explicit `isUploading` seam and derive `syncing` only from active engine work or active attachment work.
- **Files modified:** `lib/core/network/network_banner.dart`, `test/core/network/network_banner_states_test.dart`
- **Verification:** Banner state tests cover both queued and active attachment cases.
- **Committed in:** `4b5d7a61`, `483f2340`

**3. [Rule 1 - Bug] Corrected listener callback wiring after the first compile attempt**
- **Found during:** Task 1 implementation verification
- **Issue:** The snapshot controller registered a nonexistent `_refresh` callback instead of its public `refresh` method.
- **Fix:** Corrected all listener registration/removal sites.
- **Files modified:** `lib/core/network/network_banner.dart`
- **Verification:** Focused Flutter test suite compiled and passed.
- **Committed in:** `483f2340`

---

**Total deviations:** 3 auto-fixed (2 Rule 1, 1 Rule 2)
**Impact on plan:** All changes were directly required for correct live state derivation and bounded sync feedback. No new dependency or unrelated feature scope was added.

## Known Stubs

- `lib/core/network/network_banner.dart` — `AttachmentController.resync()` is intentionally a no-op seam because plan 164-04 owns the durable attachment queue/controller. Counts and upload activity are already observable for this banner.
- `NetworkBanner.onOpenDiagnostics` — callback seam is optional until the diagnostics route/screen from plan 164-03 exists; pending/error variants expose the callback-driven tap target without inventing a competing route here.
- Banner copy is currently inline English because the existing ARB set has no Phase 164 banner keys; localization should be added with the phase's localization/diagnostics wiring rather than duplicating partial keys in this foundational plan.

## Issues Encountered

- The repository's installed `gsd-sdk` is an older CLI that supports only `run`, `auto`, and `init`; `query init.execute-phase`, `query state.load`, and state update handlers are unavailable. The required commands were attempted and failed before implementation. State/roadmap/requirements metadata updates therefore require the orchestrator's compatible SDK or manual follow-up.
- The plan frontmatter assigns `OFFUX-06` (background WorkManager pre-sync) to this banner plan, but neither the plan objective nor must-haves implement background pre-sync. It is left unmarked and should be completed by the dedicated background-sync plan.

## Verification

- `flutter test test/core/network/network_banner_states_test.dart test/core/offline/sync_engine_reconnect_test.dart test/core/offline/sync_engine_retry_test.dart test/core/offline/sync_engine_flush_serialization_test.dart` — passed, 17 tests.
- `flutter analyze lib/core/network/network_banner.dart lib/core/offline/sync_engine.dart lib/core/offline/outbox_controller.dart test/core/network/network_banner_states_test.dart` — passed with no issues.

## User Setup Required

None - no external service configuration required.

## Next Phase Readiness

- Plan 164-03 can connect `onOpenDiagnostics` to its diagnostics route and replace inline copy with generated localization keys.
- Plan 164-04 can replace the in-file attachment seam with its Drift-backed controller while preserving the `pendingAttachmentCount`, `failedAttachmentCount`, `isUploading`, and progress fields consumed by `BannerSnapshot`.
- OFFUX-06 remains open for the background pre-sync plan.

---
*Phase: hoomi_app-164-offline-ux-polish-attachment-sync*
*Completed: 2026-07-25*

## Self-Check: PASSED

- Summary file exists at the expected phase path.
- Task commits `15b65809`, `4b5d7a61`, and `483f2340` are present in git history.
- Focused tests and targeted analyzer completed successfully.
