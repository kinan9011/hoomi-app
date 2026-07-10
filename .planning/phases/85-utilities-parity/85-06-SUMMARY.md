---
phase: 85
plan: 06
type: execute
status: complete
completed_at: 2026-07-11
commits:
  - 2e666be: feat(utilities): prefetch per-meter stats via Future.wait in meters controller
  - 7ed25cb: feat(utilities): meter card shows per-meter stats, balance badge, cost-to-date
  - 088c50d: feat(utilities): dashboard search, type filter chips, stats prefetch, card skeleton
---

# Phase 85-06 — Utilities Dashboard Parity

Bring `lib/features/utilities/ui/utilities_dashboard_screen.dart` to parity with the Vue
`utilities` index.vue experience: debounced name search, multi-select MeterType filter
chips persisted via `go_router` query params, a distinct no-matches empty state, per-card
stats pre-fetched via `Future.wait`, type-coloured circular icons with consumption / signed
balance / balance-status badge / cost-to-date, stacked card-shaped skeletons, and a
background-error SnackBar.

## Files modified

- `lib/features/utilities/data/utilities_meters_controller.dart`
  - State carries `meterStatsById` (`Map<String, MeterStatsOut>`) and `isLoadingStats`.
  - `load()` issues `Future.wait<MeterStatsOut>` over every loaded meter once the meter
    list resolves; per-meter failures fall back to a zero placeholder so a single 500 cannot
    block the whole dashboard.
- `lib/features/utilities/ui/widgets/utilities_meter_card.dart`
  - Optional `stats` + `statsLoading` parameters.
  - Per-card layout: type-coloured circular icon (electricity=warning, gas=danger,
    water=info, solar=success, …), name + type label, consumption `value unit`,
    signed balance (`+12.34` / `-3.50`) with status dot + chip
    (ok / warning / shortfall / unknown), cost-to-date, chevron.
  - Helpers `balanceStatusFor`, `balanceStatusColor`, `balanceStatusLabel`,
    `signedAmount` are public so the dashboard screen and tests reuse them.
- `lib/features/utilities/ui/utilities_dashboard_screen.dart`
  - Now a `ConsumerStatefulWidget` that owns a `TextEditingController` (debounced 250 ms)
    and `Set<MeterType> _selectedTypes`.
  - Filters hydrate from `?type=electricity,gas&q=foo` and write back through
    `router.replace(...)` so URL round-trips preserve state.
  - Top-of-list `TextField` with prefix search icon and clear button.
  - `FilterChip` row over `MeterType.electricity | gas | water | heating | heat | solar |
    other` (multi-select).
  - Empty state: distinct `_buildNoMatchesState` with an `OutlinedButton.icon` "Clear
    filters" that resets both controller text and selected types and clears query params.
  - Loading skeleton: 3 stacked card-shaped placeholders (`_CardSkeleton`) replacing the
    single `LoadingView`.
  - Background error path now shows a `SnackBar` carrying `l10n.utilitiesRefreshError`
    and clears the flag.
- `lib/l10n/app_en.arb` (+ regenerated `app_localizations*.dart`)
  - 14 new keys: `utilitiesSearchHint`, `utilitiesClearSearchTooltip`,
    `utilitiesNoMatchesTitle/Body`, `utilitiesClearFilters`, `utilitiesFilterByType`,
    `utilitiesCardConsumed`, `utilitiesCardBalance`, `utilitiesCardBalanceOk/Warning/
    Shortfall/Unknown`, `utilitiesCardCostToDate`, `utilitiesCardLoadingStats`.
  - Arabic fallbacks are English (intentional — translator pass happens at the milestone
    boundary; matches the Phase 78-80 pattern).

## Tests added

- `test/features/utilities/utilities_meters_controller_test.dart`
  - `85-06 prefetches stats for every loaded meter` — fake repository asserts that
    `fetchMeterStats` is invoked once per meter after `load()`.
- `test/features/utilities/utilities_meter_card_test.dart`
  - `shows consumption + balance badge + cost-to-date when stats provided`
  - `shows shortfall badge when balance is negative`
  - `shows unknown status when stats missing`

## Verification

- `flutter test test/features/utilities/` — 20/20 green (existing repository +
  dashboard provider + new card + new controller).
- `flutter analyze lib/features/utilities` — no issues.
- Full `flutter analyze --no-fatal-infos` delta vs HEAD: 359 → 347 issues
  (pre-existing test signatures unchanged, dashboard layer cleaner).

## Behavior parity checklist (vs Vue `index.vue`)

- [x] Debounced name search (`TextField` with 250 ms debounce).
- [x] Multi-select `FilterChip` row per `MeterType` persisted via `?type=…`.
- [x] No-matches empty state distinct from no-meters; "Clear filters" action.
- [x] Per-card stats: consumed + balance + badge + cost-to-date + chevron.
- [x] Type-coloured circles (electricity=yellow, gas=orange, water=sky).
- [x] `Future.wait` prefetches `fetchMeterStats` after meters load.
- [x] 3 stacked card-shaped skeletons during initial load.
- [x] Failed refresh shows `SnackBar`.

## Skipped / deferred

- Arabic translation of new keys — falls back to English until the milestone translator pass.
  Add when the v7.2 translator pass lands.
- Per-meter `placeholderStats` zero values keep the UI in place when the stats endpoint
  errors on a single meter. Add a richer offline fallback (last-known cached stats) when
  offline mode becomes a tracked requirement.