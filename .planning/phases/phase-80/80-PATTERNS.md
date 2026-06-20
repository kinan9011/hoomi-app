# Phase 80: Utilities Advanced - Pattern Map

**Mapped:** 2026-06-20
**Files analyzed:** 13 (4 new, 9 modified)
**Analogs found:** 13 / 13

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/utilities/ui/utilities_cost_engine_screen.dart` | screen | request-response | `lib/features/utilities/ui/utilities_meter_detail_screen.dart` | exact |
| `lib/features/utilities/ui/utilities_stats_screen.dart` | screen | request-response | `lib/features/analytics/ui/widgets/analytics_line_card.dart` + meter_detail_screen | role-match |
| `lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart` | widget | request-response | `lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart` | exact |
| `lib/features/utilities/data/utilities_dashboard_provider.dart` | provider | request-response | `lib/features/subscription_tracker/data/subscription_tracker_stats_provider.dart` | exact |
| `lib/features/utilities/models/utilities_models.dart` | model | — | same file (extend) | exact |
| `lib/features/utilities/data/utilities_repository.dart` | repository | CRUD | same file (extend) | exact |
| `lib/core/api/utilities_api_paths.dart` | config | — | same file (extend) | exact |
| `lib/features/utilities/ui/utilities_meter_detail_screen.dart` | screen | request-response | same file (modify) | exact |
| `lib/features/utilities/ui/utilities_reading_history_screen.dart` | screen | request-response | same file (modify) + `insurance_report_controller.dart` | exact |
| `lib/features/dashboard/ui/dashboard_screen.dart` | screen | request-response | same file (modify) | exact |
| `lib/core/routing/app_router.dart` | config | — | same file (modify) | exact |
| `lib/l10n/app_en.arb` | l10n | — | same file (extend) | exact |
| `lib/l10n/app_ar.arb` | l10n | — | same file (extend) | exact |

---

## Pattern Assignments

### `lib/features/utilities/ui/utilities_cost_engine_screen.dart` (new screen)

**Analog:** `lib/features/utilities/ui/utilities_meter_detail_screen.dart`

**Imports pattern** (lines 1–15):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/hoomi_card.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
```

**Provider pattern** (lines 18–21 — meter_detail_screen.dart):
```dart
final _costEngineProvider = FutureProvider.autoDispose
    .family<CostEngineOut, String>(
      (ref, meterId) => ref.watch(utilitiesRepositoryProvider).fetchCostEngine(meterId),
    );
```

**Screen skeleton** — `ConsumerWidget`, `.when(loading/error/data)`, `Scaffold` + `AppBar(title: Text(meter.name))`:
```dart
class UtilitiesCostEngineScreen extends ConsumerWidget {
  const UtilitiesCostEngineScreen({super.key, required this.meterId});
  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final async = ref.watch(_costEngineProvider(meterId));

    return async.when(
      loading: () => const Scaffold(body: LoadingView()),
      error: (e, _) => Scaffold(
        body: ErrorView(
          message: l10n.utilitiesCostEngineLoadError,
          retryLabel: l10n.retry,
          onRetry: () => ref.refresh(_costEngineProvider(meterId)),
        ),
      ),
      data: (data) => _buildBody(context, data, l10n),
    );
  }
}
```

**Body layout** — `SingleChildScrollView > Column > [HoomiCard, SizedBox, HoomiCard, ...]`. The `_DetailRow` widget is private to meter_detail_screen.dart; re-implement or copy it:
```dart
// From utilities_meter_detail_screen.dart lines 284–314
class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});
  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          Expanded(flex: 1, child: Text(label, style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: colors.inkSoft))),
          Expanded(flex: 2, child: value),
        ],
      ),
    );
  }
}
```

**Color-coding prepayment balance** — use `colors.success` / `colors.danger`:
```dart
// Inline in data builder:
final balanceColor = (data.prepaymentBalance ?? 0) >= 0 ? colors.success : colors.danger;
Text(
  '${data.prepaymentBalance?.toStringAsFixed(2) ?? '—'}',
  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: balanceColor),
)
```

