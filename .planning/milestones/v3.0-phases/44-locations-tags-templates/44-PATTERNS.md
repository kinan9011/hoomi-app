# Phase 44: Locations, Tags & Templates - Pattern Map

**Mapped:** 2026-05-20
**Files analyzed:** 9
**Analogs found:** 9 / 9

---

## File Classification

| New/Modified File | Role | Data Flow | Closest Analog | Match Quality |
|---|---|---|---|---|
| `lib/features/locations/data/location_detail_controller.dart` | controller | request-response | `lib/features/tags/data/tag_detail_controller.dart` | exact |
| `lib/features/locations/ui/location_detail_screen.dart` | component | request-response | `lib/features/tags/ui/tag_detail_screen.dart` | exact |
| `lib/features/tags/data/tag_detail_controller.dart` | controller | request-response | `lib/features/tags/data/tag_detail_controller.dart` | self |
| `lib/features/tags/ui/tag_detail_screen.dart` | component | request-response | `lib/features/tags/ui/tag_detail_screen.dart` | self |
| `lib/features/templates/data/template_detail_controller.dart` | controller | request-response | `lib/features/tags/data/tag_detail_controller.dart` | role-match |
| `lib/features/templates/ui/template_detail_screen.dart` | component | request-response | `lib/features/locations/ui/location_detail_screen.dart` | role-match |
| `lib/features/templates/data/templates_repository.dart` | service | CRUD | `lib/features/templates/data/templates_repository.dart` | self |
| `lib/core/routing/app_router.dart` | config | request-response | `lib/core/routing/app_router.dart` | self |
| `lib/features/templates/ui/templates_screen.dart` | component | request-response | `lib/features/templates/ui/templates_screen.dart` | self |

---

## Pattern Assignments

### `lib/features/locations/data/location_detail_controller.dart` (controller, request-response)

**Analog:** `lib/features/tags/data/tag_detail_controller.dart`

**Add to existing file.** Current controller has `load()` only. Must add:
1. `LocationItemsNotifier` — new `StateNotifier` (or extend existing) with paginated items state
2. `deleteLocation()` and `reload()` methods on `LocationDetailController`

**State shape to add** (copy from `tag_detail_controller.dart` lines 18-71):
```dart
// Add items pagination fields to LocationDetailState:
final List<ItemSummary> items;
final int total;
final int page;
final bool isLoadingMore;
// bool get hasMore => items.length < total;
```

**Provider pattern** (lines 142-152 of `tag_detail_controller.dart`):
```dart
final locationDetailControllerProvider = StateNotifierProvider.family<
  LocationDetailController,
  LocationDetailState,
  String
>((ref, locationId) {
  return LocationDetailController(
    locationId: locationId,
    repository: ref.read(locationsRepositoryProvider),
    itemsRepository: ref.read(itemsRepositoryProvider),  // ADD
  )..load();
});
```

**load() with items** (copy from `tag_detail_controller.dart` lines 90-112):
```dart
Future<void> load() async {
  state = state.copyWith(status: LocationDetailStatus.loading, clearError: true);
  try {
    final location = await _repository.getLocation(state.locationId);
    FloorPlan? floorPlan;
    try { floorPlan = await _repository.fetchFloorPlan(state.locationId); } catch (_) {}
    final page = await _itemsRepo.fetchItems(
      ItemsQuery(locationIds: [state.locationId], page: 1, pageSize: 25),
    );
    if (mounted) {
      state = state.copyWith(
        status: LocationDetailStatus.loaded,
        location: location,
        floorPlan: floorPlan,
        items: page.items,
        total: page.total,
        page: 1,
      );
    }
  } on NotFoundException {
    if (mounted) state = state.copyWith(status: LocationDetailStatus.notFound);
  } catch (error) {
    if (mounted) state = state.copyWith(status: LocationDetailStatus.failure, error: error);
  }
}
```

**loadMore() pattern** (copy from `tag_detail_controller.dart` lines 114-135):
```dart
Future<void> loadMore() async {
  if (state.isLoadingMore || !state.hasMore) return;
  state = state.copyWith(isLoadingMore: true);
  try {
    final nextPage = state.page + 1;
    final page = await _itemsRepo.fetchItems(
      ItemsQuery(locationIds: [state.locationId], page: nextPage, pageSize: 25),
    );
    if (mounted) {
      state = state.copyWith(
        items: [...state.items, ...page.items],
        total: page.total,
        page: nextPage,
        isLoadingMore: false,
      );
    }
  } catch (error) {
    if (mounted) state = state.copyWith(isLoadingMore: false, error: error);
  }
}
```

