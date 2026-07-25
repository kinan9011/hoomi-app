# Phase 162: Tier 1 Read Rollout + Online-Only Decision - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous smart-discuss (recommended defaults selected)

<domain>
## Phase Boundary

Phase 162 extends the cache-aware read pattern proven on `items` in Phase 158 to the rest of Tier 1: `locations`, `tags`, `food`, `supplies`, `shopping`, `expenses`. It also extends the pattern to read-only `dashboard` and `reports` with a visible staleness marker. It explicitly carves out `payments`, `subscription_tracker`, and `admin` as online-only with a clear "requires connection" message instead of silent failure.

This phase does NOT add offline write support to any module (Phase 163 covers `maintenance`/`calendar`/`recipes`/`templates` with the full outbox + sync pattern), does NOT add manual resync/diagnostics UX (Phase 164), and does NOT extend the offline write pattern to existing items.

</domain>

<decisions>
## Implementation Decisions

### Reuse the Phase 158 Decorator Pattern Verbatim
- **D-01:** For each Tier 1 module (`locations`, `tags`, `food`, `supplies`, `shopping`, `expenses`), create a `Cached{Feature}Repository` decorator that wraps the existing repository the same way `CachedItemsRepository` wraps `ItemsRepository`. Composition over inheritance, `int? Function() activeGroupId` closure for the active group hash, `CachedEntities` table for storage, group_id filter at every read and write.
- **D-02:** Move `groupIdHash` from `lib/features/items/data/group_id_hash.dart` into `lib/core/offline/group_id_hash.dart` so all modules share one helper. Re-export from the old path for back-compat. `CachedItemsRepository` keeps working unchanged.
- **D-03:** Tier 1 decorators only implement READ caching (no outbox, no mutations). Mutations on these modules continue to hit the network synchronously until Phase 163 adds offline writes. The decorators' write methods (if any) delegate directly to `_inner`. This is deliberately narrower than `CachedItemsRepository` (which carries the outbox) and matches the success-criterion scope: "browsable offline" only.
- **D-04:** Each Tier 1 decorator exposes the same background-refresh surface as `CachedItemsRepository`: `refreshTrackedKeys()`, `invalidate{Feature}(id)`, `invalidateAll{Feature}()`. The provider wires `onlineStatusProvider` listen + 5s cooldown identically.

### Dashboard and Reports Read-Only Caching
- **D-05:** `dashboard` widgets and `reports` listing adopt the same cache-first read. The data source for each screen (e.g. `dashboardRepository.fetchStats()`) gets a `CachedDashboardRepository` decorator. Mutations (none currently) still pass through.
- **D-06:** When offline, dashboard and reports show the last-cached payload with a persistent banner: "Showing cached data — as of {timestamp}". When online, the banner is hidden. This is a visible staleness marker, not a toast.
- **D-07:** Reports can VIEW cached reports offline but cannot GENERATE new ones offline. Generating a report while offline is blocked with a clear connectivity-required message (same shared widget as the online-only screens, copy-tweaked). The "Generate report" button is disabled when offline and tapping it surfaces the connectivity-required message.

### Online-Only Decision
- **D-08:** `payments`, `subscription_tracker`, and `admin` modules do NOT get cache-aware decorators. Their repositories are left as-is and the controllers detect offline state to short-circuit.
- **D-09:** Opening any of these three screens while offline shows a single `RequiresConnectionScreen` widget with: an icon, a heading, a body sentence explaining what's needed, and a "Retry" button that re-checks connectivity. No spinners, no skeletons, no broken partial layouts.
- **D-10:** `RequiresConnectionScreen` is the same widget for all three modules. Only the icon and copy strings differ via l10n. Lives in `lib/core/offline/requires_connection_screen.dart`.
- **D-11:** Online-only screens still call the repository — the screen widget checks `onlineStatusProvider` FIRST, before any data fetch. If offline, render `RequiresConnectionScreen` and skip the fetch. This avoids spurious error toasts from the network layer.

