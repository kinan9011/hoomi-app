# Phase 80: Utilities Advanced - Research

**Researched:** 2026-06-20
**Domain:** Flutter — fl_chart LineChart, share_plus CSV export, FutureProvider patterns, dashboard widget integration
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions
- **Cost Engine Panel (UTIL-07):** Dedicated `UtilitiesCostEngineScreen` accessed from MeterDetailScreen via new action row. Text-based metric display using `_DetailRow` pattern inside `HoomiCard` tiles. Prepayment balance color-coded: positive → `colors.success` green, depleted/negative → `colors.danger` red. Projection displayed as "~X days remaining" text + estimated end-of-period balance.
- **Stats Screen (UTIL-08):** `LineChart` from fl_chart (time series). Period selector: 4 fixed tabs — 7D / 1M / 3M / 1Y. Anomaly-flagged readings shown in dedicated section at top of screen, highlighted in `colors.warning` amber. Layout: chart at top (full width) → anomalies section → all readings list.
- **Dashboard Widget (UTIL-09):** `HoomiCard`-based self-contained `ConsumerWidget` matching `SubscriptionTrackerWidget` / `PrintingSpoolsWidget` pattern. Auto-selects first electricity-type meter (or first meter of any type if no electricity meter). Tap anywhere → navigate to that meter's detail screen. Hide widget entirely when no meters exist.
- **CSV Export & HomeAssistant (UTIL-10, UTIL-11):** CSV export triggered via `PopupMenuButton` in AppBar of `UtilitiesReadingHistoryScreen`. Export scope: all readings for that meter (no date range picker). CSV generated client-side from readings list; shared via `share_plus` `Share.shareXFiles([XFile(...)])`. HomeAssistant ingestion section rendered in `UtilitiesMeterDetailScreen` as a dedicated card section. Hide HA section when API returns null or empty data.

### Claude's Discretion
- API path naming for new endpoints (cost-engine, stats, ha-ingestion)
- Exact l10n key names — follow `utilities` prefix convention
- Error/empty state copy — match Phase 78/79 utilities tone
- Stats screen provider naming and state shape

### Deferred Ideas (OUT OF SCOPE)
None — discussion stayed within phase scope.
</user_constraints>

<phase_requirements>
## Phase Requirements

| ID | Description | Research Support |
|----|-------------|------------------|
| UTIL-07 | User can view cost engine output per meter: consumption to date, cost to date, prepayment balance, run-rate projection | New API path + CostEngineOut model + UtilitiesCostEngineScreen |
| UTIL-08 | User can view meter stats: usage trends chart and anomaly-flagged readings | New API path + MeterStatsOut model + fl_chart LineChart + period tab state |
| UTIL-09 | Dashboard widget shows current-month cost, consumption, and prepayment balance for the primary meter | Uses existing meters list + cost-engine API; UtilitiesDashboardWidget following SubscriptionTrackerWidget pattern |
| UTIL-10 | User can download all readings for a meter as a CSV file | Existing share_plus pattern (Share.shareXFiles); fetch all readings from existing repository; dart:io StringBuffer CSV generation |
| UTIL-11 | App displays HomeAssistant-ingested per-device consumption on meter detail screen | New API path + HaIngestionOut model; conditional card section in MeterDetailScreen |
</phase_requirements>

---

## Summary

Phase 80 completes the Utilities module with five features that all build on the existing Phase 78/79 foundation. Every dependency is already in pubspec (fl_chart ^0.70.2, share_plus ^10.1.4, path_provider), all base infrastructure is wired (repository _guard pattern, FutureProvider.autoDispose.family, GoRouter), and the dashboard widget integration point is well-understood from SubscriptionTrackerWidget.

The main work is: (1) three new API paths and corresponding @freezed models, (2) three new screens (CostEngine, Stats, and dashboard widget file), (3) modifications to two existing screens (MeterDetail gets two new action rows + HA section; ReadingHistory gets AppBar PopupMenuButton), and (4) dashboard_screen.dart gets a new utilities section. No new packages are needed.

The anomaly field design is the only open question — the research cannot confirm whether the backend returns `isAnomaly: bool` on each reading or a separate anomaly-ID list. Recommend designing the model with `@Default(false) bool isAnomaly` and treating absence as non-anomalous; this is safe because the stats endpoint is separate from the readings list.

