---
phase: 7
plan: 07-01-add-full-item-models-and-repository
type: execute
wave: 1
depends_on: []
files_modified:
  - lib/features/items/models/item_models.dart
  - lib/features/items/models/item_models.freezed.dart
  - lib/features/items/models/item_models.g.dart
  - lib/features/items/data/items_repository.dart
  - test/features/items/item_models_test.dart
  - test/features/items/items_repository_test.dart
autonomous: true
requirements:
  - CRUD-01
  - CRUD-04
must_haves:
  truths:
    - "CRUD-01: Full item model covers custom fields, warranty, purchase info, insurance info, condition, notes, photos, and attachments."
    - "CRUD-04: Item repository supports get, create, update, patch, delete, attachment upload/delete, and full-path endpoints."
    - "D-09: On create, save the item first, then upload selected media against the returned item ID."
    - "D-10: Photos are typed attachments using backend type `photo`, but the UI presents them as a dedicated gallery."
    - "D-18: Use `/api/v1/items/{id}/path`, not stale `/api/v1/items/{id}/full-path`."
    - "D-19: Attachment upload uses multipart form data with fields `file`, `name`, optional `type`, and optional `primary`."
  artifacts:
    - path: "lib/features/items/models/item_models.dart"
      provides: "Full item detail, payload, path, maintenance, attachment, and media draft models"
    - path: "lib/features/items/data/items_repository.dart"
      provides: "Item detail, CRUD, path, maintenance, and attachment repository methods"
---

<objective>
Extend the item data contracts and repository so Phase 7 can load full item details, submit create/edit/delete mutations, retrieve location paths and maintenance history, and manage attachments with exact backend endpoints.
</objective>

<requirements_addressed>
CRUD-01, CRUD-04
</requirements_addressed>

<threat_model>
<assets>
- full item inventory data
- attachment metadata and file names
- mutation payloads
- backend endpoint paths
</assets>
<threats>
- T-07-01: HIGH integrity risk if full item fields are silently dropped from `ItemOut` parsing or update payloads.
- T-07-02: HIGH compatibility risk if the repository uses stale `/full-path` instead of registered `/path`.
- T-07-03: HIGH file-handling risk if attachment upload/download code trusts client file names or MIME types.
</threats>
<mitigations>
- Add model tests for full detail fields, attachments, item paths, custom fields, maintenance entries, and zero-date handling.
- Add repository tests asserting exact paths: `/api/v1/items/{id}`, `/api/v1/items/{id}/path`, `/api/v1/items/{id}/maintenance`, and `/api/v1/items/{id}/attachments`.
- Use Dio `FormData` with fields `file`, `name`, `type`, and `primary`; do not build filesystem paths from attachment names.
</mitigations>
</threat_model>

<tasks>
<task id="01" type="execute">
<title>Add full item, attachment, path, maintenance, and payload models</title>
<files>lib/features/items/models/item_models.dart, test/features/items/item_models_test.dart</files>
<read_first>
- `.planning/phases/07-item-detail-and-crud/07-CONTEXT.md`
- `.planning/phases/07-item-detail-and-crud/07-RESEARCH.md`
- `lib/features/items/models/item_models.dart`
- `test/features/items/item_models_test.dart`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_items.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_item_attachments.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_maintenance.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_locations.go`
</read_first>
<action>
Extend `lib/features/items/models/item_models.dart` with Freezed/json_serializable models for `ItemDetail`, `ItemAttachment`, `ItemCustomField`, `ItemPathEntry`, `MaintenanceEntrySummary`, `ItemCreateRequest`, `ItemUpdateRequest`, `ItemPatchRequest`, `ItemAttachmentUpdateRequest`, and `ItemMediaUploadDraft`.

`ItemDetail` must include `id`, `assetId`, `name`, `description`, `quantity`, `createdAt`, `updatedAt`, `purchasePrice`, `purchaseTime`, `purchaseFrom`, `insuranceValue`, `insured`, `insuranceProvider`, `insurancePolicyNumber`, `insuranceStartDate`, `insuranceEndDate`, `insuranceNotes`, `lifetimeWarranty`, `warrantyExpires`, `warrantyDetails`, `serialNumber`, `modelNumber`, `manufacturer`, `itemType`, `condition`, `lowStockThreshold`, `notes`, `location`, `tags`, `parent`, `attachments`, `fields`, `archived`, and `syncChildItemsLocations`.

`ItemAttachment` must parse backend fields `id`, `createdAt`, `updatedAt`, `type`, `primary`, `path`, `title`, `mimeType`, and optional `thumbnail`. Add helpers or getters that separate photos where `type == 'photo'` from non-photo attachments.

`ItemPathEntry` must parse `type`, `id`, and `name`, where `type` can be `location` or `item`. `MaintenanceEntrySummary` must parse the fields needed for a read-only timeline from `MaintenanceEntryWithDetails`, including `itemName` and `itemID` when present.

`ItemCreateRequest` must serialize backend create fields `parentId`, `name`, `quantity`, `description`, `locationId`, `tagIds`, `serialNumber`, `itemType`, `condition`, and `skipDuplicateCheck`. `ItemUpdateRequest` must serialize the full backend update fields listed in `07-RESEARCH.md`, including purchase, warranty, insurance, custom `fields`, notes, location, tags, and classification fields. `ItemPatchRequest` must serialize `quantity`, `locationId`, and `tagIds`.
</action>
<verify>
<automated>flutter test test/features/items/item_models_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "class ItemDetail" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class ItemAttachment" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class ItemPathEntry" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class MaintenanceEntrySummary" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class ItemCreateRequest" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "class ItemUpdateRequest" lib/features/items/models/item_models.dart` exits 0.
- `grep -q "photo" test/features/items/item_models_test.dart` exits 0.
- `flutter test test/features/items/item_models_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="02" type="execute">
<title>Extend ItemsRepository with detail, CRUD, path, maintenance, and attachment methods</title>
<files>lib/features/items/data/items_repository.dart, test/features/items/items_repository_test.dart</files>
<read_first>
- `lib/features/items/data/items_repository.dart`
- `test/features/items/items_repository_test.dart`
- `lib/core/api/api_error_mapper.dart`
- `lib/core/api/dio_provider.dart`
- `lib/features/items/models/item_models.dart`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items_attachments.go`
</read_first>
<action>
Add repository methods while preserving existing `fetchItems`, `bulkEdit`, and `_guard` behavior:

- `Future<ItemDetail> fetchItem(String id)` calls `GET /api/v1/items/$id`.
- `Future<ItemSummary> createItem(ItemCreateRequest request)` calls `POST /api/v1/items`.
- `Future<ItemDetail> updateItem(String id, ItemUpdateRequest request)` calls `PUT /api/v1/items/$id`.
- `Future<ItemDetail> patchItem(String id, ItemPatchRequest request)` calls `PATCH /api/v1/items/$id`.
- `Future<void> deleteItem(String id)` calls `DELETE /api/v1/items/$id`.
- `Future<List<ItemPathEntry>> fetchItemPath(String id)` calls `GET /api/v1/items/$id/path`.
- `Future<List<MaintenanceEntrySummary>> fetchItemMaintenance(String id)` calls `GET /api/v1/items/$id/maintenance`.
- `Future<ItemDetail> uploadAttachment(String itemId, ItemMediaUploadDraft draft)` calls `POST /api/v1/items/$itemId/attachments` with Dio multipart fields `file`, `name`, `type`, and `primary`.
- `Future<ItemDetail> updateAttachment(String itemId, String attachmentId, ItemAttachmentUpdateRequest request)` calls `PUT /api/v1/items/$itemId/attachments/$attachmentId`.
- `Future<void> deleteAttachment(String itemId, String attachmentId)` calls `DELETE /api/v1/items/$itemId/attachments/$attachmentId`.
- `Future<Response<List<int>>> downloadAttachment(String itemId, String attachmentId)` calls `GET /api/v1/items/$itemId/attachments/$attachmentId` with byte response options.

Do not add calls to duplicate, QR, move, lend, import/export, floor-plan, scanner, or backend mutation routes outside this list.
</action>
<verify>
<automated>flutter test test/features/items/items_repository_test.dart</automated>
</verify>
<acceptance_criteria>
- `grep -q "fetchItem" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "createItem" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "updateItem" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "patchItem" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "deleteItem" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "/api/v1/items/.*path" test/features/items/items_repository_test.dart` exits 0.
- `grep -q "FormData" lib/features/items/data/items_repository.dart` exits 0.
- `grep -q "full-path" lib/features/items/data/items_repository.dart test/features/items/items_repository_test.dart` exits 1.
- `flutter test test/features/items/items_repository_test.dart` exits 0.
</acceptance_criteria>
</task>

<task id="03" type="execute">
<title>Regenerate item model serializers</title>
<files>lib/features/items/models/item_models.freezed.dart, lib/features/items/models/item_models.g.dart</files>
<read_first>
- `lib/features/items/models/item_models.dart`
- `pubspec.yaml`
</read_first>
<action>
Run `dart run build_runner build --delete-conflicting-outputs` after model changes. Keep generated files committed with the plan execution so analyzer and tests use current serializers.
</action>
<verify>
<automated>dart run build_runner build --delete-conflicting-outputs && flutter test test/features/items/item_models_test.dart test/features/items/items_repository_test.dart</automated>
</verify>
<acceptance_criteria>
- `test -f lib/features/items/models/item_models.freezed.dart` exits 0.
- `test -f lib/features/items/models/item_models.g.dart` exits 0.
- `grep -q "ItemDetail" lib/features/items/models/item_models.g.dart` exits 0.
- `flutter test test/features/items/item_models_test.dart test/features/items/items_repository_test.dart` exits 0.
</acceptance_criteria>
</task>
</tasks>

<verification>
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter test test/features/items/item_models_test.dart test/features/items/items_repository_test.dart`
</verification>

<success_criteria>
- Full item detail and mutation payloads are typed.
- Repository methods cover Phase 7 item CRUD, path, maintenance, and attachment endpoints.
- Attachment upload uses multipart fields required by the backend.
- Generated files and focused tests pass.
</success_criteria>

<output>
After completion, create `.planning/phases/07-item-detail-and-crud/07-01-SUMMARY.md`.
</output>
