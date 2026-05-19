# Phase 20: Analytics Screen - Pattern Map

**Mapped:** 2026-05-16
**Files analyzed:** 12 (2 data, 1 model, 1 screen, 7 widgets, 1 test suite)
**Analogs found:** 11 / 12

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/analytics/data/analytics_repository.dart` | repository | request-response | `lib/features/dashboard/data/dashboard_repository.dart` | exact |
| `lib/features/analytics/data/analytics_controller.dart` | controller | request-response | `lib/features/dashboard/data/dashboard_controller.dart` | exact |
| `lib/features/analytics/models/analytics_models.dart` | model | transform | `lib/features/dashboard/models/dashboard_models.dart` | exact |
| `lib/features/analytics/ui/analytics_screen.dart` | screen | request-response | `lib/features/dashboard/ui/dashboard_screen.dart` | exact |
| `lib/features/analytics/ui/widgets/analytics_section_shell.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | role-match |
| `lib/features/analytics/ui/widgets/analytics_donut_card.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/dashboard_stats_grid.dart` | role-match |
| `lib/features/analytics/ui/widgets/analytics_line_card.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | role-match |
| `lib/features/analytics/ui/widgets/analytics_bar_card.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | role-match |
| `lib/features/analytics/ui/widgets/analytics_list_card.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | exact |
| `lib/features/analytics/ui/widgets/analytics_lent_card.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/recent_items_section.dart` | role-match |
| `lib/features/analytics/ui/widgets/analytics_item_row.dart` | widget | request-response | `lib/features/dashboard/ui/widgets/recent_items_section.dart` (inner `_RecentItemsList`) | exact |
| `test/features/analytics/analytics_controller_test.dart` | test | — | `test/features/calendar/calendar_controller_test.dart` | role-match |

---

## Pattern Assignments

### `lib/features/analytics/data/analytics_repository.dart` (repository, request-response)

**Analog:** `lib/features/dashboard/data/dashboard_repository.dart`

**Imports pattern** (lines 1-10):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/analytics_models.dart';
```

**Provider wiring** (lines 8-10):
```dart
final analyticsRepositoryProvider = Provider<AnalyticsRepository>((ref) {
  return AnalyticsRepository(ref.read(dioProvider));
});
```

**Constructor pattern** (lines 12-15):
```dart
class AnalyticsRepository {
  const AnalyticsRepository(this._dio);
  final Dio _dio;
```

**Fetch — Map response** (lines 17-23 adapted):
```dart
Future<GroupStatistics> fetchStatistics() async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/groups/statistics'),
  );
  return GroupStatistics.fromJson(response.data ?? const {});
}
```

**Fetch — List response with query params** (lines 40-57 adapted):
```dart
Future<List<MaintenanceAlert>> fetchMaintenanceAlerts({int limit = 10}) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      '/api/v1/maintenance',
      queryParameters: {'status': 'scheduled'},
    ),
  );
  final alerts = (response.data ?? const <dynamic>[])
      .whereType<Map<String, dynamic>>()
      .map(MaintenanceAlert.fromJson)
      .take(limit)
      .toList(growable: false);
  return alerts;
}
```

**`_guard()` — copy verbatim** (lines 59-70):
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) {
      throw mapped;
    }
    throw ApiErrorMapper.map(error);
  }
}
```

**Analytics-specific fetch with query params** (RESEARCH.md Pattern 2):
```dart
Future<ValueOverTime> fetchPurchasePrice({
  required String start,
  required String end,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/groups/statistics/purchase-price',
      queryParameters: {'start': start, 'end': end},
    ),
  );
  return ValueOverTime.fromJson(response.data ?? const {});
}
```

---

### `lib/features/analytics/data/analytics_controller.dart` (controller, request-response)

**Analog:** `lib/features/dashboard/data/dashboard_controller.dart`

**CRITICAL:** Import `DashboardSection` and `DashboardSectionStatus` — do NOT copy them.

**Import** (line 1-4):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dashboard/data/dashboard_controller.dart'
    show DashboardSection, DashboardSectionStatus;
import '../models/analytics_models.dart';
import 'analytics_repository.dart';
```

