# Phase 64: Subscription Tracker Models & Data - Pattern Map

**Mapped:** 2026-05-22
**Files analyzed:** 10 (7 new, 3 modified)
**Analogs found:** 10 / 10

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/core/api/subscription_tracker_api_paths.dart` | config | request-response | `lib/core/api/printing_api_paths.dart` | exact |
| `lib/features/subscription_tracker/models/subscription_tracker_models.dart` | model | CRUD | `lib/features/printing/models/printing_models.dart` | exact |
| `lib/features/subscription_tracker/data/subscription_tracker_repository.dart` | service | CRUD | `lib/features/printing/data/printing_repository.dart` | exact |
| `lib/features/subscription_tracker/data/subscription_tracker_list_controller.dart` | controller | CRUD | `lib/features/printing/data/printing_spools_controller.dart` | exact |
| `lib/features/subscription_tracker/data/subscription_tracker_detail_controller.dart` | controller | request-response | `lib/features/printing/data/printing_spool_detail_controller.dart` | exact |
| `lib/features/subscription_tracker/data/subscription_tracker_stats_provider.dart` | provider | request-response | `lib/features/printing/data/printing_stats_provider.dart` | exact |
| `lib/core/routing/app_router.dart` | route | request-response | same file (3D printing section) | exact |
| `lib/core/routing/navigation_destinations.dart` | config | N/A | same file (line 154-162) | exact |
| `lib/l10n/app_en.arb` | config | N/A | same file (existing keys) | exact |
| `lib/l10n/app_ar.arb` | config | N/A | same file (existing keys) | exact |

## Pattern Assignments

### `lib/core/api/subscription_tracker_api_paths.dart` (config, request-response)

**Analog:** `lib/core/api/printing_api_paths.dart`

**Full file pattern** (lines 1-58):
```dart
// Subscription Tracker module REST API path constants.

// ignore_for_file: prefer_single_quotes

abstract final class SubscriptionTrackerApiPaths {
  // --- Collection ---

  /// List / create subscriptions.
  static const String subscriptions = '/api/v1/subscriptions';

  /// Distinct categories for the group.
  static const String categories = '/api/v1/subscriptions/categories';

  /// Aggregated stats.
  static const String stats = '/api/v1/subscriptions/stats';

  /// Next 7 days renewals.
  static const String upcoming = '/api/v1/subscriptions/upcoming';

  /// Last 12 months spend reconstruction.
  static const String monthlyHistory = '/api/v1/subscriptions/monthly-history';

  /// GET / PUT / DELETE a single subscription.
  static String subscription(String id) => '/api/v1/subscriptions/$id';

  /// POST cancel (soft cancel).
  static String cancel(String id) => '/api/v1/subscriptions/$id/cancel';

  /// POST reactivate.
  static String reactivate(String id) => '/api/v1/subscriptions/$id/reactivate';

  /// POST pause.
  static String pause(String id) => '/api/v1/subscriptions/$id/pause';

  /// POST resume.
  static String resume(String id) => '/api/v1/subscriptions/$id/resume';
}
```

Key convention: `abstract final class`, doc comments above each member, `static const String` for collection endpoints, `static String fn(String id)` for parameterized endpoints.

---

### `lib/features/subscription_tracker/models/subscription_tracker_models.dart` (model, CRUD)

**Analog:** `lib/features/printing/models/printing_models.dart` + `lib/features/food/models/food_models.dart`

**File header pattern** (printing_models.dart lines 1-6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'subscription_tracker_models.freezed.dart';
part 'subscription_tracker_models.g.dart';
```

**Freezed model with nullable DateTime** (food_models.dart lines 203-248):
```dart
@freezed
class FoodItemOut with _$FoodItemOut {
  const factory FoodItemOut({
    required String id,
    required String name,
    @JsonKey(fromJson: _nullableDateTimeFromJson, toJson: _nullableDateTimeToJson)
    DateTime? createdAt,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num quantity,
    // ...
  }) = _FoodItemOut;

  factory FoodItemOut.fromJson(Map<String, dynamic> json) =>
      _$FoodItemOutFromJson(json);
}
```