---

### `lib/features/utilities/ui/utilities_stats_screen.dart` (new screen)

**Analogs:** `lib/features/analytics/ui/widgets/analytics_line_card.dart` (fl_chart) + `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (screen structure)

**Imports pattern**:
```dart
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
```

**Provider with record-type family** (per RESEARCH.md — use Dart 3 records for value equality):
```dart
final _meterStatsProvider = FutureProvider.autoDispose
    .family<MeterStatsOut, ({String meterId, MeterStatsPeriod period})>(
      (ref, params) => ref
          .watch(utilitiesRepositoryProvider)
          .fetchMeterStats(params.meterId, params.period),
    );
```

**Screen class** — `ConsumerStatefulWidget` needed for `DefaultTabController` (or wrap Scaffold in `DefaultTabController`). Simpler: use `DefaultTabController` as root:
```dart
class UtilitiesStatsScreen extends ConsumerWidget {
  const UtilitiesStatsScreen({super.key, required this.meterId});
  final String meterId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // DefaultTabController wraps Scaffold — 4 period tabs, no programmatic control needed
    return DefaultTabController(
      length: 4,
      child: _StatsBody(meterId: meterId),
    );
  }
}
```

**LineChart pattern** (from analytics_line_card.dart lines 29–136 — exact copy pattern):
```dart
// Guard empty spots — fl_chart crashes on empty list
if (spots.isEmpty) return const SizedBox.shrink();

final spots = readings
    .where((r) => r.recordedAt != null)
    .map((r) => FlSpot(r.recordedAt!.millisecondsSinceEpoch.toDouble(), r.value))
    .toList();

SizedBox(
  height: 180,
  child: LineChart(
    LineChartData(
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          color: theme.colorScheme.primary,
          barWidth: 2,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                theme.colorScheme.primary.withValues(alpha: 0.3),
                theme.colorScheme.primary.withValues(alpha: 0.0),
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
                child: Text(DateFormat('MMM d').format(date), style: theme.textTheme.bodySmall),
              );
            },
          ),
        ),
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      ),
      gridData: FlGridData(
        show: true,
        drawHorizontalLine: true,
        drawVerticalLine: false,
        getDrawingHorizontalLine: (_) => FlLine(
          color: theme.colorScheme.outlineVariant,
          strokeWidth: 1,
        ),
      ),
      borderData: FlBorderData(show: false),
    ),
  ),
)
```

**Tab layout** — `AppBar` with `bottom: TabBar(...)`, `body: TabBarView(...)`. The selected tab index drives the provider family param:
```dart
// Use DefaultTabController.of(context).index inside the tab body,
// or use a StatefulWidget to track tab and pass to provider.
// Simplest: wrap body in Builder + use TabController listener in StatefulWidget.
```

**Anomaly row** — `colors.warning` background, same `_ReadingRow`-style layout but with highlight:
```dart
Container(
  color: colors.warning.withValues(alpha: 0.12),
  child: _ReadingRow(reading: r, colors: colors, l10n: l10n),
)
```

---

### `lib/features/utilities/ui/widgets/utilities_dashboard_widget.dart` (new widget)

**Analog:** `lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart` (lines 1–233)

**Imports pattern** (mirror subscription_tracker_widget.dart lines 1–12):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../utilities/data/utilities_dashboard_provider.dart';
import '../../../utilities/models/utilities_models.dart';
```

**Class declaration** — `ConsumerWidget` (not StatefulWidget, no local state needed):
```dart
class UtilitiesDashboardWidget extends ConsumerWidget {
  const UtilitiesDashboardWidget({super.key});
```

**Loading state** (mirror lines 28–35):
```dart
if (async.isLoading) {
  return HoomiCard(
    child: const SizedBox(
      height: 120,
      child: Center(child: CircularProgressIndicator()),
    ),
  );
}
```