**State class pattern** (lines 71-119):
```dart
class AnalyticsState {
  const AnalyticsState({
    required this.tagStats,
    // ... 6 more required fields
    this.period = AnalyticsPeriod.oneYear,
    this.isRefreshing = false,
  });

  const AnalyticsState.initial()
    : tagStats = const DashboardSection<List<TagStat>>.initial(),
      // ... all 7 sections .initial()
      period = AnalyticsPeriod.oneYear,
      isRefreshing = false;

  final DashboardSection<List<TagStat>> tagStats;
  // ... 6 more DashboardSection<T> fields
  final AnalyticsPeriod period;
  final bool isRefreshing;

  bool get hasAnyData => tagStats.isRenderable || /* all 7 */ false;
  bool get hasTotalFailure => !hasAnyData && tagStats.isFailure && /* all 7 */ true;
  bool get isInitialLoading => !hasAnyData && (tagStats.isLoading || /* all 7 */ false);

  AnalyticsState copyWith({...}) => AnalyticsState(...);
}

enum AnalyticsPeriod { oneMonth, threeMonths, sixMonths, oneYear, all }
```

**Provider registration** (lines 121-126):
```dart
final analyticsControllerProvider =
    StateNotifierProvider<AnalyticsController, AnalyticsState>((ref) {
      return AnalyticsController(
        repository: ref.read(analyticsRepositoryProvider),
      )..load();
    });
```

**Controller constructor** (lines 128-132):
```dart
class AnalyticsController extends StateNotifier<AnalyticsState> {
  AnalyticsController({required AnalyticsRepository repository})
    : _repository = repository,
      super(const AnalyticsState.initial());

  final AnalyticsRepository _repository;
```

**`load()` — parallel Future.wait with internal-catch helpers** (lines 135-153):
```dart
Future<void> load() async {
  state = state.copyWith(
    tagStats: DashboardSection<List<TagStat>>.loading(previousData: state.tagStats.data),
    // ... all 7 sections set to .loading()
  );

  await Future.wait<void>([
    _loadTagStats(),
    _loadLocationStats(),
    _loadMostExpensive(),
    _loadWarrantyExpiring(),
    _loadActiveLending(),
    _loadMaintenanceCosts(),
    _loadValueOverTime(),
  ]);
}
```

**`refresh()` pattern** (lines 155-162):
```dart
Future<void> refresh() async {
  state = state.copyWith(isRefreshing: true);
  try {
    await load();
  } finally {
    state = state.copyWith(isRefreshing: false);
  }
}
```

**Per-section reload (public)** (lines 164-172):
```dart
Future<void> reloadTagStats() async {
  state = state.copyWith(
    tagStats: DashboardSection<List<TagStat>>.loading(previousData: state.tagStats.data),
  );
  await _loadTagStats();
}
```

**`setPeriod()` — analytics-specific** (no analog; add after reloadX methods):
```dart
Future<void> setPeriod(AnalyticsPeriod period) async {
  state = state.copyWith(
    period: period,
    valueOverTime: DashboardSection<ValueOverTime>.loading(previousData: state.valueOverTime.data),
  );
  await _loadValueOverTime();
}
```

**Internal `_loadX()` helper — List result** (lines 191-205 adapted):
```dart
Future<void> _loadTagStats() async {
  try {
    final data = await _repository.fetchTagStats();
    state = state.copyWith(
      tagStats: data.isEmpty
          ? DashboardSection<List<TagStat>>.empty(data: data)
          : DashboardSection<List<TagStat>>.loaded(data),
    );
  } catch (error) {
    state = state.copyWith(
      tagStats: DashboardSection<List<TagStat>>.failure(error, previousData: state.tagStats.data),
    );
  }
}
```

