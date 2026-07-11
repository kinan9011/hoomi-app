# Phase 42: Item Detail Completeness - Pattern Map

**Mapped:** 2026-05-20
**Files analyzed:** 9 new/modified files
**Analogs found:** 9 / 9

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/items/models/item_models.dart` | model | CRUD | self (extend existing) | exact |
| `lib/features/items/data/items_repository.dart` | service | request-response | self (extend existing) | exact |
| `lib/features/items/data/item_detail_controller.dart` | service | request-response | self (extend existing) | exact |
| `lib/features/items/data/move_history_tab_controller.dart` | service | request-response + pagination | `lib/features/items/data/activity_tab_controller.dart` | exact |
| `lib/features/items/ui/widgets/tabs/move_history_tab_view.dart` | component | request-response + pagination | `lib/features/items/ui/widgets/tabs/activity_tab_view.dart` | exact |
| `lib/features/items/ui/widgets/item_qr_card.dart` | component | batch (render + print) | `lib/core/widgets/hoomi_card.dart` | role-match |
| `lib/features/items/ui/widgets/item_detail_sections.dart` | component | request-response | self (extend existing) | exact |
| `lib/features/items/ui/widgets/duplicate_item_dialog.dart` | component | request-response | self (extend existing) | exact |
| `lib/l10n/app_en.arb` | config | — | self (extend existing) | exact |

---

## Pattern Assignments

### `lib/features/items/data/move_history_tab_controller.dart` (service, pagination)

**Analog:** `lib/features/items/data/activity_tab_controller.dart`

**State class pattern** (lines 6-73):
```dart
enum MoveHistoryTabStatus { initial, loading, loaded, failure }

class MoveHistoryTabState {
  const MoveHistoryTabState({
    required this.itemId,
    required this.status,
    required this.items,
    this.nextCursor,
    required this.isLoadingMore,
    this.error,
  });

  const MoveHistoryTabState.initial(String itemId)
      : itemId = itemId,
        status = MoveHistoryTabStatus.initial,
        items = const [],
        nextCursor = null,
        isLoadingMore = false,
        error = null;

  final String itemId;
  final MoveHistoryTabStatus status;
  final List<ItemMoveEvent> items;
  final String? nextCursor;
  final bool isLoadingMore;
  final Object? error;

  bool get hasMore => nextCursor != null;

  MoveHistoryTabState copyWith({
    MoveHistoryTabStatus? status,
    List<ItemMoveEvent>? items,
    String? nextCursor,
    bool clearNextCursor = false,
    bool? isLoadingMore,
    Object? error,
    bool clearError = false,
  }) {
    return MoveHistoryTabState(
      itemId: itemId,
      status: status ?? this.status,
      items: items ?? this.items,
      nextCursor: clearNextCursor ? null : (nextCursor ?? this.nextCursor),
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      error: clearError ? null : (error ?? this.error),
    );
  }
}
```

**Provider declaration pattern** (lines 77-86 of activity_tab_controller.dart):
```dart
/// Provider — does NOT call ..load().
/// Lazy load triggered by widget via addPostFrameCallback in initState.
final itemMoveHistoryProvider =
    StateNotifierProvider.family<ItemMoveHistoryNotifier, MoveHistoryTabState, String>(
  (ref, itemId) {
    return ItemMoveHistoryNotifier(
      itemId: itemId,
      repository: ref.read(itemsRepositoryProvider),
    );
    // NO ..load() — widget initState triggers load
  },
);
```

**load() method pattern** (lines 98-122 of activity_tab_controller.dart):
```dart
Future<void> load() async {
  state = state.copyWith(
    status: MoveHistoryTabStatus.loading,
    clearError: true,
  );
  try {
    final page = await _repository.fetchMoveHistory(state.itemId);
    state = state.copyWith(
      status: MoveHistoryTabStatus.loaded,
      items: page.items,
      nextCursor: page.nextCursor,
      clearNextCursor: page.nextCursor == null,
    );
  } catch (error) {
    state = state.copyWith(
      status: MoveHistoryTabStatus.failure,
      error: error,
    );
  }
}
```

**loadMore() method pattern** (lines 143-169 of activity_tab_controller.dart):
```dart
Future<void> loadMore() async {
  if (!state.hasMore || state.isLoadingMore) return;

  state = state.copyWith(isLoadingMore: true);
  try {
    final page = await _repository.fetchMoveHistory(
      state.itemId,
      cursor: state.nextCursor,
    );
    state = state.copyWith(
      items: [...state.items, ...page.items],   // append, not replace
      nextCursor: page.nextCursor,
      clearNextCursor: page.nextCursor == null,
      isLoadingMore: false,
    );
  } catch (error) {
    state = state.copyWith(isLoadingMore: false, error: error);
  }
}
```

---

### `lib/features/items/ui/widgets/tabs/move_history_tab_view.dart` (component, pagination)

**Analog:** `lib/features/items/ui/widgets/tabs/activity_tab_view.dart`

**Imports pattern** (lines 1-9 of activity_tab_view.dart):
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../core/widgets/empty_state_view.dart';
import '../../../../../core/widgets/error_view.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../data/move_history_tab_controller.dart';
```

