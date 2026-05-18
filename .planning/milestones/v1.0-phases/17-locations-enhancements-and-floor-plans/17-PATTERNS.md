# Phase 17: Locations — Enhancements and Floor Plans - Pattern Map

**Mapped:** 2026-05-15
**Files analyzed:** 12 new/modified files
**Analogs found:** 11 / 12

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|-------------------|------|-----------|----------------|---------------|
| `lib/features/locations/models/location_models.dart` | model | transform | self (existing file) | exact |
| `lib/features/locations/data/locations_repository.dart` | repository | CRUD | self (existing file) | exact |
| `lib/features/locations/data/taxonomy_controller.dart` | controller | CRUD + event-driven | `lib/features/items/data/items_controller.dart` | role-match |
| `lib/features/locations/data/floor_plan_controller.dart` | controller | CRUD | `lib/features/locations/data/taxonomy_controller.dart` | exact |
| `lib/features/locations/ui/locations_screen.dart` | screen | request-response | `lib/features/items/ui/items_list_screen.dart` | role-match |
| `lib/features/locations/ui/widgets/location_tree_row.dart` | component | request-response | self (existing file) | exact |
| `lib/features/locations/ui/widgets/location_tree_section.dart` | component | request-response | self (existing file) | exact |
| `lib/features/locations/ui/widgets/location_form_sheet.dart` | component | request-response | self (existing file) | exact |
| `lib/features/locations/ui/floor_plan_screen.dart` | screen | CRUD + file-I/O | `lib/features/items/ui/items_list_screen.dart` | role-match |
| `lib/features/locations/ui/widgets/floor_plan_canvas.dart` | component | event-driven | none | no analog |
| `lib/features/locations/ui/widgets/item_search_sheet.dart` | component | request-response | `lib/features/locations/ui/widgets/location_parent_picker.dart` | role-match |
| `lib/core/routing/app_router.dart` | config | request-response | self (existing file) | exact |

---

## Pattern Assignments

### `lib/features/locations/models/location_models.dart` (model, transform)

**Analog:** self — existing file, additive changes only.

**Current Freezed model pattern** (lines 38–62):
```dart
@freezed
class LocationTreeApiNode with _$LocationTreeApiNode {
  const factory LocationTreeApiNode({
    required String id,
    required String name,
    required String type,
    @Default(<LocationTreeApiNode>[]) List<LocationTreeApiNode> children,
  }) = _LocationTreeApiNode;

  factory LocationTreeApiNode.fromJson(Map<String, dynamic> json) =>
      _$LocationTreeApiNodeFromJson(json);
}

@freezed
class LocationTreeNode with _$LocationTreeNode {
  const factory LocationTreeNode({
    required String id,
    required String name,
    @Default(<LocationTreeNode>[]) List<LocationTreeNode> children,
    @Default(0) int directItemCount,
    @Default(0) int recursiveItemCount,
  }) = _LocationTreeNode;

  factory LocationTreeNode.fromJson(Map<String, dynamic> json) =>
      _$LocationTreeNodeFromJson(json);
}
```

**Required changes — add `description` fields:**
```dart
// LocationTreeApiNode: add String? description after name
String? description,

// LocationTreeNode: add String? description after name
String? description,
```

**Required additions — new models (copy Freezed pattern from lines 8–17):**
```dart
// Copy LocationRelationSummary pattern for ItemTreeNode:
@freezed
class ItemTreeNode with _$ItemTreeNode {
  const factory ItemTreeNode({
    required String id,
    required String name,
  }) = _ItemTreeNode;
  factory ItemTreeNode.fromJson(Map<String, dynamic> json) =>
      _$ItemTreeNodeFromJson(json);
}

// Copy LocationSummary pattern for FloorPlanMarker and FloorPlan:
@freezed
class FloorPlanMarker with _$FloorPlanMarker {
  const factory FloorPlanMarker({
    required String id,
    required double x,
    required double y,
    required String itemId,
    String? itemName,
  }) = _FloorPlanMarker;
  factory FloorPlanMarker.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanMarkerFromJson(json);
}

@freezed
class FloorPlan with _$FloorPlan {
  const factory FloorPlan({
    required String id,
    required String imageUrl,
    @Default(<FloorPlanMarker>[]) List<FloorPlanMarker> markers,
  }) = _FloorPlan;
  factory FloorPlan.fromJson(Map<String, dynamic> json) =>
      _$FloorPlanFromJson(json);
}
```