**Primary recommendation:** Implement in 5 waves: models/paths → repository methods → screens (CostEngine + Stats) → ReadingHistory CSV export → Dashboard widget + MeterDetail HA section + router wiring.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| Cost engine computation | API / Backend | — | Already computed by backend; Flutter displays output only |
| Stats + anomaly detection | API / Backend | — | Backend returns anomaly flags; Flutter renders them |
| fl_chart rendering | Browser / Client (Flutter widget) | — | Pure display computation using received data |
| CSV generation | Browser / Client (dart:io) | — | Client-side StringBuffer from in-memory readings list |
| CSV sharing | OS share sheet (via share_plus) | — | Platform share API; Flutter is orchestrator |
| Dashboard widget state | Frontend (Riverpod FutureProvider) | API | Widget owns its own provider; data from API |
| HA ingestion display | API / Backend | Flutter display | Backend returns device breakdown; Flutter renders conditionally |

---

## API Endpoint Analysis

### Existing Paths (already in UtilitiesApiPaths)

```
GET    /api/v1/utilities/meters                          → meters list
GET    /api/v1/utilities/meters/:id                      → single meter
GET    /api/v1/utilities/meters/:id/readings             → paginated readings
GET    /api/v1/utilities/meters/:id/devices              → devices list
```

### New Paths to Add (Claude's Discretion — inferred from backend naming convention)

All existing sub-resources follow `/api/v1/utilities/meters/:id/<resource>`. The three new paths follow the same pattern: [ASSUMED]

```
GET  /api/v1/utilities/meters/:id/cost-engine    → CostEngineOut
GET  /api/v1/utilities/meters/:id/stats          → MeterStatsOut (accepts ?period=7d|1m|3m|1y)
GET  /api/v1/utilities/meters/:id/ha-ingestion   → HaIngestionOut (null/404 when no HA data)
```

**Rationale for naming:**
- `cost-engine` — matches the domain name from CONTEXT.md ("cost engine output"); kebab-case matches REST convention for multi-word resources
- `stats` — shortest unambiguous name; consistent with subscription_tracker's `/stats` endpoint
- `ha-ingestion` — mirrors the feature name ("HomeAssistant ingestion"); kebab-case

**Query parameter for stats period:** `?period=7d` | `1m` | `3m` | `1y`. The Flutter client passes this as a queryParameter; backend returns readings filtered to that window. [ASSUMED]

---

## fl_chart Integration Pattern

### Verified Pattern from Codebase

Two production fl_chart implementations exist:

**LineChart** (`analytics_line_card.dart`) — time-series with gradient fill: [VERIFIED: codebase]
```dart
import 'package:fl_chart/fl_chart.dart';

// X-axis: millisecondsSinceEpoch as double (for DateTime data)
final spots = readings
    .where((r) => r.recordedAt != null)
    .map((r) => FlSpot(
          r.recordedAt!.millisecondsSinceEpoch.toDouble(),
          r.value,
        ))
    .toList();

LineChart(
  LineChartData(
    lineBarsData: [
      LineChartBarData(
        spots: spots,
        isCurved: true,
        color: colors.accent,
        barWidth: 2,
        dotData: const FlDotData(show: false),
        belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              colors.accent.withValues(alpha: 0.3),
              colors.accent.withValues(alpha: 0.0),
            ],
          ),
        ),
      ),
    ],
    titlesData: FlTitlesData(
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 28,
          getTitlesWidget: (value, meta) {
            final date = DateTime.fromMillisecondsSinceEpoch(value.toInt());
            return SideTitleWidget(
              meta: meta,
              child: Text(
                DateFormat('MMM d').format(date),
                style: theme.textTheme.bodySmall,
              ),
            );
          },
        ),
      ),
      leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
    ),
    gridData: FlGridData(
      show: true,
      drawHorizontalLine: true,
      drawVerticalLine: false,
    ),
    borderData: FlBorderData(show: false),
  ),
)
```

**BarChart** (`monthly_expense_chart.dart`) — 12-month bar chart (simpler, no time-axis): [VERIFIED: codebase]

### Stats Screen Period Tab Pattern

Use a `StatefulWidget` (or `ConsumerStatefulWidget`) with a `TabController` for 4 period tabs. The selected period drives a `FutureProvider.autoDispose.family<MeterStatsOut, MeterStatsPeriod>` re-fetch:

```dart
// Provider parameterized by (meterId, period)
// Define a record type or a small class for the family parameter
final meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut, ({String meterId, MeterStatsPeriod period})>(
      (ref, params) => ref
          .watch(utilitiesRepositoryProvider)
          .fetchMeterStats(params.meterId, params.period),
    );
```

**Why record-type family parameter:** Dart 3 record types are value-comparable — `(meterId: 'x', period: MeterStatsPeriod.d7) == (meterId: 'x', period: MeterStatsPeriod.d7)` is `true`, so Riverpod correctly deduplicates. [VERIFIED: codebase uses similar pattern in printing/pantry features]