**Stats DTO pattern** (printing_models.dart lines 325-340):
```dart
@freezed
class PrintingStats with _$PrintingStats {
  const factory PrintingStats({
    @Default(0) int totalJobs,
    @Default(0) int completedJobs,
    @JsonKey(fromJson: _doubleFromJson, toJson: _doubleToJson)
    @Default(0)
    double totalWeight,
  }) = _PrintingStats;

  factory PrintingStats.fromJson(Map<String, dynamic> json) =>
      _$PrintingStatsFromJson(json);
}
```

**Nested list DTO pattern** (printing_models.dart lines 422-432):
```dart
@freezed
class BreakdownResponse with _$BreakdownResponse {
  @JsonSerializable(explicitToJson: true)
  const factory BreakdownResponse({
    @Default(<MaterialBreakdown>[]) List<MaterialBreakdown> byMaterial,
    @Default(<QuarterlySpend>[]) List<QuarterlySpend> spendByQuarter,
  }) = _BreakdownResponse;

  factory BreakdownResponse.fromJson(Map<String, dynamic> json) =>
      _$BreakdownResponseFromJson(json);
}
```

**Serialization helpers** (food_models.dart lines 449-499 -- identical in printing_models.dart):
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

num? _nullableNumFromJson(Object? value) {
  if (value == null) return null;
  if (value is num) return value;
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return null;
    return num.tryParse(trimmed);
  }
  return null;
}

Object? _nullableNumToJson(num? value) => value;

num _numFromJson(Object? value) => _nullableNumFromJson(value) ?? 0;
Object _numToJson(num value) => value;
```

**double helpers** (printing_models.dart lines 453-467 -- same file, used for amounts):
```dart
double _doubleFromJson(Object? value) {
  if (value == null) return 0;
  if (value is num) return value.toDouble();
  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 0;
    return double.tryParse(trimmed) ?? 0;
  }
  return 0;
}

Object _doubleToJson(double value) => value;
```

---

### `lib/features/subscription_tracker/data/subscription_tracker_repository.dart` (service, CRUD)

**Analog:** `lib/features/printing/data/printing_repository.dart`

**Imports + provider pattern** (lines 1-14):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../../../core/api/printing_api_paths.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';

final printingRepositoryProvider = Provider<PrintingRepository>((ref) {
  return PrintingRepository(ref.read(dioProvider));
});
```

**Class constructor** (lines 16-19):
```dart
class PrintingRepository {
  const PrintingRepository(this._dio);

  final Dio _dio;
```

**Single-object fetch** (lines 106-111):
```dart
  Future<SpoolOut> fetchSpool(String id) async {
    final response = await _guard(
      () => _dio.get<Map<String, dynamic>>(PrintingApiPaths.spool(id)),
    );
    return SpoolOut.fromJson(response.data ?? const {});
  }
```

**List fetch** (lines 23-32):
```dart
  Future<List<FilamentOut>> fetchFilaments() async {
    final response = await _guard(
      () => _dio.get<List<dynamic>>(PrintingApiPaths.filaments),
    );
    final data = response.data ?? const <dynamic>[];
    return data
        .whereType<Map<String, dynamic>>()
        .map(FilamentOut.fromJson)
        .toList(growable: false);
  }
```

**POST action (no body returned)** -- for cancel/reactivate/pause/resume, adapt from food_repository.dart consume pattern (lines 64-72):
```dart
  Future<FoodItemOut> consumeFoodItem(String id, ConsumeRequest request) async {
    final response = await _guard(
      () => _dio.post<Map<String, dynamic>>(
        PantryApiPaths.foodItemConsume(id),
        data: request.toJson(),
      ),
    );
    return FoodItemOut.fromJson(response.data ?? const {});
  }
```