**deleteLocation() + reload() pattern** (model: `templates_controller.dart` lines 193-203):
```dart
Future<void> deleteLocation(BuildContext context) async {
  try {
    await _repository.deleteLocation(state.locationId);
    if (mounted) Navigator.of(context).maybePop();
  } catch (error) {
    if (mounted) state = state.copyWith(error: error);
  }
}

Future<void> reload() async {
  state = LocationDetailState.initial(state.locationId);
  await load();
}
```

---

### `lib/features/locations/ui/location_detail_screen.dart` (component, request-response)

**Analog:** `lib/features/tags/ui/tag_detail_screen.dart`

**Imports to add** (add to existing imports):
```dart
import 'package:go_router/go_router.dart';
import '../../../core/routing/app_router.dart';
import '../../items/ui/widgets/item_card.dart';
import '../ui/widgets/location_form_sheet.dart';
import '../ui/widgets/location_delete_dialog.dart';
```

**AppBar with PopupMenuButton** (copy shape from `item_detail_screen.dart` lines 84-157):
```dart
appBar: AppBar(
  title: Text(location.name, style: textTheme.titleLarge),
  backgroundColor: colors.bgRaised,
  elevation: 0,
  actions: [
    PopupMenuButton<String>(
      onSelected: (value) async {
        switch (value) {
          case 'edit':
            await showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => LocationFormSheet(
                editingLocationId: locationId,
                initialName: location.name,
                initialDescription: location.description,
                initialParentId: location.parent?.id,
              ),
            );
            if (context.mounted) controller.reload();
          case 'delete':
            LocationDeleteDialog.show(
              context,
              locationName: location.name,
              childCount: location.children.length,
              itemCount: location.itemCount,
              onConfirm: () => controller.deleteLocation(context),
            );
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(value: 'edit', child: Text('Edit location')),
        const PopupMenuItem(value: 'delete', child: Text('Delete location')),
      ],
    ),
  ],
),
```

**Floor plan navigation** (replace SnackBar stub at line 234-239):
```dart
void _openFloorPlan(BuildContext context) {
  context.push(AppRoutes.floorPlan(locationId), extra: location.name);
}
```

**Upload floor plan button** (when `state.floorPlan == null`, add after header card):
```dart
if (state.floorPlan == null)
  SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: OutlinedButton.icon(
        icon: const Icon(Icons.map_outlined),
        label: const Text('Upload floor plan'),
        onPressed: () => context.push(AppRoutes.floorPlan(locationId)),
      ),
    ),
  ),
```

**FAB pattern** (copy from `templates_screen.dart` lines 86-94):
```dart
floatingActionButton: FloatingActionButton.extended(
  icon: const Icon(Icons.add_outlined),
  label: const Text('Create item here'),
  onPressed: () => context.push(
    Uri(path: AppRoutes.itemsNew, queryParameters: {'locationId': locationId}).toString(),
  ),
),
```

**Items section + ItemCard list** (copy SliverList shape from `tag_detail_screen.dart` lines 132-241):
```dart
SliverToBoxAdapter(
  child: Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
    child: Text(
      'ITEMS AT THIS LOCATION',
      style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
    ),
  ),
),
// empty / list / load-more — copy exact structure from tag_detail_screen.dart lines 152-241
// Replace ListTile inline widgets with ItemCard:
ItemCard(
  item: item,
  isSelected: false,
  isSelectionMode: false,
  onTap: () => context.push(AppRoutes.itemDetail(item.id)),
),
```

**Pagination footer** (copy from `tag_detail_screen.dart` lines 219-240):
```dart
if (state.hasMore)
  SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: state.isLoadingMore
          ? LinearProgressIndicator(color: theme.colorScheme.primary)
          : Center(
              child: TextButton(
                onPressed: controller.loadMore,
                child: const Text('Load more items'),
              ),
            ),
    ),
  ),
```

---

### `lib/features/tags/data/tag_detail_controller.dart` (controller, request-response)

**Analog:** self — add `deleteTag()` and `reload()` methods.