**Normalization function change** (lines 95–111) — add `description` and `items` propagation:
```dart
// Add List<ItemTreeNode> items to LocationTreeNode constructor, then in _normalizeLocationNode:
final itemChildren = node.children
    .where((child) => child.isItem)
    .map((child) => ItemTreeNode(id: child.id, name: child.name))
    .toList(growable: false);

return LocationTreeNode(
  id: node.id,
  name: node.name,
  description: node.description,   // ADD
  children: locationChildren,
  items: itemChildren,              // ADD (requires new field in LocationTreeNode)
  directItemCount: directItemCount,
  recursiveItemCount: recursiveItemCount,
);
```

**After any model change:** run `flutter pub run build_runner build --delete-conflicting-outputs`.

---

### `lib/features/locations/data/locations_repository.dart` (repository, CRUD)

**Analog:** self — existing file, additive changes only.

**Existing `_guard` pattern** (lines 86–97) — copy for all new methods:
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

**Existing GET pattern** (lines 17–31) — copy for `fetchFloorPlan`:
```dart
Future<List<LocationTreeNode>> fetchLocationTree() async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      '/api/v1/locations/tree',
      queryParameters: const {'withItems': true},
    ),
  );
  // ...
}
```

**Multipart upload pattern** — copy from `lib/features/items/data/items_repository.dart` lines 132–152:
```dart
Future<ItemDetail> uploadAttachment(String itemId, ...) async {
  final multipartFile = draft.bytes != null
      ? MultipartFile.fromBytes(draft.bytes!, filename: draft.name)
      : await MultipartFile.fromFile(draft.filePath, filename: draft.name);

  final response = await _guard(
    () => _dio.post<Map<String, dynamic>>(
      '/api/v1/items/$itemId/attachments',
      data: FormData.fromMap({
        'file': multipartFile,
        ...
      }),
    ),
  );
  return ItemDetail.fromJson(response.data ?? const {});
}
```

**New methods to add** (follow existing patterns above):
```dart
// fetchFloorPlan — returns null on 404 (empty state)
Future<FloorPlan?> fetchFloorPlan(String locationId) async { ... }

// uploadFloorPlan — multipart POST, returns FloorPlan
Future<FloorPlan> uploadFloorPlan(String locationId, String filePath) async { ... }

// updateFloorPlanMarkers — PUT with JSON body, returns FloorPlan
Future<FloorPlan> updateFloorPlanMarkers(String locationId, List<FloorPlanMarker> markers) async { ... }

// deleteFloorPlan — void DELETE
Future<void> deleteFloorPlan(String locationId) async { ... }
```

**`fetchLocationTree` change** — add `withItems` toggle parameter:
```dart
// BEFORE:
Future<List<LocationTreeNode>> fetchLocationTree() async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      '/api/v1/locations/tree',
      queryParameters: const {'withItems': true},
    ),
  );

// AFTER:
Future<List<LocationTreeNode>> fetchLocationTree({bool withItems = false}) async {
  final response = await _guard(
    () => _dio.get<List<dynamic>>(
      '/api/v1/locations/tree',
      queryParameters: withItems ? const {'withItems': true} : null,
    ),
  );
```

---

### `lib/features/locations/data/taxonomy_controller.dart` (controller, CRUD + event-driven)

**Analog:** self (existing file) + `lib/features/items/data/items_controller.dart` for SharedPreferences pattern.

**Existing `TaxonomyState` copyWith pattern** (lines 81–117) — add `showItems` bool field using same pattern:
```dart
// Add to TaxonomyState fields:
final bool showItems;

// Add to TaxonomyState.initial():
showItems = false,

// Add to copyWith signature and body:
bool? showItems,
// ...
showItems: showItems ?? this.showItems,
```