---

## CSV Export Pattern

### Existing Pattern in Codebase [VERIFIED: codebase]

Three files use the exact same pattern (`insurance_report_controller.dart`, `items_list_screen.dart`, `tools_screen.dart`):

```dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

// ─── CSV generation (no external packages needed) ────────────────────────────
String _buildCsv(List<MeterReadingOut> readings) {
  final buf = StringBuffer();
  // Header
  buf.writeln('id,meter_id,value,mode,recorded_at,notes');
  // Rows
  for (final r in readings) {
    final date = r.recordedAt?.toIso8601String() ?? '';
    // Escape values containing commas by quoting
    buf.writeln(
      '${r.id},${r.meterId},${r.value},${r.mode.name},"$date","${r.notes.replaceAll('"', '""')}"',
    );
  }
  return buf.toString();
}

// ─── Share via system sheet ───────────────────────────────────────────────────
Future<void> _exportCsv(BuildContext context, List<MeterReadingOut> readings) async {
  final csv = _buildCsv(readings);
  final dir = await getTemporaryDirectory();
  final file = File('${dir.path}/readings_${DateTime.now().millisecondsSinceEpoch}.csv');
  await file.writeAsString(csv);
  await Share.shareXFiles([XFile(file.path)], subject: 'Meter Readings');
}
```

**Important:** The import is `import 'package:share_plus/share_plus.dart'` and the call is `Share.shareXFiles(...)` (static class method, NOT `SharePlus.instance.share()`). The CONTEXT.md mentions `SharePlus.instance.share(XFile(...))` but the actual codebase uses `Share.shareXFiles([XFile(file.path)])`. Use the existing codebase pattern. [VERIFIED: codebase]

**Fetch scope for CSV export:** The readings list screen uses paginated loading (25/page). For CSV export, need to fetch ALL readings (not paginated). Add `fetchAllReadings(meterId)` repository method that calls with `limit=1000` or uses total count to loop — or simply call with a very large limit (e.g., `limit=10000`). Single-call approach is simpler and sufficient for typical meter data volumes.

---

## Dashboard Widget Pattern

### SubscriptionTrackerWidget Pattern (exact model to follow) [VERIFIED: codebase]

Key structural decisions:
1. `ConsumerWidget` (not StatefulWidget) — no local state needed
2. Own `FutureProvider.autoDispose` defined in a separate `*_provider.dart` file (not inline)
3. `HoomiCard` as the root wrapper
4. Loading state: `HoomiCard` with `SizedBox(height: 120, child: Center(child: CircularProgressIndicator()))`
5. Error state: `HoomiCard` with `Text('—', style: ...inkMuted)`
6. Empty state (no meters): return `const SizedBox.shrink()` — hide entirely (per locked decision)
7. Tap navigation: wrap entire card in `GestureDetector` or use `InkWell` to `context.push(AppRoutes.utilitiesMeterDetail(meter.id))`

### PrintingSpoolsWidget contrast

`PrintingSpoolsWidget` does NOT use `HoomiCard` as root — it uses bare `Column` with a header row. `SubscriptionTrackerWidget` DOES use `HoomiCard`. The locked decision says "HoomiCard-based matching SubscriptionTrackerWidget" → use `HoomiCard`.

### Dashboard Integration Point

Add after the `SubscriptionTrackerWidget` block in `dashboard_screen.dart`:

```dart
const SizedBox(height: HoomiSpacing.lg),
SectionHeader(label: l10n.utilitiesWidgetSectionHeader),
const SizedBox(height: HoomiSpacing.sm),
const SubscriptionGuard(
  requiredTier: SubscriptionTier.premium,
  featureName: 'Utilities',
  child: UtilitiesDashboardWidget(),
),
```

**Widget file location:** `lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart`

### Provider for Dashboard Widget

```dart
// In: lib/features/utilities/data/utilities_dashboard_provider.dart
// Fetches meters + cost engine for primary meter in one provider
final utilitiesPrimaryMeterProvider = FutureProvider.autoDispose<_PrimaryMeterData?>((ref) async {
  final meters = await ref.watch(utilitiesRepositoryProvider).fetchMeters();
  if (meters.isEmpty) return null;
  // Pick first electricity-type meter, else first meter
  final primary = meters.firstWhere(
    (m) => m.type == MeterType.electricity,
    orElse: () => meters.first,
  );
  final costEngine = await ref.watch(utilitiesRepositoryProvider)
      .fetchCostEngine(primary.id);
  return _PrimaryMeterData(meter: primary, costEngine: costEngine);
});
```

