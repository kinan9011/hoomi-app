# Phase 20: Analytics Screen — Research

**Researched:** 2026-05-16
**Domain:** Flutter charting with fl_chart 0.70.2 — analytics data layer, StateNotifier, Riverpod, Dio
**Confidence:** HIGH

---

<user_constraints>
## User Constraints (from CONTEXT.md)

### Locked Decisions

**Screen Layout**
- Single scrollable `ListView` with section cards — consistent with Dashboard
- Period filter is per-chart where applicable: only "Total value over time" card gets a period chips row (1M/3M/6M/1Y/All); other endpoints don't support time filtering
- Pull-to-refresh on the full screen (standard mobile pattern)
- Per-section empty state messages using `DashboardSection.empty` pattern — each section handles its own empty/error independently

**Chart Visual Style**
- Pie/donut charts (Category and Location): Donut style with total value shown as center label inside the hollow — `fl_chart PieChart` with `centerSpaceRadius` and `badgeWidget` or `centerWidget`
- Legend placement: Below each donut chart as a color-coded list of labels+values
- "Total value over time" chart: `LineChart` with gradient area fill below the line + period chips row (1M/3M/6M/1Y/All) inside the card header
- "Maintenance costs" chart: `BarChart` with columns per month — visually distinct from the line chart above

**Data Loading UX**
- Fetch all 7 API endpoints in parallel using `Future.wait` — matches CalendarRepository pattern, faster UX
- Per-section shimmer skeleton while loading — graceful degradation, faster sections appear first
- Per-section retry button appears on individual section failure — isolated error recovery
- Period selector: Chip row inside the "value over time" card (not SegmentedButton) — lightweight, common analytics pattern

**Lists within Analytics**
- Most expensive items: Top 10 shown by default, scrollable within the card
- Warranty expiring: Labeled "Expiring within 30 days" — specific and actionable
- Item rows are tappable — navigate to item detail screen (`context.push('/items/${item.id}')`)
- Lent items: Summary card showing count + "View all" button navigating to items list filtered by lending status

### Claude's Discretion
- Exact shimmer widget implementation (use existing shimmer pattern from dashboard if available, or simple `CircularProgressIndicator` fallback)
- Exact color palette for donut/bar chart segments (use theme colors, colorScheme variants)
- Card elevation and spacing between sections
- ARB localization key naming for new analytics-specific strings

### Deferred Ideas (OUT OF SCOPE)
- Export analytics as PDF/image
- Date range picker (custom range) for value over time
- Comparison mode (this month vs last month)
</user_constraints>

---

## Summary

Phase 20 replaces the `AnalyticsScreen` placeholder with a fully functional analytics screen. The implementation closely mirrors the Dashboard pattern: a `StateNotifier`-based controller holds `DashboardSection<T>` per section, an `AnalyticsRepository` fires 7 API calls via `Future.wait`, and `freezed`/`json_serializable` models map API responses.

The charting layer uses `fl_chart ^0.70.2` (already in pubspec, zero usage elsewhere in codebase — this phase introduces first usage). Three chart types are needed: `PieChart` (donut style) for category/location breakdowns, `LineChart` with gradient `BarAreaData` fill for value-over-time, and `BarChart` for monthly maintenance costs. The `shimmer ^3.0.0` package is declared in pubspec but has zero usage in the codebase — this phase should introduce shimmer skeletons as the per-section loading UX.

All 7 API endpoints are confirmed in the backend Go source with exact response shapes verified. The `purchase-price` endpoint uses `?start=YYYY-MM-DD&end=YYYY-MM-DD` query params — the period chip row drives computed start/end date strings. The `active-count` endpoint returns `{count: int, items: [...]}`.

**Primary recommendation:** Mirror DashboardController exactly — 7 `DashboardSection<T>` fields in `AnalyticsState`, parallel load via `Future.wait`, per-section reload methods. Use `shimmer` for per-section skeleton, `fl_chart` widgets inside `HoomiCard` wrappers.

