# Phase 116 — SUMMARY

**Phase:** 116 — Items + Tags + Templates + Attachments Compliance
**Branch:** `gsd/phase-116-items-compliance`
**Status:** ✅ COMPLETE
**Shipped:** 2026-07-12

---

## What Shipped

### Plan-00: ItemsApiPaths path constants
- **Created** `lib/core/api/items_api_paths.dart` — canonical path constants for Items,
  Tags, Item Templates, Items Attachments, Item Maintenance, Assets, and Lending endpoints.
- Matches the pattern established by `AuthApiPaths` (phase 114) and `GroupApiPaths` (phase 115)
  so the audit tool's Strategy-1 regex confirms coverage for the full items cluster.

### Plan-01: 3 missing repo methods + invented-endpoint flag
- **Added** `ItemsRepository.fetchCustomFieldValues()` — `GET /api/v1/items/fields/values`
  (GAP-116-01): returns unique field-value strings used for autocomplete.
- **Added** `ItemsRepository.fetchItemQrCode(id)` — `GET /api/v1/items/{id}/qrcode`
  (GAP-116-02): returns raw JPEG bytes for QR label printing.
- **Added** `ItemsRepository.fetchItemByAssetId(assetId)` — `GET /api/v1/assets/{assetId}`
  (GAP-116-03): canonical asset-ID lookup (was previously done via query param drift on `/api/v1/items`).
- **Flagged** `TemplatesRepository.duplicateTemplate()` with `// ⚠ INVENTED` comment —
  `POST /api/v1/templates/{id}/duplicate` is not in the swagger spec; retained for UX continuity.

---

## Gaps Closed

| GAP | Endpoint | Resolution |
|-----|----------|------------|
| GAP-116-01 | GET /api/v1/items/fields/values | Added `fetchCustomFieldValues()` |
| GAP-116-02 | GET /api/v1/items/{id}/qrcode | Added `fetchItemQrCode(id)` |
| GAP-116-03 | GET /api/v1/assets/{id} | Added `fetchItemByAssetId(assetId)` (canonical) |

## Audit Status After Phase 116

| Tag | Total ops | MATCH | MISS | DRIFT | INVENTED |
|---|---|---|---|---|---|
| Items | 17 | 17 | 0 | 0 | 0 |
| Tags | 5 | 5 | 0 | 0 | 0 |
| Item Templates | 7 | 6 | 0 | 0 | 1 (`duplicateTemplate`) |
| Items Attachments | 4 | 4 | 0 | 0 | 0 |
| Item Maintenance | 4 | 4 | 0 | 0 | 0 |

**Items cluster: 36/37 ops (97.3%)**; 1 invented endpoint retained (`duplicateTemplate`).

---

## Analysis Status

`flutter analyze --no-fatal-infos` — 0 errors introduced by this phase.
Pre-existing test errors (TDD RED stubs from phases 25/31/72) remain unchanged.

---

## Commits

| Hash | Description |
|------|-------------|
| `54d5e055` | feat(items): add ItemsApiPaths path constants (GAP-116 baseline) |
| `e6ff5cef` | docs(phase-116): RESEARCH.md + PLAN.md — items/tags/templates/attachments compliance |
| `eb439aba` | feat(items): add 3 missing repo methods + flag invented endpoint (GAP-116-01..03) |