### Provider Overrides and Wiring
- **D-12:** Each new `cached{Feature}RepositoryProvider` is wired into `lib/main.dart`'s `ProviderScope` overrides in the same shape as `cachedItemsRepositoryProvider`. No call-site changes are required at controllers or screens because every existing `ref.watch(xRepositoryProvider)` resolves to the decorator transparently.
- **D-13:** `lib/features/dashboard/data/cached_dashboard_repository_provider.dart` and `lib/features/reports/data/cached_reports_repository_provider.dart` follow the same provider override pattern.
- **D-14:** `onlineStatusProvider` is the single source of truth for connectivity. Screens that need offline awareness (`dashboard`, `reports`, `payments`, `subscription_tracker`, `admin`) `ref.watch(onlineStatusProvider)` and react.

### Empty-State and Error Messaging
- **D-15:** If a Tier 1 module has no cache yet AND the device is offline, show the existing empty state (per-module) — do NOT introduce a "no cache, go online" path for every list. The empty state already communicates "no data"; the network banner already communicates "you're offline". Two indicators is enough. Exception: `payments`, `subscription_tracker`, `admin` use `RequiresConnectionScreen` because their empty state would be misleading (they have data on the server, just none locally).
- **D-16:** If a Tier 1 list cache hit succeeds but the background refresh fails, do nothing visible — keep showing the cached data. The existing network banner handles the connectivity state. This mirrors the items pilot behavior.

### Localization and Copy
- **D-17:** All new copy lives in `lib/l10n/app_en.arb` (English source), `app_de.arb`, `app_ar.arb`:
  - `cachedDataAsOf(timestamp)` — staleness marker on dashboard/reports
  - `requiresConnectionTitle` — online-only screen heading
  - `requiresConnectionBody` — online-only screen body (single key, not per-module)
  - `requiresConnectionRetry` — retry button label
  - `reportGenerateRequiresConnection` — report-generation offline message

### Tests
- **D-18:** One `cached_{feature}_repository_test.dart` per Tier 1 module (6 files), mirroring `cached_items_repository_test.dart`'s shape: cache hit, cache miss → network, group isolation, background refresh fires only when online. Plus one `cached_dashboard_repository_test.dart` and one `cached_reports_repository_test.dart`. Plus one `requires_connection_screen_test.dart`.
- **D-19:** No widget tests for the six Tier 1 list screens in this phase. The decorator tests prove the offline behavior; the existing online widget tests are unaffected. Phase 164 adds offline UX polish and will exercise the screens end-to-end.

### Claude's Discretion
- Exact cache key prefix per module (`locations:list:{groupId}:...` etc.) — derive from the items convention.
- Whether to share one `CachedBaseRepository` mixin or keep decorators as standalone classes — keep them standalone (no premature abstraction; Phase 164 may revisit if duplication grows).
- `RefreshTrigger` callback shape — match items exactly.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Scope and Requirements
- `.planning/ROADMAP.md` § Phase 162 — phase goal, dependency on 161, and four success criteria.
- `.planning/REQUIREMENTS.md` § OFFREAD / ROLLOUT — OFFREAD-05, OFFREAD-06, ROLLOUT-03, ROLLOUT-04 and traceability.
- `.planning/PROJECT.md` § v8.0 — offline/sync target architecture.
- `.planning/STATE.md` — accumulated Phase 158-161 context.

### Prior Offline/Sync Decisions
- `.planning/phases/hoomi_app-158-cache-aware-reads-items-pilot/158-CONTEXT.md` — decorator pattern, cache key strategy, group_id discipline.
- `.planning/phases/hoomi_app-158-cache-aware-reads-items-pilot/158-01-PLAN.md` — CachedItemsRepository decorator implementation.
- `.planning/phases/hoomi_app-158-cache-aware-reads-items-pilot/158-02-PLAN.md` — background refresh + connectivity listener wiring.
- `.planning/phases/hoomi_app-161-conflict-resolution-items-pilot/161-CONTEXT.md` — items pilot completion and gate decisions.