---

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|-------------|----------------|-----------|
| API data fetching | Repository (`analytics_repository.dart`) | — | All HTTP via `_guard()` + Dio; no business logic |
| State management | Controller (`analytics_controller.dart`) | — | StateNotifier owns `AnalyticsState` with 7 `DashboardSection<T>` fields |
| Period selection state | Controller | UI (chip row) | Period drives `start`/`end` params passed to repository; UI dispatches chip tap |
| Chart rendering | UI widgets (`analytics/ui/widgets/`) | fl_chart | Pure display — receives typed data from controller |
| Data models | `analytics/models/analytics_models.dart` | shared with dashboard | freezed + json_serializable; `ItemSummary` may reuse existing model |
| Localization | ARB files + `lib/l10n/` | — | All user-facing strings in `app_en.arb` + `app_ar.arb` |
| Item detail navigation | UI (tappable rows) | GoRouter | `context.push('/items/${item.id}')` — no new routes |

---

## Standard Stack

### Core

| Library | Version | Purpose | Why Standard |
|---------|---------|---------|--------------|
| fl_chart | ^0.70.2 | PieChart, LineChart, BarChart | Already in pubspec; project decision [VERIFIED: pubspec.yaml] |
| flutter_riverpod | existing | StateNotifier, Provider | Project-wide state management [VERIFIED: codebase] |
| freezed / json_serializable | existing | Immutable models with fromJson | Used in dashboard_models.dart, all features [VERIFIED: codebase] |
| dio | existing | HTTP via dioProvider | _guard() pattern from DashboardRepository [VERIFIED: codebase] |
| shimmer | ^3.0.0 | Per-section skeleton loading | In pubspec, not yet used — introduce here [VERIFIED: pubspec.yaml] |
| go_router | existing | Item detail navigation | `context.push('/items/${item.id}')` [VERIFIED: codebase] |

### No New Dependencies

All required packages are already in `pubspec.yaml`. No `flutter pub add` needed.

---

## Architecture Patterns

### System Architecture Diagram

```
AnalyticsScreen (ConsumerStatefulWidget)
  │
  ├─ watches analyticsControllerProvider (StateNotifier<AnalyticsState>)
  │     │
  │     └─ AnalyticsController
  │           ├─ load() → Future.wait([7 parallel section loads])
  │           ├─ refresh() → isRefreshing flag + load()
  │           ├─ reloadSection(section) → per-section retry
  │           └─ setPeriod(AnalyticsPeriod) → update period + reload purchase-price
  │
  ├─ reads analyticsRepositoryProvider → AnalyticsRepository(dioProvider)
  │     │
  │     ├─ fetchTagStats()        → GET /api/v1/groups/statistics/tags
  │     ├─ fetchLocationStats()   → GET /api/v1/groups/statistics/locations
  │     ├─ fetchMostExpensive()   → GET /api/v1/groups/statistics/most-expensive?limit=10
  │     ├─ fetchWarrantyExpiring() → GET /api/v1/groups/statistics/warranty-expiring?days=30
  │     ├─ fetchActiveLending()   → GET /api/v1/lending/active-count
  │     ├─ fetchMaintenanceCosts() → GET /api/v1/groups/statistics/maintenance-costs?months=12
  │     └─ fetchPurchasePrice(start,end) → GET /api/v1/groups/statistics/purchase-price?start=&end=
  │
  └─ ListView (7 section cards)
        ├─ DonutChartCard (tags)         ← PieChart + legend
        ├─ DonutChartCard (locations)    ← PieChart + legend
        ├─ AnalyticsListCard (expensive) ← tappable ItemRow widgets
        ├─ AnalyticsListCard (warranty)  ← tappable ItemRow widgets
        ├─ LentItemsCard                 ← count + "View all" button
        ├─ BarChartCard (maintenance)    ← BarChart by month
        └─ LineChartCard (value over time) ← LineChart + period chips
```

### Recommended Project Structure

```
lib/features/analytics/
├── data/
│   ├── analytics_repository.dart       # _guard() + 7 fetch methods
│   └── analytics_controller.dart       # AnalyticsState, AnalyticsController, provider
├── models/
│   └── analytics_models.dart           # freezed: TagStat, LocationStat, ValueOverTime,
│                                       #   ValueOverTimeEntry, MaintenanceCostByPeriod,
│                                       #   AnalyticsItemSummary, ActiveLendingResponse
└── ui/
    ├── analytics_screen.dart           # replace placeholder — ConsumerStatefulWidget
    └── widgets/
        ├── analytics_donut_card.dart   # PieChart donut + legend
        ├── analytics_line_card.dart    # LineChart + period chip row
        ├── analytics_bar_card.dart     # BarChart monthly
        ├── analytics_list_card.dart    # Most expensive / warranty expiring lists
        ├── analytics_lent_card.dart    # Lent count + View all
        ├── analytics_item_row.dart     # tappable item row (reused by list cards)
        └── analytics_section_shell.dart # shared loading/error/empty shell wrapper

test/features/analytics/
├── analytics_controller_test.dart
└── analytics_screen_test.dart
```

