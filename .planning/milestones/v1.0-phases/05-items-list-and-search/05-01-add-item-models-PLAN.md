---
phase: 5
plan: 05-01-add-item-models
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/features/items/models/item_models.dart
  - lib/features/items/models/item_models.freezed.dart
  - lib/features/items/models/item_models.g.dart
  - test/features/items/item_models_test.dart
autonomous: true
requirements:
  - ITEM-01
must_haves:
  truths:
    - "ITEM-01: Item models represent item summaries, item filters, and paginated results."
    - "D-02: Item summaries expose thumbnail, name, location, quantity, tags, and value fields for cards."
    - "D-06: Filter/query models expose location IDs, tag IDs, archived/photo toggles, sorting, and page size."
    - "D-15: Bulk edit models represent only set location, add tags, remove tags, and set custom field actions."
  artifacts:
    - path: "lib/features/items/models/item_models.dart"
      provides: "Freezed item list, query, filter, sort, and bulk edit models"
    - path: "test/features/items/item_models_test.dart"
      provides: "Parsing and serialization coverage for backend item JSON"
  key_links:
    - from: "lib/features/items/models/item_models.dart"
      to: "backend ItemSummary JSON"
      via: "fromJson factories"
      pattern: "ItemSummary.fromJson"
---

<objective>
Add typed Phase 5 item list models for backend item summaries, paginated responses, query/filter state, sort values, photo filters, and bulk edit request/result payloads.
</objective>

<requirements_addressed>
ITEM-01
</requirements_addressed>

<threat_model>
<assets>
- backend item summary JSON
- item list query state
- bulk edit request payloads
</assets>
<threats>
- T-05-01: MEDIUM tampering risk if backend fields are parsed as raw maps and UI uses unchecked dynamic data.
- T-05-02: MEDIUM integrity risk if bulk edit action strings can be arbitrary.
</threats>
<mitigations>
- Use typed `freezed` models and parsing tests for backend field names.
- Model bulk actions as a constrained enum that serializes to `set_location`, `add_tags`, `remove_tags`, and `set_field`.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute" tdd="true">
<title>Create item model contracts</title>
<files>lib/features/items/models/item_models.dart</files>
<read_first>
- `lib/features/dashboard/models/dashboard_models.dart`
- `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
- `.planning/phases/05-items-list-and-search/05-UI-SPEC.md`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_items.go`
</read_first>
<behavior>
- `ItemSummary.fromJson` parses `id`, `assetId`, `name`, `quantity`, `purchasePrice`, `insuranceValue`, `location.name`, `tags`, `thumbnailId`, and `imageId`.
- `ItemsPage.fromJson` parses `page`, `pageSize`, `total`, and `items`.
- `ItemsQuery.toQueryParameters()` emits `q`, `locations`, `tags`, `includeArchived`, `onlyWithPhoto`, `onlyWithoutPhoto`, `orderBy`, `page`, and `pageSize`.
- `BulkEditRequest.toJson()` emits backend action strings only.
</behavior>
<action>
Create `lib/features/items/models/item_models.dart` using `freezed` and `json_serializable`.

