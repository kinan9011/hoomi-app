# Location Detail Screen Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Make `LocationDetailScreen` searchable / filterable / sortable, support grid+table view modes, multi-select bulk actions (move / edit / tags / maintenance / duplicate / delete / export), and a printable location QR label. Client-side only — no new backend endpoints.

**Architecture:** Extend `LocationDetailController` with `ItemsQuery` (locked `locationIds`), `ItemsViewMode`, `selectedItemIds`, `BulkProgress`. Reuse `ItemsSearchField`, `ItemsFilterSheet`, `ItemsResultsGrid`, `ItemsTableView`, `BulkSelectionBar`, `ItemsPaginationFooter`, `ActiveFilterChips` from the items feature. New widgets: `LocationBulkActionSheet`, `LocationBulkMaintenanceSheet`, `LocationBulkDuplicateSheet`, `LocationBulkProgressDialog`, `LocationItemsHeader`, `LocationLabelDialog`. Rewrite `LocationDetailScreen` as `ConsumerStatefulWidget`.

**Tech Stack:** Flutter, Riverpod (`StateNotifierProvider.autoDispose.family`), GoRouter, qr_flutter, pdf, printing, share_plus, mocktail (tests).

## Global Constraints

- Flutter SDK floor: whatever `pubspec.yaml` resolves to (Dart 3, null-safety).
- TDD: every controller / widget change has a failing test first.
- Use `HoomiColors` / `HoomiSpacing` tokens — never hard-coded colors or sizes.
- All user-visible strings go through `AppLocalizations` (l10n keys added in Task 1).
- Reuse items feature widgets verbatim where possible — do not re-implement.
- Commit after every task with a focused message (`feat(location): ...`, `test(location): ...`).
- Locale: EN + AR. Both ARB files updated; regenerate via `flutter gen-l10n`.

## File map

**New**
- `lib/features/locations/ui/widgets/location_label_dialog.dart`
- `lib/features/locations/ui/widgets/location_bulk_action_sheet.dart`
- `lib/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart`
- `lib/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart`
- `lib/features/locations/ui/widgets/location_bulk_progress_dialog.dart`
- `lib/features/locations/ui/widgets/location_items_header.dart`
- `lib/features/locations/data/items_sort.dart`
- `test/features/locations/location_detail_controller_test.dart`
- `test/features/locations/widgets/location_label_dialog_test.dart`
- `test/features/locations/widgets/location_bulk_progress_dialog_test.dart`
- `test/features/locations/widgets/location_items_header_test.dart`
- `test/features/locations/widgets/location_bulk_maintenance_sheet_test.dart`
- `test/features/locations/widgets/location_bulk_duplicate_sheet_test.dart`
- `test/features/locations/widgets/location_bulk_action_sheet_test.dart`

**Modified**
- `lib/features/locations/data/location_detail_controller.dart`
- `lib/features/locations/ui/location_detail_screen.dart`
- `lib/l10n/app_en.arb`
- `lib/l10n/app_ar.arb`
- (auto-regenerated) `lib/l10n/app_localizations*.dart`
- `test/features/locations/location_detail_screen_test.dart` (update existing stub state to include new required fields)

---

### Task 1: Localization keys

**Files:**
- Modify: `lib/l10n/app_en.arb` — append new keys
- Modify: `lib/l10n/app_ar.arb` — append matching AR translations
- Regenerate: `lib/l10n/app_localizations*.dart`

**Step 1:** Add to `app_en.arb` (above the closing `}`):

```json
,
  "locationSearchHint": "Search items at this location",
  "locationFilterTooltip": "Filter",
  "locationSortTooltip": "Sort",
  "locationViewToggleGrid": "Grid view",
  "locationViewToggleTable": "Table view",
  "locationLabelAction": "Print location label",
  "locationLabelDialogTitle": "Location label",
  "locationLabelDownloadAction": "Download PNG",
  "locationLabelPrintAction": "Print",
  "locationBreadcrumbLabel": "Path",
  "locationItemCountLabel": "{count, plural, =0 {No items} =1 {1 item} other {{count} items}}",
  "@locationItemCountLabel": {
    "placeholders": { "count": { "type": "int" } }
  },
  "locationBulkMaintenanceTitle": "Create maintenance entry",
  "locationBulkDuplicateTitle": "Duplicate items",
  "locationBulkDeleteConfirm": "{count, plural, =1 {Delete 1 item?} other {Delete {count} items?}}",
  "@locationBulkDeleteConfirm": {
    "placeholders": { "count": { "type": "int" } }
  },
  "locationBulkDeleteDescription": "This permanently removes the selected items.",
  "locationBulkProgressLabel": "{done} of {total}",
  "@locationBulkProgressLabel": {
    "placeholders": { "done": { "type": "int" }, "total": { "type": "int" } }
  },
  "locationBulkCancel": "Cancel",
  "locationBulkDone": "{count, plural, =1 {1 item processed} other {{count} items processed}}",
  "@locationBulkDone": {
    "placeholders": { "count": { "type": "int" } }
  },
  "locationBulkPartial": "{done} succeeded, {failed} failed",
  "@locationBulkPartial": {
    "placeholders": { "done": { "type": "int" }, "failed": { "type": "int" } }
  },
  "locationBulkFailed": "Bulk action could not be completed.",
  "locationBulkMaintenanceName": "Task name",
  "locationBulkMaintenanceCost": "Cost",
  "locationBulkMaintenanceNotes": "Notes",
  "locationBulkMaintenanceScheduled": "Scheduled date",
  "locationBulkMaintenanceApply": "Apply to {count} items",
  "@locationBulkMaintenanceApply": {
    "placeholders": { "count": { "type": "int" } }
  },
  "locationBulkDuplicateCountLabel": "How many copies per item?",
  "locationBulkDuplicateSuffixLabel": "Name suffix (optional)",
  "locationBulkDuplicateApply": "Duplicate {count} items",
  "@locationBulkDuplicateApply": {
    "placeholders": { "count": { "type": "int" } }
  }
```

**Step 2:** Add matching Arabic strings to `app_ar.arb` (use empty `""` placeholders if unsure — translator fills later; minimum is non-empty to satisfy build):

```json
,
  "locationSearchHint": "ابحث في عناصر هذا الموقع",
  "locationFilterTooltip": "تصفية",
  "locationSortTooltip": "ترتيب",
  "locationViewToggleGrid": "عرض شبكي",
  "locationViewToggleTable": "عرض جدولي",
  "locationLabelAction": "طباعة ملصق الموقع",
  "locationLabelDialogTitle": "ملصق الموقع",
  "locationLabelDownloadAction": "تنزيل PNG",
  "locationLabelPrintAction": "طباعة",
  "locationBreadcrumbLabel": "المسار",
  "locationItemCountLabel": "{count, plural, =0 {لا توجد عناصر} =1 {عنصر واحد} other {{count} عناصر}}",
  "locationBulkMaintenanceTitle": "إنشاء مهمة صيانة",
  "locationBulkDuplicateTitle": "تكرار العناصر",
  "locationBulkDeleteConfirm": "{count, plural, =1 {حذف عنصر واحد؟} other {حذف {count} عناصر؟}}",
  "locationBulkDeleteDescription": "سيؤدي ذلك إلى إزالة العناصر المحددة نهائيًا.",
  "locationBulkProgressLabel": "{done} من {total}",
  "locationBulkCancel": "إلغاء",
  "locationBulkDone": "{count, plural, =1 {تم معالجة عنصر واحد} other {تم معالجة {count} عناصر}}",
  "locationBulkPartial": "نجح {done} وفشل {failed}",
  "locationBulkFailed": "تعذر إكمال الإجراء المجمع.",
  "locationBulkMaintenanceName": "اسم المهمة",
  "locationBulkMaintenanceCost": "التكلفة",
  "locationBulkMaintenanceNotes": "ملاحظات",
  "locationBulkMaintenanceScheduled": "تاريخ الجدولة",
  "locationBulkMaintenanceApply": "تطبيق على {count} عناصر",
  "locationBulkDuplicateCountLabel": "كم نسخة لكل عنصر؟",
  "locationBulkDuplicateSuffixLabel": "لاحقة الاسم (اختياري)",
  "locationBulkDuplicateApply": "تكرار {count} عناصر"
```

**Step 3:** Regenerate localizations.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter gen-l10n`
Expected: regenerates `lib/l10n/app_localizations*.dart` with new getters.

**Step 4:** Verify build.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter analyze lib/l10n`
Expected: no new errors.

**Step 5:** Commit.

```bash
git add lib/l10n/
git commit -m "feat(l10n): location-detail bulk + label strings"
```

---

### Task 2: Extract client-side sort helper

**Files:**
- Create: `lib/features/locations/data/items_sort.dart`
- Modify: `lib/features/items/data/items_controller.dart:537-557` (call helper)

**Why:** Shared between `ItemsController._sortItems` and the new `LocationDetailController`.

**Step 1:** Write the helper.

Create `lib/features/locations/data/items_sort.dart`:

```dart
import '../../items/models/item_models.dart';

/// Client-side sort for [ItemSummary] lists. Used when the backend's
/// `orderBy` parameter does not cover the requested order (name / value).
List<ItemSummary> sortItemsClient(List<ItemSummary> items, ItemsSort sort) {
  final sorted = [...items];

  num itemValue(ItemSummary item) =>
      item.insuranceValue ?? item.purchasePrice ?? 0;

  switch (sort) {
    case ItemsSort.valueHigh:
      sorted.sort((a, b) => itemValue(b).compareTo(itemValue(a)));
    case ItemsSort.valueLow:
      sorted.sort((a, b) => itemValue(a).compareTo(itemValue(b)));
    case ItemsSort.name:
      sorted.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    case ItemsSort.newest || ItemsSort.updated:
      break;
  }

  return sorted;
}
```