### Pattern 1: AnalyticsState with DashboardSection<T>

Mirror `DashboardState` exactly. Reuse the existing `DashboardSection<T>` class from `lib/features/dashboard/data/dashboard_controller.dart` — do NOT copy it, import it.

```dart
// Source: lib/features/dashboard/data/dashboard_controller.dart (VERIFIED)
import '../../dashboard/data/dashboard_controller.dart'
    show DashboardSection, DashboardSectionStatus;

class AnalyticsState {
  const AnalyticsState({
    required this.tagStats,
    required this.locationStats,
    required this.mostExpensive,
    required this.warrantyExpiring,
    required this.activeLending,
    required this.maintenanceCosts,
    required this.valueOverTime,
    this.period = AnalyticsPeriod.oneYear,
    this.isRefreshing = false,
  });

  const AnalyticsState.initial()
    : tagStats = const DashboardSection<List<TagStat>>.initial(),
      locationStats = const DashboardSection<List<LocationStat>>.initial(),
      mostExpensive = const DashboardSection<List<AnalyticsItemSummary>>.initial(),
      warrantyExpiring = const DashboardSection<List<AnalyticsItemSummary>>.initial(),
      activeLending = const DashboardSection<ActiveLendingResponse>.initial(),
      maintenanceCosts = const DashboardSection<List<MaintenanceCostByPeriod>>.initial(),
      valueOverTime = const DashboardSection<ValueOverTime>.initial(),
      period = AnalyticsPeriod.oneYear,
      isRefreshing = false;

  final DashboardSection<List<TagStat>> tagStats;
  final DashboardSection<List<LocationStat>> locationStats;
  final DashboardSection<List<AnalyticsItemSummary>> mostExpensive;
  final DashboardSection<List<AnalyticsItemSummary>> warrantyExpiring;
  final DashboardSection<ActiveLendingResponse> activeLending;
  final DashboardSection<List<MaintenanceCostByPeriod>> maintenanceCosts;
  final DashboardSection<ValueOverTime> valueOverTime;
  final AnalyticsPeriod period;
  final bool isRefreshing;

  AnalyticsState copyWith({...}) { ... }
}

enum AnalyticsPeriod { oneMonth, threeMonths, sixMonths, oneYear, all }
```

### Pattern 2: Repository with _guard()

Copy `_guard()` verbatim from `DashboardRepository` — do not re-invent.

```dart
// Source: lib/features/dashboard/data/dashboard_repository.dart (VERIFIED)
class AnalyticsRepository {
  const AnalyticsRepository(this._dio);
  final Dio _dio;

  Future<List<TagStat>> fetchTagStats() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>('/api/v1/groups/statistics/tags'),
    );
    return (response.data ?? [])
        .whereType<Map<String, dynamic>>()
        .map(TagStat.fromJson)
        .toList();
  }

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

  // ... 5 more methods following same pattern

  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      final mapped = error.error;
      if (mapped is Exception) throw mapped;
      throw ApiErrorMapper.map(error);
    }
  }
}
```

### Pattern 3: PieChart Donut with Center Label

```dart
// Source: fl_chart 0.70.2 pub cache — PieChartData.centerSpaceRadius (VERIFIED)
PieChart(
  PieChartData(
    sections: sections,          // List<PieChartSectionData>
    centerSpaceRadius: 55,       // creates the donut hole
    centerSpaceColor: Colors.transparent,
    sectionsSpace: 2,
  ),
)
// Center label: Stack PieChart over a centered Column with total value text
// badgeWidget on PieChartSectionData is for per-section badges, NOT center label
// Use Stack + Positioned.fill + Center for the center total value widget
```

### Pattern 4: LineChart with Gradient Area Fill