**Widget declaration + AutomaticKeepAliveClientMixin** (lines 12-35 of activity_tab_view.dart):
```dart
class MoveHistoryTabView extends ConsumerStatefulWidget {
  const MoveHistoryTabView({super.key, required this.itemId});
  final String itemId;

  @override
  ConsumerState<MoveHistoryTabView> createState() => _MoveHistoryTabViewState();
}

class _MoveHistoryTabViewState extends ConsumerState<MoveHistoryTabView>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;   // REQUIRED — tab state persists across swipes

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(itemMoveHistoryProvider(widget.itemId).notifier).load();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // REQUIRED — AutomaticKeepAliveClientMixin contract
    // ...
  }
}
```

**Loading / error / empty tri-state pattern** (lines 47-71 of activity_tab_view.dart):
```dart
// Full-screen loading on first load
if (state.status == MoveHistoryTabStatus.loading && state.items.isEmpty) {
  return const Center(child: CircularProgressIndicator());
}
// Full-screen error when no data yet
if (state.status == MoveHistoryTabStatus.failure && state.items.isEmpty) {
  return Center(
    child: ErrorView(
      message: l10n.moveHistoryLoadError,
      onRetry: controller.load,
      retryLabel: l10n.moveHistoryReloadAction,
    ),
  );
}
// Empty state after successful load
if (state.items.isEmpty && state.status == MoveHistoryTabStatus.loaded) {
  return Center(
    child: EmptyStateView(
      icon: Icons.swap_horiz_outlined,
      title: l10n.moveHistoryEmpty,
    ),
  );
}
```

**ListView with load-more footer pattern** (lines 73-124 of activity_tab_view.dart):
```dart
return ListView.separated(
  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
  itemCount: state.items.length + 1,   // +1 for footer slot
  separatorBuilder: (context, _) => const Divider(height: 1),
  itemBuilder: (context, index) {
    if (index < state.items.length) {
      final event = state.items[index];
      final from = event.fromLocation?.name ?? l10n.moveHistoryUnknownLocation;
      final to = event.toLocation.name;
      final ts = DateFormat.yMd(locale).add_jm().format(event.movedAt);
      return ListTile(
        leading: const Icon(Icons.swap_horiz_outlined),
        title: Text('$from → $to'),
        subtitle: Text(ts),
      );
    }
    // Footer: load-more or end indicator
    if (state.hasMore) {
      return Column(
        children: [
          if (state.isLoadingMore)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
              child: LinearProgressIndicator(),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
            child: TextButton(
              onPressed: state.isLoadingMore ? null : controller.loadMore,
              child: Text(l10n.moveHistoryLoadMore),
            ),
          ),
        ],
      );
    }
    return const SizedBox.shrink();
  },
);
```

---