**SharedPreferences pattern** — copy from `lib/features/items/data/items_controller.dart` lines 131, 373–387:
```dart
// Field declaration (line 131):
final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

// Load on init (lines 373–382):
Future<void> _loadViewMode() async {
  try {
    final stored = await _prefs.getString(Env.itemsViewModeKey);
    if (stored == 'table') {
      state = state.copyWith(viewMode: ItemsViewMode.table);
    }
  } catch (_) {
    // Keep default on error.
  }
}

// Save on change (lines 384–387):
Future<void> setViewMode(ItemsViewMode mode) async {
  state = state.copyWith(viewMode: mode);
  await _prefs.setString(Env.itemsViewModeKey, mode.name);
}
```

**New methods to add to `TaxonomyController`:**
```dart
// expandAll — reuses existing _flattenLocationIds (line 376):
void expandAll() {
  final allIds = _flattenLocationIds(state.locationTree).toSet();
  state = state.copyWith(expandedLocationIds: allIds);
}

// collapseAll:
void collapseAll() {
  state = state.copyWith(expandedLocationIds: const <String>{});
}

// toggleShowItems — save to prefs + re-fetch:
Future<void> toggleShowItems() async {
  final next = !state.showItems;
  state = state.copyWith(showItems: next);
  await _prefs.setBool(Env.showItemsKey, next);  // add key to Env
  await _reloadData();
}

// _loadShowItems — call from provider constructor alongside load():
Future<void> _loadShowItems() async {
  try {
    final stored = await _prefs.getBool(Env.showItemsKey) ?? false;
    state = state.copyWith(showItems: stored);
  } catch (_) {}
}
```

**`_reloadData` change** — pass `withItems` to `fetchLocationTree` (line 280):
```dart
// BEFORE:
nextLocationTree = await _locationsRepository.fetchLocationTree();

// AFTER:
nextLocationTree = await _locationsRepository.fetchLocationTree(
  withItems: state.showItems,
);
```

**Provider constructor change** (line 125):
```dart
// BEFORE:
return TaxonomyController(...)..load();

// AFTER:
return TaxonomyController(...) ..load() .._loadShowItems();
```

---

### `lib/features/locations/data/floor_plan_controller.dart` (controller, CRUD) — NEW FILE

**Analog:** `lib/features/locations/data/taxonomy_controller.dart`