**Internal `_loadValueOverTime()` — period-aware** (no analog; adapted from _loadX pattern):
```dart
Future<void> _loadValueOverTime() async {
  try {
    final (start, end) = state.period.toDateRange();
    final data = await _repository.fetchPurchasePrice(start: start, end: end);
    state = state.copyWith(
      valueOverTime: data.entries.isEmpty
          ? DashboardSection<ValueOverTime>.empty(data: data)
          : DashboardSection<ValueOverTime>.loaded(data),
    );
  } catch (error) {
    state = state.copyWith(
      valueOverTime: DashboardSection<ValueOverTime>.failure(error, previousData: state.valueOverTime.data),
    );
  }
}
```

---

### `lib/features/analytics/models/analytics_models.dart` (model, transform)

**Analog:** `lib/features/dashboard/models/dashboard_models.dart`

**File header** (lines 1-6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'analytics_models.freezed.dart';
part 'analytics_models.g.dart';
```

**Simple freezed model** (lines 8-21):
```dart
@freezed
class GroupStatistics with _$GroupStatistics {
  const factory GroupStatistics({
    required int totalUsers,
    // ...
  }) = _GroupStatistics;

  factory GroupStatistics.fromJson(Map<String, dynamic> json) =>
      _$GroupStatisticsFromJson(json);
}
```

**`_nullableDateTimeFromJson` — copy verbatim** (lines 94-115):
```dart
DateTime? _nullableDateTimeFromJson(Object? value) {
  if (value == null) return null;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty ||
        trimmed == '0001-01-01T00:00:00Z' ||
        trimmed == '0001-01-01T00:00:00.000Z' ||
        trimmed == '0001-01-01T00:00:00+00:00' ||
        trimmed == '0001-01-01T00:00:00.000+00:00' ||
        trimmed == '0001-01-01') {
      return null;
    }
    return DateTime.parse(trimmed);
  }
  return null;
}

String? _nullableDateTimeToJson(DateTime? value) => value?.toIso8601String();
```

**Date-only parser for `warrantyExpires`** (new — not in dashboard; add alongside `_nullableDateTimeFromJson`):
```dart
// warrantyExpires serializes as "YYYY-MM-DD" (Go types.Date, no time component)
DateTime? _dateOnlyFromJson(Object? value) {
  if (value == null) return null;
  if (value is String && value.isNotEmpty) {
    return DateTime.tryParse(value);
  }
  return null;
}
```

**CRITICAL — Reuse `ItemSummary` from items feature** (verified: `lib/features/items/models/item_models.dart` line 32-63):
- `ItemSummary` is already a freezed model with `fromJson`, `purchasePrice`, `warrantyExpires` (`@JsonKey(fromJson: _nullableDateTimeFromJson)`), `location` (`ItemLocationSummary?`), `thumbnailId`, `name`, `id`
- Import and alias it — do NOT create `AnalyticsItemSummary`:
```dart
// In analytics_repository.dart and analytics_controller.dart:
import '../../items/models/item_models.dart' show ItemSummary, ItemLocationSummary;
```

**New models needed** (RESEARCH.md Freezed Models section — all new):
- `TagStat` — `{id, name, total: double}`
- `LocationStat` — same shape as `TagStat`
- `ValueOverTimeEntry` — `{date: DateTime, value: double, name: String}`
- `ValueOverTime` — `{@JsonKey(name:'valueAtStart') priceAtStart, @JsonKey(name:'valueAtEnd') priceAtEnd, start: DateTime, end: DateTime, entries: List<ValueOverTimeEntry>}`
- `MaintenanceCostByPeriod` — `{period: String, total: double}`
- `ActiveLendingResponse` — `{count: int, items: List<LendingSummary>}`
- `LendingSummary` — `{id, itemId, borrowerName, lentDate: DateTime, expectedReturnDate: DateTime?, notes: String?}`

**Period date range extension** (RESEARCH.md Pattern 6 — add to controller file):
```dart
extension on AnalyticsPeriod {
  (String start, String end) toDateRange() {
    final now = DateTime.now();
    final fmt = DateFormat('yyyy-MM-dd');
    final endStr = fmt.format(now);
    final startStr = switch (this) {
      AnalyticsPeriod.oneMonth    => fmt.format(now.subtract(const Duration(days: 30))),
      AnalyticsPeriod.threeMonths => fmt.format(DateTime(now.year, now.month - 3, now.day)),
      AnalyticsPeriod.sixMonths   => fmt.format(DateTime(now.year, now.month - 6, now.day)),
      AnalyticsPeriod.oneYear     => fmt.format(DateTime(now.year - 1, now.month, now.day)),
      AnalyticsPeriod.all         => '2000-01-01',
    };
    return (startStr, endStr);
  }
}
```

---

### `lib/features/analytics/ui/analytics_screen.dart` (screen, request-response)

**Analog:** `lib/features/dashboard/ui/dashboard_screen.dart`

**Imports pattern** (lines 1-17):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../data/analytics_controller.dart';
import 'widgets/analytics_section_shell.dart';
// ... individual card widget imports
```

