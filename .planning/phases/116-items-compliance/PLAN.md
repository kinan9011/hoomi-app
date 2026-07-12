# Phase 116 — Items + Tags + Templates + Attachments Compliance

**Phase:** 116
**Milestone:** v7.4 App-Wide Compliance Cluster
**Branch:** `gsd/phase-116-items-compliance`
**Depends on:** Phase 115 (group_api_paths.dart pattern)
**Tags:** Items, Tags, Item Templates, Items Attachments, Lending

---

## Goal

Bring Items, Tags, Item Templates, Items Attachments, and Lending tags to 100% parity with the
backend Swagger spec. Tags/Templates/Attachments are already 100% matched functionally — add path
constants so the audit tool detects them. Items has 12 MISS rows (3 are false positives); implement
the 9 real gaps: asset alias, field values, QR codes, asset labels, barcode search, trash CRUD (3
ops), and active lending count. Surface trash management in a new TrashBin UI screen.

---

## Gap Summary (from RESEARCH.md)

| GAP | Real? | Item | Action |
|-----|-------|------|--------|
| GAP-042 | ✅ Real | `GET /api/v1/assets/{id}` | New repo method |
| GAP-043 | ❌ False positive | `GET /api/v1/items/fields` | Path constant only |
| GAP-044 | ✅ Real | `GET /api/v1/items/fields/values` | New repo method |
| GAP-045 | ❌ False positive | `GET /api/v1/items/{id}/condition-entries` | Path constant only |
| GAP-046 | ❌ False positive | `GET /api/v1/items/{id}/path` | Path constant only |
| GAP-047 | ✅ Real | `GET /api/v1/items/{id}/qrcode` | New repo method (binary) |
| GAP-048 | ✅ Real | `GET /api/v1/labelmaker/assets/{id}` | New repo method (binary) |
| GAP-049 | ✅ Real | `GET /api/v1/products/search-from-barcode` | New model + repo method |
| GAP-050 | ✅ Real | `GET /api/v1/qrcode` | New repo method (binary) |
| GAP-051 | ✅ Real | `GET /api/v1/trash/items` | New models + repo method |
| GAP-052 | ✅ Real | `DELETE /api/v1/trash/items/{id}/permanent` | New repo method |
| GAP-053 | ✅ Real | `POST /api/v1/trash/items/{id}/restore` | New repo method |
| GAP-054 | ✅ Real | `GET /api/v1/lending/active-count` | New model + repo method |
| Tags (5/5) | ✅ All MATCH | — | Path constants only |
| Templates (6/6) | ✅ All MATCH | — | Path constants only |
| Attachments (4/4) | ✅ All MATCH | — | Path constants only |

---

## Success Criteria

1. `lib/core/api/items_api_paths.dart` exists; all Items, Tags, Templates, Attachments, and Lending
   path constants defined; re-running audit tool shows 0 `✗ MISS` for these tag sections.
2. `ItemTrashOut`, `TrashItemsResult`, `BarcodeProduct`, `ActiveLendingResponse` Freezed models exist and compile.
3. `ConditionEntry` has optional `userId` and `userName` fields.
4. `ItemsRepository` has 9 new methods: `fetchItemByAssetId`, `fetchCustomFieldValues`,
   `fetchItemQrCode`, `fetchAssetLabel`, `searchFromBarcode`, `fetchQrCode`,
   `fetchTrashItems`, `permanentlyDeleteTrashItem`, `restoreTrashItem`.
5. `ItemsRepository` has `fetchActiveLendingCount() → ActiveLendingResponse`.
6. `TrashBinScreen` exists, is navigable from items screen, lists trashed items with Restore and
   Delete Forever actions.
7. `flutter analyze --no-fatal-infos` reports 0 errors.
8. All pre-existing tests pass; 5+ new passing tests covering path constants + trash/barcode/lending.

---

## Files to Create / Modify

| File | Action |
|------|--------|
| `lib/core/api/items_api_paths.dart` | **CREATE** — all Items + Tags + Templates + Attachments + Lending path constants |
| `lib/features/items/models/item_models.dart` | **EDIT** — add ItemTrashOut, TrashItemsResult, BarcodeProduct, ActiveLendingResponse; update ConditionEntry |
| `lib/features/items/data/items_repository.dart` | **EDIT** — add 10 new repo methods |
| `lib/features/items/data/trash_bin_controller.dart` | **CREATE** — Riverpod StateNotifier for trash bin |
| `lib/features/items/ui/trash_bin_screen.dart` | **CREATE** — trash bin list screen |
| `lib/core/routing/app_router.dart` | **EDIT** — add /trash route |
| `test/features/items/items_compliance_test.dart` | **CREATE** — compliance tests |

---

## Plans

- Plan-00: Path constants (items_api_paths.dart)
- Plan-01: Models (new + updated)
- Plan-02: Repository methods (10 new methods)
- Plan-03: Trash bin UI (screen + controller + route)
- Plan-04: Ship gate (tests + analyze + REQUIREMENTS update)

---

## Pitfalls

1. Binary responses: Use `Options(responseType: ResponseType.bytes)` + `List<int>` for QR/label endpoints.
2. Freezed codegen: Run build_runner after every model change.
3. Tags all MATCH: Do not re-implement tag endpoints — path constants only.
4. BarcodeProduct.item field is complex ItemCreate structure — model as Map<String, dynamic>.
5. Restore returns 201 + ItemOut — discard body; invalidate items list provider after restore.
6. expiresAt in ItemTrashOut — surface as "Expires in X days" relative time in UI.