### `lib/features/items/ui/widgets/item_qr_card.dart` (component, batch)

**Analog:** `lib/core/widgets/hoomi_card.dart` (card wrapper) + existing `HoomiCard` usage in `item_detail_sections.dart` lines 73-91

**Widget structure pattern**:
```dart
import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../l10n/app_localizations.dart';

class ItemQrCard extends StatelessWidget {
  const ItemQrCard({super.key, required this.assetId, required this.itemName});

  final String assetId;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return HoomiCard(
      child: Column(
        children: [
          Text(itemName, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: HoomiSpacing.sm),
          QrImageView(
            data: assetId,
            size: 150.0,
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(assetId, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: HoomiSpacing.sm),
          FilledButton.tonal(
            onPressed: () => _printQr(context),
            child: Text(l10n.itemQrCardPrintButton),
          ),
        ],
      ),
    );
  }

  Future<void> _printQr(BuildContext context) async {
    // Use Printing.layoutPdf — see RESEARCH.md Pattern 5 for PDF layout
  }
}
```

**HoomiCard usage pattern for wrapper** (lines 73-91 of item_detail_sections.dart):
```dart
HoomiCard(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        sectionTitle,
        style: Theme.of(context).textTheme.titleLarge,
      ),
      const SizedBox(height: HoomiSpacing.sm),
      // content widgets
    ],
  ),
),
const SizedBox(height: HoomiSpacing.md),
```

---

### `lib/features/items/ui/widgets/item_detail_sections.dart` (component — modify)

**Analog:** self. All modifications follow patterns already established in the file.

**Guard pattern for conditional sections** (line 219 — sold section):
```dart
if (item.soldTime != null)
  ExpansionTile(
    title: Text(l10n.soldDetailsSection),
    children: [ ... ],
  ),
```
Apply same guard for insurance: `if (item.insured) ExpansionTile(...)`.

**_SectionText display pattern** (lines 151-168):
```dart
_SectionText(
  showAll: showAll,
  value: item.purchaseTime == null
      ? null
      : '${l10n.purchaseDateLabel}: ${DateFormat.yMd(locale).format(item.purchaseTime!)}',
),
```
Apply same pattern for `warrantyExpires` and `lifetimeWarranty` chip.

**ExpansionTile children pattern** (lines 172-183):
```dart
ExpansionTile(
  title: Text(l10n.warrantySection),
  children: [
    _SectionText(showAll: showAll, value: item.warrantyDetails?.isEmpty ?? true ? null : item.warrantyDetails),
    // ADD: warrantyExpires row here
  ],
),
```

**Subitems section — ExpansionTile + FutureProvider pattern** (model from lines 250-268 custom fields):
```dart
// Only for top-level items: if (item.parent == null)
Consumer(
  builder: (context, ref, _) {
    final subItemsAsync = ref.watch(itemSubItemsProvider(item.id));
    return ExpansionTile(
      title: Text(l10n.subItemsSectionLabel),
      children: subItemsAsync.when(
        loading: () => [const LinearProgressIndicator()],
        error: (_, __) => [const SizedBox.shrink()],
        data: (subItems) => subItems.isEmpty
            ? [ListTile(title: Text(l10n.noSubItems))]
            : [
                for (final sub in subItems)
                  ListTile(
                    title: Text(sub.name),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(AppRoutes.itemDetail(sub.id)),
                  ),
              ],
      ),
    );
  },
),
```

**_QuantityControl — inline Consumer widget pattern** (follows existing ConsumerWidget ref pattern):
```dart
// Inline in ItemDetailSections.build(), inside the Information HoomiCard
Consumer(
  builder: (context, ref, _) {
    final controller = ref.read(itemDetailControllerProvider(item.id).notifier);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.remove_outlined),
          onPressed: item.quantity <= 1 ? null : () => controller.patchQuantity(-1),
        ),
        Text('${item.quantity}', style: Theme.of(context).textTheme.titleLarge),
        IconButton(
          icon: const Icon(Icons.add_outlined),
          onPressed: () => controller.patchQuantity(1),
        ),
      ],
    );
  },
),
```