**Class declaration** — upgrade from `StatelessWidget` to `ConsumerWidget` (line 19):
```dart
class AnalyticsScreen extends ConsumerWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(analyticsControllerProvider);
    final controller = ref.read(analyticsControllerProvider.notifier);
```

**Initial loading gate** (lines 30-37):
```dart
if (state.isInitialLoading) {
  return Scaffold(
    body: LoadingView(
      message: l10n.analyticsLoading,
      semanticsLabel: l10n.analyticsLoading,
    ),
  );
}
```

**Total failure gate** (lines 39-47):
```dart
if (state.hasTotalFailure) {
  return Scaffold(
    body: ErrorView(
      message: l10n.analyticsError,
      retryLabel: l10n.analyticsRetry,
      onRetry: controller.load,
    ),
  );
}
```

**Scaffold + RefreshIndicator + scroll** (lines 49-125):
```dart
return Scaffold(
  body: SafeArea(
    child: RefreshIndicator(
      semanticsLabel: l10n.analyticsRefreshing,
      onRefresh: controller.refresh,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md, HoomiSpacing.xl,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (state.isRefreshing) ...[
              const LinearProgressIndicator(),
              const SizedBox(height: HoomiSpacing.md),
            ],
            // 7 section card widgets
          ],
        ),
      ),
    ),
  ),
);
```

---

### `lib/features/analytics/ui/widgets/analytics_section_shell.dart` (widget, request-response)

**Analog:** `lib/features/dashboard/ui/widgets/recent_items_section.dart` + `dashboard_inline_error.dart`

**Section status branching pattern** (lines 27-67 of recent_items_section.dart):
```dart
// Pattern: branch on section.status and section.hasData
if (section.status == DashboardSectionStatus.empty)
  EmptyStateView(...)
else if (section.isFailure && !section.hasData)
  DashboardInlineError(message: ..., retryLabel: ..., onRetry: onRetry)
else if (section.data != null)
  builder(section.data!)
else
  /* loading shimmer placeholder */

if (section.isFailure && section.hasData) ...[
  // show inline error BELOW stale data (non-blocking)
  DashboardInlineError(...),
],
```

**Card wrapper** (line 28-30 of recent_items_section.dart):
```dart
return HoomiCard(
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: Theme.of(context).textTheme.titleLarge),
    const SizedBox(height: HoomiSpacing.md),
    // status branch here
  ]),
);
```