**Error state** (mirror lines 38–47):
```dart
if (async.hasError) {
  return HoomiCard(
    child: Text('—', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.inkMuted)),
  );
}
```

**Empty state** (no meters → hide entirely, per locked decision):
```dart
final data = async.valueOrNull;
if (data == null) return const SizedBox.shrink();
```

**Tap navigation** — wrap body in `GestureDetector` or use `InkWell`:
```dart
return GestureDetector(
  onTap: () => context.push(AppRoutes.utilitiesMeterDetail(data.meter.id)),
  child: HoomiCard(child: /* content */),
);
```

**Header row** — mirror subscription_tracker_widget.dart lines 68–88 (Icon + title + Spacer + arrow button).

---

### `lib/features/utilities/data/utilities_dashboard_provider.dart` (new provider)

**Analog:** `lib/features/subscription_tracker/data/subscription_tracker_stats_provider.dart` (lines 1–34)

**Full file pattern**:
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/utilities_models.dart';
import 'utilities_repository.dart';

// Plain class — not @freezed, internal to this file only
class _PrimaryMeterData {
  const _PrimaryMeterData({required this.meter, required this.costEngine});
  final MeterOut meter;
  final CostEngineOut costEngine;
}

/// Selects the primary meter (first electricity, else first) and fetches cost engine.
/// Returns null when no meters exist → dashboard widget hides itself.
final utilitiesPrimaryMeterProvider =
    FutureProvider.autoDispose<_PrimaryMeterData?>((ref) async {
  final repo = ref.watch(utilitiesRepositoryProvider);
  final meters = await repo.fetchMeters();
  if (meters.isEmpty) return null;
  final primary = meters.firstWhere(
    (m) => m.type == MeterType.electricity,
    orElse: () => meters.first,
  );
  final costEngine = await repo.fetchCostEngine(primary.id);
  return _PrimaryMeterData(meter: primary, costEngine: costEngine);
});
```

**Note:** `_PrimaryMeterData` is a private plain class (not exported). The dashboard widget imports only `utilitiesPrimaryMeterProvider`.

---

### `lib/features/utilities/models/utilities_models.dart` (extend existing)

**Analog:** same file — extend by following the exact `@freezed` + `@JsonValue` + `_nullableDateTimeFromJson` patterns already in the file.

**DateTime field pattern** (lines 47–56 — exact boilerplate to repeat for all DateTime? fields):
```dart
@JsonKey(
  fromJson: _nullableDateTimeFromJson,
  toJson: _nullableDateTimeToJson,
)
DateTime? fieldName,
```

**Enum with @JsonValue pattern** (lines 69–87 — BillingCycle/ReadingMode):
```dart
enum MeterStatsPeriod {
  @JsonValue('7d') d7,
  @JsonValue('1m') m1,
  @JsonValue('3m') m3,
  @JsonValue('1y') y1,
}
```

**@freezed class template** (lines 14–26 — MeterCreate as model):
```dart
@freezed
class CostEngineOut with _$CostEngineOut {
  const factory CostEngineOut({
    required String meterId,
    @Default(0.0) double consumptionToDate,
    @Default(0.0) double costToDate,
    double? prepaymentBalance,
    double? projectedEndBalance,
    @Default(0) int projectedDaysRemaining,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? periodStart,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? periodEnd,
  }) = _CostEngineOut;