```dart
// Source: fl_chart 0.70.2 pub cache — LineChartBarData.belowBarData (VERIFIED)
LineChart(
  LineChartData(
    lineBarsData: [
      LineChartBarData(
        spots: spots,            // List<FlSpot>
        color: theme.colorScheme.primary,
        belowBarData: BarAreaData(
          show: true,            // REQUIRED — default is false
          gradient: LinearGradient(
            colors: [
              theme.colorScheme.primary.withValues(alpha: 0.3),
              theme.colorScheme.primary.withValues(alpha: 0.0),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
      ),
    ],
    // titlesData, gridData, borderData as needed
  ),
)
```

### Pattern 5: BarChart Monthly Costs

```dart
// Source: fl_chart 0.70.2 pub cache — BarChartGroupData, BarChartRodData (VERIFIED)
BarChart(
  BarChartData(
    barGroups: costs.asMap().entries.map((e) {
      return BarChartGroupData(
        x: e.key,
        barRods: [
          BarChartRodData(
            toY: e.value.total,
            color: theme.colorScheme.secondary,
            width: 16,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
        ],
      );
    }).toList(),
    // titlesData for month labels on bottom axis
  ),
)
```

### Pattern 6: Period Chip Row → start/end Date Computation

```dart
// No library needed — pure Dart date math
extension on AnalyticsPeriod {
  (String start, String end) toDateRange() {
    final now = DateTime.now();
    final fmt = DateFormat('yyyy-MM-dd');
    final end = fmt.format(now);
    final start = switch (this) {
      AnalyticsPeriod.oneMonth   => fmt.format(now.subtract(const Duration(days: 30))),
      AnalyticsPeriod.threeMonths => fmt.format(DateTime(now.year, now.month - 3, now.day)),
      AnalyticsPeriod.sixMonths  => fmt.format(DateTime(now.year, now.month - 6, now.day)),
      AnalyticsPeriod.oneYear    => fmt.format(DateTime(now.year - 1, now.month, now.day)),
      AnalyticsPeriod.all        => '2000-01-01',
    };
    return (start, end);
  }
}
```

### Pattern 7: Shimmer Skeleton (first use in codebase)

```dart
// Source: shimmer ^3.0.0 declared in pubspec.yaml (VERIFIED); zero existing usage
import 'package:shimmer/shimmer.dart';

// Per-section skeleton: wrap placeholder box in Shimmer.fromColors
Shimmer.fromColors(
  baseColor: Colors.grey.shade300,
  highlightColor: Colors.grey.shade100,
  child: Container(
    height: 200,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
    ),
  ),
)
```

### Pattern 8: Section Shell (loading / error / empty / content)

Each section card delegates loading/error/empty rendering to a shared `AnalyticsSectionShell` widget that accepts `DashboardSection<T>` status and builder callbacks — avoids duplicating if/else across 7 cards.

```dart
// Pattern inspired by DashboardController section status handling (VERIFIED codebase)
class AnalyticsSectionShell<T> extends StatelessWidget {
  const AnalyticsSectionShell({
    required this.title,
    required this.section,
    required this.builder,
    required this.onRetry,
    super.key,
  });

  final String title;
  final DashboardSection<T> section;
  final Widget Function(T data) builder;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return HoomiCard(
      child: Column(children: [
        _SectionHeader(title: title),
        switch (section.status) {
          DashboardSectionStatus.initial ||
          DashboardSectionStatus.loading   => _ShimmerPlaceholder(),
          DashboardSectionStatus.failure   => _SectionError(onRetry: onRetry),
          DashboardSectionStatus.empty     => _SectionEmpty(),
          DashboardSectionStatus.loaded    => builder(section.data as T),
        },
      ]),
    );
  }
}
```

### Anti-Patterns to Avoid

- **Calling `DashboardSection` constructor from analytics folder:** Import it, don't copy it — single source of truth.
- **`centerWidget` on `PieChartData`:** This property does not exist in fl_chart 0.70.2. Use `Stack` + `Positioned.fill` + `Center` to overlay the center label. [VERIFIED: pub cache source]
- **`BarAreaData(show: false)` default:** The gradient fill will not appear unless `show: true` is set explicitly. Default is `false`. [VERIFIED: pub cache source]
- **Hardcoding period date math with `Duration(days: 365)`:** Use `DateTime(now.year - 1, ...)` to handle leap years correctly.
- **Fetching purchase-price on every period chip tap without debounce:** Period changes should set state first (chip highlights immediately), then trigger one async reload of just the valueOverTime section.
- **`fl_chart` rebuilding on every frame:** Wrap chart data construction outside `build()` or use `const` where possible — chart data objects are expensive.