**deleteTag()** (model: `location_detail_controller.dart` deleteLocation pattern):
```dart
Future<void> deleteTag(BuildContext context) async {
  try {
    await _tagsRepo.deleteTag(state.tagId);
    if (mounted) Navigator.of(context).maybePop();
  } catch (error) {
    if (mounted) state = state.copyWith(status: TagDetailStatus.failure, error: error);
  }
}

Future<void> reload() async {
  state = TagDetailState.initial(state.tagId);
  await load();
}
```

---

### `lib/features/tags/ui/tag_detail_screen.dart` (component, request-response)

**Analog:** self — add description display, edit IconButton, delete IconButton.

**Description display** (add inside the Column in header card, after item-count Text, lines 109-125):
```dart
if (state.tag?.description?.isNotEmpty == true) ...[
  const SizedBox(height: HoomiSpacing.xs),
  Text(
    state.tag!.description!,
    style: theme.textTheme.bodyMedium?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    ),
  ),
],
```

**AppBar trailing actions** (add after existing `backgroundColor` line ~70):
```dart
actions: [
  IconButton(
    icon: const Icon(Icons.edit_outlined),
    onPressed: () => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => TagInlineEditor(
        initialTag: state.tag,
        onDone: controller.reload,
      ),
    ),
  ),
  IconButton(
    icon: const Icon(Icons.delete_outline),
    onPressed: () => TagDeleteDialog.show(
      context,
      tagName: state.tag?.name ?? '',
      itemCount: state.tag?.itemCount,
      onConfirm: () => controller.deleteTag(context),
    ),
  ),
],
```

**New imports to add:**
```dart
import 'widgets/tag_inline_editor.dart';
import 'widgets/tag_delete_dialog.dart';
```

---

### `lib/features/templates/data/template_detail_controller.dart` (CREATE NEW — controller, request-response)

**Analog:** `lib/features/tags/data/tag_detail_controller.dart` (simplified — no items pagination)

**Full file pattern:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/app_exception.dart';
import '../../items/models/item_models.dart';
import 'templates_repository.dart';

enum TemplateDetailStatus { initial, loading, loaded, notFound, failure }

class TemplateDetailState {
  const TemplateDetailState({
    required this.templateId,
    required this.status,
    this.template,
    this.error,
  });

  const TemplateDetailState.initial(this.templateId)
    : status = TemplateDetailStatus.initial,
      template = null,
      error = null;

  final String templateId;
  final TemplateDetailStatus status;
  final ItemTemplateOut? template;
  final Object? error;