---

### `lib/features/items/ui/widgets/duplicate_item_dialog.dart` (component — modify)

**Analog:** self. Extend existing `_DuplicateItemDialogState`.

**Existing state fields pattern** (lines 22-25):
```dart
bool _copyMaintenance = true;
bool _copyAttachments = true;
bool _copyCustomFields = true;
bool _isSubmitting = false;
```
Add alongside: `bool _copyChildren = false`, `String _nameSuffix = ' (Copy)'`, `String _quantityBehavior = 'keep'`.

**CheckboxListTile pattern** (lines 62-87):
```dart
CheckboxListTile(
  key: const Key('copyChildren'),
  title: Text(l10n.duplicateItemCopyChildren),
  value: _copyChildren,
  onChanged: _isSubmitting
      ? null
      : (v) => setState(() => _copyChildren = v ?? _copyChildren),
),
```

**New TextFormField for nameSuffix**:
```dart
Padding(
  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
  child: TextFormField(
    initialValue: _nameSuffix,
    enabled: !_isSubmitting,
    decoration: InputDecoration(labelText: l10n.duplicateItemNameSuffix),
    onChanged: (v) => setState(() => _nameSuffix = v),
  ),
),
```

**New DropdownButtonFormField for quantityBehavior**:
```dart
Padding(
  padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.sm),
  child: DropdownButtonFormField<String>(
    value: _quantityBehavior,
    decoration: InputDecoration(labelText: l10n.duplicateItemQuantityBehavior),
    items: [
      DropdownMenuItem(value: 'keep', child: Text(l10n.duplicateItemQuantityKeep)),
      DropdownMenuItem(value: 'reset', child: Text(l10n.duplicateItemQuantityReset)),
    ],
    onChanged: _isSubmitting ? null : (v) => setState(() => _quantityBehavior = v ?? _quantityBehavior),
  ),
),
```

**_onConfirm request construction** (lines 30-34):
```dart
final request = ItemDuplicateRequest(
  copyMaintenance: _copyMaintenance,
  copyAttachments: _copyAttachments,
  copyCustomFields: _copyCustomFields,
  copyChildren: _copyChildren,           // NEW
  nameSuffix: _nameSuffix,               // NEW
  quantityBehavior: _quantityBehavior,   // NEW
);
```

---

### `lib/features/items/models/item_models.dart` (model — modify)

**Analog:** self. Follow existing freezed patterns.

**New freezed model pattern** (modeled on ItemDuplicateRequest lines 722-731):
```dart
@freezed
class ItemMoveEvent with _$ItemMoveEvent {
  const factory ItemMoveEvent({
    required String id,
    ItemLocationSummary? fromLocation,
    required ItemLocationSummary toLocation,
    required DateTime movedAt,
  }) = _ItemMoveEvent;

  factory ItemMoveEvent.fromJson(Map<String, dynamic> json) =>
      _$ItemMoveEventFromJson(json);
}

@freezed
class ItemMovesPage with _$ItemMovesPage {
  const factory ItemMovesPage({
    required List<ItemMoveEvent> items,
    String? nextCursor,
  }) = _ItemMovesPage;

  factory ItemMovesPage.fromJson(Map<String, dynamic> json) =>
      _$ItemMovesPageFromJson(json);
}
```

**ItemLocationSummary** — check if already exists; if not, add:
```dart
@freezed
class ItemLocationSummary with _$ItemLocationSummary {
  const factory ItemLocationSummary({
    required String id,
    required String name,
  }) = _ItemLocationSummary;

  factory ItemLocationSummary.fromJson(Map<String, dynamic> json) =>
      _$ItemLocationSummaryFromJson(json);
}
```