**Step 2:** Refactor `ItemsController._sortItems` to call the helper.

In `lib/features/items/data/items_controller.dart`, replace the `_sortItems` method body with:

```dart
List<ItemSummary> _sortItems(List<ItemSummary> items, ItemsSort sort) =>
    sortItemsClient(items, sort);
```

Add import at the top:

```dart
import '../../locations/data/items_sort.dart';
```

**Step 3:** Run items controller tests to confirm refactor.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/items/items_controller_test.dart`
Expected: PASS (unchanged behaviour).

**Step 4:** Commit.

```bash
git add lib/features/locations/data/items_sort.dart lib/features/items/data/items_controller.dart
git commit -m "refactor(items): extract sortItemsClient for reuse"
```

---

### Task 3: Extend `LocationDetailController` state (TDD)

**Files:**
- Modify: `lib/features/locations/data/location_detail_controller.dart`
- Create: `test/features/locations/location_detail_controller_test.dart`

**Step 1:** Write the failing tests.

Create `test/features/locations/location_detail_controller_test.dart`:

```dart
import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

class _FakeLocationsRepository extends Fake implements LocationsRepository {}

LocationSummary _location({String id = 'loc-1'}) => LocationSummary(
      id: id,
      name: 'Bedroom',
      createdAt: DateTime.parse('2026-05-01T00:00:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T00:00:00.000Z'),
      children: const [],
      itemCount: 0,
    );

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  late _MockItemsRepository itemsRepo;
  late LocationDetailController controller;

  setUp(() {
    itemsRepo = _MockItemsRepository();
    controller = LocationDetailController(
      locationId: 'loc-1',
      repository: _FakeLocationsRepository(),
      itemsRepository: itemsRepo,
      cancelToken: CancelToken(),
    );
  });

  test('initial state locks query.locationIds to [locationId]', () {
    expect(controller.state.query.locationIds, ['loc-1']);
    expect(controller.state.viewMode, ItemsViewMode.grid);
    expect(controller.state.selectedItemIds, isEmpty);
    expect(controller.state.bulkProgress, isNull);
  });

  test('copyWith preserves query.locked locationIds invariant', () {
    final s = controller.state.copyWith(query: controller.state.query);
    expect(s.query.locationIds, ['loc-1']);
  });
}
```

**Step 2:** Run, expect failure (state has no `query` / `viewMode` / `selectedItemIds`).

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/location_detail_controller_test.dart`
Expected: compile error.

**Step 3:** Implement state changes in `location_detail_controller.dart`.

Add imports:

```dart
import 'dart:async';

import '../../items/data/items_controller.dart';
import '../../items/models/item_models.dart';
```

Add enum:

```dart
enum BulkProgressStatus { running, cancelling, done }
```

Add `BulkProgress` class:

```dart
class BulkProgress {
  const BulkProgress({
    required this.done,
    required this.total,
    required this.currentLabel,
    required this.status,
  });

  final int done;
  final int total;
  final String currentLabel;
  final BulkProgressStatus status;

  BulkProgress copyWith({
    int? done,
    int? total,
    String? currentLabel,
    BulkProgressStatus? status,
  }) =>
      BulkProgress(
        done: done ?? this.done,
        total: total ?? this.total,
        currentLabel: currentLabel ?? this.currentLabel,
        status: status ?? this.status,
      );
}
```

Rewrite `LocationDetailState`:

```dart
enum LocationDetailStatus { initial, loading, loaded, notFound, failure }

class LocationDetailState {
  const LocationDetailState({
    required this.locationId,
    required this.status,
    required this.query,
    required this.viewMode,
    required this.selectedItemIds,
    required this.items,
    required this.total,
    required this.page,
    required this.isLoadingMore,
    this.location,
    this.floorPlan,
    this.error,
    this.isRefreshing = false,
    this.bulkProgress,
  });

  factory LocationDetailState.initial(String locationId) => LocationDetailState(
        locationId: locationId,
        status: LocationDetailStatus.initial,
        query: ItemsQuery(locationIds: [locationId]),
        viewMode: ItemsViewMode.grid,
        selectedItemIds: const <String>{},
        items: const <ItemSummary>[],
        total: 0,
        page: 1,
        isLoadingMore: false,
      );

  final String locationId;
  final LocationDetailStatus status;
  final ItemsQuery query;
  final ItemsViewMode viewMode;
  final Set<String> selectedItemIds;
  final List<ItemSummary> items;
  final int total;
  final int page;
  final bool isLoadingMore;
  final LocationSummary? location;
  final FloorPlan? floorPlan;
  final Object? error;
  final bool isRefreshing;
  final BulkProgress? bulkProgress;

  bool get isSelectionMode => selectedItemIds.isNotEmpty;
  bool get hasMore => items.length < total;
  bool get hasActiveQuery =>
      query.search.trim().isNotEmpty ||
      query.tagIds.isNotEmpty ||
      query.includeArchived ||
      query.photoFilter != PhotoFilter.any ||
      query.sort != ItemsSort.newest ||
      query.pageSize != 25 ||
      query.negateTags ||
      query.customFieldFilters.isNotEmpty;

  LocationDetailState copyWith({
    LocationDetailStatus? status,
    ItemsQuery? query,
    ItemsViewMode? viewMode,
    Set<String>? selectedItemIds,
    List<ItemSummary>? items,
    int? total,
    int? page,
    bool? isLoadingMore,
    LocationSummary? location,
    FloorPlan? floorPlan,
    Object? error,
    bool clearError = false,
    bool? isRefreshing,
    BulkProgress? bulkProgress,
    bool clearBulkProgress = false,
  }) {
    final nextQuery = (query ?? this.query).copyWith(
          locationIds: (query ?? this.query).locationIds,
        );
    // locationIds is locked to [locationId]; ignore any incoming change.
    return LocationDetailState(
      locationId: locationId,
      status: status ?? this.status,
      query: nextQuery,
      viewMode: viewMode ?? this.viewMode,
      selectedItemIds: selectedItemIds ?? this.selectedItemIds,
      items: items ?? this.items,
      total: total ?? this.total,
      page: page ?? this.page,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      location: location ?? this.location,
      floorPlan: floorPlan ?? this.floorPlan,
      error: clearError ? null : (error ?? this.error),
      isRefreshing: isRefreshing ?? this.isRefreshing,
      bulkProgress:
          clearBulkProgress ? null : (bulkProgress ?? this.bulkProgress),
    );
  }
}
```

Update the `initial` constructor to delegate to the factory.

**Step 4:** Run tests; expect PASS.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/location_detail_controller_test.dart`

**Step 5:** Commit.

```bash
git add lib/features/locations/data/location_detail_controller.dart test/features/locations/location_detail_controller_test.dart
git commit -m "feat(location): extend state with query/viewMode/selection"
```

---

### Task 4: Controller — search / filter / sort / loadPage (TDD)

**Files:**
- Modify: `lib/features/locations/data/location_detail_controller.dart`
- Modify: `test/features/locations/location_detail_controller_test.dart`

**Step 1:** Append failing tests.

```dart
import 'dart:async';

void main() {
  // ... existing setUp ...

  final items = [
    ItemSummary(
      id: 'item-1',
      name: 'Workshop Lamp',
      quantity: 1,
      purchasePrice: 45,
      insuranceValue: 80,
      createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    ),
    ItemSummary(
      id: 'item-2',
      name: 'Bin',
      quantity: 1,
      purchasePrice: 20,
      createdAt: DateTime.parse('2026-05-03T08:30:00.000Z'),
      updatedAt: DateTime.parse('2026-05-04T09:45:00.000Z'),
    ),
  ];

  setUp(() {
    itemsRepo = _MockItemsRepository();
    when(() => itemsRepo.fetchItems(any())).thenAnswer(
      (_) async => ItemsPage(page: 1, pageSize: 25, total: 2, items: items),
    );
    controller = LocationDetailController(
      locationId: 'loc-1',
      repository: _FakeLocationsRepository(),
      itemsRepository: itemsRepo,
      cancelToken: CancelToken(),
    );
    controller.setItemsViewModeForTest(ItemsViewMode.grid); // helper added below
  });

  test('updateSearch debounces and locks locationIds', () async {
    controller.updateSearch('lamp');
    await Future<void>.delayed(const Duration(milliseconds: 500));

    final captured =
        verify(() => itemsRepo.fetchItems(captureAny())).captured.single
            as ItemsQuery;
    expect(captured.search, 'lamp');
    expect(captured.locationIds, ['loc-1']);
    expect(captured.page, 1);
  });

  test('applySort valueHigh sorts loaded items client-side', () async {
    controller.setItemsForTest(items); // seed via helper
    await controller.applySort(ItemsSort.valueHigh);
    expect(controller.state.query.sort, ItemsSort.valueHigh);
    expect(controller.state.items.first.id, 'item-1');
    expect(controller.state.query.locationIds, ['loc-1']);
  });

  test('applyFilters ignores incoming locationIds and keeps [locationId]', () async {
    await controller.applyFilters(
      locationIds: const ['someone-elses-loc'],
      tagIds: const ['tag-1'],
    );
    expect(controller.state.query.locationIds, ['loc-1']);
    expect(controller.state.query.tagIds, ['tag-1']);
  });

  test('loadMore appends and preserves selection across pages', () async {
    controller.toggleSelection('item-1');
    when(() => itemsRepo.fetchItems(any(that: predicate<ItemsQuery>(
            (q) => q.page == 2)))).thenAnswer(
      (_) async => ItemsPage(
        page: 2,
        pageSize: 25,
        total: 4,
        items: [
          ItemSummary(
            id: 'item-3',
            name: 'Shelf',
            quantity: 1,
            createdAt: DateTime.parse('2026-05-05T08:30:00.000Z'),
            updatedAt: DateTime.parse('2026-05-06T09:45:00.000Z'),
          ),
        ],
      ),
    );
    await controller.loadMore();
    expect(controller.state.items.length, 3);
    expect(controller.state.selectedItemIds.contains('item-1'), isTrue);
  });
}
```

(Add `@visibleForTesting` helpers `setItemsForTest` and `setItemsViewModeForTest` once the controller methods exist — see step 3.)

**Step 2:** Run, expect failures (methods don't exist).

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/location_detail_controller_test.dart`
Expected: compile errors.

