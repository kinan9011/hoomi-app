# Phase 05 Research: Items List and Search

**Created:** 2026-05-09
**Phase:** 05 - Items List and Search
**Question:** What do we need to know to plan the items list and search phase well?
**Confidence:** HIGH for codebase/backend findings, because source files were read locally.

## User Constraints

Locked decisions from `05-CONTEXT.md`:

- **D-01:** Use adaptive cards for item results: rich vertical item cards on phones and a denser responsive card grid on tablet/desktop.
- **D-02:** Item cards should prioritize inventory essentials: thumbnail or placeholder, name, location, quantity, tags, and value.
- **D-03:** Item cards are not tappable for item detail in Phase 5. Keep them display/selection focused until Phase 7 implements item detail.
- **D-04:** Empty states must be context-aware: distinguish no inventory yet from no results for the active search/filter query.
- **D-05:** Search uses debounced live backend search through the `q` query parameter.
- **D-06:** The filter panel should expose backend-ready filters in Phase 5, including location IDs, tag IDs, archived/photo toggles, sorting, and page size controls.
- **D-07:** Until Phase 6 provides real location/tag pickers, location and tag filters use tokenized text fields: users type or paste IDs and accepted values become removable chips.
- **D-08:** Active filters appear as chips below the search bar with one-tap removal and a clear-all action.
- **D-09:** Sorting uses a curated product menu rather than raw backend field names. Include newest, updated, name, and value options.
- **D-10:** Use explicit "Load more" pagination instead of infinite scroll or numbered pages.
- **D-11:** Default page size is 25 items.
- **D-12:** Search, filter, or sort changes reset loaded results and reload page 1.
- **D-13:** If loading an additional page fails after results are already visible, preserve existing items and show an inline bottom error with retry where "Load more" would appear.
- **D-14:** Include pull-to-refresh. It reloads the current query from page 1.
- **D-15:** Bulk actions are limited to backend-supported edit actions: set location, add tags, remove tags, and set custom field.
- **D-16:** Long-press enters selection mode; while selection mode is active, tapping cards toggles selection.
- **D-17:** Bulk action value entry reuses tokenized/manual inputs until Phase 6 provides proper pickers.
- **D-18:** Partial bulk-edit success should show the updated count plus backend errors.
- **D-19:** After successful bulk edit, exit selection mode, clear selected IDs, and refresh the current query.

Deferred ideas:

- Item detail navigation, full item detail screen, create/edit forms, photo capture/gallery, attachment upload, and delete belong to Phase 7.
- Real location/tag picker UI and location/tag management belong to Phase 6.
- Scanner-driven item lookup or add flows belong to Phase 10.
- Selected-item export or bulk delete should be deferred unless a later phase confirms backend support and product scope.

## Summary

Phase 5 should replace the `/items` placeholder with a real authenticated inventory browsing surface. The work is a direct extension of Phase 4's model/repository/controller/UI pattern: create typed item list models, call the hand-crafted Dio repository against registered backend endpoints, manage query state in a Riverpod controller, then render the approved UI contract with localized copy and tests.

The backend supports the required list and bulk-edit scope through `GET /api/v1/items` and `POST /api/v1/items/bulk-edit`. Important naming mismatch: the backend list endpoint uses `tags`, not `labels`, even though some planning language says labels. Phase 5 UI should call the backend with `tags` while presenting user-facing copy as tags.

**Primary recommendation:** Plan Phase 5 as seven narrow plans: models, repository, controller, query/filter shell, card/grid/pagination UI, bulk selection/actions, and final l10n/verification.

## Architectural Responsibility Map

| Capability | Primary Tier | Secondary Tier | Rationale |
|------------|--------------|----------------|-----------|
| Item response shape and bulk edit request/result | Flutter model layer | Backend source files | Freezed/json_serializable models isolate backend JSON from UI. |
| Query parameter construction | Repository layer | Controller state | Repository owns backend parameter names; controller owns product-level query state. |
| Debounced search, filter/sort reset, pagination, selection state | Riverpod controller | UI widgets | State transitions must be testable without widget rendering. |
| Adaptive item card/grid rendering | Flutter UI layer | UI-SPEC.md | Visual behavior is a local Flutter concern driven by controller state. |
| Bulk edit submission | Repository + controller | UI action sheets | Repository posts backend action strings; controller manages selection lifecycle. |
| Error mapping | Core API layer | Repository guard | Existing Dio/ErrorInterceptor/ApiErrorMapper pattern should be reused. |

## Backend Endpoint Findings

### Items List

Use:

```text
GET /api/v1/items
```