---

## Verified API Response Shapes

All shapes confirmed from Go source at `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/`. [VERIFIED: backend source]

### `GET /api/v1/groups/statistics/tags`
Returns: `[]TotalsByOrganizer`
```json
[{ "id": "uuid", "name": "string", "total": 0.0 }]
```

### `GET /api/v1/groups/statistics/locations`
Returns: `[]TotalsByOrganizer` (same shape as tags)

### `GET /api/v1/groups/statistics/most-expensive?limit=10`
Returns: `[]ItemSummary`
Key fields used: `id`, `name`, `purchasePrice`, `thumbnailId`, `location.name`

### `GET /api/v1/groups/statistics/warranty-expiring?days=30`
Returns: `[]ItemSummary`
Key fields used: `id`, `name`, `warrantyExpires`, `location.name`

### `GET /api/v1/lending/active-count`
Returns:
```json
{ "count": 5, "items": [{ "id": "uuid", "itemId": "uuid", "borrowerName": "string", "lentDate": "...", ... }] }
```

### `GET /api/v1/groups/statistics/maintenance-costs?months=12`
Returns: `[]MaintenanceCostByPeriod`
```json
[{ "period": "2026-04", "total": 150.0 }]
```

### `GET /api/v1/groups/statistics/purchase-price?start=YYYY-MM-DD&end=YYYY-MM-DD`
Returns: `ValueOverTime`
```json
{
  "valueAtStart": 0.0,
  "valueAtEnd": 5000.0,
  "start": "2026-01-01T00:00:00Z",
  "end": "2026-05-16T00:00:00Z",
  "entries": [{ "date": "2026-01-15T00:00:00Z", "value": 100.0, "name": "string" }]
}
```
Note: `name` field on each entry is present but not meaningful for line chart — use `date` and `value` only.

---

## Freezed Models Needed

```dart
// analytics_models.dart — all new, in lib/features/analytics/models/

// Mirrors TotalsByOrganizer (used for both tags and locations)
@freezed class TagStat with _$TagStat {
  const factory TagStat({ required String id, required String name, required double total }) = _TagStat;
  factory TagStat.fromJson(Map<String,dynamic> j) => _$TagStatFromJson(j);
}

@freezed class LocationStat with _$LocationStat { ... } // same fields as TagStat

@freezed class ValueOverTimeEntry with _$ValueOverTimeEntry {
  const factory ValueOverTimeEntry({ required DateTime date, required double value, required String name }) = _ValueOverTimeEntry;
  factory ValueOverTimeEntry.fromJson(Map<String,dynamic> j) => _$ValueOverTimeEntryFromJson(j);
}

@freezed class ValueOverTime with _$ValueOverTime {
  const factory ValueOverTime({
    @JsonKey(name: 'valueAtStart') required double priceAtStart,
    @JsonKey(name: 'valueAtEnd') required double priceAtEnd,
    required DateTime start,
    required DateTime end,
    required List<ValueOverTimeEntry> entries,
  }) = _ValueOverTime;
  factory ValueOverTime.fromJson(Map<String,dynamic> j) => _$ValueOverTimeFromJson(j);
}

@freezed class MaintenanceCostByPeriod with _$MaintenanceCostByPeriod {
  const factory MaintenanceCostByPeriod({ required String period, required double total }) = _MaintenanceCostByPeriod;
  factory MaintenanceCostByPeriod.fromJson(Map<String,dynamic> j) => _$MaintenanceCostByPeriodFromJson(j);
}

// Minimal ItemSummary for analytics lists (purchasePrice, warrantyExpires, location.name)
// Consider reusing existing ItemSummary from items/models/item_models.dart if already freezed
// Check: grep "class ItemSummary" lib/features/items/models/item_models.dart

@freezed class ActiveLendingResponse with _$ActiveLendingResponse {
  const factory ActiveLendingResponse({ required int count, required List<LendingSummary> items }) = _ActiveLendingResponse;
  factory ActiveLendingResponse.fromJson(Map<String,dynamic> j) => _$ActiveLendingResponseFromJson(j);
}

@freezed class LendingSummary with _$LendingSummary {
  const factory LendingSummary({
    required String id,
    required String itemId,
    required String borrowerName,
    required DateTime lentDate,
    DateTime? expectedReturnDate,
    String? notes,
  }) = _LendingSummary;
  factory LendingSummary.fromJson(Map<String,dynamic> j) => _$LendingSummaryFromJson(j);
}
```