### Existing Implementation
- `lib/features/items/data/cached_items_repository.dart` — reference decorator implementation.
- `lib/features/items/data/cached_items_repository_provider.dart` — reference provider wiring.
- `lib/features/items/data/group_id_hash.dart` — hash helper (move to core in D-02).
- `lib/core/offline/hoomi_offline_database.dart` — `CachedEntities` table from Phase 157.
- `lib/core/network/connectivity_service.dart` — `onlineStatusProvider`.
- `lib/features/locations/data/locations_repository.dart` — Tier 1 read endpoints.
- `lib/features/tags/data/tags_repository.dart` — Tier 1 read endpoints.
- `lib/features/food/data/food_repository.dart` — Tier 1 read endpoints.
- `lib/features/supplies/data/supplies_repository.dart` — Tier 1 read endpoints.
- `lib/features/shopping/data/shopping_repository.dart` — Tier 1 read endpoints.
- `lib/features/expenses/data/expenses_repository.dart` — Tier 1 read endpoints.
- `lib/features/dashboard/data/` — dashboard data sources.
- `lib/features/reports/data/` — reports data sources and generate endpoint.
- `lib/features/payments/ui/` — payments screens (online-only).
- `lib/features/subscription_tracker/ui/` — subscription tracker screens (online-only).
- `lib/features/admin/ui/` — admin screens (online-only).
- `lib/main.dart` — `ProviderScope` overrides block.
- `lib/l10n/app_en.arb` — localization source (English).

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `CachedItemsRepository` — the canonical decorator to mirror. Composition, group_id closure, refresh cooldown, `refreshTrackedKeys()`, `invalidate*()` surface.
- `groupIdHash` — move to `lib/core/offline/group_id_hash.dart` for sharing.
- `onlineStatusProvider` — single source of truth for connectivity.
- `CachedEntities` table — already supports arbitrary `entity_type` strings; just write the new types.
- `event_bus` / `local_mutation_event` — already wired for items; not needed for read-only Tier 1 decorators (no local mutations).

### Established Patterns
- Repository pattern with Riverpod providers; `ProviderScope` override swaps the decorator transparently.
- Feature-first folder structure under `lib/features/{feature}/`.
- `CachedEntities` filter by `(group_id, entity_type, entity_id)` is indexed.
- Decorator returns immediately on cache hit and schedules a microtask refresh — proven by `cached_items_repository_blocking_test.dart`.

### Integration Points
- `lib/main.dart` `ProviderScope` — add 8 new overrides (6 Tier 1 modules + dashboard + reports).
- Each module's repository — wrap in decorator, swap provider.
- Dashboard and reports screens — add staleness banner that watches the cache's `lastFetchedAt`.
- Payments, subscription_tracker, admin screens — wrap each screen's root in an offline-guard that renders `RequiresConnectionScreen`.
- `lib/l10n/app_en.arb` — add the 5 new l10n keys.

</code_context>

<specifics>
## Specific Ideas

- Reuse `CachedItemsRepository`'s structure verbatim. The risk in this phase is over-engineering new abstractions; the safest path is six near-identical decorators.
- The "requires connection" widget should feel like a peer of the existing empty/error states — same icon family, same typography, same retry affordance.
- Dashboard and reports staleness markers should be subtle but persistent — a thin pill above the content, not a modal or banner that pushes content down.

</specifics>

<deferred>
## Deferred Ideas

- Offline write support for Tier 1 modules — Phase 163 (with `maintenance`/`calendar`/`recipes`/`templates`).
- Manual resync, sync diagnostics, attachment pipeline — Phase 164.
- Tier 2 modules — Phase 163.
- Cron-like scheduled cache refresh (background sync) — out of scope; the existing WorkManager task from Phase 160 already pulls items deltas. Extend to other modules in Phase 164 if needed.
- Per-screen offline widgets beyond the three online-only modules — Phase 164.

</deferred>

---

*Phase: 162-tier-1-read-rollout-online-only-decision*
*Context gathered: 2026-07-25*
