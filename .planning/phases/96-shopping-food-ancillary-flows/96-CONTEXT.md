# Phase 96: Shopping + Food Ancillary Flows - Context

**Gathered:** 2026-07-11
**Status:** Ready for planning
**Depends on:** Phase 95

<domain>
## Phase Boundary

Complete the Shopping and Food feature surface for ancillary flows (templates, completion review, item photos, item move, toggle capture, store aisle editor, food audit, warnings refresh, expiry stats, by-location). Mirrors backend endpoints that are currently backed by models but not yet wired into UI.

</domain>

<decisions>
## Implementation Decisions

### Shopping ancillary flows
- **Save-as-template** button on list detail: calls POST /shopping/lists/{id}/save-as-template with empty body (divergence #6: server ignores body; source-list name is reused). Add a separate PUT /shopping/lists/{newId} afterward if user wants to rename
- **From-template**: templates screen already has the entry point; verify it calls POST /shopping/lists/from-template/{id}
- **Unlinked-items sheet**: shown after PATCH /complete, lists items where `foodItemId == null && suppliesItemId == null`
- **New-items sheet**: shown on template-derived lists, lists items added since template creation (GET /shopping/lists/{id}/new-items)
- **Sync-items action**: POST /shopping/lists/{id}/sync-items — push template-derived items back to source template
- **Move-item-to-list sheet**: PATCH /shopping/items/{id}/move — list picker dialog
- **Toggle capture**: on check-on, open actualQuantity + actualPrice dialog (PATCH /shopping/lists/{list_id}/items/{id}/toggle with body). On uncheck, ClearActualQuantity is server-side automatic (divergence #8)
- **Item photo sheet**: POST/GET/DELETE /shopping/items/{id}/photo (multipart upload, bytes serve)
- **Store aisle editor**: `ShoppingStoreDetailScreen` gets aisle CRUD (PUT /shopping/stores/{id} with aisles[] + aisleCategoryMap)

### Food ancillary flows
- **FoodAuditScreen**: reachable from item detail "View history" button; calls GET /v1/food/audit (paginated)
- **Refresh-warnings button**: on Food dashboard / item detail banner; calls POST /v1/food/warnings/check
- **Expiry stats badge**: surface GET /v1/food/expiry-stats on dashboard as small chip
- **FoodByLocationScreen**: from dashboard widget; calls GET /v1/food/items/by-location
- **SuppliesItemUpdate guard**: divergence #4 — supplies PUT ignores quantity/expiry/price; document this in `supply_item_create_screen.dart` comment (already partially noted); ensure no UI path lets the user "edit stock" silently

### Test additions
- `test/features/shopping/shopping_complete_flow_test.dart` (new): complete → unlinked-items sheet → move → sync
- `test/features/shopping/shopping_toggle_capture_test.dart` (new): actuals dialog, null-omit equivalence (divergence #8)
- `test/features/food/food_audit_controller_test.dart` (new): pagination
- `test/features/food/food_warnings_check_test.dart` (new): check refresh + active set

### Claude's Discretion
- Whether to put FoodAuditScreen under `/pantry/food/:id/audit` or under `/pantry/audit` (default: per-item)
- Sync-items action placement (list detail overflow vs templates screen)

</decisions>

