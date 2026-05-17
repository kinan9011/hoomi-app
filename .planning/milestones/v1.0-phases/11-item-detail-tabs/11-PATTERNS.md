# Phase 11: Item Detail Tabs, Lending, Activity, Condition History - Pattern Map

**Mapped:** 2026-05-14
**Files analyzed:** 14
**Analogs found:** 14 / 14

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/items/models/item_models.dart` | model | CRUD | same file (existing pattern) | exact |
| `lib/features/items/data/items_repository.dart` | service | request-response | same file (existing methods) | exact |
| `lib/features/items/data/item_detail_controller.dart` | controller | request-response | same file (modify) | exact |
| `lib/features/items/data/maintenance_tab_controller.dart` | controller | CRUD | `item_detail_controller.dart` | exact |
| `lib/features/items/data/lending_tab_controller.dart` | controller | CRUD | `item_detail_controller.dart` | exact |
| `lib/features/items/data/activity_tab_controller.dart` | controller | request-response + pagination | `item_detail_controller.dart` | role-match |
| `lib/features/items/data/condition_history_tab_controller.dart` | controller | request-response | `item_detail_controller.dart` | exact |
| `lib/features/items/ui/item_detail_screen.dart` | component | request-response | same file (restructure) | exact |
| `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` | component | CRUD | `item_maintenance_timeline.dart` + `items_filter_sheet.dart` | role-match |
| `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` | component | CRUD | `item_maintenance_timeline.dart` + `items_filter_sheet.dart` | role-match |
| `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` | component | request-response | `item_maintenance_timeline.dart` | role-match |
| `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart` | component | request-response | `item_maintenance_timeline.dart` | role-match |
| `lib/l10n/app_en.arb` / `app_ar.arb` | config | — | same files (existing keys) | exact |
| `test/features/items/*_tab_controller_test.dart` (×4 new) | test | — | `item_detail_controller_test.dart` | exact |

---

## Pattern Assignments

### `lib/features/items/models/item_models.dart` (model, CRUD — extend)

**Analog:** same file, existing `MaintenanceEntrySummary` and `ItemDetail` classes.

**File header / part directives** (lines 1–6):
```dart
// ignore_for_file: invalid_annotation_target

import 'package:freezed_annotation/freezed_annotation.dart';

part 'item_models.freezed.dart';
part 'item_models.g.dart';
```

**Freezed model pattern with nullable DateTime** (lines 334–358 — `MaintenanceEntrySummary`):
```dart
@freezed
class MaintenanceEntrySummary with _$MaintenanceEntrySummary {
  const factory MaintenanceEntrySummary({
    required String id,
    required String itemId,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? completedDate,
    @JsonKey(
      fromJson: _nullableDateTimeFromJson,
      toJson: _nullableDateTimeToJson,
    )
    DateTime? scheduledDate,
    required String name,
    String? description,
    @JsonKey(fromJson: _numFromJson, toJson: _numToJson) @Default(0) num cost,
    @Default(0) int recurringIntervalDays,
    String? itemName,
    String? itemID,
  }) = _MaintenanceEntrySummary;

  factory MaintenanceEntrySummary.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceEntrySummaryFromJson(json);
}
```

**Freezed model with `includeIfNull: false` request fields** (lines 362–378 — `ItemCreateRequest`):
```dart
@freezed
class ItemCreateRequest with _$ItemCreateRequest {
  const factory ItemCreateRequest({
    @JsonKey(includeIfNull: false) String? parentId,
    required String name,
    @Default(1) int quantity,
    @Default('') String description,
    required String locationId,
    @Default(<String>[]) List<String> tagIds,
    @Default('') String serialNumber,
    @Default('') String itemType,
    @Default('') String condition,
    @Default(false) bool skipDuplicateCheck,
    @JsonKey(includeIfNull: false) String? barcode,
  }) = _ItemCreateRequest;

  factory ItemCreateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemCreateRequestFromJson(json);
}
```

**Nullable DateTime helpers** (lines 493–515 — reuse as-is for all new models):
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

**New models to add** — follow the `MaintenanceEntrySummary` pattern exactly. Critical notes:
- `ConditionEntry` fields use `@JsonKey(name: 'item_id')` and `@JsonKey(name: 'created_at')` (Ent ORM snake_case — do NOT forget these or all fields silently become null).
- `LendingRecord` needs a computed getter `bool get isReturned => returnedDate != null;` — add `const LendingRecord._();` before the factory to enable it (same pattern as `ItemAttachment._()` at line 95 and `ItemDetail._()` at line 118).
- `ActivityLogPage` pagination model mirrors `ItemsPage` (lines 206–216).

---

### `lib/features/items/data/items_repository.dart` (service, request-response — extend)

**Analog:** same file.

**File header and provider** (lines 1–10):
```dart
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/dio_provider.dart';
import '../models/item_models.dart';

final itemsRepositoryProvider = Provider<ItemsRepository>((ref) {
  return ItemsRepository(ref.read(dioProvider));
});
```

**List response method pattern** (lines 84–94 — `fetchItemPath`):
```dart
Future<List<ItemPathEntry>> fetchItemPath(String id) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>('/api/v1/items/$id/path'),
  );

  final data = response.data ?? const <dynamic>[];
  return data
      .whereType<Map<String, dynamic>>()
      .map(ItemPathEntry.fromJson)
      .toList(growable: false);
}
```

**Object response method pattern** (lines 39–45 — `fetchItem`):
```dart
Future<ItemDetail> fetchItem(String id) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/items/$id'),
  );
  return ItemDetail.fromJson(response.data ?? const {});
}
```

**POST with body** (lines 47–56 — `createItem`):
```dart
Future<ItemSummary> createItem(ItemCreateRequest request) async {
  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/items',
      data: request.toJson(),
    ),
  );
  return ItemSummary.fromJson(response.data ?? const {});
}
```

**DELETE (204 No Content)** (lines 80–82):
```dart
Future<void> deleteItem(String id) async {
  await _guard(() => _dio.delete<void>('/api/v1/items/$id'));
}
```

**`_guard` method** (lines 164–176 — copy unchanged to keep error mapping consistent):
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

**New methods to add** — follow these exact patterns:
- `fetchItemMaintenance` (lines 96–106) as template for `fetchLendingRecords` and `fetchConditionEntries` (list → `whereType<Map>().map(X.fromJson).toList`).
- `fetchItem` as template for `createLendingRecord`, `markLendingReturned`, `createMaintenanceEntry`, `updateMaintenanceEntry` (object responses).
- `deleteItem` as template for `deleteLendingRecord`, `deleteMaintenanceEntry` (void/204).
- Activity uses `queryParameters: {'page': page, 'pageSize': pageSize, if (eventType != null) 'eventType': eventType}` — copy the pattern from `fetchItems` (line 17–26) for query params.

---

### `lib/features/items/data/item_detail_controller.dart` (controller — modify)

**What to remove:** `maintenance` field from `ItemDetailState` (lines 19, 33, 45, 60, 76, 185, 201–204), `fetchItemMaintenance` call from `_loadDetail` (line 185), and all `ItemMaintenanceTimeline` references in the screen.

**State class pattern** (lines 13–87 — copy for all 4 new tab controllers):
```dart
class ItemDetailState {
  const ItemDetailState({
    required this.itemId,
    required this.status,
    this.detail,
    required this.path,
    required this.maintenance,    // REMOVE this field
    required this.isRefreshing,
    this.error,
    required this.deleteStatus,
    this.deleteError,
    required this.mediaMutationStatus,
    this.mediaMutationError,
  });

  const ItemDetailState.initial(String itemId)  // named constructor for initial state
    : itemId = itemId,
      status = ItemDetailStatus.initial,
      // ...all fields set to defaults...
```

**Provider declaration pattern** (lines 89–95 — copy for new controllers, but WITHOUT `..load()`):
```dart
final itemDetailControllerProvider = StateNotifierProvider.family
    <ItemDetailController, ItemDetailState, String>((ref, itemId) {
      return ItemDetailController(
        itemId: itemId,
        repository: ref.read(itemsRepositoryProvider),
      )..load();   // <-- OMIT ..load() for lazy tab controllers
    });
```

**Controller constructor pattern** (lines 97–103):
```dart
class ItemDetailController extends StateNotifier<ItemDetailState> {
  ItemDetailController({
    required String itemId,
    required ItemsRepository repository,
  }) : _repository = repository,
       super(ItemDetailState.initial(itemId));

  final ItemsRepository _repository;
```

**Mutation helper pattern** (lines 218–238 — `_runMediaMutation`):
```dart
Future<void> _runMediaMutation(
  Future<ItemDetail> Function() action,
) async {
  state = state.copyWith(
    mediaMutationStatus: ItemMediaMutationStatus.submitting,
    clearMediaMutationError: true,
  );
  try {
    final detail = await action();
    state = state.copyWith(
      detail: detail,
      mediaMutationStatus: ItemMediaMutationStatus.success,
    );
  } catch (error) {
    state = state.copyWith(
      mediaMutationStatus: ItemMediaMutationStatus.failure,
      mediaMutationError: error,
    );
  }
}
```
Copy this pattern for `_runMutation` in each new tab controller (create/update/delete/markReturned).

**Error handling with `NotFoundException`** (lines 195–215 — `_loadDetail`):
```dart
} catch (error) {
  if (error is NotFoundException) {
    state = state.copyWith(
      status: ItemDetailStatus.notFound,
      clearDetail: !refreshing,
      // ...reset lists to empty on notFound...
    );
    return;
  }
  state = state.copyWith(
    status: state.detail == null ? ItemDetailStatus.failure : state.status,
    error: error,
    isRefreshing: false,
  );
}
```

---

### `lib/features/items/data/maintenance_tab_controller.dart` (controller, CRUD — new)
### `lib/features/items/data/lending_tab_controller.dart` (controller, CRUD — new)
### `lib/features/items/data/condition_history_tab_controller.dart` (controller, request-response — new)

**Analog:** `lib/features/items/data/item_detail_controller.dart` (entire file).

All three follow the exact same structure. Key differences from `ItemDetailController`:

1. **Provider — no `..load()`** (lazy load triggered by widget `initState`):
```dart
final maintenanceTabControllerProvider = StateNotifierProvider.family
    <MaintenanceTabController, MaintenanceTabState, String>((ref, itemId) {
  return MaintenanceTabController(
    itemId: itemId,
    repository: ref.read(itemsRepositoryProvider),
  );
  // NO ..load() here — widget calls load() in initState via addPostFrameCallback
});
```

2. **State enum pattern** (copy from `item_detail_controller.dart` lines 7–11):
```dart
enum MaintenanceTabStatus { initial, loading, loaded, failure }
enum MaintenanceMutationStatus { idle, submitting, success, failure }
```

3. **State class named constructor** (copy `ItemDetailState.initial` pattern, lines 28–39):
```dart
const MaintenanceTabState.initial(String itemId)
  : itemId = itemId,
    status = MaintenanceTabStatus.initial,
    entries = const <MaintenanceEntrySummary>[],
    isSubmitting = false,
    error = null,
    mutationError = null;
```

4. **`copyWith` with `clearX` bool flags** (lines 55–86 — copy the pattern for nullable error clearing):
```dart
MaintenanceTabState copyWith({
  MaintenanceTabStatus? status,
  List<MaintenanceEntrySummary>? entries,
  bool? isSubmitting,
  Object? error,
  bool clearError = false,
  Object? mutationError,
  bool clearMutationError = false,
}) {
  return MaintenanceTabState(
    itemId: itemId,
    status: status ?? this.status,
    entries: entries ?? this.entries,
    isSubmitting: isSubmitting ?? this.isSubmitting,
    error: clearError ? null : (error ?? this.error),
    mutationError: clearMutationError ? null : (mutationError ?? this.mutationError),
  );
}
```

---

### `lib/features/items/data/activity_tab_controller.dart` (controller, pagination — new)

**Analog:** `lib/features/items/data/item_detail_controller.dart` + `ItemsQuery` pagination pattern from `item_models.dart` lines 231–278.

Same provider/controller structure, plus:

**Pagination + filter state fields:**
```dart
class ActivityTabState {
  const ActivityTabState.initial(String itemId)
    : itemId = itemId,
      status = ActivityTabStatus.initial,
      entries = const <ActivityLogEntry>[],
      currentPage = 1,
      totalCount = 0,
      pageSize = 25,
      selectedFilter = null,  // null = "All"
      isLoadingMore = false,
      error = null;

  final String? selectedFilter;   // eventType string or null for "All"
  final int currentPage;
  final int totalCount;
  final int pageSize;
  final bool isLoadingMore;
  // ...
  bool get hasMore => entries.length < totalCount;
}
```

**Filter change resets page** — in `setFilter()`:
```dart
Future<void> setFilter(String? eventType) async {
  state = state.copyWith(
    selectedFilter: eventType,
    entries: const [],   // clear list
    currentPage: 1,      // reset page
    clearError: true,
  );
  await _fetch(page: 1, replacing: true);
}
```

**Load-more appends** — in `loadMore()`:
```dart
Future<void> loadMore() async {
  if (!state.hasMore || state.isLoadingMore) return;
  state = state.copyWith(isLoadingMore: true);
  await _fetch(page: state.currentPage + 1, replacing: false);
}
```

---

### `lib/features/items/ui/item_detail_screen.dart` (component — restructure)

**Analog:** same file (252 lines, all read above).

**Loading/error/notFound guard pattern** (lines 34–72 — keep exactly):
```dart
if (state.status == ItemDetailStatus.loading && state.detail == null) {
  return Scaffold(body: LoadingView(...));
}
if (state.status == ItemDetailStatus.notFound && state.detail == null) {
  return Scaffold(body: Center(child: EmptyStateView(...)));
}
if (state.status == ItemDetailStatus.failure && state.detail == null) {
  return Scaffold(body: ErrorView(...));
}
final detail = state.detail;
if (detail == null) return const SizedBox.shrink();
```

**Restructure target** — replace the `Scaffold` at line 74 with:
```dart
return DefaultTabController(
  length: 5,
  child: Scaffold(
    appBar: AppBar(
      // existing app bar actions (back, edit, delete, share)
      bottom: const TabBar(
        tabs: [
          Tab(text: '...Details'),
          Tab(text: '...Maintenance'),
          Tab(text: '...Lending'),
          Tab(text: '...Activity'),
          Tab(text: '...Condition'),
        ],
      ),
    ),
    body: TabBarView(
      children: [
        DetailsTabView(itemId: itemId, detail: detail, path: state.path),
        MaintenanceTabView(itemId: itemId),
        LendingTabView(itemId: itemId),
        ActivityTabView(itemId: itemId),
        ConditionHistoryTabView(itemId: itemId),
      ],
    ),
  ),
);
```

**Tab strings** — use `AppLocalizations` keys; add to ARB files.

---

### `lib/features/items/ui/widgets/tabs/maintenance_tab_view.dart` (component, CRUD — new)
### `lib/features/items/ui/widgets/tabs/lending_tab_view.dart` (component, CRUD — new)
### `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` (component, request-response — new)
### `lib/features/items/ui/widgets/tabs/condition_history_tab_view.dart` (component, request-response — new)

**Analog 1:** `lib/features/items/ui/widgets/item_maintenance_timeline.dart` — list rendering with `HoomiCard`, `EmptyStateView`, `DateFormat`.

**Analog 2:** `lib/features/items/ui/widgets/items_filter_sheet.dart` — `ConsumerStatefulWidget` pattern, `viewInsets.bottom` keyboard handling, `SingleChildScrollView` with `mainAxisSize: MainAxisSize.min`.

**ConsumerStatefulWidget + AutomaticKeepAliveClientMixin class signature:**
```dart
class MaintenanceTabView extends ConsumerStatefulWidget {
  const MaintenanceTabView({super.key, required this.itemId});
  final String itemId;

  @override
  ConsumerState<MaintenanceTabView> createState() => _MaintenanceTabViewState();
}

class _MaintenanceTabViewState extends ConsumerState<MaintenanceTabView>
    with AutomaticKeepAliveClientMixin {

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(maintenanceTabControllerProvider(widget.itemId).notifier).load();
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — first line, always
    final state = ref.watch(maintenanceTabControllerProvider(widget.itemId));
    // ... render based on state.status ...
  }
}
```

**Tab body loading/error/empty pattern** (mirror `item_detail_screen.dart` guard + `item_maintenance_timeline.dart` empty state):
```dart
// Inside build(), after super.build(context):
if (state.status == MaintenanceTabStatus.loading) {
  return const Center(child: CircularProgressIndicator());
}
if (state.status == MaintenanceTabStatus.failure) {
  return ErrorView(
    message: l10n.maintenanceLoadError,
    retryLabel: l10n.itemDetailRetry,
    onRetry: () => ref.read(maintenanceTabControllerProvider(widget.itemId).notifier).load(),
  );
}
if (state.entries.isEmpty) {
  return EmptyStateView(
    icon: Icons.build_circle_outlined,
    title: l10n.noMaintenanceHistoryTitle,
    subtitle: l10n.noMaintenanceHistoryBody,
    action: FilledButton.icon(
      onPressed: () => _showMaintenanceForm(context),
      icon: const Icon(Icons.add),
      label: Text(l10n.addMaintenance),
    ),
  );
}
```

**Date formatting** (from `item_maintenance_timeline.dart` lines 18–19):
```dart
final locale = Localizations.localeOf(context).toLanguageTag();
final dateFormat = DateFormat.yMMMd(locale);
```

**List tile rendering** (from `item_maintenance_timeline.dart` lines 39–53):
```dart
for (var index = 0; index < entries.length; index++) ...[
  if (index > 0) const Divider(height: HoomiSpacing.lg),
  ListTile(
    contentPadding: EdgeInsets.zero,
    leading: const Icon(Icons.build_outlined),
    title: Text(entries[index].name),
    subtitle: Text(dateFormat.format(...)),
  ),
],
```

**HoomiCard wrapper** (from `item_maintenance_timeline.dart` lines 21–58):
```dart
return HoomiCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(l10n.maintenanceHistoryTitle,
          style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: HoomiSpacing.md),
      // ... content ...
    ],
  ),
);
```

---

### Bottom Sheet Form (maintenance + lending forms)

**Analog:** `lib/features/items/ui/widgets/items_filter_sheet.dart` — the best bottom sheet form analog with keyboard handling.

**`showModalBottomSheet` call pattern** (lines 214–229 of `items_filter_sheet.dart`):
```dart
Future<void> _showMaintenanceForm(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(HoomiSpacing.radiusXl),
      ),
    ),
    builder: (context) => MaintenanceFormSheet(itemId: widget.itemId),
  );
}
```

**Sheet widget keyboard padding** (lines 54–58 of `items_filter_sheet.dart`):
```dart
final viewInsets = MediaQuery.viewInsetsOf(context);
return Padding(
  padding: EdgeInsets.fromLTRB(
    HoomiSpacing.md,
    HoomiSpacing.lg,
    HoomiSpacing.md,
    viewInsets.bottom + HoomiSpacing.lg,  // keyboard avoidance
  ),
  child: SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [ ... ],
    ),
  ),
);
```

**Submit button pattern** (lines 147–163 of `items_filter_sheet.dart`):
```dart
SizedBox(
  width: double.infinity,
  child: FilledButton.icon(
    onPressed: _isSubmitting ? null : _handleSubmit,  // disable during submit
    icon: const Icon(Icons.check),
    label: Text(l10n.save),
  ),
),
```

**Sheet class signature** — use `ConsumerStatefulWidget` (not `StatelessWidget`) since forms need local field state + `ref`:
```dart
class MaintenanceFormSheet extends ConsumerStatefulWidget {
  const MaintenanceFormSheet({
    super.key,
    required this.itemId,
    this.existing,  // null = create, non-null = edit
  });
  final String itemId;
  final MaintenanceEntrySummary? existing;

  @override
  ConsumerState<MaintenanceFormSheet> createState() => _MaintenanceFormSheetState();
}
```

---

### `lib/l10n/app_en.arb` / `app_ar.arb` (config — extend)

**Analog:** same files (existing keys follow flat key naming with camelCase).

**Key naming pattern** (from existing ARB — no nesting, camelCase, descriptive):
```
"tabDetails": "Details"
"tabMaintenance": "Maintenance"
"tabLending": "Lending"
"tabActivity": "Activity"
"tabConditionHistory": "Condition History"
"lendingBorrowerName": "Borrower Name"
"lendingLentDate": "Lend Date"
"lendingExpectedReturn": "Expected Return"
"lendingMarkReturned": "Mark as Returned"
"lendingStatusActive": "Active"
"lendingStatusReturned": "Returned"
"activityFilterAll": "All"
"activityFilterMoves": "Moves"
"activityFilterFieldChanges": "Field Changes"
"conditionNew": "New"
"conditionGood": "Good"
"conditionFair": "Fair"
"conditionPoor": "Poor"
```

---

### Test files: `*_tab_controller_test.dart` (×4 new)

**Analog:** `test/features/items/item_detail_controller_test.dart` (146 lines, all read above).

**Mock + setUp pattern** (lines 10–45):
```dart
class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  late _MockItemsRepository repository;
  late MaintenanceTabController controller;

  setUp(() {
    repository = _MockItemsRepository();
    controller = MaintenanceTabController(
      itemId: 'item-1',
      repository: repository,
    );
    // NOTE: no controller.load() here — test calls it explicitly
  });
```

**State transition assertion pattern** (lines 47–74):
```dart
test('load transitions to loaded with entries', () async {
  when(() => repository.fetchItemMaintenance('item-1'))
      .thenAnswer((_) async => const [MaintenanceEntrySummary(...)]);

  await controller.load();

  expect(controller.state.status, MaintenanceTabStatus.loaded);
  expect(controller.state.entries.single.name, 'Replace bulb');
});
```

**Widget test override pattern** (lines 15–31 of `item_detail_screen_test.dart`):
```dart
class _TestMaintenanceTabController extends MaintenanceTabController {
  _TestMaintenanceTabController({required this.initialState})
    : super(itemId: initialState.itemId, repository: _FakeItemsRepository()) {
    state = initialState;
  }
  final MaintenanceTabState initialState;

  @override
  Future<void> load() async {}  // prevents real API calls in widget tests
}
```

**ProviderScope override pattern** (lines 67–80 of `item_detail_screen_test.dart`):
```dart
await tester.pumpWidget(
  ProviderScope(
    overrides: [
      maintenanceTabControllerProvider(
        state.itemId,
      ).overrideWith((ref) => controller),
    ],
    child: const MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MaintenanceTabView(itemId: 'item-1'),
    ),
  ),
);
```

**Repository test `_RecordingAdapter` pattern** (lines 41–78 of `items_repository_test.dart`) — extend the existing `items_repository_test.dart` in-place; add test groups for new methods following the same `_RecordingAdapter` setup.

---

## Shared Patterns

### `_guard()` error mapping
**Source:** `lib/features/items/data/items_repository.dart` lines 164–176
**Apply to:** All new repository methods (copy `_guard` verbatim — do not inline try/catch).

### `_nullableDateTimeFromJson` / `_nullableDateTimeToJson`
**Source:** `lib/features/items/models/item_models.dart` lines 493–515
**Apply to:** All new model classes that have `DateTime?` fields. These helpers already handle the Go zero-time sentinel `0001-01-01T00:00:00Z` which will appear in maintenance/lending date fields.

### `EmptyStateView` + `HoomiCard` + `ErrorView`
**Source:** `lib/core/widgets/` (already imported in `item_maintenance_timeline.dart` lines 4–6)
**Apply to:** All 4 tab view widgets for empty, error, and content states.

### Localization access
**Source:** All existing widgets — `final l10n = AppLocalizations.of(context)!;` (first line of `build`).
**Apply to:** All new widgets.

### `HoomiSpacing` constants
**Source:** `lib/core/theme/hoomi_spacing.dart` (imported everywhere).
**Apply to:** All new widgets — use `HoomiSpacing.md`, `HoomiSpacing.lg`, `HoomiSpacing.radiusXl` for consistent spacing and border radii.

---

## No Analog Found

None — all files have close analogs in the codebase.

---

## Metadata

**Analog search scope:** `lib/features/items/`, `lib/features/payments/`, `test/features/items/`
**Files scanned:** 12 source files read directly
**Pattern extraction date:** 2026-05-14