  TemplateDetailState copyWith({
    TemplateDetailStatus? status,
    ItemTemplateOut? template,
    Object? error,
    bool clearError = false,
  }) {
    return TemplateDetailState(
      templateId: templateId,
      status: status ?? this.status,
      template: template ?? this.template,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

// Provider — copy family pattern from tag_detail_controller.dart lines 142-152
final templateDetailControllerProvider = StateNotifierProvider.family<
  TemplateDetailController,
  TemplateDetailState,
  String
>((ref, templateId) {
  return TemplateDetailController(
    templateId: templateId,
    repository: ref.read(templatesRepositoryProvider),
  )..load();
});

class TemplateDetailController extends StateNotifier<TemplateDetailState> {
  TemplateDetailController({
    required String templateId,
    required TemplatesRepository repository,
  }) : _repository = repository,
       super(TemplateDetailState.initial(templateId));

  final TemplatesRepository _repository;

  Future<void> load() async {
    state = state.copyWith(status: TemplateDetailStatus.loading, clearError: true);
    try {
      final template = await _repository.fetchTemplate(state.templateId);
      if (mounted) {
        state = state.copyWith(
          status: TemplateDetailStatus.loaded,
          template: template,
        );
      }
    } on NotFoundException {
      if (mounted) state = state.copyWith(status: TemplateDetailStatus.notFound);
    } catch (error) {
      if (mounted) state = state.copyWith(status: TemplateDetailStatus.failure, error: error);
    }
  }

  Future<void> deleteTemplate(BuildContext context) async {
    try {
      await _repository.deleteTemplate(state.templateId);
      if (mounted) Navigator.of(context).maybePop();
    } catch (error) {
      if (mounted) state = state.copyWith(status: TemplateDetailStatus.failure, error: error);
    }
  }

  Future<void> reload() async {
    state = TemplateDetailState.initial(state.templateId);
    await load();
  }
}
```

---

### `lib/features/templates/ui/template_detail_screen.dart` (CREATE NEW — component, request-response)

**Analog:** `lib/features/locations/ui/location_detail_screen.dart`

**Full file pattern:**
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../data/template_detail_controller.dart';
import 'widgets/template_form_sheet.dart';
import 'widgets/template_location_picker_sheet.dart';

class TemplateDetailScreen extends ConsumerWidget {
  const TemplateDetailScreen({super.key, required this.templateId});

  final String templateId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(templateDetailControllerProvider(templateId));
    final controller = ref.read(templateDetailControllerProvider(templateId).notifier);
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;

    // Loading guard — copy from location_detail_screen.dart lines 25-37
    if (state.status == TemplateDetailStatus.loading && state.template == null) {
      return Scaffold(
        backgroundColor: colors.bg,
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    // notFound guard — copy shape from location_detail_screen.dart lines 39-59
    // failure guard — copy shape from location_detail_screen.dart lines 61-76

    final template = state.template!;

    return Scaffold(
      backgroundColor: colors.bg,
      appBar: AppBar(
        title: Text(template.name, style: theme.textTheme.titleLarge),
        backgroundColor: colors.bgRaised,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) async {
              switch (value) {
                case 'edit':
                  final result = await TemplateFormSheet.show(
                    context,
                    template: ItemTemplateSummary(  // build from template fields
                      id: template.id,
                      name: template.name,
                      description: template.description,
                    ),
                  );
                  if (result == true && context.mounted) controller.reload();
                case 'delete':
                  // Use ConfirmDeleteSheet directly (same as tag/location dialogs)
                  showModalBottomSheet<void>(
                    context: context,
                    builder: (_) => ConfirmDeleteSheet(
                      icon: Icons.delete_outline,
                      title: 'Delete template?',
                      description: 'Items created from this template will not be deleted.',
                      onConfirm: () => controller.deleteTemplate(context),
                      destructiveLabel: 'Delete',
                      keepLabel: 'Keep template',
                    ),
                  );
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(value: 'edit', child: Text('Edit')),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add_outlined),
        label: const Text('Create item'),
        onPressed: () => TemplateLocationPickerSheet.show(context, templateId),
      ),
      body: CustomScrollView(
        slivers: [
          // Metadata card — copy Card shape from tag_detail_screen.dart lines 75-129
          SliverToBoxAdapter(
            child: Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(template.name, style: theme.textTheme.headlineMedium),
                    if (template.description?.isNotEmpty == true) ...[
                      const SizedBox(height: 8),
                      Text(template.description!, style: theme.textTheme.bodyMedium),
                    ],
                    const SizedBox(height: 8),
                    if (template.itemCount != null)
                      Text('${template.itemCount} items', style: theme.textTheme.bodyMedium),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```

---

### `lib/features/templates/data/templates_repository.dart` (service, CRUD)

**Analog:** self — add `fetchTemplate(String id)`.

**New method** (copy `_guard` pattern from existing lines 83-93):
```dart
Future<ItemTemplateOut> fetchTemplate(String id) async {
  final response = await _guard(
    () => _dio.get<Map<String, dynamic>>('/api/v1/templates/$id'),
  );
  return ItemTemplateOut.fromJson(response.data ?? const {});
}
```

Place after `fetchTemplates()`, before `createTemplate()`.

---

### `lib/core/routing/app_router.dart` (config, request-response)

**Analog:** self — add 2 routes and 2 `AppRoutes` constants.

**GoRoute additions** — add `floor-plan` as nested route under `/locations/:id` (lines 385-395):
```dart
// In the locations branch, replace the current flat :id route with nested:
GoRoute(
  path: AppRoutes.locations,
  builder: (context, state) => const LocationsScreen(),
  routes: [
    GoRoute(
      path: ':id',
      builder: (context, state) => LocationDetailScreen(
        locationId: state.pathParameters['id']!,
      ),
      routes: [
        GoRoute(
          path: 'floor-plan',
          builder: (context, state) => FloorPlanScreen(
            locationId: state.pathParameters['id']!,
            locationName: state.extra as String?,
          ),
        ),
      ],
    ),
  ],
),
```

**Template detail route** — add nested under `/templates` (line 316-318):
```dart
GoRoute(
  path: AppRoutes.templates,
  builder: (context, state) => const TemplatesScreen(),
  routes: [
    GoRoute(
      path: ':id',
      builder: (context, state) => TemplateDetailScreen(
        templateId: state.pathParameters['id']!,
      ),
    ),
  ],
),
```

**AppRoutes constants to add** (after line 565 `static String tagDetail`):
```dart
static String floorPlan(String locationId) => '/locations/$locationId/floor-plan';
static String templateDetail(String id) => '/templates/$id';
```

**Import to add** at top of `app_router.dart`:
```dart
import '../../features/locations/ui/floor_plan_screen.dart';
import '../../features/templates/ui/template_detail_screen.dart';
```

---

### `lib/features/templates/ui/templates_screen.dart` (component, request-response)

**Analog:** self — wire `TemplateCard` tap to navigate.

**Change in `TemplateCard`** (`lib/features/templates/ui/widgets/template_card.dart` lines 73-75):
```dart
// Replace:
onTap: () => _showEditSheet(context, ref),
// With:
onTap: () => context.push(AppRoutes.templateDetail(template.id)),
```

Add `go_router` import and `app_router.dart` import to `template_card.dart`.

---

## Shared Patterns

### StateNotifier.family provider
**Source:** `lib/features/tags/data/tag_detail_controller.dart` lines 142-152
**Apply to:** `TemplateDetailController` (new)
```dart
final xyzDetailControllerProvider = StateNotifierProvider.family<
  XyzDetailController,
  XyzDetailState,
  String
>((ref, id) {
  return XyzDetailController(id: id, repository: ref.read(xyzRepositoryProvider))..load();
});
```

### State.initial() + copyWith()
**Source:** `lib/features/tags/data/tag_detail_controller.dart` lines 18-71
**Apply to:** `TemplateDetailController` state class
- Named constructor `State.initial(id)` sets all fields to defaults
- `copyWith` with `clearError: bool = false` param for error reset pattern

### Error guards in screens
**Source:** `lib/features/locations/ui/location_detail_screen.dart` lines 25-76
**Apply to:** `TemplateDetailScreen`
- loading → `CircularProgressIndicator`
- notFound → `EmptyStateView` + "Go back" FilledButton
- failure → `ErrorView(onRetry: controller.load)`

### PopupMenuButton in AppBar
**Source:** `lib/features/items/ui/item_detail_screen.dart` lines 101-157
**Apply to:** `LocationDetailScreen`, `TagDetailScreen`, `TemplateDetailScreen`
```dart
PopupMenuButton<String>(
  onSelected: (value) async { switch (value) { ... } },
  itemBuilder: (_) => [
    PopupMenuItem(value: 'edit', child: Text('Edit ...')),
    PopupMenuItem(value: 'delete', child: Text('Delete ...')),
  ],
),
```

### ConfirmDeleteSheet via dialog helper
**Source:** `lib/features/locations/ui/widgets/location_delete_dialog.dart` + `lib/features/tags/ui/widgets/tag_delete_dialog.dart`
**Apply to:** `TemplateDetailScreen` delete action
```dart
// Both helpers call showModalBottomSheet wrapping ConfirmDeleteSheet:
showModalBottomSheet<void>(
  context: context,
  isScrollControlled: false,
  backgroundColor: colors.surface,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(HoomiSpacing.radiusXl)),
  ),
  builder: (_) => ConfirmDeleteSheet(
    icon: Icons.delete_outline,
    title: '...',
    description: '...',
    onConfirm: onConfirm,
    destructiveLabel: 'Delete',
    keepLabel: 'Keep ...',
  ),
);
```

### Repository _guard pattern
**Source:** `lib/features/templates/data/templates_repository.dart` lines 83-93
**Apply to:** `fetchTemplate()` new method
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

### Pagination load-more footer
**Source:** `lib/features/tags/ui/tag_detail_screen.dart` lines 219-240
**Apply to:** `LocationDetailScreen` items section
```dart
if (state.hasMore)
  SliverToBoxAdapter(
    child: state.isLoadingMore
        ? LinearProgressIndicator(color: theme.colorScheme.primary)
        : Center(child: TextButton(onPressed: controller.loadMore, child: const Text('Load more items'))),
  ),
```

---

## No Analog Found

None — all files have close analogs in the codebase.

---

## Metadata

**Analog search scope:** `lib/features/` (locations, tags, templates, items), `lib/core/routing/`
**Files scanned:** 14
**Pattern extraction date:** 2026-05-20