Use a private `_PrimaryMeterData` plain class (not @freezed) since it's internal to the provider file.

---

## Data Models Design

All new models go in `lib/features/utilities/models/utilities_models.dart`.

### CostEngineOut

```dart
@freezed
class CostEngineOut with _$CostEngineOut {
  const factory CostEngineOut({
    required String meterId,
    @Default(0.0) double consumptionToDate,   // units consumed this billing period
    @Default(0.0) double costToDate,          // currency amount spent
    double? prepaymentBalance,                // null if no prepayment contract
    double? projectedEndBalance,             // estimated balance at period end
    @Default(0) int projectedDaysRemaining,  // run-rate: days until balance depleted
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodStart,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? periodEnd,
  }) = _CostEngineOut;

  factory CostEngineOut.fromJson(Map<String, dynamic> json) =>
      _$CostEngineOutFromJson(json);
}
```

### MeterStatsPeriod Enum

```dart
enum MeterStatsPeriod {
  @JsonValue('7d') d7,
  @JsonValue('1m') m1,
  @JsonValue('3m') m3,
  @JsonValue('1y') y1,
}
```

### AnnotatedReading (reading with anomaly flag for stats screen)

```dart
@freezed
class AnnotatedReading with _$AnnotatedReading {
  const factory AnnotatedReading({
    required String id,
    required String meterId,
    required double value,
    required ReadingMode mode,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    required DateTime? recordedAt,
    @Default('') String notes,
    @Default(false) bool isAnomaly,  // [ASSUMED] backend returns this field
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? createdAt,
  }) = _AnnotatedReading;

  factory AnnotatedReading.fromJson(Map<String, dynamic> json) =>
      _$AnnotatedReadingFromJson(json);
}
```

### MeterStatsOut

```dart
@freezed
class MeterStatsOut with _$MeterStatsOut {
  const factory MeterStatsOut({
    required String meterId,
    required MeterStatsPeriod period,
    @Default([]) List<AnnotatedReading> readings,  // time-ordered, newest first
    @Default(0.0) double totalConsumption,
    @Default(0.0) double averagePerDay,
    @Default(0) int anomalyCount,
  }) = _MeterStatsOut;

  factory MeterStatsOut.fromJson(Map<String, dynamic> json) =>
      _$MeterStatsOutFromJson(json);
}
```

### HaDeviceBreakdown

```dart
@freezed
class HaDeviceBreakdown with _$HaDeviceBreakdown {
  const factory HaDeviceBreakdown({
    required String deviceName,
    @Default(0.0) double consumptionKwh,
    @Default(0.0) double costEstimate,
    @Default(0.0) double percentageShare,
  }) = _HaDeviceBreakdown;

  factory HaDeviceBreakdown.fromJson(Map<String, dynamic> json) =>
      _$HaDeviceBreakdownFromJson(json);
}
```

### HaIngestionOut

```dart
@freezed
class HaIngestionOut with _$HaIngestionOut {
  const factory HaIngestionOut({
    required String meterId,
    @Default([]) List<HaDeviceBreakdown> devices,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? lastSyncAt,
  }) = _HaIngestionOut;

  factory HaIngestionOut.fromJson(Map<String, dynamic> json) =>
      _$HaIngestionOutFromJson(json);
}
```

**NOTE:** All `CostEngineOut`, `MeterStatsOut`, `HaIngestionOut` fields beyond the mandatory structure are [ASSUMED] — field names are inferred from the CONTEXT.md description. The backend DTOs are the source of truth; models may need adjustment when API is tested.

---

## Integration Points Summary

### Files to Modify

| File | Change |
|------|--------|
| `lib/core/api/utilities_api_paths.dart` | Add `costEngine(id)`, `meterStats(id)`, `haIngestion(id)` static methods |
| `lib/features/utilities/models/utilities_models.dart` | Add: `MeterStatsPeriod` enum, `CostEngineOut`, `AnnotatedReading`, `MeterStatsOut`, `HaDeviceBreakdown`, `HaIngestionOut` |
| `lib/features/utilities/data/utilities_repository.dart` | Add: `fetchCostEngine`, `fetchMeterStats`, `fetchHaIngestion`, `fetchAllReadings` |
| `lib/features/utilities/ui/utilities_meter_detail_screen.dart` | Add 2 ListTile action rows (Cost Engine, Stats) + HA ingestion card section at bottom |
| `lib/features/utilities/ui/utilities_reading_history_screen.dart` | Add `PopupMenuButton` in AppBar for CSV export; add CSV generation + share logic |
| `lib/features/dashboard/ui/dashboard_screen.dart` | Add Utilities section (SectionHeader + SubscriptionGuard + UtilitiesDashboardWidget) after SubscriptionTrackerWidget block |
| `lib/core/routing/app_router.dart` | Add 2 GoRoutes + 2 AppRoutes constants: `cost-engine` and `stats` nested under `meters/:id` |
| `lib/l10n/app_en.arb` | New keys with `utilities` prefix (see below) |
| `lib/l10n/app_ar.arb` | Arabic translations for same keys |

