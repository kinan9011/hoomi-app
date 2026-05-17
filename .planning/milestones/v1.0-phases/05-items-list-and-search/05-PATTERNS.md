# Phase 05 Pattern Map

**Created:** 2026-05-09
**Phase:** 05 - Items List and Search

## Purpose

Map planned Phase 5 files to existing project patterns so execution can replace the items placeholder without reshaping routing, importing stale `lib/src` code, or adding out-of-scope detail/create/delete behavior.

## Existing Analogs

| Planned File | Closest Existing Analog | Reuse Guidance |
|--------------|-------------------------|----------------|
| `lib/features/items/models/item_models.dart` | `lib/features/dashboard/models/dashboard_models.dart` | Use `freezed`/`json_serializable`, nullable nested summaries, generated files, and parsing tests. |
| `lib/features/items/data/items_repository.dart` | `lib/features/dashboard/data/dashboard_repository.dart` | Inject shared `Dio`, own endpoint paths, parse typed models, and map `DioException` through `ApiErrorMapper`. |
| `lib/features/items/data/items_controller.dart` | `lib/features/dashboard/data/dashboard_controller.dart` | Use explicit Riverpod provider plus immutable state. Preserve old data during refresh and append failures. |
| `lib/features/items/ui/items_list_screen.dart` | `lib/features/dashboard/ui/dashboard_screen.dart` | Replace placeholder with `ConsumerWidget`, `SafeArea`, `RefreshIndicator`, responsive padding, and constrained desktop content. |
| `lib/features/items/ui/widgets/*.dart` | `lib/features/dashboard/ui/widgets/*.dart`, `lib/core/widgets/hoomi_card.dart` | Compose local item widgets from core primitives; do not nest cards or hardcode design values. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | Phase 4 l10n additions | Add Phase 5 strings, then run `flutter gen-l10n`; never hardcode visible item-list copy. |
| `test/features/items/*` | `test/features/dashboard/*` | Use fake Dio adapters for repository tests and mocktail/provider overrides for controller/widget tests. |

## Concrete Current Patterns

### Repository Guard

`DashboardRepository` uses this pattern:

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

Items repository should copy this pattern so auth/session/network errors remain consistent.

### Current Items Route

`lib/core/routing/app_router.dart` already maps `/items` to `ItemsListScreen` in the second `StatefulShellBranch`. Phase 5 should replace only the screen implementation and add feature files. Do not change shell branch order, route names, navigation destination metadata, module drawer behavior, or auth redirects.

### Current Items Placeholder

`lib/features/items/ui/items_list_screen.dart` is a `StatelessWidget` using `FeaturePlaceholderView`. Phase 5 replaces this with a `ConsumerWidget` that consumes `itemsControllerProvider`.

### Responsive Tokens

Use:
- `BuildContext.breakpoint`
- `BoxConstraints.breakpoint`
- `LayoutBreakpoint.compact`
- `LayoutBreakpoint.medium`
- `LayoutBreakpoint.expanded`
- `HoomiSpacing` constants
- `HoomiColors` theme extension

Do not copy raw JSX design values such as 6px gaps, 10px padding, 14px radii, 700/800 font weights, monospace prices, or negative letter spacing.

## Planned File Ownership

| File | Role |
|------|------|
| `lib/features/items/models/item_models.dart` | Item summary, tag/location summaries, paginated item page, query/filter/sort objects, bulk edit request/result. |
| `lib/features/items/data/items_repository.dart` | Calls `/api/v1/items` and `/api/v1/items/bulk-edit`. |
| `lib/features/items/data/items_controller.dart` | Owns query state, debounced search, filter/sort/page reset, load more, refresh, selection mode, and bulk edit lifecycle. |
| `lib/features/items/ui/items_list_screen.dart` | Single scrollable items surface with search/filter/sort/results/pagination/selection. |
| `lib/features/items/ui/widgets/items_query_header.dart` | Inventory title, result count, and top query actions. |
| `lib/features/items/ui/widgets/items_search_field.dart` | Search input, clear action, and debounced controller entry. |
| `lib/features/items/ui/widgets/active_filter_chips.dart` | Removable active filter chips and clear-all action. |
| `lib/features/items/ui/widgets/items_filter_sheet.dart` | Location/tag ID inputs, toggles, sort, page size, and apply/clear actions. |
| `lib/features/items/ui/widgets/tokenized_id_input.dart` | Manual UUID entry with removable chips and validation copy. |
| `lib/features/items/ui/widgets/items_results_grid.dart` | Responsive one/two/multi-column results layout. |
| `lib/features/items/ui/widgets/item_card.dart` | Display-only item card, selected state, thumbnail/placeholder, essentials. |
| `lib/features/items/ui/widgets/items_pagination_footer.dart` | Load more, loading-more, append-error, and end-of-results states. |
| `lib/features/items/ui/widgets/items_inline_error.dart` | Query/append/bulk inline error surface. |
| `lib/features/items/ui/widgets/bulk_selection_bar.dart` | Selected count, clear selection, and bulk action entry point. |
| `lib/features/items/ui/widgets/bulk_action_sheet.dart` | Supported bulk action value entry and submit state. |
| `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb` | Items copy in English and Arabic. |
| `test/features/items/*` | Model, repository, controller, and UI tests. |

## Constraints Extracted

- Use backend query parameter `tags`, not `labels`.
- Use `includeArchived`, `onlyWithPhoto`, and `onlyWithoutPhoto`; do not send both photo toggles true.
- Default first page query to `page=1&pageSize=25`.
- Use explicit `Load More Items`, not infinite scroll.
- Preserve visible items during append failure.
- Bulk edit actions are exactly `set_location`, `add_tags`, `remove_tags`, and `set_field`.
- Bulk `set_field` currently supports `quantity` only.
- Do not implement item detail navigation, create/edit forms, delete, export, scanner, attachment upload, real location/tag pickers, or subscription gating.
- Do not hardcode user-facing items copy outside ARB/localizations.
- Do not import from `lib/src` or `packages/hoomi_api`.

## Pattern Mapping Complete