**Inline error widget** — copy `DashboardInlineError` pattern, rename to `AnalyticsInlineError` or reuse directly:
```dart
// Source: lib/features/dashboard/ui/widgets/dashboard_inline_error.dart lines 1-56
// errorContainer background, onErrorContainer text, TextButton.icon retry
Container(
  width: double.infinity,
  padding: const EdgeInsets.all(HoomiSpacing.md),
  decoration: BoxDecoration(
    color: theme.colorScheme.errorContainer,
    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
  ),
  child: Row(children: [
    Icon(Icons.error_outline, color: theme.colorScheme.onErrorContainer),
    // message + TextButton.icon(Icons.refresh)
  ]),
)
```

**Shimmer skeleton** (first codebase use — RESEARCH.md Pattern 7):
```dart
import 'package:shimmer/shimmer.dart';

// brightness-aware shimmer colors:
final isDark = Theme.of(context).brightness == Brightness.dark;
Shimmer.fromColors(
  baseColor: isDark ? Colors.grey.shade700 : Colors.grey.shade300,
  highlightColor: isDark ? Colors.grey.shade600 : Colors.grey.shade100,
  child: Container(
    height: 200,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
  ),
)
```

---

### `lib/features/analytics/ui/widgets/analytics_item_row.dart` (widget, request-response)

**Analog:** Inner `_RecentItemsList` in `lib/features/dashboard/ui/widgets/recent_items_section.dart` lines 70-131

**Tappable row pattern** (lines 84-128):
```dart
InkWell(
  onTap: () => context.push('/items/${item.id}'),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // 44x44 thumbnail container with surfaceContainerHighest background
      Container(
        width: 44, height: 44,
        decoration: BoxDecoration(
          color: theme.colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        ),
        child: const Icon(Icons.inventory_2_outlined),
      ),
      const SizedBox(width: HoomiSpacing.md),
      Expanded(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(item.name, style: theme.textTheme.titleMedium),
          // subtitle text in onSurfaceVariant color
          Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          )),
        ]),
      ),
      // trailing value text (purchasePrice or warrantyExpires)
    ],
  ),
)
```

**Divider between rows** (line 85):
```dart
for (var i = 0; i < items.length; i++) ...[
  if (i > 0) const Divider(height: HoomiSpacing.lg),
  AnalyticsItemRow(item: items[i]),
],
```

---

### `lib/features/analytics/ui/widgets/analytics_donut_card.dart` (widget, request-response)

**Analog:** No existing fl_chart usage in codebase — use RESEARCH.md Pattern 3

**CRITICAL fl_chart facts** (verified from pub cache):
- `centerSpaceRadius` defaults to `double.infinity` — MUST set explicit value (e.g., `55`)
- `centerWidget` does NOT exist in 0.70.2 — use `Stack` + `Positioned.fill` + `Center`
- `sectionsSpace: 2` for gap between segments

```dart
import 'package:fl_chart/fl_chart.dart';

// Donut chart with center total label:
SizedBox(
  height: 200,
  child: Stack(
    alignment: Alignment.center,
    children: [
      PieChart(
        PieChartData(
          sections: stats.map((s) => PieChartSectionData(
            value: s.total,
            color: _colorForIndex(index, theme),
            radius: 60,
            title: '',                      // no per-section label
          )).toList(),
          centerSpaceRadius: 55,            // REQUIRED — creates donut hole
          centerSpaceColor: Colors.transparent,
          sectionsSpace: 2,
        ),
      ),
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(totalFormatted, style: theme.textTheme.titleLarge),
          Text(l10n.analyticsTotal, style: theme.textTheme.bodySmall),
        ],
      ),
    ],
  ),
)
// Legend below chart: color dot + name + value per section
```

---

### `lib/features/analytics/ui/widgets/analytics_line_card.dart` (widget, request-response)

**Analog:** No existing fl_chart usage — use RESEARCH.md Pattern 4

**CRITICAL:** `BarAreaData(show: true)` is REQUIRED — default is `false`, gradient silently hidden.