### Files to Create

| File | Purpose |
|------|---------|
| `lib/features/utilities/ui/utilities_cost_engine_screen.dart` | UTIL-07 cost engine view |
| `lib/features/utilities/ui/utilities_stats_screen.dart` | UTIL-08 stats + fl_chart screen |
| `lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart` | UTIL-09 dashboard card |
| `lib/features/utilities/data/utilities_dashboard_provider.dart` | FutureProvider for dashboard widget's primary meter + cost engine |

### AppRoutes Constants to Add

```dart
static String utilitiesCostEngine(String id) => '/utilities/meters/$id/cost-engine';
static String utilitiesStats(String id) => '/utilities/meters/$id/stats';
```

### GoRoutes to Add (nested under `meters/:id`)

```dart
GoRoute(
  path: 'cost-engine',
  builder: (c, s) => UtilitiesCostEngineScreen(
    meterId: s.pathParameters['id']!,
  ),
),
GoRoute(
  path: 'stats',
  builder: (c, s) => UtilitiesStatsScreen(
    meterId: s.pathParameters['id']!,
  ),
),
```

### MeterDetail New Action Rows

Two new `ListTile` rows (same pattern as existing Contracts / Readings / Devices rows) added after the Devices row:

```dart
Divider(color: colors.hairlineSoft),
ListTile(
  contentPadding: ...,
  leading: Icon(Icons.query_stats_outlined, color: colors.inkSoft, size: 22),
  title: Text(l10n.utilitiesCostEngineRowLabel, ...),
  trailing: Icon(Icons.chevron_right, ...),
  onTap: () => context.push(AppRoutes.utilitiesCostEngine(meterId)),
),
Divider(color: colors.hairlineSoft),
ListTile(
  contentPadding: ...,
  leading: Icon(Icons.show_chart_outlined, color: colors.inkSoft, size: 22),
  title: Text(l10n.utilitiesStatsRowLabel, ...),
  trailing: Icon(Icons.chevron_right, ...),
  onTap: () => context.push(AppRoutes.utilitiesStats(meterId)),
),
```

HA section: a `FutureProvider.autoDispose.family<HaIngestionOut?, String>` watches the HA endpoint. When data is present and non-empty, renders a `HoomiCard` section titled "Device Breakdown". When null/empty, renders nothing (`const SizedBox.shrink()`).

### New L10n Keys

```
utilitiesCostEngineRowLabel         "Cost Engine"
utilitiesCostEngineTitle            "Cost Engine"
utilitiesCostEngineConsumed         "Consumed to date"
utilitiesCostEngineCost             "Cost to date"
utilitiesCostEnginePrepayBalance    "Prepayment balance"
utilitiesCostEngineProjection       "Projection"
utilitiesCostEngineDaysRemaining    "~{days} days remaining"
utilitiesCostEngineLoadError        "Could not load cost engine data. Try again."
utilitiesStatsRowLabel              "Usage Stats"
utilitiesStatsTitle                 "Usage Stats"
utilitiesStatsAnomaliesHeading      "Anomaly Alerts"
utilitiesStatsNoAnomalies           "No anomalies detected"
utilitiesStatsPeriod7d              "7D"
utilitiesStatsPeriod1m              "1M"
utilitiesStatsPeriod3m              "3M"
utilitiesStatsPeriod1y              "1Y"
utilitiesStatsLoadError             "Could not load stats. Try again."
utilitiesStatsEmpty                 "No readings in this period"
utilitiesCsvExportAction            "Download CSV"
utilitiesCsvExportError             "Could not export CSV. Try again."
utilitiesHaSectionTitle             "Device Breakdown"
utilitiesHaLoadError                "Could not load HomeAssistant data."
utilitiesWidgetSectionHeader        "Utilities"
utilitiesWidgetLoadError            "—"
```

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Chart rendering | Custom Canvas painter | fl_chart LineChart (already in pubspec) | Touch callbacks, axis labels, gradients all handled |
| File sharing | Intent/Activity managers | Share.shareXFiles (share_plus, already in pubspec) | Platform-agnostic; already proven in 5 places in codebase |
| CSV escaping | Ad-hoc string replace | RFC 4180 quoting: `"${field.replaceAll('"', '""')}"` for fields containing commas/quotes | Edge cases: newlines in notes, commas in values |
| Temp file path | Hardcoded `/tmp/` | `getTemporaryDirectory()` from path_provider (already in pubspec) | Platform-correct temp dir; already used in 5 places |