  factory CostEngineOut.fromJson(Map<String, dynamic> json) =>
      _$CostEngineOutFromJson(json);
}
```

**plain class pattern** for non-freezed types (lines 273–277 — ReadingsPage):
```dart
class _PrimaryMeterData {
  const _PrimaryMeterData({required this.meter, required this.costEngine});
  final MeterOut meter;
  final CostEngineOut costEngine;
}
```

---

### `lib/features/utilities/data/utilities_repository.dart` (extend existing)

**Analog:** same file — follow the `_guard` pattern exactly.

**Single-object GET pattern** (lines 35–43):
```dart
Future<CostEngineOut> fetchCostEngine(String meterId, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      UtilitiesApiPaths.costEngine(meterId),
      cancelToken: cancelToken,
    ),
  );
  return CostEngineOut.fromJson(response.data ?? const {});
}
```

**GET with query parameters pattern** (lines 162–187 — fetchReadings):
```dart
Future<MeterStatsOut> fetchMeterStats(
  String meterId,
  MeterStatsPeriod period, {
  CancelToken? cancelToken,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      UtilitiesApiPaths.meterStats(meterId),
      queryParameters: {'period': period.name},  // 'd7'/'m1'/'m3'/'y1' — matches @JsonValue
      cancelToken: cancelToken,
    ),
  );
  return MeterStatsOut.fromJson(response.data ?? const {});
}
```

**Nullable return for 404 case** (HA ingestion — returns null when no HA configured):
```dart
Future<HaIngestionOut?> fetchHaIngestion(String meterId, {CancelToken? cancelToken}) async {
  try {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(
        UtilitiesApiPaths.haIngestion(meterId),
        cancelToken: cancelToken,
      ),
    );
    final data = response.data;
    if (data == null) return null;
    return HaIngestionOut.fromJson(data);
  } on DioException catch (e) {
    if (e.response?.statusCode == 404) return null;
    rethrow;
  }
}
```

**Fetch-all readings** (large limit, no pagination):
```dart
Future<List<MeterReadingOut>> fetchAllReadings(String meterId, {CancelToken? cancelToken}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      UtilitiesApiPaths.readings(meterId),
      queryParameters: {'page': 1, 'limit': 10000, 'orderBy': 'recordedAt', 'order': 'desc'},
      cancelToken: cancelToken,
    ),
  );
  final data = response.data ?? const <String, dynamic>{};
  return (data['items'] as List<dynamic>? ?? [])
      .whereType<Map<String, dynamic>>()
      .map(MeterReadingOut.fromJson)
      .toList(growable: false);
}
```

---

### `lib/core/api/utilities_api_paths.dart` (extend existing)

**Analog:** same file (lines 1–34).

**Pattern** — add 3 static methods following the existing `static String meter(String id)` pattern:
```dart
/// GET cost engine output for a meter.
static String costEngine(String meterId) =>
    '/api/v1/utilities/meters/$meterId/cost-engine';

/// GET usage stats for a meter. Accepts ?period=7d|1m|3m|1y query param.
static String meterStats(String meterId) =>
    '/api/v1/utilities/meters/$meterId/stats';

/// GET HomeAssistant ingestion device breakdown. Returns 404 when not configured.
static String haIngestion(String meterId) =>
    '/api/v1/utilities/meters/$meterId/ha-ingestion';
```

---

### `lib/features/utilities/ui/utilities_meter_detail_screen.dart` (modify)

**Analog:** same file — add after the existing Devices `ListTile` (line 155–180), before closing `Column`.

**Two new action rows** — copy the Devices ListTile pattern exactly (lines 155–180):
```dart
Divider(color: colors.hairlineSoft),
ListTile(
  contentPadding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs, horizontal: 0),
  leading: Icon(Icons.query_stats_outlined, color: colors.inkSoft, size: 22),
  title: Text(l10n.utilitiesCostEngineRowLabel, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.ink)),
  trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
  onTap: () => context.push(AppRoutes.utilitiesCostEngine(meterId)),
),
Divider(color: colors.hairlineSoft),
ListTile(
  contentPadding: const EdgeInsets.symmetric(vertical: HoomiSpacing.xs, horizontal: 0),
  leading: Icon(Icons.show_chart_outlined, color: colors.inkSoft, size: 22),
  title: Text(l10n.utilitiesStatsRowLabel, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: colors.ink)),
  trailing: Icon(Icons.chevron_right, color: colors.inkMuted, size: 20),
  onTap: () => context.push(AppRoutes.utilitiesStats(meterId)),
),
```

**HA section** — add a `FutureProvider.autoDispose.family<HaIngestionOut?, String>` at top of file (same as `_meterDetailProvider` pattern, lines 18–21), then conditional render at bottom of Column:
```dart
final _haIngestionProvider = FutureProvider.autoDispose
    .family<HaIngestionOut?, String>(
      (ref, meterId) => ref.watch(utilitiesRepositoryProvider).fetchHaIngestion(meterId),
    );
