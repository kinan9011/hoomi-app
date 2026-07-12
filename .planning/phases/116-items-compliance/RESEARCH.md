# Phase 116 Research — Items + Tags + Templates + Attachments Compliance

**Phase:** 116 — Items + Tags + Templates + Attachments compliance
**Tags:** Items, Tags, Item Templates, Items Attachments, Lending
**Researched:** 2026-07-12
**Consumed by:** Planner (gsd-plan-phase 116)

---

## 1. Scope: Actual Gaps from Audit

From `tool/audit/out/AUDIT-APP.md` and `tool/audit/out/REQUIREMENTS-APP.md` [VERIFIED]:

### Tags / Item Templates / Items Attachments
All 100% matched (5/5, 6/6, 4/4). **No functional work needed** — add path constants to make future audit runs detect them via Strategy-1.

### Items (24 ops, 12 matched → 12 MISS)

| GAP | Method | Path | Real? |
|-----|--------|------|-------|
| GAP-042 | GET | `/api/v1/assets/{id}` | ✅ Real — new alias endpoint |
| GAP-043 | GET | `/api/v1/items/fields` | ❌ False positive — `fetchCustomFieldNames()` exists at `items_repository.dart:236` |
| GAP-044 | GET | `/api/v1/items/fields/values` | ✅ Real — new endpoint |
| GAP-045 | GET | `/api/v1/items/{id}/condition-entries` | ❌ False positive — `fetchConditionEntries()` exists at `items_repository.dart:329` |
| GAP-046 | GET | `/api/v1/items/{id}/path` | ❌ False positive — `fetchItemPath()` exists at `items_repository.dart:116` |
| GAP-047 | GET | `/api/v1/items/{id}/qrcode` | ✅ Real — binary image response, no impl |
| GAP-048 | GET | `/api/v1/labelmaker/assets/{id}` | ✅ Real — asset label image |
| GAP-049 | GET | `/api/v1/products/search-from-barcode` | ✅ Real — barcode product lookup |
| GAP-050 | GET | `/api/v1/qrcode` | ✅ Real — generic QR code generator |
| GAP-051 | GET | `/api/v1/trash/items` | ✅ Real — trashed items list |
| GAP-052 | DELETE | `/api/v1/trash/items/{id}/permanent` | ✅ Real — permanent delete |
| GAP-053 | POST | `/api/v1/trash/items/{id}/restore` | ✅ Real — restore from trash |

### Lending (5 ops, 4 matched → 1 MISS)

| GAP | Method | Path | Real? |
|-----|--------|------|-------|
| GAP-054 | GET | `/api/v1/lending/active-count` | ✅ Real — active lending summary |

---

## 2. False Positives (GAP-043, GAP-045, GAP-046)

**Confidence: HIGH** [VERIFIED: codebase read]

Same root cause as Phase 114/115 false positives — audit tool regex stops at first `>` inside `Map<String, dynamic>` type parameters and never reads the path string.

```dart
// items_repository.dart:236 — fetchCustomFieldNames (GAP-043)
() => _dio.get<List<dynamic>>('/api/v1/items/fields', ...)

// items_repository.dart:329 — fetchConditionEntries (GAP-045)
() => _dio.get<dynamic>('/api/v1/items/{id}/condition-entries', ...)

// items_repository.dart:116 — fetchItemPath (GAP-046)
() => _dio.get<dynamic>('/api/v1/items/{id}/path', ...)
```

**Action:** Add path constants to `items_api_paths.dart` so Strategy-1 detects them. No functional change needed.

---

## 3. Backend Schemas (from swagger.json)

### GAP-042: `GET /api/v1/assets/{id}`
Response: `repo.PaginationResult-repo_ItemSummary` (same as `ItemsPage`)
```json
{ "page": int, "pageSize": int, "total": int, "items": [ItemSummary] }
```
`ItemsPage` model already exists. New repo method: `fetchItemByAssetId(String assetId) → ItemsPage`.

### GAP-044: `GET /api/v1/items/fields/values`
Response: `array of string`
New repo method: `fetchCustomFieldValues({String? field}) → List<String>`.

### GAP-047: `GET /api/v1/items/{id}/qrcode`
Response: `image/jpeg` (binary bytes)
New repo method: `fetchItemQrCode(String itemId) → Uint8List`.

### GAP-048: `GET /api/v1/labelmaker/assets/{id}`
Query: `print: bool` (optional)
Response: `image/png` (binary bytes)
New repo method: `fetchAssetLabel(String assetId, {bool print = false}) → Uint8List`.

### GAP-049: `GET /api/v1/products/search-from-barcode`
Query: `data: string` (barcode)
Response: `array of repo.BarcodeProduct`
```json
{
  "barcode": "string",
  "imageBase64": "string?",
  "imageURL": "string?",
  "item": { /* ItemCreate structure */ },
  "manufacturer": "string?",
  "modelNumber": "string?",
  "notes": "string?",
  "search_engine_name": "string?"
}
```
New Freezed model: `BarcodeProduct`. New repo method: `searchFromBarcode(String barcode) → List<BarcodeProduct>`.