**ItemDuplicateRequest extension** (lines 722-731 — add 3 fields):
```dart
@freezed
class ItemDuplicateRequest with _$ItemDuplicateRequest {
  const factory ItemDuplicateRequest({
    @Default(true) bool copyMaintenance,
    @Default(true) bool copyAttachments,
    @Default(true) bool copyCustomFields,
    @JsonKey(includeIfNull: false) bool? copyChildren,       // NEW
    @JsonKey(includeIfNull: false) String? nameSuffix,       // NEW
    @JsonKey(includeIfNull: false) String? quantityBehavior, // NEW
  }) = _ItemDuplicateRequest;

  factory ItemDuplicateRequest.fromJson(Map<String, dynamic> json) =>
      _$ItemDuplicateRequestFromJson(json);
}
```

**ItemsQuery parentId extension** (lines 234-243 — add field + toQueryParameters entry):
```dart
const factory ItemsQuery({
  @Default('') String search,
  @Default(<String>[]) List<String> locationIds,
  @Default(<String>[]) List<String> tagIds,
  @Default(false) bool includeArchived,
  @Default(PhotoFilter.any) PhotoFilter photoFilter,
  @Default(ItemsSort.newest) ItemsSort sort,
  @Default(1) int page,
  @Default(25) int pageSize,
  @JsonKey(includeIfNull: false) String? parentId,   // NEW
}) = _ItemsQuery;
```
In `toQueryParameters()` (after line 276):
```dart
if (parentId != null) {
  query['parentId'] = parentId;
}
```

---

### `lib/features/items/data/items_repository.dart` (service — modify)

**Analog:** self. Follow `fetchActivity` cursor pattern (lines 273-290).

**New fetchMoveHistory method** — modeled on fetchActivity (lines 273-290):
```dart
Future<ItemMovesPage> fetchMoveHistory(
  String itemId, {
  String? cursor,
  int limit = 25,
}) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>(
      '/api/v1/items/$itemId/moves',
      queryParameters: <String, dynamic>{
        'limit': limit,
        'cursor': cursor,
      }..removeWhere((_, v) => v == null),
    ),
  );
  return ItemMovesPage.fromJson(response.data ?? const {});
}
```

---

### `lib/features/items/data/item_detail_controller.dart` (service — modify)

**Analog:** self. Follow `duplicateItem` method pattern (lines 206-223).

**New patchQuantity method** — modeled on duplicateItem optimistic-update + setPrimaryPhoto patterns:
```dart
Future<void> patchQuantity(int delta) async {
  if (state.detail == null) return;

  final current = state.detail!.quantity;
  final newQty = (current + delta).clamp(1, 9999);

  // Optimistic update — same pattern as setPrimaryPhoto (lines 248-255)
  state = state.copyWith(
    detail: state.detail!.copyWith(quantity: newQty),
  );

  try {
    await _repository.patchItem(
      state.itemId,
      ItemPatchRequest(quantity: newQty),
    );
  } catch (error) {
    // Roll back on failure
    state = state.copyWith(
      detail: state.detail!.copyWith(quantity: current),
    );
  }
}
```

---

### `lib/l10n/app_en.arb` (config — modify)

**Pattern:** follow existing key/value format in the ARB file. Add all 16 missing keys as a block. No structural changes — append alongside existing keys.

Keys to add (see RESEARCH.md §New ARB Keys Required for full list):
```json
"tabMoveHistory": "Moves",
"moveHistoryEmpty": "No location changes recorded",
"moveHistoryLoadMore": "Load more",
"moveHistoryUnknownLocation": "Unknown location",
"lifetimeWarrantyLabel": "Lifetime Warranty",
"warrantyExpiresLabel": "Warranty expires",
"noSubItems": "No sub-items",
"subItemsSectionLabel": "Sub-items",
"itemQrCardPrintButton": "Print",
"duplicateItemCopyChildren": "Copy sub-items",
"duplicateItemNameSuffix": "Name suffix",
"duplicateItemQuantityBehavior": "Quantity behavior",
"duplicateItemQuantityKeep": "Keep original",
"duplicateItemQuantityReset": "Set to 1",
"insurancePolicyNumberLabel": "Policy number",
"insuranceNotesLabel": "Insurance notes"
```