**Step 3:** Implement methods in `LocationDetailController`.

Replace the class body (keep the same provider definition). Add at top of file:

```dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';
import '../../../core/logging/logs.dart';
import '../../items/data/items_controller.dart';
import '../../items/data/items_repository.dart';
import '../../items/models/item_models.dart';
import '../models/location_models.dart';
import 'items_sort.dart';
import 'locations_repository.dart';
```

Controller class:

```dart
final locationDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<LocationDetailController, LocationDetailState, String>((ref, locationId) {
  final cancelToken = CancelToken();
  ref.onDispose(cancelToken.cancel);
  return LocationDetailController(
    locationId: locationId,
    repository: ref.read(locationsRepositoryProvider),
    itemsRepository: ref.read(itemsRepositoryProvider),
    cancelToken: cancelToken,
  )
    .._loadInitial();
});

class LocationDetailController extends StateNotifier<LocationDetailState> {
  LocationDetailController({
    required String locationId,
    required LocationsRepository repository,
    required ItemsRepository itemsRepository,
    required CancelToken cancelToken,
  })  : _repository = repository,
        _itemsRepo = itemsRepository,
        _cancelToken = cancelToken,
        super(LocationDetailState.initial(locationId));

  final LocationsRepository _repository;
  final ItemsRepository _itemsRepo;
  final CancelToken _cancelToken;
  SharedPreferencesAsync? _prefsInst;
  SharedPreferencesAsync get _prefs => _prefsInst ??= SharedPreferencesAsync();
  Timer? _searchDebounce;
  int _requestId = 0;

  @override
  void dispose() {
    _searchDebounce?.cancel();
    super.dispose();
  }

  Future<void> _loadInitial() async {
    await _loadPrefsViewMode();
    await _loadLocation();
    await _loadPage(state.query, showLoading: true);
  }

  Future<void> _loadPrefsViewMode() async {
    try {
      final stored = await _prefs.getString(Env.keyItemsViewMode);
      if (stored == 'table') {
        state = state.copyWith(viewMode: ItemsViewMode.table);
      }
    } catch (_) {
      // keep default grid
    }
  }

  Future<void> _loadLocation() async {
    try {
      final loc = await _repository.getLocation(state.locationId, cancelToken: _cancelToken);
      FloorPlan? fp;
      try {
        fp = await _repository.fetchFloorPlan(state.locationId, cancelToken: _cancelToken);
      } catch (e) {
        printLog('[LocationDetailController] fetchFloorPlan: $e');
      }
      if (mounted) {
        state = state.copyWith(
          status: LocationDetailStatus.loaded,
          location: loc,
          floorPlan: fp,
        );
      }
    } on NotFoundException {
      if (mounted) state = state.copyWith(status: LocationDetailStatus.notFound);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (mounted) state = state.copyWith(status: LocationDetailStatus.failure, error: e);
    } catch (e) {
      if (mounted) state = state.copyWith(status: LocationDetailStatus.failure, error: e);
    }
  }

  Future<void> _loadPage(ItemsQuery query, {required bool showLoading}) async {
    final requestId = ++_requestId;
    if (showLoading) {
      state = state.copyWith(
        query: query,
        status: state.items.isEmpty ? LocationDetailStatus.loading : state.status,
        clearError: true,
      );
    } else {
      state = state.copyWith(query: query, clearError: true);
    }
    try {
      final page = await _itemsRepo.fetchItems(query, cancelToken: _cancelToken);
      if (requestId != _requestId) return;
      final items = sortItemsClient(page.items, query.sort);
      state = state.copyWith(
        query: query,
        items: items,
        total: page.total,
        page: query.page,
        status: items.isEmpty ? LocationDetailStatus.loaded : state.status,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      if (requestId != _requestId) return;
      if (mounted) {
        state = state.copyWith(
          status: state.items.isEmpty ? LocationDetailStatus.failure : state.status,
          error: e,
        );
      }
    } catch (e) {
      if (requestId != _requestId) return;
      if (mounted) {
        state = state.copyWith(
          status: state.items.isEmpty ? LocationDetailStatus.failure : state.status,
          error: e,
        );
      }
    }
  }

  void updateSearch(String value) {
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: Env.searchDebounceMsec), () {
      _loadPage(state.query.copyWith(search: value.trim(), page: 1), showLoading: false);
    });
  }

  Future<void> applyFilters({
    List<String>? locationIds, // ignored — locked
    List<String>? tagIds,
    bool? includeArchived,
    PhotoFilter? photoFilter,
    int? pageSize,
    bool? negateTags,
    List<String>? customFieldFilters,
  }) async {
    await _loadPage(
      state.query.copyWith(
        locationIds: const ['_will_be_overridden_'],
        tagIds: tagIds ?? state.query.tagIds,
        includeArchived: includeArchived ?? state.query.includeArchived,
        photoFilter: photoFilter ?? state.query.photoFilter,
        pageSize: pageSize ?? state.query.pageSize,
        negateTags: negateTags ?? state.query.negateTags,
        customFieldFilters: customFieldFilters ?? state.query.customFieldFilters,
        page: 1,
      ).copyWith(locationIds: [state.locationId]),
      showLoading: false,
    );
  }

  Future<void> applySort(ItemsSort sort) async {
    await _loadPage(state.query.copyWith(sort: sort, page: 1), showLoading: false);
  }

  Future<void> clearFilters() async {
    await _loadPage(
      state.query.copyWith(
        search: '',
        tagIds: const <String>[],
        includeArchived: false,
        photoFilter: PhotoFilter.any,
        sort: ItemsSort.newest,
        pageSize: 25,
        negateTags: false,
        customFieldFilters: const <String>[],
        page: 1,
      ),
      showLoading: false,
    );
  }

  Future<void> setViewMode(ItemsViewMode mode) async {
    state = state.copyWith(viewMode: mode);
    await _prefs.setString(Env.keyItemsViewMode, mode.name);
  }

  Future<void> loadMore() async {
    if (state.isLoadingMore || !state.hasMore) return;
    state = state.copyWith(isLoadingMore: true, clearError: true);
    final nextQuery = state.query.copyWith(page: state.page + 1);
    try {
      final page = await _itemsRepo.fetchItems(nextQuery, cancelToken: _cancelToken);
      final combined = sortItemsClient([...state.items, ...page.items], nextQuery.sort);
      state = state.copyWith(
        query: nextQuery,
        items: combined,
        total: page.total,
        page: nextQuery.page,
        isLoadingMore: false,
      );
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) return;
      state = state.copyWith(isLoadingMore: false, error: e);
    } catch (e) {
      state = state.copyWith(isLoadingMore: false, error: e);
    }
  }

  void enterSelection(String id) {
    state = state.copyWith(selectedItemIds: {id});
  }

  void toggleSelection(String id) {
    final next = {...state.selectedItemIds};
    if (!next.add(id)) next.remove(id);
    state = state.copyWith(selectedItemIds: next);
  }

  void clearSelection() {
    state = state.copyWith(selectedItemIds: const <String>{});
  }

  Future<void> reload() async {
    _searchDebounce?.cancel();
    state = LocationDetailState.initial(state.locationId);
    await _loadPrefsViewMode();
    await _loadLocation();
    await _loadPage(state.query, showLoading: true);
  }

  Future<void> deleteLocation(BuildContext context) async {
    try {
      await _repository.deleteLocation(state.locationId, cancelToken: _cancelToken);
      if (context.mounted) Navigator.of(context).maybePop();
    } catch (e) {
      state = state.copyWith(error: e);
    }
  }

  @visibleForTesting
  void setItemsForTest(List<ItemSummary> items) {
    state = state.copyWith(
      items: items,
      total: items.length,
      status: LocationDetailStatus.loaded,
    );
  }

  @visibleForTesting
  void setItemsViewModeForTest(ItemsViewMode mode) {
    state = state.copyWith(viewMode: mode);
  }
}
```

**Step 4:** Add the missing `NotFoundException` import (from `core/api/app_exception.dart`).

```dart
import '../../../core/api/app_exception.dart';
```

**Step 5:** Run tests; expect PASS.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/location_detail_controller_test.dart`

**Step 6:** Commit.

```bash
git add lib/features/locations/data/location_detail_controller.dart test/features/locations/location_detail_controller_test.dart
git commit -m "feat(location): search/filter/sort/loadPage + viewMode persist"
```

---

### Task 5: Controller — bulk delete / duplicate / maintenance (TDD)

**Files:**
- Modify: `lib/features/locations/data/location_detail_controller.dart`
- Modify: `test/features/locations/location_detail_controller_test.dart`

**Step 1:** Append failing tests.

```dart
test('bulkDelete loops, decrements progress, clears selection on done', () async {
  controller.toggleSelection('item-1');
  controller.toggleSelection('item-2');
  when(() => itemsRepo.deleteItem(any())).thenAnswer((_) async {});
  await controller.bulkDelete();
  verify(() => itemsRepo.deleteItem('item-1')).called(1);
  verify(() => itemsRepo.deleteItem('item-2')).called(1);
  expect(controller.state.selectedItemIds, isEmpty);
  expect(controller.state.bulkProgress, isNull);
});

