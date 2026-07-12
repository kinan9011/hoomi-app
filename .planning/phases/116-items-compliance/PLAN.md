# Phase 116 — Items + Tags + Templates + Attachments Compliance

**Branch:** `gsd/phase-116-items-compliance`
**Tags covered:** Items, Tags, Item Templates, Items Attachments, Item Maintenance
**Goal:** Close the 3 missing operations and add a canonical path-constants file for all items-cluster APIs.

## Audit summary (from Phase 113 baseline)

| Tag | Total ops | MATCH | MISS | DRIFT | INVENTED |
|---|---|---|---|---|---|
| Items | 17 | 14 | 3 | 0 | 0 |
| Tags | 5 | 5 | 0 | 0 | 0 |
| Item Templates | 7 | 6 | 0 | 0 | 1 (`duplicateTemplate`) |
| Items Attachments | 4 | 4 | 0 | 0 | 0 |
| Item Maintenance | 4 | 4 | 0 | 0 | 0 |

## Gaps to close

| ID | Method | Path | Issue |
|----|--------|------|-------|
| GAP-116-01 | GET | /v1/items/fields/values | No Flutter method |
| GAP-116-02 | GET | /v1/items/{id}/qrcode | No Flutter method |
| GAP-116-03 | GET | /v1/assets/{id} | No Flutter method (only indirectly via query param) |

## Invented endpoints (retain with comment)

| Endpoint | Flutter method | Decision |
|----------|----------------|----------|
| POST /api/v1/templates/{id}/duplicate | `duplicateTemplate()` | Keep — harmless, mark ⚠ INVENTED |

## Plans

| Plan | Name |
|------|------|
| 116-00 | Path constants: `ItemsApiPaths` |
| 116-01 | Add 3 missing repo methods to `ItemsRepository` |