```

**IMPORTANT:** Current `body` uses `Padding > Column` (line 74–78). Adding more content will overflow. Wrap the `Column` in `SingleChildScrollView` before adding HA section:
```dart
body: SafeArea(
  child: SingleChildScrollView(        // ADD THIS WRAPPER
    padding: const EdgeInsets.all(HoomiSpacing.md),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [ /* existing + new rows */ ],
    ),
  ),
),
```

---

### `lib/features/utilities/ui/utilities_reading_history_screen.dart` (modify)

**Analog:** same file + `lib/features/reports/ui/controllers/insurance_report_controller.dart`

**PopupMenuButton in AppBar** — add to the data-view `Scaffold`'s `AppBar` (line 141). The screen has 3 separate `Scaffold` returns (loading, empty, data) — the `PopupMenuButton` belongs only on the data-view AppBar:
```dart
appBar: AppBar(
  title: Text(l10n.utilitiesReadingsTitle),
  actions: [
    PopupMenuButton<String>(
      onSelected: (value) {
        if (value == 'csv') _exportCsv(context, state.readings);
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: 'csv',
          child: Text(l10n.utilitiesCsvExportAction),
        ),
      ],
    ),
  ],
),
```

**CSV generation + share** — exact pattern from `insurance_report_controller.dart` lines 114–123. Add as private method in the State class:
```dart
// imports to add:
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

Future<void> _exportCsv(BuildContext context, List<MeterReadingOut> readings) async {
  try {
    final csv = _buildCsv(readings);
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/readings_${DateTime.now().millisecondsSinceEpoch}.csv');
    await file.writeAsString(csv);
    await Share.shareXFiles([XFile(file.path)], subject: 'Meter Readings');
  } catch (_) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context)!.utilitiesCsvExportError)),
    );
  }
}