```dart
import 'package:fl_chart/fl_chart.dart';

// Period chip row (inside card, above chart):
Wrap(
  spacing: HoomiSpacing.xs,
  children: AnalyticsPeriod.values.map((p) => ChoiceChip(
    label: Text(_periodLabel(p, l10n)),
    selected: selectedPeriod == p,
    onSelected: (_) => onPeriodChanged(p),
  )).toList(),
)

// LineChart with gradient area fill:
LineChart(
  LineChartData(
    lineBarsData: [
      LineChartBarData(
        spots: entries.map((e) => FlSpot(
          e.date.millisecondsSinceEpoch.toDouble(),
          e.value,
        )).toList(),
        color: theme.colorScheme.primary,
        belowBarData: BarAreaData(
          show: true,                         // REQUIRED
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.3),
              theme.colorScheme.primary.withValues(alpha: 0.0),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        dotData: const FlDotData(show: false),
      ),
    ],
  ),
)
```

---

### `lib/features/analytics/ui/widgets/analytics_bar_card.dart` (widget, request-response)

**Analog:** No existing fl_chart usage — use RESEARCH.md Pattern 5

```dart
import 'package:fl_chart/fl_chart.dart';

BarChart(
  BarChartData(
    barGroups: costs.asMap().entries.map((e) => BarChartGroupData(
      x: e.key,
      barRods: [
        BarChartRodData(
          toY: e.value.total,
          color: theme.colorScheme.secondary,
          width: 16,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
        ),
      ],
    )).toList(),
    titlesData: FlTitlesData(
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          getTitlesWidget: (value, meta) => Text(
            costs[value.toInt()].period,   // "2026-04" month label
            style: theme.textTheme.bodySmall,
          ),
        ),
      ),
      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
    ),
  ),
)
```

---

### `lib/features/analytics/ui/widgets/analytics_list_card.dart` (widget, request-response)

**Analog:** `lib/features/dashboard/ui/widgets/recent_items_section.dart`

Mirror `RecentItemsSection` structure exactly — same `HoomiCard` + column + divider list pattern. Passes `ItemSummary` list, renders via `AnalyticsItemRow`.

---

### `lib/features/analytics/ui/widgets/analytics_lent_card.dart` (widget, request-response)

**Analog:** `lib/features/dashboard/ui/widgets/recent_items_section.dart` (structural) + no chart.

Simple card showing `ActiveLendingResponse.count` with a `FilledButton` to navigate:
```dart
// "View all" navigation:
context.push('/items?lendingStatus=active')
// or use existing items filter route — check AppRoutes for correct path
```

---

### `test/features/analytics/analytics_controller_test.dart` (test)

**Analog:** `test/features/calendar/calendar_controller_test.dart`

Use mocktail mock pattern:
```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MockAnalyticsRepository extends Mock implements AnalyticsRepository {}

void main() {
  late MockAnalyticsRepository mockRepo;
  late ProviderContainer container;

  setUp(() {
    mockRepo = MockAnalyticsRepository();
    container = ProviderContainer(overrides: [
      analyticsRepositoryProvider.overrideWithValue(mockRepo),
    ]);
  });

  tearDown(() => container.dispose());

  test('initial state has 7 sections all DashboardSectionStatus.initial', () {
    // read state before provider auto-calls load()
    // ...
  });
}
```

---

## Shared Patterns

### `HoomiCard` Wrapper
**Source:** `lib/features/dashboard/ui/widgets/recent_items_section.dart` line 28  
**Apply to:** All 7 analytics section card widgets
```dart
import '../../../../core/widgets/hoomi_card.dart';

return HoomiCard(
  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [...]),
);
```

### `HoomiSpacing` Constants
**Source:** `lib/features/dashboard/ui/dashboard_screen.dart` lines 57-68  
**Apply to:** All analytics UI files
```dart
import '../../../core/theme/hoomi_spacing.dart';
// md = standard padding, lg = section gap, xl = bottom padding
// radiusMd = card/container border radius
```