---

## Common Pitfalls

### Pitfall 1: share_plus API mismatch
**What goes wrong:** Using `SharePlus.instance.share(ShareParams(files: ...))` — the v10 API — when codebase uses `Share.shareXFiles([XFile(path)])` (v7-style static API that share_plus 10.x still exports for compatibility).
**Why it happens:** share_plus 10.x supports both old and new APIs; CONTEXT.md mentioned the new-style API.
**How to avoid:** Match the existing codebase pattern exactly — `Share.shareXFiles([XFile(file.path)])` with import `package:share_plus/share_plus.dart`.
**Warning signs:** `The getter 'instance' isn't defined for the type 'SharePlus'` compile error.

### Pitfall 2: FutureProvider family with non-comparable parameter
**What goes wrong:** Using a custom class as the family parameter without implementing `==` and `hashCode` — provider never caches and re-fires on every build.
**Why it happens:** Riverpod family deduplication requires value equality on the parameter.
**How to avoid:** Use Dart 3 record types (`({String meterId, MeterStatsPeriod period})`) — records have structural equality by default.
**Warning signs:** Stats screen flickers on every tab switch even when period hasn't changed.

### Pitfall 3: Rendering fl_chart with empty spots list
**What goes wrong:** `LineChart` with `spots: []` throws a range error inside fl_chart internals.
**Why it happens:** fl_chart's `LineChartBarData` with empty spots has edge-case behavior.
**How to avoid:** Guard: `if (spots.isEmpty) return const SizedBox.shrink()` before the `LineChart(...)` widget. Pattern confirmed in `analytics_line_card.dart`.
**Warning signs:** `RangeError (index): Invalid value: Not in inclusive range 0...-1: 0` in debug console.

### Pitfall 4: CSV export blocks UI thread
**What goes wrong:** Large reading set (thousands of rows) causes perceptible UI jank during CSV string generation.
**Why it happens:** StringBuffer operations and file I/O happen on the main isolate.
**How to avoid:** Wrap in `compute()` for the StringBuffer step if readings > ~500. For typical utility data, it's negligible — only relevant if HA devices produce very high-frequency readings.
**Warning signs:** UI freeze on CSV tap for large datasets.

### Pitfall 5: MeterDetail screen grows too tall
**What goes wrong:** Adding HA card section at bottom of MeterDetail causes scroll overflow — current body uses `Column` (not scrollable).
**Why it happens:** `utilities_meter_detail_screen.dart` body wraps `Padding > Column` — not a scrollable list.
**How to avoid:** Wrap the `Column` in `SingleChildScrollView` when adding the HA section, or use `ListView` children. Check current screen structure before adding content.
**Warning signs:** `A RenderFlex overflowed by X pixels on the bottom.`

---

## Package Legitimacy Audit

No new packages required. All needed packages are already in pubspec:
- `fl_chart: ^0.70.2` — existing, used in 5 chart widgets
- `share_plus: ^10.1.4` — existing, used in 5 share operations
- `path_provider` — existing, used alongside share_plus throughout

**Packages removed due to slopcheck [SLOP] verdict:** none
**Packages flagged as suspicious [SUS]:** none

---

## Architecture Patterns

### Recommended Project Structure (new files)

```
lib/features/utilities/
├── data/
│   ├── utilities_repository.dart          # ADD: fetchCostEngine, fetchMeterStats, fetchHaIngestion, fetchAllReadings
│   └── utilities_dashboard_provider.dart  # NEW: utilitiesPrimaryMeterProvider
├── models/
│   └── utilities_models.dart              # ADD: 6 new models/enums
└── ui/
    ├── utilities_cost_engine_screen.dart   # NEW
    ├── utilities_stats_screen.dart         # NEW (ConsumerStatefulWidget for TabController)
    ├── utilities_meter_detail_screen.dart  # MODIFY: +2 action rows, +HA section
    ├── utilities_reading_history_screen.dart # MODIFY: +AppBar PopupMenuButton
    └── widgets/
        └── utilities_dashboard_widget.dart # NEW
```

### Pattern: CostEngineScreen layout