Define:
- `ItemLocationSummary` with required `id` and `name`.
- `ItemTagSummary` with required `id`, required `name`, and nullable `color`.
- `ItemSummary` with required `id`, `assetId`, `name`, `quantity`, `createdAt`, `updatedAt`; nullable `description`, `purchasePrice`, `insuranceValue`, `archived` default false, nullable `itemType`, nullable `condition`, nullable `location`, `List<ItemTagSummary> tags` default empty, nullable `imageId`, nullable `thumbnailId`, nullable `warrantyExpires`.
- `ItemsPage` with required `page`, `pageSize`, `total`, and `List<ItemSummary> items`.
- `ItemsSort` enum values `newest`, `updated`, `name`, `valueHigh`, `valueLow`. Add a mapper that sends backend `orderBy` only for `newest -> createdAt` and `updated -> updatedAt`; `name`, `valueHigh`, and `valueLow` are controller-side sorts.
- `PhotoFilter` enum values `any`, `withPhoto`, `withoutPhoto`.
- `ItemsQuery` with `search`, `locationIds`, `tagIds`, `includeArchived`, `photoFilter`, `sort`, `page`, and `pageSize`. Default `page=1`, `pageSize=25`, `sort=ItemsSort.newest`.
- `BulkEditAction` enum that serializes to `set_location`, `add_tags`, `remove_tags`, and `set_field`.
- `BulkEditRequest` with `List<String> itemIds`, `BulkEditAction action`, and `String value`.
- `BulkEditResult` with `updated` defaulting to 0 and `errors` defaulting to an empty list.

Per D-02, D-06, and D-15, do not add item detail models, create/edit models, attachment upload models, delete models, scanner models, or export models.
</action>
<verify>
<automated>flutter test test/features/items/item_models_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class ItemSummary" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class ItemsPage" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "enum ItemsSort" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "enum BulkEditAction" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "set_location" lib/features/items/models/item_models.dart` exits 0.
- `! grep -q "ItemDetail" lib/features/items/models/item_models.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute" tdd="true">
<title>Add model parsing tests and generated files</title>
<files>test/features/items/item_models_test.dart, lib/features/items/models/item_models.freezed.dart, lib/features/items/models/item_models.g.dart</files>
<read_first>
- `test/features/dashboard/dashboard_models_test.dart`
- `lib/features/items/models/item_models.dart`
- `.planning/phases/05-items-list-and-search/05-RESEARCH.md`
</read_first>
<behavior>
- Tests prove backend item JSON parses into typed item cards.
- Tests prove query objects serialize backend parameter names exactly.
- Tests prove bulk edit request/result serialization matches `/api/v1/items/bulk-edit`.
</behavior>
<action>
Create `test/features/items/item_models_test.dart`.

Tests must cover:
- `ItemSummary.fromJson` parses `assetId`, `location.name`, `tags[0].name`, `thumbnailId`, `imageId`, `purchasePrice`, and `insuranceValue`.
- `ItemsPage.fromJson` parses `page=1`, `pageSize=25`, `total`, and a non-empty `items` list.
- `ItemsQuery().toQueryParameters()` includes `page: 1`, `pageSize: 25`, and `orderBy: createdAt`.
- A query with search, two location IDs, two tag IDs, `includeArchived=true`, and `PhotoFilter.withPhoto` emits `q`, `locations`, `tags`, `includeArchived`, and `onlyWithPhoto`.
- `BulkEditRequest` serializes `add_tags` with comma-separated UUID value and parses `BulkEditResult(updated: 2, errors: ["one failed"])`.

Run `dart run build_runner build --delete-conflicting-outputs` to generate `item_models.freezed.dart` and `item_models.g.dart`.
</action>
<verify>
<automated>dart run build_runner build --delete-conflicting-outputs && flutter test test/features/items/item_models_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f test/features/items/item_models_test.dart` exits 0.
- `test -f lib/features/items/models/item_models.freezed.dart` exits 0.
- `test -f lib/features/items/models/item_models.g.dart` exits 0.
- `grep -q "onlyWithPhoto" test/features/items/item_models_test.dart` exits 0.
- `grep -q "add_tags" test/features/items/item_models_test.dart` exits 0.
- `flutter test test/features/items/item_models_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter test test/features/items/item_models_test.dart`
- `flutter analyze --no-fatal-infos`
</verification>

<success_criteria>
- Item list, query, and bulk edit payloads are typed and tested.
- All generated model files are current.
- No Phase 7 detail/create/delete scope is introduced.
</success_criteria>

<output>
After completion, create `.planning/phases/05-items-list-and-search/05-01-SUMMARY.md`.
</output>