---

## Shared Patterns

### ConsumerWidget ref access
**Source:** `lib/features/items/ui/widgets/item_detail_sections.dart` line 35
**Apply to:** All new widgets needing provider access
```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  // ref.watch() for state, ref.read(...notifier) for actions
}
```

### Provider family declaration (StateNotifier)
**Source:** `lib/features/items/data/activity_tab_controller.dart` lines 77-86
**Apply to:** `move_history_tab_controller.dart`
```dart
final xyzProvider = StateNotifierProvider.family<XyzNotifier, XyzState, String>(
  (ref, itemId) => XyzNotifier(
    itemId: itemId,
    repository: ref.read(itemsRepositoryProvider),
  ),
  // NO ..load() — lazy triggered by widget
);
```

### FutureProvider.family for single-fetch providers
**Source:** Riverpod pattern used throughout codebase (see RESEARCH.md Pattern 2)
**Apply to:** `itemSubItemsProvider`
```dart
final itemSubItemsProvider = FutureProvider.autoDispose
    .family<List<ItemSummary>, String>((ref, itemId) async {
  final repo = ref.read(itemsRepositoryProvider);
  final page = await repo.fetchItems(
    const ItemsQuery().copyWith(parentId: itemId, pageSize: 25),
  );
  return page.items;
});
```

### Repository _guard pattern
**Source:** `lib/features/items/data/items_repository.dart` lines 20-29
**Apply to:** `fetchMoveHistory`
```dart
final response = await _guard(
  () => _dio.get<Map<String, dynamic>>(
    '/api/v1/items/$itemId/moves',
    queryParameters: <String, dynamic>{ ... }..removeWhere((_, v) => v == null),
  ),
);
return ItemMovesPage.fromJson(response.data ?? const {});
```

### DateFormat locale-aware display
**Source:** `lib/features/items/ui/widgets/item_detail_sections.dart` line 167
**Apply to:** MoveHistoryTabView timestamp, warrantyExpires row
```dart
final locale = Localizations.localeOf(context).toLanguageTag();
DateFormat.yMd(locale).format(someDate)
// For timestamp with time:
DateFormat.yMd(locale).add_jm().format(event.movedAt)
```

### Freezed model with optional JSON fields
**Source:** `lib/features/items/models/item_models.dart` lines 468-476 (ItemPatchRequest)
**Apply to:** new `ItemMoveEvent`, `ItemMovesPage`, `ItemLocationSummary`
```dart
@freezed
class Foo with _$Foo {
  const factory Foo({
    required String id,
    @JsonKey(includeIfNull: false) String? optionalField,
  }) = _Foo;

  factory Foo.fromJson(Map<String, dynamic> json) => _$FooFromJson(json);
}
// After model changes: flutter pub run build_runner build --delete-conflicting-outputs
```

---

## No Analog Found

All files have direct analogs. No files without match.

---

## Verification-Only Items (no code changes needed)

Per RESEARCH.md verified state:

| Item | File | Verdict |
|------|------|---------|
| ITEM-03 attachment grouping guard | `item_detail_sections.dart` lines 303-321 | Already correct — `if ((grouped[type] ?? []).isNotEmpty)` present |
| ITEM-07 sold section | `item_detail_sections.dart` lines 219-247 | Already correct — `if (item.soldTime != null)` guard + all 4 fields |
| ITEM-11 save as template | `item_detail_screen.dart` lines 120-139 | Already wired — `case 'template':` with snackbar |
| ITEM-12 create sub-item | `item_detail_screen.dart` lines 111-119 | Already wired — `case 'subitem':` navigates with parentId |
| ITEM-13 show/hide toggle | `item_detail_screen.dart` lines 96-98 | Already wired — toggles `showAllFieldsProvider` |

---

## Metadata

**Analog search scope:** `lib/features/items/`, `lib/core/widgets/`
**Files scanned:** 9 source files read directly
**Pattern extraction date:** 2026-05-20