**State class pattern** — copy non-Freezed State class pattern from `TaxonomyController` (lines 36–117). `FloorPlanState` is screen-scoped, uses plain class + `copyWith`, NOT `TaxonomyState` (don't conflate):
```dart
enum FloorPlanLoadStatus { initial, loading, loaded, empty, failure }
enum FloorPlanMutationStatus { idle, uploading, saving, deleting, success, failure }

class FloorPlanState {
  const FloorPlanState({
    required this.loadStatus,
    required this.mutationStatus,
    this.floorPlan,
    this.placementMode = false,
    this.error,
    this.mutationError,
  });

  const FloorPlanState.initial()
    : loadStatus = FloorPlanLoadStatus.initial,
      mutationStatus = FloorPlanMutationStatus.idle,
      floorPlan = null,
      placementMode = false,
      error = null,
      mutationError = null;

  final FloorPlanLoadStatus loadStatus;
  final FloorPlanMutationStatus mutationStatus;
  final FloorPlan? floorPlan;
  final bool placementMode;
  final Object? error;
  final Object? mutationError;

  FloorPlanState copyWith({...}) { ... }
}
```

**Provider pattern** — copy `StateNotifierProvider.family.autoDispose` (no equivalent in locations yet; use items pattern structure):
```dart
final floorPlanControllerProvider = StateNotifierProvider.family
    .autoDispose<FloorPlanController, FloorPlanState, String>(
  (ref, locationId) => FloorPlanController(
    repository: ref.read(locationsRepositoryProvider),
    locationId: locationId,
  )..load(),
);
```

**Controller constructor pattern** — copy from `TaxonomyController` lines 128–134:
```dart
class FloorPlanController extends StateNotifier<FloorPlanState> {
  FloorPlanController({
    required LocationsRepository repository,
    required String locationId,
  }) : _repository = repository,
       _locationId = locationId,
       super(const FloorPlanState.initial());

  final LocationsRepository _repository;
  final String _locationId;
```

**Mutation try/catch pattern** — copy from `TaxonomyController._runMutation` (lines 314–355):
```dart
try {
  state = state.copyWith(mutationStatus: FloorPlanMutationStatus.uploading);
  final result = await _repository.uploadFloorPlan(_locationId, filePath);
  state = state.copyWith(
    mutationStatus: FloorPlanMutationStatus.success,
    floorPlan: result,
  );
} catch (error) {
  state = state.copyWith(
    mutationStatus: FloorPlanMutationStatus.failure,
    mutationError: error,
  );
}
```

---

### `lib/features/locations/ui/locations_screen.dart` (screen, request-response)

**Analog:** self — additive change only. Add `appBar` with `PopupMenuButton`.

**Current `Scaffold` has no AppBar** (line 46). Add one. Copy `PopupMenuButton` pattern from `lib/features/items/ui/items_list_screen.dart` lines 92–116:
```dart
// items_list_screen.dart lines 92–116:
return Scaffold(
  appBar: AppBar(
    title: Text(l10n.itemsInventoryTitle),
    actions: [
      PopupMenuButton<_AppBarAction>(
        icon: const Icon(Icons.more_vert),
        onSelected: (action) {
          switch (action) {
            case _AppBarAction.importCsv:
              _onImportCsv(context);
            case _AppBarAction.exportCsv:
              _onExportCsv(context);
          }
        },
        itemBuilder: (_) => [
          PopupMenuItem(
            value: _AppBarAction.importCsv,
            child: Text(l10n.itemsImportCsv),
          ),
          PopupMenuItem(
            value: _AppBarAction.exportCsv,
            child: Text(l10n.itemsExportCsv),
          ),
        ],
      ),
    ],
  ),
```

**Adapted for locations** — add `CheckedPopupMenuItem` for showItems, and the enum actions:
```dart
enum _LocationMenuAction { expandAll, collapseAll, toggleShowItems }

// In actions:
PopupMenuButton<_LocationMenuAction>(
  icon: const Icon(Icons.more_vert),
  onSelected: (action) {
    switch (action) {
      case _LocationMenuAction.expandAll:
        controller.expandAll();
      case _LocationMenuAction.collapseAll:
        controller.collapseAll();
      case _LocationMenuAction.toggleShowItems:
        controller.toggleShowItems();
    }
  },
  itemBuilder: (_) => [
    const PopupMenuItem(
      value: _LocationMenuAction.expandAll,
      child: ListTile(leading: Icon(Icons.unfold_more), title: Text('Expand All')),
    ),
    const PopupMenuItem(
      value: _LocationMenuAction.collapseAll,
      child: ListTile(leading: Icon(Icons.unfold_less), title: Text('Collapse All')),
    ),
    const PopupMenuDivider(),
    CheckedPopupMenuItem(
      value: _LocationMenuAction.toggleShowItems,
      checked: state.showItems,
      child: const Text('Show Items'),
    ),
  ],
),
```

**Note:** `LocationsScreen` is currently `ConsumerWidget`. `CheckedPopupMenuItem.checked` reads `state.showItems` which is available from `ref.watch(taxonomyControllerProvider)` — no `StatefulWidget` conversion needed.

---

### `lib/features/locations/ui/widgets/location_tree_row.dart` (component, request-response)

**Analog:** self — additive changes only.

**Current name+count column** (lines 53–65) — add description subtitle:
```dart
// BEFORE (lines 53–65):
Expanded(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(node.name),
      const SizedBox(height: HoomiSpacing.xs),
      Text(
        '${node.recursiveItemCount} items',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  ),
),

// AFTER — add description between name and count:
Expanded(
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(node.name),
      if (node.description != null && node.description!.isNotEmpty) ...[
        const SizedBox(height: HoomiSpacing.xs),
        Text(
          node.description!,
          style: Theme.of(context).textTheme.bodySmall,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
      const SizedBox(height: HoomiSpacing.xs),
      Text(
        '${node.recursiveItemCount} items',
        style: Theme.of(context).textTheme.bodySmall,
      ),
    ],
  ),
),
```

**Current action buttons** (lines 66–94) — add floor plan button as 3rd action. Copy existing `IconButton` pattern:
```dart
// Add after the Edit button, before the Delete button:
IconButton(
  tooltip: 'Floor Plan',
  onPressed: () => context.push(AppRoutes.floorPlan(node.id)),
  icon: const Icon(Icons.map_outlined),
),
```

**Item tree nodes** — add item children rendering after `if (expanded)` block (line 99). Copy `LocationTreeRow` recursive pattern but with non-expandable item rows:
```dart
if (expanded) ...[
  for (final child in node.children) ...[
    const SizedBox(height: HoomiSpacing.sm),
    LocationTreeRow(
      node: child,
      expandedIds: expandedIds,
      onToggleExpanded: onToggleExpanded,
      level: level + 1,
    ),
  ],
  // NEW: item children (when showItems active)
  for (final item in node.items) ...[
    const SizedBox(height: HoomiSpacing.sm),
    _ItemTreeRow(item: item, level: level + 1),
  ],
],
```

**New `_ItemTreeRow` private widget** — copy `HoomiCard` + indent pattern from `LocationTreeRow` (lines 33–36):
```dart
class _ItemTreeRow extends StatelessWidget {
  const _ItemTreeRow({required this.item, required this.level});
  final ItemTreeNode item;
  final int level;

  @override
  Widget build(BuildContext context) {
    final indent = ((level * HoomiSpacing.sm).clamp(0, HoomiSpacing.lg)).toDouble();
    return Padding(
      padding: EdgeInsetsDirectional.only(start: indent),
      child: HoomiCard(
        style: HoomiCardStyle.outlined,
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          children: [
            const SizedBox(width: 40), // align with expand toggle space
            Expanded(child: Text(item.name)),
            IconButton(
              icon: const Icon(Icons.open_in_new, size: 18),
              onPressed: () => context.push(AppRoutes.itemDetail(item.id)),
              tooltip: 'View Item',
            ),
          ],
        ),
      ),
    );
  }
}
```

---

### `lib/features/locations/ui/widgets/location_tree_section.dart` (component, request-response)

**Analog:** self — additive changes only.

**Current header Row** (lines 31–60) — the `PopupMenuButton` for expand/collapse/showItems moves to the AppBar (locations_screen.dart), NOT here. The section header currently has a Refresh button and Create button. No change needed to this file for overflow menu. The expand/collapse will be triggered via `controller` which is already accessed via `ref.read(taxonomyControllerProvider.notifier)` (line 25).

**Item children rendering** — when `state.showItems` is true and nodes have `items`, `LocationTreeRow` already handles rendering. No changes to `LocationTreeSection` for that.

**Only change:** pass `showItems` through to `LocationTreeRow` if needed for conditional rendering. Currently `LocationTreeRow` accepts `expandedIds` — add `showItems` param:
```dart
// In LocationTreeSection.build(), add showItems to LocationTreeRow call:
LocationTreeRow(
  node: node,
  expandedIds: state.expandedLocationIds,
  onToggleExpanded: controller.toggleExpanded,
  showItems: state.showItems,   // ADD
),
```

---

### `lib/features/locations/ui/widgets/location_form_sheet.dart` (component, request-response)

**Analog:** self — single-line change only.

**Change `maxLines: 3` to `maxLines: 4`** (line 87):
```dart
// BEFORE (line 87):
maxLines: 3,

// AFTER:
maxLines: 4,
```

No other changes. `initialDescription` prop, `_descriptionController`, and description `TextField` already exist (lines 19, 40–42, 84–88).

---

### `lib/features/locations/ui/floor_plan_screen.dart` (screen, CRUD + file-I/O) — NEW FILE

**Analog:** `lib/features/items/ui/items_list_screen.dart` for screen structure; `lib/features/locations/data/taxonomy_controller.dart` for controller access.

**Imports pattern** — copy from `locations_screen.dart` lines 1–11, add image_picker and floor_plan_controller:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../data/floor_plan_controller.dart';
import 'widgets/floor_plan_canvas.dart';
```

**Screen skeleton** — `ConsumerStatefulWidget` (needs local `TransformationController` + `_imageSize`):
```dart
class FloorPlanScreen extends ConsumerStatefulWidget {
  const FloorPlanScreen({super.key, required this.locationId});
  final String locationId;

  @override
  ConsumerState<FloorPlanScreen> createState() => _FloorPlanScreenState();
}

class _FloorPlanScreenState extends ConsumerState<FloorPlanScreen> {
  final TransformationController _transformController = TransformationController();
  Size? _imageSize;

  @override
  void dispose() {
    _transformController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(
      floorPlanControllerProvider(widget.locationId),
    );
    final controller = ref.read(
      floorPlanControllerProvider(widget.locationId).notifier,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Floor Plan'),
        actions: [ /* upload, delete actions */ ],
      ),
      body: switch (state.loadStatus) {
        FloorPlanLoadStatus.loading => const LoadingView(...),
        FloorPlanLoadStatus.failure => ErrorView(...),
        FloorPlanLoadStatus.empty => _EmptyFloorPlanView(onUpload: _onUpload),
        _ => FloorPlanCanvas(
            floorPlan: state.floorPlan!,
            transformController: _transformController,
            imageSize: _imageSize,
            onImageSizeResolved: (size) => setState(() => _imageSize = size),
            onTap: state.mutationStatus == FloorPlanMutationStatus.idle
                ? _onCanvasTap
                : null,
            onDeleteMarker: controller.deleteMarker,
          ),
      },
    );
  }

  Future<void> _onUpload() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);
    if (file == null) return;
    final controller = ref.read(floorPlanControllerProvider(widget.locationId).notifier);
    await controller.uploadFloorPlan(file.path);
  }

  Future<void> _onCanvasTap(Offset normalizedPosition) async {
    // show item search sheet, then place marker
  }
}
```

**Image upload action** — copy from `lib/features/items/data/items_repository.dart` lines 193–205:
```dart
final multipartFile = await MultipartFile.fromFile(
  filePath,
  filename: filePath.split('/').last,
);
final response = await _guard(
  () => _dio.post<Map<String, dynamic>>(
    '/api/v1/locations/$locationId/floor-plan',
    data: FormData.fromMap({'file': multipartFile}),
  ),
);
```

---

### `lib/features/locations/ui/widgets/floor_plan_canvas.dart` (component, event-driven) — NEW FILE

**No direct analog** — standard Flutter `InteractiveViewer` + `Stack` + `GestureDetector` pattern. Use RESEARCH.md Pattern 5.

**Key implementation points (no analog — use documented Flutter pattern):**
```dart
// TransformationController for coordinate conversion:
InteractiveViewer(
  transformationController: transformController,
  constrained: false,
  minScale: 0.5,
  maxScale: 4.0,
  child: GestureDetector(
    onTapUp: (details) {
      if (imageSize == null || onTap == null) return;
      final matrix = transformController.value;
      final inverse = Matrix4.inverted(matrix);
      final localPos = MatrixUtils.transformPoint(inverse, details.localPosition);
      final normalized = Offset(
        (localPos.dx / imageSize!.width).clamp(0.0, 1.0),
        (localPos.dy / imageSize!.height).clamp(0.0, 1.0),
      );
      onTap!(normalized);
    },
    child: Stack(
      children: [
        Image.network(
          floorPlan.imageUrl,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            // capture image size via ImageStreamListener on first frame
            return child;
          },
        ),
        for (final marker in floorPlan.markers)
          if (imageSize != null)
            Positioned(
              left: marker.x * imageSize!.width - 6,
              top: marker.y * imageSize!.height - 6,
              child: _MarkerDot(marker: marker, onDelete: onDeleteMarker),
            ),
      ],
    ),
  ),
)
```

---

### `lib/features/locations/ui/widgets/item_search_sheet.dart` (component, request-response) — NEW FILE

**Analog:** `lib/features/locations/ui/widgets/location_parent_picker.dart` — same bottom sheet + `ListView` + `ListTile` pattern.

**Sheet scaffold pattern** (lines 45–111):
```dart
// Copy showModalBottomSheet call structure:
showModalBottomSheet<ItemTreeNode?>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusXl),
    ),
  ),
  builder: (context) => _ItemSearchSheetContent(onSelected: onSelected),
);
```

**Sheet content pattern** (lines 53–111) — copy `Padding` + `Column` + `Flexible ListView` from `location_parent_picker.dart`:
```dart
// Copy Padding structure (lines 54–60):
Padding(
  padding: EdgeInsets.fromLTRB(
    HoomiSpacing.md,
    HoomiSpacing.lg,
    HoomiSpacing.md,
    MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
  ),
  child: Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Select Item', style: Theme.of(context).textTheme.titleLarge),
      const SizedBox(height: HoomiSpacing.sm),
      TextField(
        decoration: const InputDecoration(
          labelText: 'Search items',
          prefixIcon: Icon(Icons.search),
        ),
        onChanged: (query) => setState(() => _query = query),
      ),
      const SizedBox(height: HoomiSpacing.sm),
      Flexible(
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: _filteredItems.length,
          itemBuilder: (context, index) {
            final item = _filteredItems[index];
            return ListTile(
              title: Text(item.name),
              onTap: () {
                Navigator.of(context).pop(item);
              },
            );
          },
        ),
      ),
    ],
  ),
),
```

**Data source:** `ItemsRepository.fetchItems()` with search query, or pass pre-fetched list from parent. Use `ConsumerStatefulWidget` to call `ref.read(itemsRepositoryProvider)`.

---

### `lib/core/routing/app_router.dart` (config, request-response)

**Analog:** self — additive changes only.

**Existing sub-route pattern** (lines 212–235) — copy items sub-route nesting for locations:
```dart
// BEFORE (lines 238–240):
GoRoute(
  path: AppRoutes.locations,
  builder: (context, state) => const LocationsScreen(),
),