String _buildCsv(List<MeterReadingOut> readings) {
  final buf = StringBuffer();
  buf.writeln('id,meter_id,value,mode,recorded_at,notes');
  for (final r in readings) {
    final date = r.recordedAt?.toIso8601String() ?? '';
    buf.writeln('${r.id},${r.meterId},${r.value},${r.mode.name},"$date","${r.notes.replaceAll('"', '""')}"');
  }
  return buf.toString();
}
```

**CRITICAL:** Use `Share.shareXFiles([XFile(file.path)])` NOT `SharePlus.instance.share(...)`. The codebase uses the static API (insurance_report_controller.dart line 121).

**For full export:** CSV export needs ALL readings, not the paginated list in state. Add a call to `fetchAllReadings` in `_exportCsv` — do not use `state.readings` (which is paginated):
```dart
Future<void> _exportCsv(BuildContext context, List<MeterReadingOut> _) async {
  try {
    final allReadings = await ref
        .read(utilitiesRepositoryProvider)
        .fetchAllReadings(widget.meterId);
    // then build + share
  } catch (_) { /* snackbar */ }
}
```

---

### `lib/features/dashboard/ui/dashboard_screen.dart` (modify)

**Analog:** same file — add after the SubscriptionTrackerWidget block (lines 174–180).

**Insertion point** — after line 180 (`const SubscriptionTrackerWidget()` closing paren), before the `SizedBox` + `MaintenanceAlertsSection`:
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

**New imports to add** (follow existing import pattern at top of file, lines 29–30):
```dart
import '../../utilities/ui/widgets/utilities_dashboard_widget.dart';
```

**`l10n.utilitiesWidgetSectionHeader`** is a new l10n key — ensure ARB files are updated before this compile.

---

### `lib/core/routing/app_router.dart` (modify)

**Insertion point** — inside the `routes: [...]` list of the `GoRoute(path: 'meters/:id', ...)` block (lines 570–610). Add after the existing `devices` GoRoute (line 604–609):

**Two new GoRoutes**:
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

**Two new AppRoutes constants** — add after line 1023 (`utilitiesDevices`):
```dart
static String utilitiesCostEngine(String id) => '/utilities/meters/$id/cost-engine';
static String utilitiesStats(String id) => '/utilities/meters/$id/stats';
```

**Imports** — add screen imports at the top of app_router.dart following the existing utilities import block pattern.

---

## Shared Patterns

### `_guard` wrapper — all new repository methods
**Source:** `lib/features/utilities/data/utilities_repository.dart` lines 282–294
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    if (error.type == DioExceptionType.cancel) rethrow;
    printError(error, error.stackTrace, '[UtilitiesRepository] request failed');
    throw ApiErrorMapper.map(error);
  }
}
```
**Apply to:** all 4 new repository methods (`fetchCostEngine`, `fetchMeterStats`, `fetchAllReadings`). `fetchHaIngestion` uses a wrapper with extra 404 catch before calling `_guard`.

### `FutureProvider.autoDispose.family` — all new per-meter providers
**Source:** `lib/features/utilities/ui/utilities_meter_detail_screen.dart` lines 18–21
```dart
final _meterDetailProvider = FutureProvider.autoDispose
    .family<MeterOut, String>(
      (ref, id) => ref.watch(utilitiesRepositoryProvider).fetchMeter(id),
    );
```
**Apply to:** `_costEngineProvider`, `_haIngestionProvider` (both simple String family). Stats provider uses record-type family `({String meterId, MeterStatsPeriod period})` for value equality.

### `share_plus` file share pattern
**Source:** `lib/features/reports/ui/controllers/insurance_report_controller.dart` lines 114–123
```dart
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

final dir = await getTemporaryDirectory();
final file = File('${dir.path}/$filename');
await file.writeAsBytes(bytes);   // or writeAsString for CSV
await Share.shareXFiles([XFile(file.path)]);
```
**Apply to:** `_exportCsv` in `utilities_reading_history_screen.dart`.

### `HoomiCard` loading/error pattern
**Source:** `lib/features/subscription_tracker/ui/widgets/subscription_tracker_widget.dart` lines 28–47
```dart
if (async.isLoading) {
  return HoomiCard(child: const SizedBox(height: 120, child: Center(child: CircularProgressIndicator())));
}
if (async.hasError) {
  return HoomiCard(child: Text('—', style: Theme.of(context).textTheme.bodySmall?.copyWith(color: colors.inkMuted)));
}
```
**Apply to:** `UtilitiesDashboardWidget`.

### `_nullableDateTimeFromJson` / `_nullableDateTimeToJson`
**Source:** `lib/features/utilities/models/utilities_models.dart` lines 281–303
These private helpers are already defined in the file. All new `@freezed` models with `DateTime?` fields MUST use `@JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)` — do NOT use raw `DateTime.parse` or Freezed's default DateTime serialization.

### `@freezed` model registration
**Source:** `lib/features/utilities/models/utilities_models.dart` lines 1–7
The `part` directives at the top of the file must remain unchanged:
```dart
part 'utilities_models.freezed.dart';
part 'utilities_models.g.dart';
```
After adding new `@freezed` classes, run `flutter pub run build_runner build` before any other compilation.

---

## No Analog Found

All files have close analogs. No entries.

---

## Metadata

**Analog search scope:** `lib/features/utilities/`, `lib/features/subscription_tracker/`, `lib/features/analytics/`, `lib/features/reports/`, `lib/features/dashboard/`, `lib/core/routing/`, `lib/core/api/`
**Files scanned:** 13 analog files read in full
**Pattern extraction date:** 2026-06-20