**Action:** Before creating `AnalyticsItemSummary`, check if `ItemSummary` from `lib/features/items/models/item_models.dart` is already a freezed model with `fromJson` — if yes, import and reuse it for the most-expensive and warranty-expiring lists.

---

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| Per-section state | Custom status enum | `DashboardSection<T>` (import from dashboard) | Already handles loading/loaded/empty/failure + previousData |
| Donut center label | Custom canvas painter | Stack + Center over PieChart | fl_chart has no native centerWidget — Stack is idiomatic |
| HTTP error mapping | Custom try/catch | `_guard()` from DashboardRepository | Handles DioException → typed AppException |
| Shimmer loading | Animated opacity widget | `shimmer ^3.0.0` package | Already in pubspec; proper shimmer effect |
| Period→date conversion | Date lookup table | Dart `DateTime` arithmetic | Simple, no dependency |

---

## Common Pitfalls

### Pitfall 1: `BarAreaData(show: false)` default silently hides gradient

**What goes wrong:** LineChart renders with no area fill despite configuring `gradient`.
**Why it happens:** `BarAreaData.show` defaults to `false`. [VERIFIED: fl_chart 0.70.2 source]
**How to avoid:** Always pass `BarAreaData(show: true, gradient: ...)`.
**Warning signs:** Line renders but no gradient area below it.

### Pitfall 2: PieChart infinite `centerSpaceRadius`

**What goes wrong:** Donut hole disappears (pie renders as full circle).
**Why it happens:** `PieChartData.centerSpaceRadius` defaults to `double.infinity`, meaning the chart auto-sizes. Must set an explicit pixel value (e.g., `55`).
**How to avoid:** Always set `centerSpaceRadius: 55` explicitly.

### Pitfall 3: `Future.wait` swallows individual section errors

**What goes wrong:** One failing API call causes `Future.wait` to throw, leaving all sections in failure state.
**Why it happens:** `Future.wait` by default re-throws the first error.
**How to avoid:** Use `_loadSection()` helpers that internally catch and set `DashboardSection.failure` — same as `DashboardController._loadStats()`, `_loadRecentItems()`, etc. Do NOT put all 7 fetches in a single `Future.wait` that throws; instead call `Future.wait([_loadTags(), _loadLocations(), ...])` where each helper is `async` and catches internally.

### Pitfall 4: Missing `build_runner` step after adding freezed models

**What goes wrong:** `analytics_models.dart` imports `analytics_models.freezed.dart` which doesn't exist yet; `flutter analyze` fails.
**How to avoid:** Plan must include `dart run build_runner build --delete-conflicting-outputs` as a step after model creation.

### Pitfall 5: `ValueOverTime.entries` empty array for "all" period

**What goes wrong:** Line chart renders with no data points; FlSpot list is empty; fl_chart shows blank chart.
**Why it happens:** If the group has no purchase history, `entries` is `[]`.
**How to avoid:** Check `entries.isEmpty` and show `DashboardSection.empty` instead of `loaded`.

### Pitfall 6: `warrantyExpires` is a Go `types.Date` (date-only, no time)

**What goes wrong:** `DateTime.parse` fails or gives wrong value for warranty expiry field.
**Why it happens:** Go `types.Date` serializes as `"YYYY-MM-DD"` (no time component) in JSON.
**How to avoid:** Use `@JsonKey(fromJson: _dateFromJson)` with a custom parser that handles `"YYYY-MM-DD"` strings — same pattern as `_nullableDateTimeFromJson` in `dashboard_models.dart`.

### Pitfall 7: Shimmer renders white-on-white in dark theme

**What goes wrong:** Shimmer effect invisible in dark mode.
**Why it happens:** `baseColor: Colors.grey.shade300` and `highlightColor: Colors.grey.shade100` are light-mode-only.
**How to avoid:** Use `Theme.of(context).brightness` to select appropriate shimmer colors.

---

## Existing Shimmer Status