// AFTER — add sub-route:
GoRoute(
  path: AppRoutes.locations,
  builder: (context, state) => const LocationsScreen(),
  routes: [
    GoRoute(
      path: ':locationId/floor-plan',
      builder: (context, state) => FloorPlanScreen(
        locationId: state.pathParameters['locationId']!,
      ),
    ),
  ],
),
```

**Add `floorPlan` static method to `AppRoutes` class** (lines 275–307) — copy `itemDetail` pattern (line 304):
```dart
// BEFORE (line 304):
static String itemDetail(String id) => '/items/$id';

// ADD alongside:
static String floorPlan(String locationId) => '/locations/$locationId/floor-plan';
```

**Fix `_isProtectedPath`** (lines 359–363) — add locations sub-path guard:
```dart
// BEFORE (lines 359–363):
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.settings}/');
}

// AFTER:
bool _isProtectedPath(String path) {
  return _protectedPaths.contains(path) ||
      path.startsWith('${AppRoutes.items}/') ||
      path.startsWith('${AppRoutes.settings}/') ||
      path.startsWith('${AppRoutes.locations}/');  // ADD
}
```

**Add import** for `FloorPlanScreen` at top of file alongside `LocationsScreen` (line 15).

---

## Shared Patterns

### Pattern A: Freezed Model Declaration
**Source:** `lib/features/locations/models/location_models.dart` lines 1–17
**Apply to:** `FloorPlan`, `FloorPlanMarker`, `ItemTreeNode` new models
```dart
// ignore_for_file: invalid_annotation_target
import 'package:freezed_annotation/freezed_annotation.dart';
part 'location_models.freezed.dart';
part 'location_models.g.dart';

