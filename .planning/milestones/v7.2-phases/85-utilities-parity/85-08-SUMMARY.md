---
phase: 85
plan: 08
subsystem: utilities
tags: [ui, stats, chart, fl_chart, accessibility]
requires: [85-02, 85-03]
provides: [UTIL2-UI-STATS]
affects:
  - lib/features/utilities/ui/utilities_stats_screen.dart
  - lib/l10n/app_en.arb
  - lib/l10n/app_ar.arb
  - lib/l10n/app_localizations.dart
  - lib/l10n/app_localizations_en.dart
  - lib/l10n/app_localizations_ar.dart
tech-stack:
  added: []
  patterns:
    - "StatsQuery-based ref.watch via a StateProvider instead of FutureProvider.family with a params tuple"
    - "Auto-granularity function pure (Duration → StatsGranularity) so period presets and custom range share the same rules"
    - "Per-bar axis on fl_chart via separate LineChartBarData entries + conditional rightTitles (left = consumption, right = cost)"
    - "showDateRangePicker for custom range (replaces a custom two-DatePicker dialog; firstDate=2000, lastDate=today enforces no-future)"
key-files:
  created: []
  modified:
    - lib/features/utilities/ui/utilities_stats_screen.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
key-decisions:
  - "Period set extended to 1d / 7d / 1m / 3m / 1y / Year / Max / Custom. The original 4 tabs are kept as ChoiceChip rows instead of TabBar — easier to fit 8 items horizontally with scroll, and matches Vue's segmented control style."
  - "Auto-granularity: ≤90d → day, ≤365d → week, ≤3y → month, ≤10y → quarter, else → year. Vue's rule was per-cohort (≤2d → day, ≤90d → day, ≤365d → week); the Flutter rule folds the ≤2d case into ≤90d to keep bucket counts meaningful when range is short."
  - "Granularity override offered via a manual chip row (Auto + day/week/month/quarter/year). Override is reset whenever the period preset changes."
  - "Stats tiles (Total / Average / Peak) read from `MeterStatsOut.consumed` and `timeSeries` — no extra API call. Peak tile uses a Semantics label that includes the peak date (`utilitiesStatsPeakOn`)."
  - "Cost overlay toggle draws a second LineChartBarData with `dashArray: [4, 4]` and per-bar right y-axis via rightTitles. Cost spots are filtered to those buckets where `bucket.cost != null` to keep the lines time-aligned."
  - "Prior-period comparison fetches a second MeterStatsOut for the immediately-preceding span of the same length (compare='prior'), then renders a delta strip (consumption % + cost %). Rising values use `colors.danger`; falling values use `colors.success`."
  - "Anomalies section heading shows the count via `utilitiesStatsAnomaliesBadge(n)` (ICU plural). Empty state preserved with `utilitiesStatsNoAnomalies`."
  - "Device breakdown rows render a ClipRRect LinearProgressIndicator whose width is `consumed / total`, so the bar reflects share of meter consumption. Empty list shows `utilitiesStatsNoDevices`."
  - "Custom range uses `showDateRangePicker` with firstDate=2000 and lastDate=today — server-side validation backs this up but the dialog enforces no-future and from<to client-side too, surfacing `utilitiesStatsCustomInvalid` as a SnackBar on bad input."
requirements-completed:
  - UTIL2-UI-STATS
duration: "10m"
completed: "2026-07-11"
coverage:
  - deliverable: "Custom date range opens showDateRangePicker, validates no-future + from<to, applies new range + auto granularity"
    human_judgment: true
    verification: "Manual: open stats → Custom chip → date range dialog opens → invalid range shows snackbar → valid range refreshes with new StatsQuery"
  - deliverable: "Period set extended (1d / 7d / 1m / 3m / 1y / Year / Max / Custom)"
    human_judgment: true
    verification: "Manual: chip row scrolls horizontally; all 8 periods selectable"
  - deliverable: "Auto granularity selects from range length (≤90d day, ≤365d week, ≤3y month, ≤10y quarter, else year)"
    human_judgment: true
    verification: "Manual: switch between 1d/1m/3m/1y/Year and observe the Granularity label and the bucket count"
  - deliverable: "Granularity manual override (Auto + day/week/month/quarter/year chips)"
    human_judgment: true
    verification: "Manual: pick a granularity chip; label updates; switching period resets to Auto"
  - deliverable: "Stats tiles above chart — Total / Average / Peak (Peak includes date in Semantics label)"
    human_judgment: true
    verification: "Visual + screen-reader: tiles render with values; Semantics readout reads peak with date"
  - deliverable: "Show-cost toggle draws second dashed line on right y-axis"
    human_judgment: true
    verification: "Manual: toggle on → second dashed warning line appears; right axis labels render; toggle off → only consumption line + left axis"
  - deliverable: "Bucket count line below chart (`utilitiesStatsBucketCount`) using ICU plural"
    human_judgment: true
    verification: "Visual: caption below chart shows count; plural forms applied per locale"
  - deliverable: "Device breakdown panel below chart lists devices with consumption + horizontal bar"
    human_judgment: true
    verification: "Manual: when stats.deviceBreakdown is non-empty, each device renders a row with name, value, share bar"
  - deliverable: "Anomalies count badge in section heading"
    human_judgment: true
    verification: "Visual: badge next to 'Anomalies' heading shows count via plural; empty state preserved"
  - deliverable: "Prior-period comparison toggle fetches second MeterStatsOut (compare='prior') and renders delta strip"
    human_judgment: true
    verification: "Manual: toggle on → delta strip renders; toggle off → strip disappears"
  - deliverable: "Distinct empty state when time-series is empty"
    human_judgment: true
    verification: "Visual: 'No readings in this period' shows when series is empty; tiles/chart skipped"
  - deliverable: "Semantic labels on chart, peak tile, period tabs"
    human_judgment: true
    verification: "Screen-reader: tabs announce 'Period selector' + per-tab label; peak tile reads value + date; chart announces content"
verification:
  flutter_analyze: "pass (lib/features/utilities/ + lib/l10n/)"
  flutter_analyze_full: "fail (pre-existing 346 test-file errors in unrelated files; none introduced by this plan)"
notes: |
  Stats screen rewrite stays inside the autoDispose family Riverpod pattern used elsewhere in the feature. The new
  providers read their query parameters from a shared `StateProvider<_StatsQueryParams>` so a single range/compare
  change refetches both the current and prior-period stats in one place. Granularity is passed through the same
  StatsQuery used by the backend, so the server-side bucket count drives the UI's "N buckets" caption.
  Pre-existing analyzer failures in test/features/** are unrelated to this plan (fetchItems signature drift,
  ScannerController constructor changes) and are not touched.
follow-ups:
  - "Consider surfacing the bucket count + peak date inline in the chart header (currently below the chart) for at-a-glance scanning."
  - "If the backend ever returns buckets > 1y apart, consider a dedicated 'Year' granularity chip + axis tick formatter."