`shimmer ^3.0.0` is declared in `pubspec.yaml` [VERIFIED] but has **zero imports** in any `.dart` file in the codebase [VERIFIED: grep found nothing]. The `LoadingView` core widget uses `CircularProgressIndicator`. The CONTEXT.md decision says use shimmer (or fallback to CircularProgressIndicator). This phase introduces the first shimmer usage.

The decision for per-section shimmer vs. per-section CircularProgressIndicator is marked as Claude's Discretion. Shimmer is preferred as it is more polished and the package is already declared.

---

## Validation Architecture

### Test Framework

| Property | Value |
|----------|-------|
| Framework | flutter_test + mocktail (existing across all features) |
| Config file | none (standard Flutter test runner) |
| Quick run command | `flutter test test/features/analytics/ --no-pub` |
| Full suite command | `flutter test --no-pub` |

### Phase Requirements → Test Map

| Req ID | Behavior | Test Type | Automated Command | File Exists? |
|--------|----------|-----------|-------------------|-------------|
| ANLT-01 | Controller initial state is 7 sections all `initial` | unit | `flutter test test/features/analytics/analytics_controller_test.dart -x` | ❌ Wave 0 |
| ANLT-02 | `load()` calls all 7 repository methods | unit | same | ❌ Wave 0 |
| ANLT-03 | Per-section failure leaves other sections loaded | unit | same | ❌ Wave 0 |
| ANLT-04 | Period change triggers only `valueOverTime` reload | unit | same | ❌ Wave 0 |
| ANLT-05 | `refresh()` sets `isRefreshing: true` then `false` | unit | same | ❌ Wave 0 |
| ANLT-06 | AnalyticsScreen renders 7 section titles | widget | `flutter test test/features/analytics/analytics_screen_test.dart -x` | ❌ Wave 0 |
| ANLT-07 | AnalyticsScreen shows retry button on section failure | widget | same | ❌ Wave 0 |
| ANLT-08 | Period chip tap updates selected period chip | widget | same | ❌ Wave 0 |

### Sampling Rate

- **Per task commit:** `flutter test test/features/analytics/ --no-pub`
- **Per wave merge:** `flutter test --no-pub && flutter analyze --no-fatal-infos`
- **Phase gate:** Full suite green + `dart run build_runner build --delete-conflicting-outputs` clean before `/gsd-verify-work`

### Wave 0 Gaps

- [ ] `test/features/analytics/analytics_controller_test.dart` — covers ANLT-01 through ANLT-05
- [ ] `test/features/analytics/analytics_screen_test.dart` — covers ANLT-06 through ANLT-08
- [ ] No framework install needed — flutter_test and mocktail already available

---

## Environment Availability

Step 2.6: SKIPPED (no new external dependencies — all tooling and packages already present)

---

## Security Domain

### Applicable ASVS Categories

| ASVS Category | Applies | Standard Control |
|---------------|---------|-----------------|
| V2 Authentication | no | All endpoints are auth-guarded at the Dio interceptor layer (existing) |
| V3 Session Management | no | Session handled by existing auth interceptor |
| V4 Access Control | no | Backend enforces group-scoped access (GID from session) |
| V5 Input Validation | yes | Period dates computed from enum — no user-entered strings sent raw to API |
| V6 Cryptography | no | No crypto operations in analytics |

### Known Threat Patterns

| Pattern | STRIDE | Standard Mitigation |
|---------|--------|---------------------|
| Date param injection | Tampering | Period dates computed from `AnalyticsPeriod` enum via Dart `DateTime` — no raw user input |
| Data leakage via analytics | Info Disclosure | All endpoints scoped to authenticated group — existing `Bearer` middleware |

---

## Assumptions Log

| # | Claim | Section | Risk if Wrong |
|---|-------|---------|---------------|
| A1 | `ItemSummary` in `lib/features/items/models/item_models.dart` is already a freezed model with `fromJson` | Freezed Models Needed | If not freezed/fromJson, need a new `AnalyticsItemSummary` model |
| A2 | `warrantyExpires` serializes as `"YYYY-MM-DD"` string from backend | Common Pitfalls #6 | If it serializes differently, custom `@JsonKey` parser needs adjustment |

**If A1 wrong:** Create `AnalyticsItemSummary` with `id`, `name`, `purchasePrice`, `warrantyExpires`, and `location` fields.

---

## Open Questions (RESOLVED)