@freezed
class ModelName with _$ModelName {
  const factory ModelName({required String id, ...}) = _ModelName;
  factory ModelName.fromJson(Map<String, dynamic> json) => _$ModelNameFromJson(json);
}
```

### Pattern B: Repository `_guard` + Dio calls
**Source:** `lib/features/locations/data/locations_repository.dart` lines 86–97
**Apply to:** all 4 new floor plan repository methods
```dart
Future<Response<T>> _guard<T>(Future<Response<T>> Function() request) async {
  try {
    return await request();
  } on DioException catch (error) {
    final mapped = error.error;
    if (mapped is Exception) throw mapped;
    throw ApiErrorMapper.map(error);
  }
}
```

### Pattern C: SharedPreferencesAsync persistence
**Source:** `lib/features/items/data/items_controller.dart` lines 131, 373–387
**Apply to:** `TaxonomyController.toggleShowItems` + `_loadShowItems`
```dart
final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

// Load:
final stored = await _prefs.getBool(Env.showItemsKey) ?? false;

// Save:
await _prefs.setBool(Env.showItemsKey, next);
```
**Also add to `Env` class:** `static const showItemsKey = 'locations_show_items';`

### Pattern D: showModalBottomSheet with rounded top
**Source:** `lib/features/locations/ui/widgets/location_parent_picker.dart` lines 45–50
**Apply to:** `item_search_sheet.dart`
```dart
showModalBottomSheet<T>(
  context: context,
  isScrollControlled: true,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(HoomiSpacing.radiusXl),
    ),
  ),
  builder: (context) => ...,
);
```

### Pattern E: ConsumerStatefulWidget for local + provider state
**Source:** `lib/features/locations/ui/widgets/location_form_sheet.dart` lines 9–27
**Apply to:** `FloorPlanScreen`, `item_search_sheet.dart`
```dart
class MyWidget extends ConsumerStatefulWidget {
  const MyWidget({super.key, ...});
  @override
  ConsumerState<MyWidget> createState() => _MyWidgetState();
}
class _MyWidgetState extends ConsumerState<MyWidget> { ... }
```

### Pattern F: HoomiCard + HoomiSpacing + HoomiCardStyle for all UI cards
**Source:** `lib/features/locations/ui/widgets/location_tree_row.dart` lines 33–36
**Apply to:** `_ItemTreeRow`, `FloorPlanScreen` content areas
```dart
HoomiCard(
  style: HoomiCardStyle.outlined,
  padding: const EdgeInsets.all(HoomiSpacing.sm),
  child: ...,
)
```

---

## No Analog Found

| File | Role | Data Flow | Reason |
|------|------|-----------|--------|
| `lib/features/locations/ui/widgets/floor_plan_canvas.dart` | component | event-driven | No `InteractiveViewer` canvas + tap coordinate normalization exists in codebase. Use RESEARCH.md Pattern 5 (`TransformationController` + `MatrixUtils.transformPoint`). |

---

## Metadata

**Analog search scope:** `lib/features/locations/`, `lib/features/items/`, `lib/core/routing/`
**Files read:** 12
**Pattern extraction date:** 2026-05-15

### Key Facts for Planner
1. `location_form_sheet.dart` line 87: `maxLines: 3` — spec requires 4. Single-line fix.
2. `LocationFormSheet` already has `initialDescription` param and `_descriptionController` — no new params needed.
3. `LocationTreeApiNode` has no `description` field yet — must add before normalization propagation works.
4. `LocationTreeNode` has no `items: List<ItemTreeNode>` field yet — must add alongside `description`.
5. `app_router.dart` `_isProtectedPath` does NOT cover `/locations/*/floor-plan` — must add `startsWith('/locations/')` check.
6. `AppRoutes` class is inside `app_router.dart` (no separate `app_routes.dart` file).
7. `fetchLocationTree` currently hardcodes `withItems: true` — change to parameter defaulting `false`.
8. `TaxonomyController` is plain `StateNotifier` (not Freezed) — `FloorPlanController` follows same plain-class pattern.
9. `StateNotifierProvider.family.autoDispose` pattern — no existing example in locations feature; use items feature `itemsControllerProvider` as structural reference.
10. After any Freezed model change: `flutter pub run build_runner build --delete-conflicting-outputs` required before compilation.