```
Scaffold
└── AppBar(title: meter.name)
└── body: SingleChildScrollView > Column
    ├── HoomiCard  [Consumption + Cost metrics]
    │   ├── _DetailRow("Consumed", Text("X kWh"))
    │   └── _DetailRow("Cost to date", Text("$X"))
    ├── SizedBox
    ├── HoomiCard  [Prepayment balance — color-coded]
    │   └── _DetailRow("Balance", Text(colored))
    └── HoomiCard  [Projection]
        └── _DetailRow("Projection", Text("~X days remaining"))
```

### Pattern: StatsScreen layout

```
Scaffold
└── AppBar(title)
└── body: Column
    ├── TabBar (7D | 1M | 3M | 1Y) — DefaultTabController
    └── Expanded > TabBarView
        └── [single tab body — same for all 4, period drives provider param]
            SingleChildScrollView > Column
            ├── SizedBox(height: 200, child: LineChart(...))
            ├── SectionHeader("Anomaly Alerts")
            ├── ListView of anomalous readings (colors.warning background)
            └── ListView of all readings (normal _ReadingRow style)
```

Use `DefaultTabController` wrapping the `Scaffold` — simpler than manual `TabController` since no programmatic tab changes are needed.

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test (built-in) |
| Config file | none (uses pubspec.yaml flutter_test dev dep) |
| Quick run command | `flutter test test/app_smoke_test.dart` |
| Full suite command | `flutter test` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| UTIL-07 | CostEngineOut.fromJson parses all fields | unit | `flutter test test/features/utilities/cost_engine_test.dart` | ❌ Wave 0 |
| UTIL-07 | prepaymentBalance color-coding logic | unit | same file | ❌ Wave 0 |
| UTIL-08 | MeterStatsOut.fromJson with anomaly flags | unit | `flutter test test/features/utilities/meter_stats_test.dart` | ❌ Wave 0 |
| UTIL-08 | AnnotatedReading isAnomaly default false | unit | same file | ❌ Wave 0 |
| UTIL-09 | primaryMeter selection (electricity first) | unit | `flutter test test/features/utilities/utilities_dashboard_provider_test.dart` | ❌ Wave 0 |
| UTIL-10 | CSV generation output format | unit | `flutter test test/features/utilities/csv_export_test.dart` | ❌ Wave 0 |
| UTIL-11 | HaIngestionOut.fromJson + empty list handling | unit | `flutter test test/features/utilities/ha_ingestion_test.dart` | ❌ Wave 0 |
| ALL | Smoke test still passes | smoke | `flutter test test/app_smoke_test.dart` | ✅ exists |

### Sampling Rate
- **Per task commit:** `flutter test test/app_smoke_test.dart`
- **Per wave merge:** `flutter test`
- **Phase gate:** Full suite green + `flutter analyze` 0 errors before `/gsd:verify-work`

### Wave 0 Gaps
- [ ] `test/features/utilities/` — directory does not exist; create with model unit tests
- [ ] `test/features/utilities/cost_engine_test.dart` — covers UTIL-07 model parsing + color logic
- [ ] `test/features/utilities/meter_stats_test.dart` — covers UTIL-08 model + anomaly flag
- [ ] `test/features/utilities/csv_export_test.dart` — covers UTIL-10 CSV output correctness
- [ ] `test/features/utilities/ha_ingestion_test.dart` — covers UTIL-11 model parsing + empty guard

---

## Security Domain

`security_enforcement` not explicitly set to false → required.

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | n/a — all endpoints gated by existing auth interceptor |
| V3 Session Management | no | handled by existing auth layer |
| V4 Access Control | no | premium tier gate already in GoRouter redirect |
| V5 Input Validation | yes — CSV notes field | `replaceAll('"', '""')` for RFC 4180 quoting |
| V6 Cryptography | no | n/a |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| CSV injection (formula injection) | Tampering | Prefix cells starting with `=`,`+`,`-`,`@` with a single quote — or simply quote all fields per RFC 4180 |
| Temp file path traversal | Tampering | Use `getTemporaryDirectory()` only; never user-supplied paths |
| Large file DoS on CSV export | Denial of Service | Acceptable risk for meter readings volume; no pagination needed |

