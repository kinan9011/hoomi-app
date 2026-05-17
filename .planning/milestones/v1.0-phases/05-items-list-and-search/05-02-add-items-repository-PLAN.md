---
phase: 5
plan: 05-02-add-items-repository
type: execute
wave: 2
depends_on:
  - 05-01-add-item-models
files_modified:
  - lib/features/items/data/items_repository.dart
  - test/features/items/items_repository_test.dart
autonomous: true
requirements:
  - ITEM-02
  - ITEM-05
must_haves:
  truths:
    - "ITEM-02: Items repository calls the backend item listing endpoint with search, locations, tags, order, page, and page size query parameters."
    - "ITEM-05: Repository exposes backend-supported bulk edit actions."
    - "D-05: Search uses backend `q`."
    - "D-06: Filters use backend-ready location, tag, archived, photo, sort, and page-size parameters."
    - "D-15: Bulk actions are limited to set location, add tags, remove tags, and set field."
  artifacts:
    - path: "lib/features/items/data/items_repository.dart"
      provides: "Typed Dio repository for list and bulk edit endpoints"
    - path: "test/features/items/items_repository_test.dart"
      provides: "Exact endpoint/query/body tests"
  key_links:
    - from: "lib/features/items/data/items_repository.dart"
      to: "/api/v1/items"
      via: "Dio GET with queryParameters"
      pattern: "_dio.get<Map<String, dynamic>>('/api/v1/items'"
    - from: "lib/features/items/data/items_repository.dart"
      to: "/api/v1/items/bulk-edit"
      via: "Dio POST with BulkEditRequest.toJson"
      pattern: "_dio.post<Map<String, dynamic>>('/api/v1/items/bulk-edit'"
---

<objective>
Add the items repository that calls the registered Hoomi backend list and bulk-edit endpoints with typed query and result models.
</objective>

<requirements_addressed>
ITEM-02, ITEM-05
</requirements_addressed>

<threat_model>
<assets>
- authenticated item list API
- selected item IDs
- bulk edit request body
</assets>
<threats>
- T-05-03: MEDIUM tampering risk from malformed UUIDs or unsupported action strings.
- T-05-04: MEDIUM integrity risk if repository sends wrong backend parameter names like `labels` instead of `tags`.
- T-05-05: LOW availability risk if Dio failures leak as untyped exceptions.
</threats>
<mitigations>
- Repository accepts typed `ItemsQuery` and `BulkEditRequest`.
- Tests assert exact parameter names and bulk action strings.
- Reuse `_guard` with `ApiErrorMapper.map(error)`.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute" tdd="true">
<title>Create list repository method</title>
<files>lib/features/items/data/items_repository.dart, test/features/items/items_repository_test.dart</files>
<read_first>
- `lib/features/dashboard/data/dashboard_repository.dart`
- `test/features/dashboard/dashboard_repository_test.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go`
</read_first>
<behavior>
- `fetchItems(ItemsQuery())` calls `/api/v1/items` with `page=1`, `pageSize=25`, and `orderBy=createdAt`.
- Search emits `q`.
- Location filters emit `locations`.
- Tag filters emit `tags`, not `labels`.
- Photo filter emits only one of `onlyWithPhoto` or `onlyWithoutPhoto`.
</behavior>
<action>
Create `lib/features/items/data/items_repository.dart` with `itemsRepositoryProvider = Provider<ItemsRepository>((ref) => ItemsRepository(ref.read(dioProvider)))`.

Implement `Future<ItemsPage> fetchItems(ItemsQuery query)`:
- call `_dio.get<Map<String, dynamic>>('/api/v1/items', queryParameters: query.toQueryParameters())`;
- parse `ItemsPage.fromJson(response.data ?? const {})`;
- use the same `_guard<T>` pattern as `DashboardRepository`;
- map `DioException` through `ApiErrorMapper.map(error)`.

Per D-05 and D-06, repository tests must assert `q`, `locations`, `tags`, `includeArchived`, `onlyWithPhoto`, `onlyWithoutPhoto`, `orderBy`, `page`, and `pageSize`.
</action>
<verify>
<automated>flutter test test/features/items/items_repository_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "itemsRepositoryProvider" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "'/api/v1/items'" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "ApiErrorMapper.map" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "tags" test/features/items/items_repository_test.dart` exits 0.
- `! grep -q "labels" test/features/items/items_repository_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute" tdd="true">
<title>Create bulk edit repository method</title>
<files>lib/features/items/data/items_repository.dart, test/features/items/items_repository_test.dart</files>
<read_first>
- `lib/features/items/data/items_repository.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go`
</read_first>
<behavior>
- `bulkEdit` posts to `/api/v1/items/bulk-edit`.
- `set_location` sends one UUID string value.
- `add_tags` and `remove_tags` send comma-separated tag UUID values.
- `set_field` sends `quantity:value`.
- Dio failures map to `AppException`.
</behavior>
<action>
Add `Future<BulkEditResult> bulkEdit(BulkEditRequest request)` to `ItemsRepository`.

Implementation requirements:
- call `_dio.post<Map<String, dynamic>>('/api/v1/items/bulk-edit', data: request.toJson())`;
- parse `BulkEditResult.fromJson(response.data ?? const {})`;
- do not expose delete, export, create, item detail, attachments, or scanner endpoints.

Update `items_repository_test.dart` to assert exact request body keys `itemIds`, `action`, and `value` for `set_location`, `add_tags`, `remove_tags`, and `set_field`.
</action>
<verify>
<automated>flutter test test/features/items/items_repository_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "'/api/v1/items/bulk-edit'" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "BulkEditResult" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "set_location" test/features/items/items_repository_test.dart` exits 0.
- `grep -q "add_tags" test/features/items/items_repository_test.dart` exits 0.
- `grep -q "remove_tags" test/features/items/items_repository_test.dart` exits 0.
- `grep -q "set_field" test/features/items/items_repository_test.dart` exits 0.
- `flutter test test/features/items/items_repository_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `flutter test test/features/items/item_models_test.dart test/features/items/items_repository_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Repository calls registered backend endpoints only.
- Query and bulk edit contracts are covered by tests.
- API failures map through the shared app exception path.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-02-SUMMARY.md`.
</output>
