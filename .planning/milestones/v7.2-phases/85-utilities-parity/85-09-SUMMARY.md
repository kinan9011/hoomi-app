---
phase: 85
plan: 09
plan_id: 85-09
type: execute
completed_at: 2026-07-11
status: complete
commit: 9b3bc542
---

# 85-09 Utilities Dashboard Widgets — Summary

## Outcome

Added the four utilities dashboard widgets from `Hoomi-Test/hoomi/modules/utilities/frontend/components/Utilities/Dashboard/`, wired them through a new `lib/features/dashboard/registry.dart` that mirrors the `module.json` `dashboard` block, and rendered them in `DashboardScreen` via `_UtilitiesDashboardWidgets`.

## Files

### New
- `lib/features/dashboard/registry.dart` — `DashboardModuleRegistration` + `DashboardWidgetRegistration` types; `utilitiesDashboardModule` (component, label, order, cols, section) + `utilitiesDashboardWidgets` (4 ordered widget registrations with builders).
- `lib/features/dashboard/utilities/widget_meter_summary.dart` — `WidgetMeterSummary` lists meters via `repo.fetchMeters()` + per-meter `repo.fetchMeterStats(granularity: month)`. Each row shows icon (from `meterTypeIcon`), name, type label, cost-to-date (currency-formatted `stats.costToDate.total`), signed balance, and a `_BalanceBadge` derived from `balanceStatusFor(stats)` (ok/warning/shortfall/unknown). Tap routes to `AppRoutes.utilitiesMeterDetail(meterId)`.
- `lib/features/dashboard/utilities/widget_consumption_trend.dart` — `WidgetConsumptionTrend` renders one sparkline per meter via `fl_chart` `LineChart` (curved, dot hidden, accent colour with translucent fill, no axes/grid/border/touch). Pulls last 6 `TimeSeriesBucket`s via `_LastBuckets.takeLast(6)`. Falls back to "No data" text when fewer than 2 buckets.
- `lib/features/dashboard/utilities/widget_cost_breakdown.dart` — `WidgetCostBreakdown` is a `ConsumerStatefulWidget` with a meter `DropdownButton<String>` (only when ≥2 meters). `_BreakdownChart` renders `PieChart` doughnut (radius 54, centerSpace 52, sectionsSpace 2) with up to 3 segments: `baseCost` (accent), `overageCost` (danger), `standingCost` (info). Centre overlay shows localised "Total" + `NumberFormat.simpleCurrency` total. Below: legend rows with colour swatches + currency values.
- `lib/features/dashboard/utilities/widget_ingestion_health.dart` — `WidgetIngestionHealth` lists meters (from `repo.fetchMeters()`) with their `lastReadingAt` (`DateFormat.yMMMd.add_jm` locale-aware). Badge: `Fresh` (≤24h, success colour) or `Stale > 24h` (warning colour); null `lastReadingAt` ⇒ stale with "Never" timestamp.
- `lib/l10n/app_de.arb` — German ARB created (was missing entirely) with all 14 new keys.
- `test/features/dashboard/utilities/dashboard_utilities_widgets_test.dart` — 5 tests: registry shape, summary tap→meter detail, sparkline spot count + last-6 selection, doughnut dropdown + 3 sections + legend, fresh/stale badge split.

### Modified
- `lib/features/dashboard/ui/dashboard_screen.dart` — Replaced `UtilitiesDashboardWidget()` (old single widget) with `_UtilitiesDashboardWidgets()`, a new private widget that iterates `utilitiesDashboardWidgets` in order and renders each builder with vertical spacing. Section header (`l10n.utilitiesWidgetSectionHeader`) stays, wrapped in `SubscriptionGuard(premium)`.
- `lib/l10n/app_en.arb` — 14 new keys: `utilitiesWidgetSummaryTitle`, `utilitiesWidgetTrendTitle`, `utilitiesWidgetBreakdownTitle`, `utilitiesWidgetHealthTitle`, `utilitiesWidgetNoData`, `utilitiesWidgetLastReading`, `utilitiesWidgetStale`, `utilitiesWidgetFresh`, `utilitiesNever`, `utilitiesCostBreakdownBase`, `utilitiesCostBreakdownOverage`, `utilitiesCostBreakdownStanding`, `utilitiesCostBreakdownTotal` (+ `@…` metadata blocks). Existing keys `utilitiesWidgetSectionHeader` retained.
- `lib/l10n/app_ar.arb` — Arabic translations of the 13 new keys.
- `lib/l10n/app_localizations.dart` + `app_localizations_en.dart` + `app_localizations_ar.dart` — Generated localisations updated for the 13 new getter entries.

## Verification

| Check | Result |
|---|---|
| `flutter analyze lib/features/dashboard/utilities/ lib/features/dashboard/registry.dart` | 0 issues |
| `flutter test test/features/dashboard/utilities/` | 5/5 pass (registry shape, summary tap-routes to `/utilities/meters/meter-1`, sparkline takes last 6 buckets [2…7], doughnut has 3 sections + dropdown, fresh/stale split) |
| `meterTypeIcon` / `meterTypeLabel` / `balanceStatusFor` / `signedAmount` reused | Yes (from `features/utilities/ui/widgets/utilities_meter_card.dart` — no duplication) |
| `HoomiCard` style + density-aware | Yes — all four widgets wrap children in `HoomiCard` |
| `module.json` `dashboard` block honoured | Yes — `utilitiesDashboardModule` mirrors `{component, label, order: 23, cols: 4, section: main}`; widget IDs match Vue names (`utilities.meterSummary` … `utilities.ingestionHealth`) |

## Architectural Notes

- Each widget owns its own `FutureProvider.autoDispose`; dashboard screen doesn't pre-fetch — matches the per-widget-on-demand style used elsewhere on the dashboard.
- `consumptionTrend` and `costBreakdown` re-fetch all meters + stats on entry — accepted trade-off because `fetchMeterStats` returns the entire `MeterStatsOut` payload the chart needs. `meterSummary` reuses the same fetch path, so the three stats-driven widgets make parallel `fetchMeterStats(meter.id, granularity: month)` calls (`Future.wait`); a single `dashboardController` provider is not introduced to keep the per-widget boundary clean.
- `ingestionHealth` only needs meter metadata (`lastReadingAt`), so it does not call `fetchMeterStats`.
- `costBreakdown` keeps selection in `State` (not provider) — selection is widget-local and discarded when the widget unmounts; no need for `autoDispose` family state.
- `MeterStatsOut.costToDate` (`baseCost`, `overageCost`, `standingCost`, `total`) and `MeterStatsOut.timeSeries` (`List<TimeSeriesBucket>`) are the single source of truth — both already aligned with backend shape in 85-01/85-02.

## Out of Scope / Deferred

- No `module.json`-driven dynamic discovery in Flutter (Vue uses it; Flutter uses the typed `registry.dart` constants because Flutter has no runtime module loader). `registry.dart` mirrors the same data so they stay in sync manually.
- Dashboard widget grid/cols/section are not yet consumed by the Flutter layout — widgets stack vertically under the section header. Matching `cols: 4` requires a layout grid; deferred until Phase 85-11 E2E.

## Commit

```
9b3bc542 feat(85-09): four utilities dashboard widgets + registry
```