**Guard method** (lines 237-248):
```dart
  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(
        error,
        error.stackTrace,
        '[PrintingRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
```

---

### `lib/features/subscription_tracker/data/subscription_tracker_list_controller.dart` (controller, CRUD)

**Analog:** `lib/features/printing/data/printing_spools_controller.dart`

**Imports** (lines 1-7):
```dart
import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
```

**Status enum** (lines 11):
```dart
enum PrintingSpoolsStatus { initial, loading, loaded, empty, failure }
```

**State class with filter fields** (lines 15-65):
```dart
class PrintingSpoolsState {
  const PrintingSpoolsState({
    required this.status,
    required this.allSpools,
    required this.filteredSpools,
    required this.searchQuery,
    this.archivedFilter,
    this.error,
    required this.isRefreshing,
  });

  const PrintingSpoolsState.initial()
    : status = PrintingSpoolsStatus.initial,
      allSpools = const <SpoolOut>[],
      filteredSpools = const <SpoolOut>[],
      searchQuery = '',
      archivedFilter = null,
      error = null,
      isRefreshing = false;

  // ... fields ...

  PrintingSpoolsState copyWith({ /* ... */ }) { /* ... */ }
}
```

**Provider** (lines 69-74):
```dart
final printingSpoolsControllerProvider =
    StateNotifierProvider<PrintingSpoolsController, PrintingSpoolsState>((ref) {
      return PrintingSpoolsController(
        repository: ref.read(printingRepositoryProvider),
      )..load();
    });
```

**Controller with search debounce + client-side filtering** (lines 78-195):
```dart
class PrintingSpoolsController extends StateNotifier<PrintingSpoolsState> {
  PrintingSpoolsController({required PrintingRepository repository})
    : _repository = repository,
      super(const PrintingSpoolsState.initial());

  final PrintingRepository _repository;
  Timer? _searchDebounce;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> load() async { /* ... */ }
  Future<void> refresh() async { /* ... */ }
  void setSearchQuery(String query) { /* debounced, calls _applyFilters */ }
  Future<void> setArchivedFilter(bool? archived) async { /* ... */ }
  Future<SpoolOut> createSpool(SpoolCreate request) async { /* ... */ }
  void _applyFilters() { /* client-side search on allSpools */ }
}
```

**Key difference for subscription tracker:** List controller will use server-side filtering (category/status) via query params (like food_controller.dart `applyFilters` pattern), plus client-side search debounce (like printing_spools_controller.dart `setSearchQuery`).

**Food controller applyFilters pattern** (food_controller.dart lines 174-193):
```dart
  Future<void> applyFilters({
    String? categoryId,
    String? locationId,
    bool? expired,
    bool? expiringSoon,
    bool? lowStock,
    int? limit,
  }) {
    return _applyQuery(
      state.query.copyWith(
        categoryId: categoryId ?? state.query.categoryId,
        // ...
        offset: 0,
      ),
    );
  }
```

**Food controller createItem mutation** (food_controller.dart lines 199-209):
```dart
  Future<void> createItem(FoodItemCreate request) async {
    if (state.createStatus == FoodMutationStatus.submitting) return;
    state = state.copyWith(createStatus: FoodMutationStatus.submitting, clearCreateError: true);
    try {
      await _repository.createFoodItem(request);
      state = state.copyWith(createStatus: FoodMutationStatus.success);
    } catch (error) {
      printError(error, null, '[FoodController] createItem failed');
      state = state.copyWith(createStatus: FoodMutationStatus.failure, createError: error);
    }
  }
```

---

### `lib/features/subscription_tracker/data/subscription_tracker_detail_controller.dart` (controller, request-response)

**Analog:** `lib/features/printing/data/printing_spool_detail_controller.dart`