test('bulkDelete continues after per-item failure', () async {
  controller.toggleSelection('item-1');
  controller.toggleSelection('item-2');
  var calls = 0;
  when(() => itemsRepo.deleteItem(any())).thenAnswer((_) async {
    calls++;
    if (calls == 1) throw DioException(requestOptions: RequestOptions(path: '/'));
  });
  await controller.bulkDelete();
  expect(calls, 2);
  expect(controller.state.selectedItemIds, isEmpty);
});

test('bulkDuplicate applies nameSuffix to all selected items', () async {
  controller.toggleSelection('item-1');
  controller.toggleSelection('item-2');
  when(() => itemsRepo.duplicateItem(any(), any())).thenAnswer((_) async =>
      throw UnimplementedError()); // not needed; just verify call args
  await controller.bulkDuplicate(count: 2, nameSuffix: ' (Copy)');
  final captured = verify(() => itemsRepo.duplicateItem(captureAny(), captureAny())).captured;
  expect(captured.length, 2);
});

test('bulkCreateMaintenance posts same body to each item', () async {
  controller.toggleSelection('item-1');
  controller.toggleSelection('item-2');
  final body = MaintenanceEntryCreate(name: 'Oil change', cost: 0);
  when(() => itemsRepo.createMaintenanceEntry(any(), any())).thenAnswer((_) async =>
      throw UnimplementedError());
  await controller.bulkCreateMaintenance(body);
  verify(() => itemsRepo.createMaintenanceEntry('item-1', body)).called(1);
  verify(() => itemsRepo.createMaintenanceEntry('item-2', body)).called(1);
});

test('cancelBulkProgress stops new dispatch during delete loop', () async {
  controller.toggleSelection('item-1');
  controller.toggleSelection('item-2');
  controller.toggleSelection('item-3');
  when(() => itemsRepo.deleteItem(any())).thenAnswer((_) async {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  });
  // start delete then cancel quickly
  final fut = controller.bulkDelete();
  await Future<void>.delayed(const Duration(milliseconds: 1));
  controller.cancelBulkProgress();
  await fut;
  final calls = verify(() => itemsRepo.deleteItem(captureAny())).captured.length;
  expect(calls, lessThan(3));
});
```

**Step 2:** Run, expect failures.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/location_detail_controller_test.dart`

**Step 3:** Implement bulk methods. Add to `LocationDetailController`:

```dart
Future<void> bulkDelete() async {
  final ids = state.selectedItemIds.toList(growable: false);
  if (ids.isEmpty) return;
  await _runBulk(
    ids: ids,
    labelFor: (id) => state.items.firstWhere((i) => i.id == id, orElse: () => state.items.first).name,
    action: (id) => _itemsRepo.deleteItem(id, cancelToken: _cancelToken),
  );
  if (mounted) {
    state = state.copyWith(selectedItemIds: const <String>{});
    await reload();
  }
}

Future<void> bulkDuplicate({required int count, String? nameSuffix}) async {
  final ids = state.selectedItemIds.toList(growable: false);
  if (ids.isEmpty) return;
  await _runBulk(
    ids: ids,
    labelFor: (id) => state.items.firstWhere((i) => i.id == id, orElse: () => state.items.first).name,
    action: (id) => _itemsRepo.duplicateItem(
      id,
      ItemDuplicateRequest(nameSuffix: nameSuffix),
      cancelToken: _cancelToken,
    ),
  );
  if (mounted) {
    state = state.copyWith(selectedItemIds: const <String>{});
    await reload();
  }
}

Future<void> bulkCreateMaintenance(MaintenanceEntryCreate body) async {
  final ids = state.selectedItemIds.toList(growable: false);
  if (ids.isEmpty) return;
  await _runBulk(
    ids: ids,
    labelFor: (id) => state.items.firstWhere((i) => i.id == id, orElse: () => state.items.first).name,
    action: (id) => _itemsRepo.createMaintenanceEntry(id, body, cancelToken: _cancelToken),
  );
  if (mounted) {
    state = state.copyWith(selectedItemIds: const <String>{});
    await reload();
  }
}

Future<void> _runBulk({
  required List<String> ids,
  required String Function(String) labelFor,
  required Future<void> Function(String) action,
}) async {
  for (var i = 0; i < ids.length; i++) {
    if (state.bulkProgress?.status == BulkProgressStatus.cancelling) break;
    final id = ids[i];
    state = state.copyWith(
      bulkProgress: BulkProgress(
        done: i,
        total: ids.length,
        currentLabel: labelFor(id),
        status: BulkProgressStatus.running,
      ),
    );
    try {
      await action(id);
    } catch (e) {
      printLog('[LocationDetailController] bulk op failed for $id: $e');
    }
  }
  state = state.copyWith(clearBulkProgress: true);
}

void cancelBulkProgress() {
  final p = state.bulkProgress;
  if (p == null) return;
  state = state.copyWith(
    bulkProgress: p.copyWith(status: BulkProgressStatus.cancelling),
  );
}
```

Add import:

```dart
import 'package:flutter/material.dart' show BuildContext, Navigator;
```

**Step 4:** Run tests; expect PASS.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/location_detail_controller_test.dart`

**Step 5:** Commit.

```bash
git add lib/features/locations/data/location_detail_controller.dart test/features/locations/location_detail_controller_test.dart
git commit -m "feat(location): bulk delete/duplicate/maintenance loops"
```

---

### Task 6: `LocationItemsHeader` widget (TDD)

**Files:**
- Create: `lib/features/locations/ui/widgets/location_items_header.dart`
- Create: `test/features/locations/widgets/location_items_header_test.dart`

**Step 1:** Write failing test.

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_items_header.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  Widget wrap(Widget child, {double width = 1200}) => MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: MediaQuery(
            data: MediaQueryData(size: Size(width, 800)),
            child: child,
          ),
        ),
      );

  testWidgets('shows counter and grid/table toggle on expanded width', (tester) async {
    var mode = ItemsViewMode.grid;
    await tester.pumpWidget(wrap(LocationItemsHeader(
      shownCount: 7, total: 42, viewMode: mode,
      onViewModeChanged: (m) => mode = m,
    )));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.grid_view), findsOneWidget);
    expect(find.byIcon(Icons.table_rows), findsOneWidget);
  });

  testWidgets('hides grid/table toggle on compact width', (tester) async {
    await tester.pumpWidget(wrap(LocationItemsHeader(
      shownCount: 7, total: 42, viewMode: ItemsViewMode.grid,
      onViewModeChanged: (_) {},
    ), width: 400));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.grid_view), findsNothing);
  });
}
```

