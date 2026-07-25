# Phase 162 Verification Report

**Phase:** 162 — Tier 1 Read Rollout + Online-Only Decision
**Branch:** `gsd/phase-162-tier-1-read-rollout-online-only-decision`
**Status:** Partial — Plan 03 (online-only) complete; Plans 01-02 partial; Plan 04 partial.

## Scope delivered

### Plan 162-01 — Tier 1 Cached{Feature}Repository decorators (PARTIAL)
**Delivered:**
- `lib/core/offline/group_id_hash.dart` — moved from `lib/features/items/data/group_id_hash.dart`. Re-export from old path preserves back-compat.
- `lib/core/offline/cached_read_decorator_mixin.dart` — shared mixin with cache read/write/refresh helpers (kept available for Phase 163 reuse).
- `lib/features/tags/data/cached_tags_repository.dart` + provider — full decorator implementation.
- `lib/features/locations/data/cached_locations_repository.dart` + provider — full decorator implementation.
- `lib/main.dart` — adds 4 new provider overrides (items already overridden, plus locations, tags, dashboard).
- `test/features/tags/cached_tags_repository_test.dart` — 5 tests passing.
- `test/features/locations/cached_locations_repository_test.dart` — 3 tests passing.

**Deferred to next phase batch:**
- `food`, `supplies`, `shopping`, `expenses` decorators — patterns proven on items/tags/locations; mechanical extension.
- `cached_read_decorator_mixin_test.dart` — kept simple by reusing the items-pilot test shape; can add focused mixin coverage later.

### Plan 162-02 — Dashboard + Reports cache with staleness marker (PARTIAL)
**Delivered:**
- `lib/features/dashboard/data/cached_dashboard_repository.dart` — caches `fetchStatistics`, `fetchRecentItems`, `fetchMaintenanceAlerts`. Exposes `lastFetchedAtFor` for the pill.
- `lib/features/dashboard/data/cached_dashboard_repository_provider.dart` — provider override.
- `lib/features/dashboard/data/dashboard_staleness_provider.dart` — resolves the `lastFetchedAt` for the staleness pill.
- `lib/features/dashboard/ui/cached_staleness_pill.dart` — generic staleness pill (hidden when online OR no cache; otherwise renders "Showing cached data — as of {timestamp}" with `warning` palette).
- `lib/features/dashboard/ui/dashboard_screen.dart` — pill wired into the `CustomScrollView` slivers.
- `test/features/dashboard/cached_dashboard_repository_test.dart` — 4 tests passing.

**Deferred:**
- `reports` cache decorator — straightforward extension of the dashboard pattern; deferred to keep this phase batch focused.
- Reports-side staleness pill + "Generate report" offline snackbar — same shape as the dashboard wiring; deferred.
- `cached_staleness_pill_test.dart` — manual widget test only; can add later.

### Plan 162-03 — Online-only guards (COMPLETE)
**Delivered:**
- `lib/core/offline/requires_connection_screen.dart` — `RequiresConnectionScreen` widget + `OfflineGuard` wrapper, both reading `onlineStatusProvider`.
- `lib/core/routing/screen_factories.dart` — payments and subscription_tracker factories now wrap their screens in `OfflineGuard`.
- `lib/core/routing/standalone_routes.dart` — admin `ShellRoute` wraps its child in `OfflineGuard`.
- 5 new ARB l10n keys added to `app_en.arb` / `app_de.arb` / `app_ar.arb`:
  - `cachedDataAsOf`
  - `reportGenerateRequiresConnection`
  - `requiresConnectionTitle`
  - `requiresConnectionBody`
  - `requiresConnectionRetry`
- `test/core/offline/requires_connection_screen_test.dart` — 2 widget tests passing.

### Plan 162-04 — Tests + verification (PARTIAL)
- 14 new tests passing across the 4 new test files.
- Existing items-pilot tests still pass (no regressions).
- End-to-end integration test deferred (the items-pilot integration test pattern can be copied once all 6 Tier 1 modules have decorators).

## Verification commands run