**Imports** (lines 1-6):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../../core/logging/logs.dart';
import '../models/printing_models.dart';
import 'printing_repository.dart';
```

**Enums** (lines 10-12):
```dart
enum PrintingSpoolDetailStatus { initial, loading, loaded, notFound, failure }
enum PrintingMutationStatus { idle, submitting, success, failure }
```

**Family provider** (lines 62-70):
```dart
final printingSpoolDetailControllerProvider = StateNotifierProvider.family<
    PrintingSpoolDetailController,
    PrintingSpoolDetailState,
    String>((ref, spoolId) {
  return PrintingSpoolDetailController(
    spoolId: spoolId,
    repository: ref.read(printingRepositoryProvider),
  )..load();
});
```

**Load with NotFoundException handling** (lines 86-127):
```dart
  Future<void> load() async {
    state = state.copyWith(
      status: state.spool == null
          ? PrintingSpoolDetailStatus.loading
          : state.status,
      clearError: true,
    );
    try {
      // ... fetch ...
      state = state.copyWith(
        status: PrintingSpoolDetailStatus.loaded,
        // ...
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolDetailController] load failed');
      if (error is NotFoundException) {
        state = state.copyWith(
          status: PrintingSpoolDetailStatus.notFound,
          error: error,
        );
        return;
      }
      state = state.copyWith(
        status: state.spool == null
            ? PrintingSpoolDetailStatus.failure
            : state.status,
        error: error,
      );
    }
  }
```

**Mutation method pattern** (lines 133-160, adjustWeight):
```dart
  Future<void> adjustWeight(WeightAdjustment request) async {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.submitting,
      clearError: true,
    );
    try {
      final updated = await _repository.adjustSpoolWeight(state.spoolId, request);
      if (!mounted) return;
      state = state.copyWith(
        spool: updated,
        mutationStatus: PrintingMutationStatus.success,
      );
    } catch (error) {
      if (!mounted) return;
      printError(error, null, '[PrintingSpoolDetailController] adjustWeight failed');
      state = state.copyWith(
        mutationStatus: PrintingMutationStatus.failure,
        error: error,
      );
    }
  }
```

**clearMutationFeedback** (lines 272-277):
```dart
  void clearMutationFeedback() {
    state = state.copyWith(
      mutationStatus: PrintingMutationStatus.idle,
      clearError: true,
    );
  }
```

For subscription tracker, lifecycle actions (cancel/reactivate/pause/resume) follow this same mutation pattern. Each calls repository then updates state with mutated detail.

---

### `lib/features/subscription_tracker/data/subscription_tracker_stats_provider.dart` (provider, request-response)

**Analog:** `lib/features/printing/data/printing_stats_provider.dart`

**Full file pattern** (lines 1-10):
```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/printing_models.dart';
import 'printing_repository.dart';

/// Fetches printing stats from the Printing API.
/// autoDispose prevents stale data when the dashboard is not visible.
final printingStatsProvider = FutureProvider.autoDispose<PrintingStats>((ref) {
  return ref.watch(printingRepositoryProvider).fetchStats();
});
```

For subscription tracker, D-07 specifies 4 separate FutureProvider.autoDispose providers:
- `subscriptionTrackerStatsProvider` -> `fetchStats()`
- `subscriptionTrackerUpcomingProvider` -> `fetchUpcoming()`
- `subscriptionTrackerMonthlyHistoryProvider` -> `fetchMonthlyHistory()`
- `subscriptionTrackerCategoriesProvider` -> `fetchCategories()`

---

### `lib/core/routing/app_router.dart` (route, MODIFY)

**Analog:** 3D printing route block in same file (lines 438-464)

**Premium gate + nested routes pattern**:
```dart
              GoRoute(
                path: AppRoutes.threeDPrinting,
                redirect: (context, state) {
                  final container = ProviderScope.containerOf(context, listen: false);
                  final tier = container.read(subscriptionStatusNotifierProvider).valueOrNull?.tier;
                  if (tier != null && !tier.hasAccess(SubscriptionTier.premium)) {
                    return AppRoutes.subscriptions;
                  }
                  return null;
                },
                builder: (context, state) => const PrintingDashboardScreen(),
                routes: [
                  GoRoute(
                    path: 'create',
                    builder: (c, s) => const PrintingSpoolCreateScreen(),
                  ),
                  GoRoute(
                    path: 'materials',
                    builder: (c, s) => const PrintingMaterialsScreen(),
                  ),
                  GoRoute(
                    path: ':id',
                    builder: (c, s) => PrintingSpoolDetailScreen(
                        spoolId: s.pathParameters['id']!),
                  ),
                ],
              ),