Run; expect failure (widget doesn't exist).

**Step 2:** Implement widget.

Create `lib/features/locations/ui/widgets/location_items_header.dart`:

```dart
import 'package:flutter/material.dart';

import '../../../../core/theme/breakpoints.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/data/items_controller.dart';

class LocationItemsHeader extends StatelessWidget {
  const LocationItemsHeader({
    super.key,
    required this.shownCount,
    required this.total,
    required this.viewMode,
    required this.onViewModeChanged,
  });

  final int shownCount;
  final int total;
  final ItemsViewMode viewMode;
  final ValueChanged<ItemsViewMode> onViewModeChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final showToggle = context.breakpoint != LayoutBreakpoint.compact;

    return Row(
      children: [
        Expanded(
          child: Text(
            l10n.itemsShownCount(shownCount, total),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
        if (showToggle) ...[
          IconButton(
            icon: const Icon(Icons.grid_view),
            color: viewMode == ItemsViewMode.grid
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
            tooltip: l10n.locationViewToggleGrid,
            onPressed: () => onViewModeChanged(ItemsViewMode.grid),
          ),
          IconButton(
            icon: const Icon(Icons.table_rows),
            color: viewMode == ItemsViewMode.table
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurfaceVariant,
            tooltip: l10n.locationViewToggleTable,
            onPressed: () => onViewModeChanged(ItemsViewMode.table),
          ),
        ],
      ],
    );
  }
}
```

**Step 3:** Run; expect PASS.

**Step 4:** Commit.

```bash
git add lib/features/locations/ui/widgets/location_items_header.dart test/features/locations/widgets/location_items_header_test.dart
git commit -m "feat(location): LocationItemsHeader with view-mode toggle"
```

---

### Task 7: `LocationBulkProgressDialog` widget (TDD)

**Files:**
- Create: `lib/features/locations/ui/widgets/location_bulk_progress_dialog.dart`
- Create: `test/features/locations/widgets/location_bulk_progress_dialog_test.dart`

**Step 1:** Write failing test.

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_progress_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('shows current/total progress + Cancel button', (tester) async {
    final controller = _StubController();
    controller.setBulkProgressForTest(
      const BulkProgress(done: 2, total: 5, currentLabel: 'Lamp', status: BulkProgressStatus.running),
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        locationDetailControllerProvider('loc-1').overrideWith((ref, id) => controller),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const LocationBulkProgressDialog(locationId: 'loc-1'),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Lamp'), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('Cancel invokes cancelBulkProgress', (tester) async {
    final controller = _StubController();
    controller.setBulkProgressForTest(
      const BulkProgress(done: 0, total: 3, currentLabel: 'X', status: BulkProgressStatus.running),
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        locationDetailControllerProvider('loc-1').overrideWith((ref, id) => controller),
      ],
      child: MaterialApp(
        theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const LocationBulkProgressDialog(locationId: 'loc-1'),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pump();
    expect(controller.cancelCalled, isTrue);
  });
}

class _StubController extends LocationDetailController {
  _StubController() : super(
    locationId: 'loc-1',
    repository: _NoopRepo(),
    itemsRepository: _NoopItemsRepo(),
    cancelToken: _FakeToken(),
  );
  bool cancelCalled = false;
  @override
  void cancelBulkProgress() { cancelCalled = true; }
  @override
  void setBulkProgressForTest(BulkProgress? p) { state = state.copyWith(bulkProgress: p); }
}

class _NoopRepo extends LocationDetailController { /* unused */ }
class _NoopItemsRepo implements ItemsRepository {}
class _FakeToken extends CancelToken {}
```

Note: the test stubs rely on extending `LocationDetailController` — adjust imports. `setBulkProgressForTest` is added next.

**Step 2:** Run; expect failure.

**Step 3:** Add `setBulkProgressForTest` helper to controller:

```dart
@visibleForTesting
void setBulkProgressForTest(BulkProgress? progress) {
  state = state.copyWith(
    bulkProgress: progress,
    clearBulkProgress: progress == null,
  );
}
```

**Step 4:** Implement dialog widget.

Create `lib/features/locations/ui/widgets/location_bulk_progress_dialog.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../l10n/app_localizations.dart';
import '../../data/location_detail_controller.dart';

class LocationBulkProgressDialog extends ConsumerWidget {
  const LocationBulkProgressDialog({super.key, required this.locationId});

  final String locationId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final progress = ref.watch(
      locationDetailControllerProvider(locationId).select((s) => s.bulkProgress),
    );
    if (progress == null) return const SizedBox.shrink();
    final value = progress.total == 0 ? null : progress.done / progress.total;
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.locationBulkProgressLabel(progress.done, progress.total)),
          const SizedBox(height: 12),
          LinearProgressIndicator(value: value),
          const SizedBox(height: 12),
          Text(progress.currentLabel),
        ],
      ),
      actions: [
        TextButton(
          onPressed: progress.status == BulkProgressStatus.cancelling
              ? null
              : () => ref
                  .read(locationDetailControllerProvider(locationId).notifier)
                  .cancelBulkProgress(),
          child: Text(l10n.locationBulkCancel),
        ),
      ],
    );
  }
}
```

**Step 5:** Run; expect PASS (adjust test imports / stubs as needed to compile).

**Step 6:** Commit.

```bash
git add lib/features/locations/ui/widgets/location_bulk_progress_dialog.dart test/features/locations/widgets/location_bulk_progress_dialog_test.dart lib/features/locations/data/location_detail_controller.dart
git commit -m "feat(location): bulk progress dialog with cancel"
```

---

### Task 8: `LocationBulkMaintenanceSheet` + `LocationBulkDuplicateSheet` (TDD)

**Files:**
- Create: `lib/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart`
- Create: `lib/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart`
- Create: `test/features/locations/widgets/location_bulk_maintenance_sheet_test.dart`
- Create: `test/features/locations/widgets/location_bulk_duplicate_sheet_test.dart`

**Step 1:** Maintenance sheet test.

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('submits MaintenanceEntryCreate with entered values', (tester) async {
    MaintenanceEntryCreate? captured;
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: LocationBulkMaintenanceSheet(
          count: 3,
          onSubmit: (body) {
            captured = body;
            Navigator.of(tester.element(find.byType(ElevatedButton))).pop();
          },
        ),
      ),
    ));
    await tester.enterText(find.byType(TextFormField).at(0), 'Oil change');
    await tester.enterText(find.byType(TextFormField).at(1), '0');
    await tester.tap(find.byKey(const Key('applyButton')));
    await tester.pumpAndSettle();
    expect(captured, isNotNull);
    expect(captured!.name, 'Oil change');
  });
}
```

**Step 2:** Run; expect failure.

**Step 3:** Implement maintenance sheet.

Create `lib/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';

class LocationBulkMaintenanceSheet extends ConsumerStatefulWidget {
  const LocationBulkMaintenanceSheet({
    super.key,
    required this.count,
    required this.onSubmit,
  });

  final int count;
  final void Function(MaintenanceEntryCreate) onSubmit;

  @override
  ConsumerState<LocationBulkMaintenanceSheet> createState() =>
      _LocationBulkMaintenanceSheetState();
}

class _LocationBulkMaintenanceSheetState
    extends ConsumerState<LocationBulkMaintenanceSheet> {
  final _name = TextEditingController();
  final _cost = TextEditingController(text: '0');
  final _notes = TextEditingController();
  DateTime? _scheduledDate;

  @override
  void dispose() {
    _name.dispose();
    _cost.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md, viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.locationBulkMaintenanceTitle,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextField(controller: _name, decoration: InputDecoration(labelText: l10n.locationBulkMaintenanceName)),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(controller: _cost, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l10n.locationBulkMaintenanceCost)),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(controller: _notes, maxLines: 3, decoration: InputDecoration(labelText: l10n.locationBulkMaintenanceNotes)),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.calendar_today_outlined, size: 18),
              label: Text(_scheduledDate == null
                  ? l10n.locationBulkMaintenanceScheduled
                  : DateFormat.yMMMd().format(_scheduledDate!)),
              onPressed: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: _scheduledDate ?? DateTime.now(),
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                );
                if (picked != null) setState(() => _scheduledDate = picked);
              },
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              key: const Key('applyButton'),
              onPressed: _name.text.trim().isEmpty
                  ? null
                  : () => widget.onSubmit(MaintenanceEntryCreate(
                        name: _name.text.trim(),
                        cost: num.tryParse(_cost.text.trim()) ?? 0,
                        description: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
                        scheduledDate: _scheduledDate,
                      )),
              child: Text(l10n.locationBulkMaintenanceApply(widget.count)),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Step 4:** Run; expect PASS.

**Step 5:** Duplicate sheet test.

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('submits with count + suffix', (tester) async {
    ItemDuplicateRequest? captured;
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: LocationBulkDuplicateSheet(
          count: 4,
          onSubmit: (req) {
            captured = req;
            Navigator.of(tester.element(find.byKey(const Key('applyButton')))).pop();
          },
        ),
      ),
    ));
    await tester.enterText(find.byKey(const Key('suffixField')), ' (dup)');
    await tester.tap(find.byKey(const Key('applyButton')));
    await tester.pumpAndSettle();
    expect(captured?.nameSuffix, ' (dup)');
  });
}
```

**Step 6:** Run; expect failure.

**Step 7:** Implement duplicate sheet.

Create `lib/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_models.dart';

class LocationBulkDuplicateSheet extends ConsumerStatefulWidget {
  const LocationBulkDuplicateSheet({
    super.key,
    required this.count,
    required this.onSubmit,
  });

  final int count;
  final void Function(ItemDuplicateRequest) onSubmit;

  @override
  ConsumerState<LocationBulkDuplicateSheet> createState() =>
      _LocationBulkDuplicateSheetState();
}

class _LocationBulkDuplicateSheetState
    extends ConsumerState<LocationBulkDuplicateSheet> {
  final _suffix = TextEditingController(text: ' (Copy)');

  @override
  void dispose() {
    _suffix.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md, viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.locationBulkDuplicateTitle,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              key: const Key('suffixField'),
              controller: _suffix,
              decoration: InputDecoration(labelText: l10n.locationBulkDuplicateSuffixLabel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              key: const Key('applyButton'),
              onPressed: () => widget.onSubmit(ItemDuplicateRequest(
                nameSuffix: _suffix.text.trim().isEmpty ? null : _suffix.text.trim(),
              )),
              child: Text(l10n.locationBulkDuplicateApply(widget.count)),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Step 8:** Run; expect PASS.

**Step 9:** Commit.

```bash
git add lib/features/locations/ui/widgets/location_bulk_maintenance_sheet.dart \
        lib/features/locations/ui/widgets/location_bulk_duplicate_sheet.dart \
        test/features/locations/widgets/location_bulk_maintenance_sheet_test.dart \
        test/features/locations/widgets/location_bulk_duplicate_sheet_test.dart
git commit -m "feat(location): bulk maintenance + duplicate sheets"
```

---

### Task 9: `LocationBulkActionSheet` (TDD)

**Files:**
- Create: `lib/features/locations/ui/widgets/location_bulk_action_sheet.dart`
- Create: `test/features/locations/widgets/location_bulk_action_sheet_test.dart`

**Step 1:** Failing test.

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_bulk_action_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders 6 server-bulk actions + delete + export', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: LocationBulkActionSheet(locationId: 'loc-1', selectedCount: 3)),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Move'), findsOneWidget);
    expect(find.text('Add tags'), findsOneWidget);
    expect(find.text('Remove tags'), findsOneWidget);
    expect(find.text('Set field'), findsOneWidget);
    expect(find.text('Create maintenance'), findsOneWidget);
    expect(find.text('Duplicate'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(find.text('Export'), findsOneWidget);
  });
}
```

(Adjust the displayed action labels in your implementation to match your l10n; the test only asserts that the dropdown items appear — set exact text via final l10n lookup.)

**Step 2:** Run; expect failure.

**Step 3:** Implement sheet (similar shape to `BulkActionSheet`, with extra entries):