Evidence:
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` registers `r.Get("/items", ...)`.
- `HandleItemsGetAll` reads query parameters into `repo.ItemQuery`.
- `QueryByGroup` returns `repo.PaginationResult[repo.ItemSummary]` with JSON fields `page`, `pageSize`, `total`, and `items`.

Supported query parameters for Phase 5:

| UI Need | Backend Parameter | Notes |
|---------|-------------------|-------|
| Search | `q` | Searches name, description, serial number, model number, manufacturer, and notes. A leading `#` triggers asset-ID search if parseable. |
| Location filters | `locations` | Multi-value UUID query parameter. |
| Tag filters | `tags` | Multi-value UUID query parameter. Use this despite any "labels" wording in higher-level docs. |
| Archived toggle | `includeArchived` | Defaults to false in repository when omitted. |
| Photo toggle | `onlyWithPhoto` / `onlyWithoutPhoto` | Backend supports both; UI should avoid sending both true. |
| Page | `page` | Use page 1 for first load. |
| Page size | `pageSize` | Default to 25 per D-11. |
| Sort | `orderBy` | Backend supports `createdAt`, `updatedAt`, `assetId`; Phase 5 UI uses `createdAt`, `updatedAt`, default name, and controller-side value sorting. |

Curated UI sort mapping:

| UI Label | Query Parameters |
|----------|------------------|
| Newest Items | `orderBy=createdAt` |
| Recently Updated | `orderBy=updatedAt` |
| Name | omit `orderBy` or send `orderBy=name` only if repository maps it to omission |
| Value: High to Low | no backend `orderBy`; implement controller-side sorting of loaded results by `insuranceValue ?? purchasePrice ?? 0` after each page load. |
| Value: Low to High | no backend `orderBy`; implement controller-side sorting of loaded results by `insuranceValue ?? purchasePrice ?? 0` after each page load. |

The UI-SPEC and context require value sort labels. Backend code does not support purchase/insurance value ordering, so Phase 5 should keep the value sort options visible and implement them in the controller against the loaded result set without sending unsupported backend `orderBy` values.

### Item Summary Shape

Useful `ItemSummary` fields:
- `id`
- `assetId`
- `name`
- `description`
- `quantity`
- `insured`
- `insuranceValue`
- `archived`
- `createdAt`
- `updatedAt`
- `itemType`
- `condition`
- `lowStockThreshold`
- `purchasePrice`
- `location`
- `tags`
- `imageId`
- `thumbnailId`
- `warrantyExpires`

Nested summaries:
- `location` is nullable.
- `tags` is a list of `TagSummary`; read backend fields before implementation if exact tag shape is needed.
- `thumbnailId` and `imageId` are nullable UUID strings.

### Bulk Edit

Use:

```text
POST /api/v1/items/bulk-edit
```

Request body:

```json
{
  "itemIds": ["uuid"],
  "action": "set_location | add_tags | remove_tags | set_field",
  "value": "string"
}
```

Response body:

```json
{
  "updated": 3,
  "errors": ["optional backend error text"]
}
```

Action value formats:
- `set_location`: `value` is one location UUID.
- `add_tags`: `value` is comma-separated tag UUIDs.
- `remove_tags`: `value` is comma-separated tag UUIDs.
- `set_field`: `value` is `fieldName:value`.

Backend constraint:
- `BulkSetField` currently supports only `fieldName == "quantity"`. The UI should present custom field entry as "quantity" only in Phase 5, or validate unsupported field names before submit.

## Existing App Patterns

### Models

Use `freezed` and `json_serializable` as in:
- `lib/features/dashboard/models/dashboard_models.dart`
- `lib/features/auth/models/auth_models.dart`

Add:
- `lib/features/items/models/item_models.dart`
- generated `item_models.freezed.dart`
- generated `item_models.g.dart`
- `test/features/items/item_models_test.dart`

### Repository

Use Phase 4 repository precedent:
- provider in repository file;
- constructor receives `Dio`;
- endpoint paths live inside repository;
- `_guard` catches `DioException`, preserves mapped exceptions, then calls `ApiErrorMapper.map(error)`;
- repository returns typed models and accepts typed query/bulk request objects.

Add:
- `lib/features/items/data/items_repository.dart`
- `test/features/items/items_repository_test.dart`

### Controller

Use a `StateNotifier<ItemsState>` pattern similar to dashboard. Recommended state fields:
- `ItemsQuery query`
- `List<ItemSummary> items`
- `int page`
- `int pageSize`
- `int total`
- `bool isInitialLoading`
- `bool isRefreshing`
- `bool isLoadingMore`
- `Object? error`
- `Object? appendError`
- `Set<String> selectedItemIds`
- `bool isSelectionMode`
- `BulkEditStatus bulkEditStatus`

Required controller behaviors:
- debounced search writes `q` and resets to page 1;
- filter/sort/page-size changes reset loaded results and reload page 1;
- `loadMore` appends on success and preserves previous items on failure;
- `refresh` reloads current query page 1;
- long-press/toggle selection state is testable without widget rendering;
- successful bulk edit exits selection mode, clears selected IDs, and reloads page 1.

### UI

Replace:
- `lib/features/items/ui/items_list_screen.dart`