### `AppLocalizations` Access
**Source:** `lib/features/dashboard/ui/dashboard_screen.dart` line 25  
**Apply to:** All analytics widgets
```dart
final l10n = AppLocalizations.of(context)!;
```

### `DashboardInlineError` (inline section error)
**Source:** `lib/features/dashboard/ui/widgets/dashboard_inline_error.dart` lines 1-56  
**Apply to:** `analytics_section_shell.dart` — either import directly or create `AnalyticsInlineError` with identical impl.  
Decision: prefer importing from dashboard directly to avoid duplication.

### `EmptyStateView` (section empty state)
**Source:** Used in `recent_items_section.dart` line 40  
**Apply to:** `analytics_section_shell.dart`
```dart
import '../../../../core/widgets/empty_state_view.dart';
EmptyStateView(icon: Icons.analytics_outlined, title: ..., subtitle: ...);
```

### `_nullableDateTimeFromJson` (nullable DateTime)
**Source:** `lib/features/dashboard/models/dashboard_models.dart` lines 94-115  
**Apply to:** `analytics_models.dart` — copy verbatim for `ValueOverTimeEntry.date`, `LendingSummary.lentDate`, etc.

### Auth / HTTP Guard
**Source:** `lib/features/dashboard/data/dashboard_repository.dart` lines 59-70  
**Apply to:** `analytics_repository.dart` — `_guard()` copied verbatim; auth is handled transparently by the existing Dio interceptor (no per-repository auth code needed).

---

## No Analog Found

| File | Role | Data Flow | Reason |
|---|---|---|---|
| `lib/features/analytics/ui/widgets/analytics_donut_card.dart` | widget | request-response | No PieChart usage exists in codebase — fl_chart first use |
| `lib/features/analytics/ui/widgets/analytics_line_card.dart` | widget | request-response | No LineChart usage exists in codebase — fl_chart first use |
| `lib/features/analytics/ui/widgets/analytics_bar_card.dart` | widget | request-response | No BarChart usage exists in codebase — fl_chart first use |

For these three, use RESEARCH.md Patterns 3, 4, 5 (all verified from fl_chart 0.70.2 pub cache source).

---

## Key Facts for Planner

1. **`ItemSummary` reuse confirmed** — `lib/features/items/models/item_models.dart` line 32 is freezed with `fromJson`. Has `purchasePrice`, `warrantyExpires` (with `_nullableDateTimeFromJson`), `location` (`ItemLocationSummary?`), `thumbnailId`, `name`, `id`. Import and reuse for most-expensive and warranty-expiring lists. Do NOT create `AnalyticsItemSummary`.

2. **`warrantyExpires` parser** — `ItemSummary` already has `@JsonKey(fromJson: _nullableDateTimeFromJson)` on `warrantyExpires`. The existing parser handles `"YYYY-MM-DD"` via `DateTime.parse(trimmed)` (line 109 of dashboard_models.dart). No new custom parser needed for that field — the items model already handles it.

3. **`DashboardSection<T>` is not freezed** — it is a plain Dart class in `dashboard_controller.dart` lines 8-69. Import it with `show DashboardSection, DashboardSectionStatus`.

4. **Build runner required** — after creating `analytics_models.dart`, run:
   `dart run build_runner build --delete-conflicting-outputs`

5. **shimmer import** — `import 'package:shimmer/shimmer.dart';` — package declared in pubspec, zero existing usage. This phase introduces first use.

6. **`BarAreaData(show: true)` is mandatory** — default is `false`; gradient fill is silently hidden without it.

7. **`centerSpaceRadius: 55`** — must be set explicitly on `PieChartData`; default is `double.infinity` (renders full pie, no donut hole).

---

## Metadata

**Analog search scope:** `lib/features/dashboard/`, `lib/features/calendar/`, `lib/features/items/models/`, `lib/features/analytics/`
**Files read:** 9 source files
**Pattern extraction date:** 2026-05-16