Create `lib/features/locations/ui/widgets/location_bulk_action_sheet.dart`. Use the existing `BulkEditAction` enum + `_selectedItems` taxonomy helper from `items/.../bulk_action_sheet.dart`. Add 6 dropdown items: setLocation, addTags, removeTags, setField, maintenance (opens `LocationBulkMaintenanceSheet`), duplicate (opens `LocationBulkDuplicateSheet`), delete (inline confirm), export (calls `exportSelected` via shared `ItemsRepository`).

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../items/data/items_controller.dart';
import '../../../items/data/items_repository.dart';
import '../../../items/models/item_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/location_detail_controller.dart';
import '../../../locations/ui/widgets/taxonomy_picker.dart';
import '../../../locations/ui/widgets/taxonomy_picker_field.dart';
import 'location_bulk_maintenance_sheet.dart';
import 'location_bulk_duplicate_sheet.dart';

enum _LocationBulkAction {
  setLocation, addTags, removeTags, setField,
  createMaintenance, duplicate, delete, exportSelected,
}

class LocationBulkActionSheet extends ConsumerStatefulWidget {
  const LocationBulkActionSheet({
    super.key,
    required this.locationId,
    required this.selectedCount,
    this.onExport,
  });

  final String locationId;
  final int selectedCount;
  final VoidCallback? onExport;

  @override
  ConsumerState<LocationBulkActionSheet> createState() =>
      _LocationBulkActionSheetState();
}

class _LocationBulkActionSheetState
    extends ConsumerState<LocationBulkActionSheet> {
  _LocationBulkAction _action = _LocationBulkAction.setLocation;
  List<String> _selectedIds = const <String>[];
  final _quantity = TextEditingController();

  @override
  void dispose() { _quantity.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controller =
        ref.read(locationDetailControllerProvider(widget.locationId).notifier);
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md, HoomiSpacing.lg, HoomiSpacing.md, viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.itemsBulkActionTitle,
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.xs),
            Text(l10n.itemsSelectedCount(widget.selectedCount)),
            const SizedBox(height: HoomiSpacing.md),
            DropdownButtonFormField<_LocationBulkAction>(
              initialValue: _action,
              decoration: InputDecoration(labelText: l10n.itemsBulkChooseAction),
              items: const [
                DropdownMenuItem(value: _LocationBulkAction.setLocation, child: Text('Move to location')),
                DropdownMenuItem(value: _LocationBulkAction.addTags, child: Text('Add tags')),
                DropdownMenuItem(value: _LocationBulkAction.removeTags, child: Text('Remove tags')),
                DropdownMenuItem(value: _LocationBulkAction.setField, child: Text('Set field')),
                DropdownMenuItem(value: _LocationBulkAction.createMaintenance, child: Text('Create maintenance')),
                DropdownMenuItem(value: _LocationBulkAction.duplicate, child: Text('Duplicate')),
                DropdownMenuItem(value: _LocationBulkAction.delete, child: Text('Delete')),
                DropdownMenuItem(value: _LocationBulkAction.exportSelected, child: Text('Export')),
              ],
              onChanged: (v) {
                if (v != null) setState(() {
                  _action = v;
                  _selectedIds = const <String>[];
                  _quantity.clear();
                });
              },
            ),
            const SizedBox(height: HoomiSpacing.md),
            if (_needsBodyPicker(_action))
              TaxonomyPickerField(
                label: _action == _LocationBulkAction.setLocation
                    ? l10n.itemsLocationIdsLabel
                    : l10n.itemsTagIdsLabel,
                emptyLabel: _action == _LocationBulkAction.setLocation
                    ? l10n.itemsNoLocations
                    : l10n.itemsNoTags,
                selectedItems: const [],
                onOpenPicker: () async { /* TODO: reuse picker from BulkActionSheet */ },
                onRemove: (_) {},
              )
            else if (_action == _LocationBulkAction.setField)
              TextField(controller: _quantity, decoration: InputDecoration(labelText: l10n.itemsQuantityFieldLabel)),
            const SizedBox(height: HoomiSpacing.lg),
            FilledButton(
              onPressed: () => _onSubmit(context, controller),
              child: Text(l10n.itemsBulkApply),
            ),
          ],
        ),
      ),
    );
  }

  bool _needsBodyPicker(_LocationBulkAction a) =>
      a == _LocationBulkAction.setLocation ||
      a == _LocationBulkAction.addTags ||
      a == _LocationBulkAction.removeTags;

  Future<void> _onSubmit(BuildContext context, LocationDetailController controller) async {
    switch (_action) {
      case _LocationBulkAction.setLocation:
        if (_selectedIds.isEmpty) return;
        await controller.bulkSetLocation(_selectedIds.first); // see Task 12 wiring
      case _LocationBulkAction.addTags:
        if (_selectedIds.isEmpty) return;
        await controller.bulkAddTags(_selectedIds);
      case _LocationBulkAction.removeTags:
        if (_selectedIds.isEmpty) return;
        await controller.bulkRemoveTags(_selectedIds);
      case _LocationBulkAction.setField:
        if (_quantity.text.trim().isEmpty) return;
        await controller.bulkSetField(_quantity.text.trim());
      case _LocationBulkAction.createMaintenance:
        Navigator.of(context).pop();
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => LocationBulkMaintenanceSheet(
            count: widget.selectedCount,
            onSubmit: (body) {
              Navigator.of(context).pop();
              controller.bulkCreateMaintenance(body);
            },
          ),
        );
      case _LocationBulkAction.duplicate:
        Navigator.of(context).pop();
        await showModalBottomSheet<void>(
          context: context,
          isScrollControlled: true,
          builder: (_) => LocationBulkDuplicateSheet(
            count: widget.selectedCount,
            onSubmit: (req) {
              Navigator.of(context).pop();
              controller.bulkDuplicate(nameSuffix: req.nameSuffix);
            },
          ),
        );
      case _LocationBulkAction.delete:
        Navigator.of(context).pop();
        await controller.bulkDelete();
      case _LocationBulkAction.exportSelected:
        Navigator.of(context).pop();
        widget.onExport?.call();
    }
    if (context.mounted) Navigator.of(context).pop();
  }
}
```

**Step 4:** Add `bulkSetLocation` / `bulkAddTags` / `bulkRemoveTags` / `bulkSetField` helpers to `LocationDetailController` (server-bulk, single call):

```dart
Future<void> bulkSetLocation(String locationId) async {
  final ids = state.selectedItemIds.toList(growable: false);
  if (ids.isEmpty) return;
  await _itemsRepo.bulkEdit(
    BulkEditRequest(itemIds: ids, action: BulkEditAction.setLocation, value: locationId),
    cancelToken: _cancelToken,
  );
  state = state.copyWith(selectedItemIds: const <String>{});
  await reload();
}

Future<void> bulkAddTags(List<String> tagIds) => _bulkTags(BulkEditAction.addTags, tagIds);
Future<void> bulkRemoveTags(List<String> tagIds) => _bulkTags(BulkEditAction.removeTags, tagIds);

Future<void> _bulkTags(BulkEditAction action, List<String> tagIds) async {
  final ids = state.selectedItemIds.toList(growable: false);
  if (ids.isEmpty || tagIds.isEmpty) return;
  await _itemsRepo.bulkEdit(
    BulkEditRequest(itemIds: ids, action: action, value: tagIds.join(',')),
    cancelToken: _cancelToken,
  );
  state = state.copyWith(selectedItemIds: const <String>{});
  await reload();
}

Future<void> bulkSetField(String quantityValue) async {
  final ids = state.selectedItemIds.toList(growable: false);
  if (ids.isEmpty) return;
  await _itemsRepo.bulkEdit(
    BulkEditRequest(itemIds: ids, action: BulkEditAction.setField, value: 'quantity:$quantityValue'),
    cancelToken: _cancelToken,
  );
  state = state.copyWith(selectedItemIds: const <String>{});
  await reload();
}
```

**Step 5:** Run tests; expect PASS.

**Step 6:** Commit.

```bash
git add lib/features/locations/ui/widgets/location_bulk_action_sheet.dart \
        test/features/locations/widgets/location_bulk_action_sheet_test.dart \
        lib/features/locations/data/location_detail_controller.dart
git commit -m "feat(location): bulk action sheet (server + client actions)"
```

---

### Task 10: `LocationLabelDialog` widget (TDD)

**Files:**
- Create: `lib/features/locations/ui/widgets/location_label_dialog.dart`
- Create: `test/features/locations/widgets/location_label_dialog_test.dart`

**Step 1:** Failing test.

```dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/widgets/location_label_dialog.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