**CSV injection note:** The `notes` field is user-controlled. If a note starts with `=`, a naive CSV in Excel could execute a formula. Mitigation: quote all string fields (already in the pattern above). This is LOW risk for a home management app but good practice.

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | API path for cost engine is `/api/v1/utilities/meters/:id/cost-engine` | API Endpoint Analysis | Wrong path → 404; fix by checking backend routes |
| A2 | API path for stats is `/api/v1/utilities/meters/:id/stats` with `?period=` query param | API Endpoint Analysis | Wrong path or param name → no data; fix at API test time |
| A3 | API path for HA ingestion is `/api/v1/utilities/meters/:id/ha-ingestion` | API Endpoint Analysis | Wrong path → 404; HA section never shows |
| A4 | Backend returns `isAnomaly: bool` on each reading in the stats response | Data Models Design | Field missing → all `@Default(false)` readings; anomaly section always empty (safe degradation) |
| A5 | `CostEngineOut` fields: `consumptionToDate`, `costToDate`, `prepaymentBalance`, `projectedDaysRemaining`, `projectedEndBalance` | Data Models Design | Field name mismatch → JSON parsing returns defaults; screens show 0/null values |
| A6 | `HaIngestionOut` has `devices: List<HaDeviceBreakdown>` with `deviceName`, `consumptionKwh`, `costEstimate`, `percentageShare` | Data Models Design | Field name mismatch → device breakdown shows empty list |
| A7 | Stats endpoint returns MeterStatsOut with embedded `readings: List<AnnotatedReading>` (not a separate endpoint) | Data Models Design | If backend returns separate anomaly IDs → refactor needed |
| A8 | `Share.shareXFiles` (static API) still works in share_plus ^10.1.4 | CSV Export Pattern | If removed in v10 → use `SharePlus.instance.share(ShareParams(...))` |

---

## Open Questions

1. **Anomaly field structure**
   - What we know: CONTEXT.md says "anomaly-flagged readings highlighted in distinct color"; backend "anomaly flags" exist
   - What's unclear: Is it `isAnomaly: bool` per reading, or a separate `anomalyIds: List<String>` list, or a separate `/anomalies` endpoint?
   - Recommendation: Model with `@Default(false) bool isAnomaly` on `AnnotatedReading`; if backend uses different shape, only the model needs updating

2. **HA ingestion 404 vs empty list**
   - What we know: CONTEXT.md says "hide HA section when API returns null or empty"
   - What's unclear: Does the backend return 404 (no HA configured) or 200 with empty list?
   - Recommendation: Handle both — `fetchHaIngestion` returns `null` on 404 (catch DioException with 404 status and return null instead of throwing); hide section on null or empty devices list

3. **Cost engine period context**
   - What we know: "consumption to date, cost to date" implies a billing period; `MeterContractOut` has `startDate`/`endDate`/`billingCycle`
   - What's unclear: Does the cost engine endpoint derive period from the active contract automatically, or does it need a contract ID parameter?
   - Recommendation: Call without parameters first; if 400 error, add `?contractId=` parameter

---

## Environment Availability

Step 2.6 SKIPPED — phase is Flutter code changes only; all tools (flutter, dart, pub) confirmed available from prior phases in this session.

---

## Sources

### Primary (HIGH confidence)
- Codebase: `lib/features/analytics/ui/widgets/analytics_line_card.dart` — LineChart with FlSpot time-series, gradient fill, SideTitleWidget pattern
- Codebase: `lib/features/subscription_tracker/ui/widgets/monthly_expense_chart.dart` — BarChart pattern, semantics labeling
- Codebase: `lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart` — exact dashboard widget pattern to mirror
- Codebase: `lib/features/reports/ui/controllers/insurance_report_controller.dart` — Share.shareXFiles + getTemporaryDirectory pattern
- Codebase: `lib/features/utilities/models/utilities_models.dart` — existing @freezed field naming convention
- Codebase: `lib/features/utilities/data/utilities_repository.dart` — _guard pattern, fetchReadings pagination
- Codebase: `lib/features/dashboard/ui/dashboard_screen.dart` — widget integration slot and SubscriptionGuard wrapping pattern
- Codebase: `lib/core/routing/app_router.dart` — existing utilities GoRoute tree structure

### Secondary (MEDIUM confidence)
- CONTEXT.md — locked implementation decisions, field names inferred from success criteria
- REQUIREMENTS.md — UTIL-07 through UTIL-11 requirement text

### Tertiary (LOW confidence — [ASSUMED])
- API endpoint path names (A1–A3): inferred from REST naming convention, not verified against backend
- Backend DTO field names (A4–A7): inferred from CONTEXT.md description

---

## Metadata

**Confidence breakdown:**
- Standard stack: HIGH — all packages already in codebase, patterns verified
- Architecture: HIGH — exact patterns from codebase confirmed
- API endpoints: LOW — inferred, not verified against backend source
- Data model fields: LOW — inferred from requirement descriptions
- CSV export: HIGH — exact pattern confirmed in 5 codebase locations
- fl_chart usage: HIGH — two existing chart implementations confirmed

**Research date:** 2026-06-20
**Valid until:** 2026-07-20 (stable stack; API paths need verification at first test run)