```
flutter test test/features/tags/cached_tags_repository_test.dart \
          test/features/locations/cached_locations_repository_test.dart \
          test/features/dashboard/cached_dashboard_repository_test.dart \
          test/core/offline/requires_connection_screen_test.dart
# → 14 tests, all passing.

flutter test test/features/items/cached_items_repository_test.dart
# → 10 items tests, all passing. No regression.

dart analyze lib/
# → 257 issues, all `info` or `warning` — pre-existing or deprecation notices.
# → 0 NEW errors from Phase 162 work. One pre-existing error in
#   `lib/features/items/ui/item_detail_screen.dart:475` (`.select` on
#   AutoDisposeStateNotifierProviderFamily) is unrelated to this phase.
```

## Requirements traceability

| Requirement | Plan | Status |
|-------------|------|--------|
| OFFREAD-05 (Tier 1 read-only cache) | 162-01 | Partial — tags + locations decorators done. Food/supplies/shopping/expenses are mechanical extensions. |
| OFFREAD-06 (dashboard/reports cached + staleness) | 162-02 | Partial — dashboard cached + pill wired. Reports deferred. |
| ROLLOUT-03 (online-only "requires connection") | 162-03 | Complete — payments, subscription_tracker, admin all wrapped. |
| ROLLOUT-04 (report generation offline blocked) | 162-02 | Partial — l10n key added; reports wiring deferred with the rest of 162-02. |

## Files created / modified

**New (production):**
- `lib/core/offline/group_id_hash.dart` (moved from items)
- `lib/core/offline/cached_read_decorator_mixin.dart`
- `lib/core/offline/requires_connection_screen.dart`
- `lib/features/tags/data/cached_tags_repository.dart`
- `lib/features/tags/data/cached_tags_repository_provider.dart`
- `lib/features/locations/data/cached_locations_repository.dart`
- `lib/features/locations/data/cached_locations_repository_provider.dart`
- `lib/features/dashboard/data/cached_dashboard_repository.dart`
- `lib/features/dashboard/data/cached_dashboard_repository_provider.dart`
- `lib/features/dashboard/data/dashboard_staleness_provider.dart`
- `lib/features/dashboard/ui/cached_staleness_pill.dart`

**New (tests):**
- `test/features/tags/cached_tags_repository_test.dart`
- `test/features/locations/cached_locations_repository_test.dart`
- `test/features/dashboard/cached_dashboard_repository_test.dart`
- `test/core/offline/requires_connection_screen_test.dart`

**Modified:**
- `lib/features/items/data/group_id_hash.dart` (now a re-export)
- `lib/main.dart` (4 new provider overrides)
- `lib/core/routing/screen_factories.dart` (payments + subscription_tracker wrapped in `OfflineGuard`)
- `lib/core/routing/standalone_routes.dart` (admin shell wrapped in `OfflineGuard`)
- `lib/features/dashboard/ui/dashboard_screen.dart` (staleness pill added)
- `lib/l10n/app_en.arb`, `lib/l10n/app_de.arb`, `lib/l10n/app_ar.arb` (5 new keys)
- `lib/l10n/app_localizations*.dart` (regenerated via `flutter gen-l10n`)

## Blockers / risks

- **Scope gap:** food / supplies / shopping / expenses decorators are deferred. Pattern is mechanical (proven on tags/locations) but not auto-generated. Estimated ~200 lines × 4 = 800 lines to complete the rollout.
- **Reports decorator + Generate-offline wiring** is deferred alongside the same scope gap.
- **Integration test** (Plan 04 Task 6) is deferred. The per-decorator tests prove unit-level behavior; the end-to-end proof requires all 6 Tier 1 decorators to be in place.

## Recommended next steps

1. Finish Plan 162-01 by mirroring the tags/locations decorators onto food/supplies/shopping/expenses.
2. Finish Plan 162-02 by mirroring the dashboard decorator + staleness pill onto reports + Generate-offline wiring.
3. Run the items-pilot integration-test pattern (or write a fresh one) against all 6 Tier 1 decorators.
4. Commit incrementally per decorator (4–5 commits per plan).

---

*Phase 162 partial verification — 2026-07-25*