1. **Does existing `ItemSummary` from items feature have `fromJson`?**
   - What we know: Backend returns `[]repo.ItemSummary` for most-expensive and warranty-expiring
   - What's unclear: Whether the Flutter-side `ItemSummary` (if it exists) maps these fields
   - Recommendation: Check `lib/features/items/models/item_models.dart` at plan time; reuse or create
   - **RESOLVED:** Yes — `ItemSummary` model in `lib/features/items/models/item_models.dart` has `fromJson` factory (confirmed by plan 02 action importing it)

2. **Currency formatting for total values in donut center label?**
   - What we know: Dashboard uses `num totalItemPrice` — no currency symbol in model
   - What's unclear: Whether group currency is available to format values (e.g., "$5,000" vs "5000")
   - Recommendation: Use `NumberFormat.currency(locale: ...).format(value)` with system locale; defer group-level currency to Phase 23
   - **RESOLVED:** Use `NumberFormat.compact()` from the `intl` package for donut center values (already in pubspec; plan 04 uses it)

---

## Sources

### Primary (HIGH confidence)
- `lib/features/dashboard/data/dashboard_repository.dart` — `_guard()` pattern, DashboardRepository structure [VERIFIED: Read tool]
- `lib/features/dashboard/data/dashboard_controller.dart` — `DashboardSection<T>`, `DashboardState`, `DashboardController`, `Future.wait` with internal catch pattern [VERIFIED: Read tool]
- `lib/features/dashboard/models/dashboard_models.dart` — freezed model conventions, `_nullableDateTimeFromJson` [VERIFIED: Read tool]
- `lib/features/calendar/data/calendar_repository.dart` — `Future.wait` parallel fetch pattern [VERIFIED: Read tool]
- `backend/app/api/handlers/v1/v1_ctrl_statistics.go` — all 6 statistics endpoints, query params, return types [VERIFIED: Read tool]
- `backend/app/api/handlers/v1/v1_ctrl_lending.go` — `active-count` endpoint, `activeLendingResponse` struct [VERIFIED: Read tool]
- `backend/internal/data/repo/repo_group.go` — `TotalsByOrganizer`, `ValueOverTime`, `ValueOverTimeEntry`, `MaintenanceCostByPeriod` struct definitions [VERIFIED: Read tool]
- `backend/internal/data/repo/repo_items.go` — `ItemSummary` struct with all fields [VERIFIED: Read tool]
- `backend/internal/data/repo/repo_lending.go` — `LendingRecordOut` struct [VERIFIED: Read tool]
- `~/.pub-cache/hosted/pub.dev/fl_chart-0.70.2/lib/src/chart/pie_chart/pie_chart_data.dart` — `PieChartData`, `centerSpaceRadius`, `sectionsSpace`, `PieChartSectionData` [VERIFIED: Read tool]
- `~/.pub-cache/hosted/pub.dev/fl_chart-0.70.2/lib/src/chart/line_chart/line_chart_data.dart` — `LineChartBarData`, `BarAreaData`, `show` default, gradient support [VERIFIED: Read tool]
- `~/.pub-cache/hosted/pub.dev/fl_chart-0.70.2/lib/src/chart/bar_chart/bar_chart_data.dart` — `BarChartGroupData`, `BarChartRodData` [VERIFIED: Read tool]
- `pubspec.yaml` — `fl_chart: ^0.70.2`, `shimmer: ^3.0.0` [VERIFIED: grep]

### Secondary (MEDIUM confidence)
- `test/features/calendar/calendar_controller_test.dart` — mocktail mock pattern, controller test structure [VERIFIED: Read tool; used as template for analytics tests]
- `lib/core/widgets/loading_view.dart` — existing loading widget (CircularProgressIndicator-based) [VERIFIED: Read tool]
- `lib/l10n/app_en.arb` — existing `analytics` key present; placeholder keys to be removed [VERIFIED: grep]

---

## Metadata

**Confidence breakdown:**
- API response shapes: HIGH — verified directly from Go backend source
- fl_chart 0.70.2 API: HIGH — verified from installed pub cache source
- Architecture/controller pattern: HIGH — verified from existing DashboardController
- Shimmer package availability: HIGH — verified in pubspec; zero existing usage confirmed
- Test infrastructure: HIGH — verified from calendar controller test template

**Research date:** 2026-05-16
**Valid until:** 2026-06-16 (stable stack; fl_chart API stable within 0.70.x)