### GAP-050: `GET /api/v1/qrcode`
Query: `data: string`
Response: `image/jpeg` (binary bytes)
New repo method: `fetchQrCode(String data) → Uint8List`.

### GAP-051: `GET /api/v1/trash/items`
Response: `v1.Results-repo_ItemTrashOut`
```json
{
  "items": [{
    "id": "string",
    "assetId": "string",
    "name": "string",
    "description": "string?",
    "quantity": int,
    "condition": "string?",
    "itemType": "string?",
    "location": { LocationSummary },
    "tags": [TagSummary],
    "archived": bool,
    "insured": bool,
    "imageId": "string?",
    "createdAt": "string",
    "deletedAt": "string",
    "expiresAt": "string"
  }]
}
```
New Freezed models: `ItemTrashOut`, `TrashItemsResult`. New repo method: `fetchTrashItems() → TrashItemsResult`.

### GAP-052: `DELETE /api/v1/trash/items/{id}/permanent`
Response: 204 No Content
New repo method: `permanentlyDeleteTrashItem(String id) → void`.

### GAP-053: `POST /api/v1/trash/items/{id}/restore`
Response: 201 + `repo.ItemOut` (same as ItemDetail)
New repo method: `restoreTrashItem(String id) → void` (discard response).

### GAP-054: `GET /api/v1/lending/active-count`
Response: `v1.activeLendingResponse`
```json
{ "count": int, "items": [LendingRecord] }
```
`LendingRecord` model already exists. New Freezed model: `ActiveLendingResponse`. New repo method: `fetchActiveLendingCount() → ActiveLendingResponse`.

---

## 4. ConditionEntry Schema Delta

Current `ConditionEntry` model is missing `userId` and `userName` fields present in `repo.ConditionEntryOut`:
```json
{ id, itemId, condition, notes, createdAt, "userId": "string", "userName": "string" }
```
These are optional additions — existing code still compiles. Add both as nullable.

---

## 5. Existing Patterns to Follow

### Repository binary response pattern
```dart
Future<Uint8List> fetchItemQrCode(String itemId) async {
  final response = await _dio.get<List<int>>(
    '/api/v1/items/$itemId/qrcode',
    options: Options(responseType: ResponseType.bytes),
  );
  return Uint8List.fromList(response.data!);
}
```

### `_guard()` pattern for JSON responses
```dart
Future<T> method({CancelToken? cancelToken}) => _guard(
  () => _dio.verb<Type>('/api/v1/path', cancelToken: cancelToken),
  mapper: (data) => parseResponse(data),
);
```

### Existing path constant files
Pattern from `printing_api_paths.dart`:
```dart
abstract final class PrintingApiPaths {
  static const String materials = '/api/v1/printing/materials';
  static String material(String id) => '/api/v1/printing/materials/$id';
}
```

---

## 6. UI: Trash Bin Screen

**What to build:** `TrashBinScreen` in `lib/features/items/ui/trash_bin_screen.dart`.
- State managed by a new `TrashBinController` (Riverpod `StateNotifier`)
- Lists `ItemTrashOut` items in a scrollable list
- Each row: item name + `deletedAt` date + "Restore" action + "Delete Forever" action (with confirmation dialog)
- Route: `/trash` under the main shell
- Entry point: add a "Trash" option to the items screen app bar or settings

---

## 7. Summary for Planner

| Plan | Concern | Key files |
|------|---------|-----------|
| 116-00 | Path constants (`items_api_paths.dart`) — fixes false positives, covers Tags/Templates/Attachments | `lib/core/api/items_api_paths.dart` |
| 116-01 | Models: new (`ItemTrashOut`, `TrashItemsResult`, `BarcodeProduct`, `ActiveLendingResponse`) + ConditionEntry update | `item_models.dart` |
| 116-02 | Repo methods (9 new methods) | `items_repository.dart` |
| 116-03 | Trash bin UI (screen + controller + route) | `trash_bin_screen.dart`, `app_router.dart` |
| 116-04 | Ship gate: flutter analyze + compliance tests + REQUIREMENTS update | test files, `REQUIREMENTS-APP.md` |

---

## 8. Pitfalls

1. **Binary responses**: `_dio.get<List<int>>` with `ResponseType.bytes` — not the usual JSON path. Do NOT try to parse bytes as JSON.
2. **`ConditionEntry` is `@freezed`**: Adding nullable fields does not break existing code, but `build_runner` must be re-run after model changes.
3. **Tags 100% matched** — do not accidentally re-implement tag endpoints. Just add constants.
4. **Trash "expiresAt" field**: Items in trash expire after a backend-configured period. Surface this date in the UI as "Expires in X days".
5. **`restoreTrashItem` returns 201 + ItemOut** — discard response in Flutter, just invalidate the items list provider after restore.
6. **BarcodeProduct.item field is `ItemCreate` structure** — this is a complex nested object. Model it as a generic `Map<String, dynamic>` or create a minimal `BarcodeItemCreate` model. The simpler option is `Map<String, dynamic>` to avoid model explosion.