Add widgets under:
- `lib/features/items/ui/widgets/`

Recommended widgets:
- `items_query_header.dart`
- `items_search_field.dart`
- `active_filter_chips.dart`
- `items_filter_sheet.dart`
- `tokenized_id_input.dart`
- `items_results_grid.dart`
- `item_card.dart`
- `items_pagination_footer.dart`
- `items_inline_error.dart`
- `bulk_selection_bar.dart`
- `bulk_action_sheet.dart`

Reuse:
- `HoomiCard`
- `LoadingView`
- `ErrorView`
- `EmptyStateView`
- `HoomiSpacing`
- `HoomiColors`
- `HoomiBreakpoints`
- `Theme.of(context).textTheme`

## Don't Hand-Roll

| Problem | Don't Build | Use Instead | Why |
|---------|-------------|-------------|-----|
| JSON equality/copy/serialization | mutable model classes | `freezed` + `json_serializable` | Existing project standard and supports generated parsing tests. |
| HTTP error mapping | ad-hoc `catch` and string errors | `DioException` guard + `ApiErrorMapper` | Keeps auth/session/network errors consistent. |
| App state | local widget booleans for query/page/selection | Riverpod `StateNotifier` | Search/filter/pagination/bulk behavior must be unit-testable. |
| Responsive breakpoints | magic width checks | `HoomiBreakpoints` / `LayoutBreakpoint` | Keeps UI consistent with approved specs. |
| User-facing copy | hardcoded strings | ARB + `AppLocalizations` | English/Arabic localization is required. |

## Validation Architecture

Test framework:
- Flutter unit/widget tests through `flutter test`.

Fast feedback commands:

```bash
flutter test test/features/items/item_models_test.dart test/features/items/items_repository_test.dart
flutter test test/features/items/items_controller_test.dart
flutter test test/features/items/items_list_screen_test.dart
```

Full phase verification:

```bash
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze --no-fatal-infos
flutter test test/features/items
flutter test
```

Required automated coverage:
- model parsing for `ItemSummary`, `ItemsPage`, filters/query, and bulk edit result;
- exact repository endpoint path `/api/v1/items` and query parameter names: `q`, `locations`, `tags`, `includeArchived`, `onlyWithPhoto`, `onlyWithoutPhoto`, `orderBy`, `page`, `pageSize`;
- exact bulk endpoint `/api/v1/items/bulk-edit` and action/value serialization for `set_location`, `add_tags`, `remove_tags`, and `set_field`;
- controller debounce/reset behavior for search/filter/sort/page-size changes;
- load-more appends on success and preserves existing items with append error on failure;
- pull-to-refresh reloads page 1 for current query;
- long-press selection and tap-toggle selection mode;
- successful and partial bulk-edit state handling;
- UI renders search, filters, item cards, empty states, append error, pagination, and selection controls.

Manual verification:
- Linux smoke run remains the roadmap standard when feasible:

```bash
flutter run -d linux
```

## Planning Recommendations

1. Add item models and parsing tests first.
2. Add repository and tests for exact query/body contracts second.
3. Add controller and unit tests for query lifecycle, pagination, and bulk state third.
4. Build search/filter shell and localized copy once controller state exists.
5. Build item card/grid/pagination after query shell is connected.
6. Add bulk selection and actions after cards exist.
7. Finish with l10n generation, codegen, analysis, focused items tests, and full Flutter tests.

## Risks and Mitigations

| Risk | Impact | Mitigation |
|------|--------|------------|
| Sending `labels` instead of backend `tags` | Filters silently fail | Repository tests must assert `tags` query parameter. |
| Value sort appears enabled without backend support | User sees misleading sort behavior | Only enable backend-supported sort values unless a tested client-page-only sort is intentionally implemented. |
| Append failures replace the whole screen | Violates D-13 | Controller state must separate `error` from `appendError` and preserve `items`. |
| Cards accidentally navigate to detail | Pulls Phase 7 into Phase 5 | Keep `ItemCard` non-tappable outside selection mode and test no detail route is triggered. |
| Bulk set field overpromises custom fields | Backend supports only `quantity` today | Validate `set_field` field name as `quantity` in Phase 5 UI. |
| L10n generated files omitted | Analyze/build fails | Final verification plan must run `flutter gen-l10n` and include generated localization files. |

## Open Questions (RESOLVED)

1. **Does backend support tag filters as `labels` or `tags`?** RESOLVED: backend reads `tags`; repository must send `tags`.
2. **Does backend support value sorting?** RESOLVED: current `QueryByGroup` supports `createdAt`, `updatedAt`, `assetId`, and default name only. Value sort remains a Phase 5 UI option per D-09 and should be implemented controller-side over loaded results.
3. **Which custom field can bulk `set_field` safely expose?** RESOLVED: backend supports only `quantity`; Phase 5 should constrain UI accordingly.

## RESEARCH COMPLETE