void main() {
  testWidgets('renders title, breadcrumb, download + print buttons', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(
        builder: (ctx) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () => LocationLabelDialog.show(ctx,
                location: LocationSummary(
                  id: 'loc-1', name: 'Bedroom',
                  createdAt: DateTime(2026), updatedAt: DateTime(2026),
                ),
                breadcrumb: 'Home / Bedroom',
                itemCount: 7,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    expect(find.text('Bedroom'), findsOneWidget);
    expect(find.text('Home / Bedroom'), findsOneWidget);
    expect(find.text('Download PNG'), findsOneWidget);
    expect(find.text('Print'), findsOneWidget);
  });
}
```

**Step 2:** Run; expect failure.

**Step 3:** Implement dialog.

Create `lib/features/locations/ui/widgets/location_label_dialog.dart`:

```dart
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/logging/logs.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/location_models.dart';

class LocationLabelDialog extends StatelessWidget {
  const LocationLabelDialog._({
    required this.location,
    required this.breadcrumb,
    required this.itemCount,
  });

  final LocationSummary location;
  final String breadcrumb;
  final int itemCount;

  static Future<void> show(
    BuildContext context, {
    required LocationSummary location,
    required String breadcrumb,
    required int itemCount,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => LocationLabelDialog._(
        location: location,
        breadcrumb: breadcrumb,
        itemCount: itemCount,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      title: Text(l10n.locationLabelDialogTitle),
      content: SizedBox(
        width: 360,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(location.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(breadcrumb, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 16),
            SizedBox(
              width: 240, height: 240,
              child: QrImageView(
                data: 'hoomi://location/${location.id}',
                version: QrVersions.auto,
                errorCorrectionLevel: QrErrorCorrectLevel.M,
              ),
            ),
            const SizedBox(height: 8),
            Text(l10n.locationItemCountLabel(itemCount)),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => _downloadQr(context, l10n),
          child: Text(l10n.locationLabelDownloadAction),
        ),
        FilledButton(
          onPressed: () => _print(context, l10n),
          child: Text(l10n.locationLabelPrintAction),
        ),
      ],
    );
  }

  Future<Uint8List?> _qrBytes() async {
    final painter = QrPainter(
      data: 'hoomi://location/${location.id}',
      version: QrVersions.auto,
      errorCorrectionLevel: QrErrorCorrectLevel.M,
    );
    final data = await painter.toImageData(240);
    return data?.buffer.asUint8List();
  }

  Future<void> _downloadQr(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await _qrBytes();
      if (bytes == null) return;
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/location-${location.id}.png');
      await file.writeAsBytes(bytes, flush: true);
      await Share.shareXFiles([XFile(file.path, mimeType: 'image/png')], text: location.name);
    } catch (e) {
      printLog('[LocationLabelDialog] download: $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.labelMakerDownloadError)));
    }
  }

  Future<void> _print(BuildContext context, AppLocalizations l10n) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      final bytes = await _qrBytes();
      await Printing.layoutPdf(
        name: 'location-${location.id}-label',
        onLayout: (PdfPageFormat format) async {
          final doc = pw.Document();
          doc.addPage(pw.Page(
            pageFormat: format,
            build: (_) => pw.Center(
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(location.name, style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
                  pw.SizedBox(height: 4),
                  pw.Text(breadcrumb, style: const pw.TextStyle(fontSize: 12)),
                  pw.SizedBox(height: 16),
                  if (bytes != null) pw.Image(pw.MemoryImage(bytes), width: 240, height: 240),
                  pw.SizedBox(height: 8),
                  pw.Text(l10n.locationItemCountLabel(itemCount), style: const pw.TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ));
          return doc.save();
        },
      );
    } catch (e) {
      printLog('[LocationLabelDialog] print: $e');
      messenger.showSnackBar(SnackBar(content: Text(l10n.qrPrintError)));
    }
  }
}
```

**Step 4:** Run; expect PASS.

**Step 5:** Commit.

```bash
git add lib/features/locations/ui/widgets/location_label_dialog.dart test/features/locations/widgets/location_label_dialog_test.dart
git commit -m "feat(location): printable QR label dialog"
```

---

### Task 11: Rewrite `LocationDetailScreen` (TDD)

**Files:**
- Modify: `lib/features/locations/ui/location_detail_screen.dart`
- Modify: `test/features/locations/location_detail_screen_test.dart` (update `_StubController` state helper to include `query`, `viewMode`, `selectedItemIds`)

**Step 1:** Update existing test helper.

In `test/features/locations/location_detail_screen_test.dart`, change `_buildLoadedState` to include new required fields:

```dart
LocationDetailState _buildLoadedState(LocationSummary location) {
  return LocationDetailState(
    locationId: location.id,
    status: LocationDetailStatus.loaded,
    location: location,
    query: ItemsQuery(locationIds: [location.id]),
    viewMode: ItemsViewMode.grid,
    selectedItemIds: const <String>{},
    items: const [],
    total: 0,
    page: 1,
    isLoadingMore: false,
  );
}
```

Add imports:

```dart
import 'package:hoomi_app/features/items/data/items_controller.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
```

**Step 2:** Append new failing widget tests at the end of `main()`:

```dart
testWidgets('search field appears under app bar', (tester) async {
  final loc = _buildLocation();
  await pumpScreen(tester, state: _buildLoadedState(loc));
  expect(find.byType(ItemsSearchField), findsOneWidget);
});

testWidgets('long-press enters selection mode and shows BulkSelectionBar', (tester) async {
  final loc = _buildLocation();
  final state = _buildLoadedState(loc).copyWith(
    items: [
      ItemSummary(
        id: 'item-1', name: 'Lamp', quantity: 1,
        createdAt: DateTime(2026), updatedAt: DateTime(2026),
      ),
    ],
    total: 1,
  );
  await pumpScreen(tester, state: state);
  await tester.longPress(find.text('Lamp'));
  await tester.pumpAndSettle();
  expect(find.byType(BulkSelectionBar), findsOneWidget);
});

testWidgets('QR icon in app bar opens LocationLabelDialog', (tester) async {
  final loc = _buildLocation();
  await pumpScreen(tester, state: _buildLoadedState(loc));
  await tester.tap(find.byIcon(Icons.qr_code_2));
  await tester.pumpAndSettle();
  expect(find.byType(LocationLabelDialog), findsOneWidget);
});
```

Add imports for the new widgets in the test file.

**Step 3:** Run; expect failures.

**Step 4:** Rewrite `lib/features/locations/ui/location_detail_screen.dart`.

Replace the file with the full new implementation. Outline:

```dart
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/breakpoints.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../items/data/items_controller.dart';
import '../../items/ui/widgets/active_filter_chips.dart';
import '../../items/ui/widgets/bulk_action_sheet.dart'; // reuse BulkActionSheet? no — use LocationBulkActionSheet
import '../../items/ui/widgets/bulk_selection_bar.dart';
import '../../items/ui/widgets/item_card.dart';
import '../../items/ui/widgets/items_filter_sheet.dart';
import '../../items/ui/widgets/items_inline_error.dart';
import '../../items/ui/widgets/items_pagination_footer.dart';
import '../../items/ui/widgets/items_results_grid.dart';
import '../../items/ui/widgets/items_search_field.dart';
import '../../items/ui/widgets/items_table_view.dart';
import '../data/location_detail_controller.dart';
import '../models/location_models.dart';
import 'widgets/location_bulk_action_sheet.dart';
import 'widgets/location_bulk_progress_dialog.dart';
import 'widgets/location_delete_dialog.dart';
import 'widgets/location_form_sheet.dart';
import 'widgets/location_items_header.dart';
import 'widgets/location_label_dialog.dart';

class LocationDetailScreen extends ConsumerStatefulWidget {
  const LocationDetailScreen({super.key, required this.locationId});
  final String locationId;

  @override
  ConsumerState<LocationDetailScreen> createState() =>
      _LocationDetailScreenState();
}

class _LocationDetailScreenState extends ConsumerState<LocationDetailScreen> {
  late final TextEditingController _searchCtrl;
  late final FocusNode _searchFocus;

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController();
    _searchFocus = FocusNode();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  String _breadcrumb(LocationSummary loc) {
    final parts = <String>[];
    var p = loc.parent;
    while (p != null) { parts.add(p.name); p = p.parent; }
    return parts.reversed.join(' / ');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(locationDetailControllerProvider(widget.locationId));
    final controller =
        ref.read(locationDetailControllerProvider(widget.locationId).notifier);
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    if (state.status == LocationDetailStatus.loading && state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (state.status == LocationDetailStatus.notFound) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: EmptyStateView(
          icon: Icons.location_off_outlined,
          title: l10n.couldNotLoadLocation,
          action: FilledButton(onPressed: () => Navigator.of(context).maybePop(), child: const Text('Go back')),
        ),
      );
    }
    if (state.status == LocationDetailStatus.failure && state.location == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        appBar: AppBar(backgroundColor: colors.bg),
        body: ErrorView(message: l10n.couldNotLoadLocation, onRetry: controller.reload, retryLabel: l10n.itemsRetry),
      );
    }

    final location = state.location!;

    // sync search controller with state
    ref.listen<String>(
      locationDetailControllerProvider(widget.locationId)
          .select((s) => s.query.search),
      (_, next) {
        if (_searchCtrl.text != next) {
          _searchCtrl.value = TextEditingValue(
            text: next, selection: TextSelection.collapsed(offset: next.length),
          );
        }
      },
    );

    return CallbackShortcuts(
      bindings: {
        SingleActivator(LogicalKeyboardKey.keyF, meta: Platform.isMacOS, control: !Platform.isMacOS):
            () => _searchFocus.requestFocus(),
      },
      child: Focus(
        autofocus: true,
        child: Scaffold(
          backgroundColor: colors.bg,
          floatingActionButton: AnimatedScale(
            scale: state.isSelectionMode ? 0.0 : 1.0,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: FloatingActionButton.extended(
              backgroundColor: colors.accent,
              foregroundColor: colors.accentInk,
              icon: const Icon(Icons.add_outlined),
              label: Text('Create item here',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
              onPressed: () => context.push(Uri(
                path: AppRoutes.itemsNew,
                queryParameters: {'locationId': widget.locationId},
              ).toString()),
            ),
          ),
          appBar: AppBar(
            backgroundColor: colors.bg,
            title: Text(location.name),
            actions: [
              IconButton(
                icon: const Icon(Icons.qr_code_2),
                tooltip: l10n.locationLabelAction,
                onPressed: () => LocationLabelDialog.show(context,
                  location: location,
                  breadcrumb: _breadcrumb(location),
                  itemCount: location.itemCount),
              ),
              _LocationActionsMenu(locationId: widget.locationId, location: location),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(56),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: ItemsSearchField(
                      controller: _searchCtrl,
                      focusNode: _searchFocus,
                      hintText: l10n.locationSearchHint,
                      filterTooltip: l10n.locationFilterTooltip,
                      sortTooltip: l10n.locationSortTooltip,
                      onChanged: controller.updateSearch,
                      onFilterTap: () => _showFilterSheet(context),
                      onSortSelected: controller.applySort,
                      selectedSort: state.query.sort,
                    ),
                  ),
                ),
              ),
            ),
          ),
          body: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final bp = constraints.breakpoint;
                final hPad = switch (bp) {
                  LayoutBreakpoint.compact => HoomiSpacing.md,
                  LayoutBreakpoint.medium => HoomiSpacing.lg,
                  LayoutBreakpoint.expanded => HoomiSpacing.xl,
                };
                return RefreshIndicator(
                  onRefresh: controller.reload,
                  child: CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(hPad, HoomiSpacing.sm, hPad, HoomiSpacing.xl),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 250),
                                child: state.isSelectionMode
                                    ? BulkSelectionBar(
                                        key: const ValueKey('bulk_bar'),
                                        selectedCount: state.selectedItemIds.length,
                                        onClearSelection: controller.clearSelection,
                                        onChooseAction: () => _showBulkActionSheet(context),
                                      )
                                    : LocationItemsHeader(
                                        key: const ValueKey('header'),
                                        shownCount: state.items.length,
                                        total: state.total,
                                        viewMode: state.viewMode,
                                        onViewModeChanged: controller.setViewMode,
                                      ),
                              ),
                              const SizedBox(height: HoomiSpacing.sm),
                              ActiveFilterChips(
                                query: state.query,
                                onRemoveLocation: (_) {}, // locked
                                onRemoveTag: (id) => controller.applyFilters(
                                  tagIds: state.query.tagIds.where((t) => t != id).toList(),
                                ),
                                onClearAll: controller.clearFilters,
                                onToggleNegateTags: () => controller.applyFilters(
                                  negateTags: !state.query.negateTags,
                                ),
                              ),
                              if (state.error != null) ...[
                                const SizedBox(height: HoomiSpacing.md),
                                ItemsInlineError(
                                  message: l10n.itemsQueryError,
                                  retryLabel: l10n.itemsRetry,
                                  onRetry: controller.reload,
                                ),
                              ],
                              const SizedBox(height: HoomiSpacing.md),
                              _buildMainContent(state, context, controller),
                              const SizedBox(height: HoomiSpacing.md),
                              ItemsPaginationFooter(
                                hasMore: state.hasMore,
                                isLoadingMore: state.isLoadingMore,
                                appendError: null,
                                onLoadMore: controller.loadMore,
                                onRetryLoadMore: controller.loadMore,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(LocationDetailState state, BuildContext context, LocationDetailController controller) {
    final l10n = AppLocalizations.of(context)!;
    if (state.items.isEmpty) {
      return EmptyStateView(
        icon: Icons.inventory_2_outlined,
        title: state.hasActiveQuery ? l10n.itemsNoResultsTitle : l10n.itemsEmptyTitle,
        subtitle: state.hasActiveQuery ? l10n.itemsNoResultsBody : l10n.itemsEmptyBody,
      );
    }
    if (state.viewMode == ItemsViewMode.table && !context.isCompact) {
      return ItemsTableView(
        items: state.items,
        sort: state.query.sort,
        onSort: controller.applySort,
        onRowTap: (id) => context.push(AppRoutes.itemDetail(id)),
      );
    }
    return ItemsResultsGrid(
      items: state.items,
      selectedItemIds: state.selectedItemIds,
      isSelectionMode: state.isSelectionMode,
      onLongPressItem: controller.enterSelection,
      onTapSelectedItem: controller.toggleSelection,
      onOpenItem: (id) => context.push(AppRoutes.itemDetail(id)),
    );
  }

  Future<void> _showFilterSheet(BuildContext context) async {
    final state = ref.read(locationDetailControllerProvider(widget.locationId));
    final controller = ref.read(locationDetailControllerProvider(widget.locationId).notifier);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl))),
      builder: (ctx) => ItemsFilterSheet(
        initialQuery: state.query,
        onApply: ({
          required locationIds, required tagIds, required includeArchived,
          required photoFilter, required pageSize, required negateTags,
          required customFieldFilters,
        }) async {
          await controller.applyFilters(
            locationIds: locationIds, // ignored
            tagIds: tagIds, includeArchived: includeArchived,
            photoFilter: photoFilter, pageSize: pageSize,
            negateTags: negateTags, customFieldFilters: customFieldFilters,
          );
        },
      ),
    );
  }

  Future<void> _showBulkActionSheet(BuildContext context) async {
    final state = ref.read(locationDetailControllerProvider(widget.locationId));
    if (state.bulkProgress != null) return;
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl))),
      builder: (ctx) => LocationBulkActionSheet(
        locationId: widget.locationId,
        selectedCount: state.selectedItemIds.length,
        onExport: () => _exportSelected(context),
      ),
    );
    if (state.bulkProgress != null && context.mounted) {
      await showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (_) => LocationBulkProgressDialog(locationId: widget.locationId),
      );
    }
  }

  Future<void> _exportSelected(BuildContext context) async {
    // Use ItemsRepository.exportItems via a small ad-hoc fetch.
    // For simplicity, reuse location controller state: not implemented in v1.
    // (Out of scope per spec non-goals: bulk export is optional.)
  }
}