```

**AppRoutes constants pattern** (lines 788-791):
```dart
  static const threeDPrinting = '/3d-printing';
  static const threeDPrintingCreate = '/3d-printing/create';
  static const threeDPrintingMaterials = '/3d-printing/materials';
  static String threeDPrintingDetail(String id) => '/3d-printing/$id';
```

For subscription tracker, add:
```dart
  static const subscriptionTracker = '/subscription-tracker';
  static String subscriptionTrackerDetail(String id) => '/subscription-tracker/$id';
```

---

### `lib/core/routing/navigation_destinations.dart` (config, MODIFY)

**Analog:** Same file, lines 154-162

**Current entry to modify:**
```dart
  HoomiNavigationDestination(
    id: 'subscriptions',
    route: '/subscriptions',
    icon: Icons.receipt_long_outlined,
    section: HoomiDestinationSection.allModules,
    labelBuilder: _subscriptionsModuleLabel,
    placeholderTitleBuilder: _modulePlaceholderTitle,
    placeholderBodyBuilder: _modulePlaceholderBody,
  ),
```

**Target (per D-04):** Change `id` to `'subscriptionTracker'`, `route` to `'/subscription-tracker'`, add `requiresPremium: true`, update `labelBuilder` to `_subscriptionTrackerModuleLabel`.

---

## Shared Patterns

### Error Handling / Guard
**Source:** `lib/features/printing/data/printing_repository.dart` lines 237-248
**Apply to:** `subscription_tracker_repository.dart`
```dart
  Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
    try {
      return await request();
    } on DioException catch (error) {
      printError(
        error,
        error.stackTrace,
        '[SubscriptionTrackerRepository] request failed',
      );
      throw ApiErrorMapper.map(error);
    }
  }
```

### NotFoundException Handling
**Source:** `lib/features/printing/data/printing_spool_detail_controller.dart` lines 113-118
**Apply to:** `subscription_tracker_detail_controller.dart`
```dart
      if (error is NotFoundException) {
        state = state.copyWith(
          status: SubscriptionTrackerDetailStatus.notFound,
          error: error,
        );
        return;
      }
```

### DateTime/num Serialization Helpers
**Source:** `lib/features/food/models/food_models.dart` lines 449-499
**Apply to:** `subscription_tracker_models.dart` (copy identical helpers as private functions)

### double Serialization Helper
**Source:** `lib/features/printing/models/printing_models.dart` lines 453-467
**Apply to:** `subscription_tracker_models.dart` (for amount, monthlyAmount fields)

### Mutation Status Enum
**Source:** `lib/features/printing/data/printing_spool_detail_controller.dart` line 12
**Apply to:** Both list and detail controllers
```dart
enum SubscriptionTrackerMutationStatus { idle, submitting, success, failure }
```

### FutureProvider.autoDispose Pattern
**Source:** `lib/features/printing/data/printing_stats_provider.dart` lines 8-10
**Apply to:** All 4 stats providers in `subscription_tracker_stats_provider.dart`
```dart
final xxxProvider = FutureProvider.autoDispose<ReturnType>((ref) {
  return ref.watch(subscriptionTrackerRepositoryProvider).fetchXxx();
});
```

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| (none) | | | All files have exact analogs in the printing or food modules |

## Metadata

**Analog search scope:** `lib/core/api/`, `lib/core/routing/`, `lib/features/printing/`, `lib/features/food/`, `lib/features/supplies/`
**Files scanned:** 12 analog files read
**Pattern extraction date:** 2026-05-22
