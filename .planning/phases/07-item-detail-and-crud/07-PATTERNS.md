# Phase 7: Item Detail and CRUD - Pattern Map

**Created:** 2026-05-13
**Status:** Complete

## Closest Existing Patterns

| Phase 7 Area | New/Modified Files | Closest Existing Analog | Reuse Guidance |
|--------------|--------------------|-------------------------|----------------|
| Full item DTOs | `lib/features/items/models/item_models.dart` | `ItemSummary`, `ItemsPage`, `BulkEditRequest` in the same file; `dashboard_models.dart`; `location_models.dart` | Use Freezed/json_serializable, nullable date helpers, default empty lists, and tests before generated-file updates. |
| Item repository methods | `lib/features/items/data/items_repository.dart` | Existing `fetchItems`, `bulkEdit`; `dashboard_repository.dart`; `locations_repository.dart` | Keep `_guard`, exact `/api/v1/...` paths, strongly typed responses, and repository tests with fake Dio adapters. |
| Item detail state | `lib/features/items/data/item_detail_controller.dart` | `ItemsController`, `DashboardController`, `TaxonomyController` | Preserve previous loaded data during refresh or partial failures. Model delete/media states explicitly. |
| Create/edit form state | `lib/features/items/data/item_form_controller.dart` | `ItemsController.applyBulkEdit`, auth form controllers, taxonomy mutation flows | Keep values visible while submitting/failing; validate required fields before repository calls. |
| Detail screen | `lib/features/items/ui/item_detail_screen.dart` plus widgets | `DashboardScreen`, `ItemsListScreen`, `LocationsScreen`, `HoomiCard`, `LoadingView`, `ErrorView`, `EmptyStateView` | Compose small widgets, use Hoomi spacing/tokens, avoid nested cards, use responsive breakpoints. |
| Item form screen | `lib/features/items/ui/item_form_screen.dart` plus widgets | `location_form_sheet.dart`, `tag_inline_editor.dart`, `items_filter_sheet.dart`, `taxonomy_picker_field.dart` | Reuse `LocationSingleSelectPicker`, `TagMultiSelectPicker`, and `TaxonomyPickerField`. |
| Media UI | `item_photo_gallery.dart`, `item_attachment_sheet.dart` | `item_card.dart` thumbnails, taxonomy sheets, core empty/error widgets | Keep photo gallery first-class even though photos are backend attachments. Use attachment rows with stable actions. |
| Routing | `lib/core/routing/app_router.dart` | Existing shell branches and protected route constants | Add canonical nested item routes inside authenticated shell and update protected matching for dynamic paths. |
| Entry points | `item_card.dart`, `items_results_grid.dart`, `recent_items_section.dart` | Phase 5 cards and Phase 4 recent rows | Normal tap navigates only outside selection mode. Long-press behavior remains selection-only. |
| Localization | `lib/l10n/*.arb` and generated files | Phase 4-6 localized feature copy | Add exact Phase 7 UI-SPEC strings in English and Arabic, then run `flutter gen-l10n`. |

## Concrete Code Excerpts

Repository guard pattern:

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

Refresh preservation pattern:

```dart
final previousItems = state.items;
...
status: previousItems.isEmpty ? ItemsStatus.failure : state.status,
```

Taxonomy picker field pattern:

```dart
TaxonomyPickerField(
  label: ...,
  selectedItems: ...,
  onOpenPicker: ...,
  onRemove: ...,
)
```

Responsive layout pattern:

```dart
final breakpoint = constraints.breakpoint;
if (breakpoint == LayoutBreakpoint.compact) {
  return Column(...);
}
return GridView.builder(...);
```

## Files Executors Should Read First

- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
- `.planning/phases/07-item-detail-and-crud/07-UI-SPEC.md`
- `.planning/phases/07-item-detail-and-crud/07-RESEARCH.md`
- `lib/features/items/models/item_models.dart`
- `lib/features/items/data/items_repository.dart`
- `lib/features/items/data/items_controller.dart`
- `lib/features/items/ui/items_list_screen.dart`
- `lib/features/items/ui/widgets/item_card.dart`
- `lib/features/items/ui/widgets/items_results_grid.dart`
- `lib/features/dashboard/ui/widgets/recent_items_section.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker.dart`
- `lib/features/locations/ui/widgets/taxonomy_picker_field.dart`
- `lib/core/routing/app_router.dart`
- `lib/core/theme/breakpoints.dart`
- `lib/core/widgets/hoomi_card.dart`
- `lib/core/widgets/loading_view.dart`
- `lib/core/widgets/error_view.dart`
- `lib/core/widgets/empty_state_view.dart`

## Scope Landmines

- Do not call `/api/v1/items/{id}/full-path`; use `/api/v1/items/{id}/path`.
- Do not make `Duplicate`, `QR`, `Move`, or `Lend` functional in Phase 7.
- Do not replace Phase 6 taxonomy pickers.
- Do not make card tap override selection mode.
- Do not rely on snackbar-only validation for required create/edit fields.
- Do not hide saved item detail if media upload partially fails.
- Do not add backend changes, scanner flows, maintenance editing, floor plans, imports/exports, or subscription gating.

## PATTERN MAPPING COMPLETE