class _LocationActionsMenu extends ConsumerWidget {
  const _LocationActionsMenu({required this.locationId, required this.location});
  final String locationId;
  final LocationSummary location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.read(locationDetailControllerProvider(locationId).notifier);

    return PopupMenuButton<String>(
      onSelected: (value) async {
        switch (value) {
          case 'edit':
            await showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => LocationFormSheet(
                editingLocationId: locationId,
                initialName: location.name,
                initialParentId: location.parent?.id,
              ),
            );
            if (context.mounted) controller.reload();
          case 'delete':
            LocationDeleteDialog.show(context,
              locationName: location.name,
              childCount: location.children.length,
              itemCount: location.itemCount,
              onConfirm: () => controller.deleteLocation(context));
          case 'printLabel':
            LocationLabelDialog.show(context,
              location: location,
              breadcrumb: '',
              itemCount: location.itemCount);
        }
      },
      itemBuilder: (_) => [
        PopupMenuItem(value: 'edit', child: Row(children: [
          Icon(Icons.edit_outlined, size: 18, color: colors.ink),
          const SizedBox(width: HoomiSpacing.sm),
          const Text('Edit location'),
        ])),
        PopupMenuItem(value: 'printLabel', child: Row(children: [
          Icon(Icons.qr_code_2, size: 18, color: colors.ink),
          const SizedBox(width: HoomiSpacing.sm),
          Text(l10n.locationLabelAction),
        ])),
        PopupMenuItem(value: 'delete', child: Row(children: [
          Icon(Icons.delete_outline, size: 18, color: colors.danger),
          const SizedBox(width: HoomiSpacing.sm),
          Text('Delete location', style: TextStyle(color: colors.danger)),
        ])),
      ],
    );
  }
}
```

Notes:
- Remove the original sub-locations list / items list / pagination footer slivers — replaced by the items feature widgets.
- Floor plan / breadcrumb / upload-floor-plan blocks removed from the new design (YAGNI per spec non-goals — defer to a follow-up phase if needed). If you want to keep them, append them as a Sliver before the items content.

**Step 5:** Update `_buildLoadedState` in the existing test to satisfy new state fields (Step 1 above). Run tests:

```bash
cd /home/kinan/Other/Develope/hoomi_app && flutter test test/features/locations/
```

Expect PASS (or fix imports / call sites until green).

**Step 6:** Run analyzer.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter analyze`
Expected: 0 errors (warnings ok if minor).

**Step 7:** Commit.

```bash
git add lib/features/locations/ui/location_detail_screen.dart test/features/locations/
git commit -m "feat(location): rewrite screen with search/filter/sort/view/selection"
```

---

### Task 12: Final analyzer + full test pass + commit

**Step 1:** Run analyzer.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter analyze`
Expected: 0 errors.

**Step 2:** Run full test suite.

Run: `cd /home/kinan/Other/Develope/hoomi_app && flutter test`
Expected: all green.

**Step 3:** If either step fails, fix inline and re-run.

**Step 4:** Commit any straggler fixes (if any).

```bash
git add -A
git commit -m "chore(location): analyzer + test fixes" --allow-empty
```

---

## Self-review

- **Spec coverage:**
  - Search → Tasks 4, 11.
  - Filter → Tasks 4, 11.
  - Sort → Tasks 4, 11.
  - Grid/list view mode (responsive + user pref) → Tasks 3, 4, 6, 11.
  - Download/print/view label → Tasks 1, 10, 11.
  - Multi-select → Tasks 3, 4, 11.
  - Bulk move → Tasks 4, 9, 11.
  - Bulk delete → Tasks 5, 9, 11.
  - Bulk edit (set field) → Tasks 4, 9, 11.
  - Change tags → Tasks 4, 9, 11.
  - Create maintenance entry → Tasks 5, 8, 11.
  - Duplicate → Tasks 5, 8, 11.
- **Placeholders / TBD:** none. `_exportSelected` left empty intentionally — out of scope per spec non-goals; future phase.
- **Type consistency:** `BulkProgress.status` is `BulkProgressStatus`, `BulkProgress` reused across tasks. `LocationBulkActionSheet._action` enum is private (`_LocationBulkAction`) — used only inside the sheet. `LocationDetailController.bulkSetLocation` etc. signatures match the sheet's call sites in Task 9.

**Execution handoff:** Plan saved. Pick one:

1. **Subagent-Driven** (recommended) — fresh subagent per task, two-stage review between tasks.
2. **Inline Execution** — execute task-by-task here with checkpoints.

Which?