# Phase 51: Food Repository + Controllers - Discussion Log

> **Audit trail only.** Do not use as input to planning, research, or execution agents.
> Decisions are captured in CONTEXT.md — this log preserves the alternatives considered.

**Date:** 2026-05-21
**Phase:** 51-Food Repository + Controllers
**Areas discussed:** Consume action ownership, FoodController query breadth, Batch ops scope in detail controller

---

## Consume Action Ownership

| Option | Description | Selected |
|--------|-------------|----------|
| FoodDetailController (recommended) | consume() method on FoodDetailController alongside fetchItem/batch ops | ✓ |
| Repository-only (no controller method) | FoodRepository.consumeItem() exposed, Phase 52 sheets call repo directly | |

**User's choice:** FoodDetailController owns consume()
**Notes:** Mirrors item_detail_controller.dart approach. Phase 52 UI always has a single provider for all item-level mutations.

---

### Post-Consume State

| Option | Description | Selected |
|--------|-------------|----------|
| Re-fetch full item (recommended) | Call fetchItem() after consume for guaranteed consistency | ✓ |
| Optimistic update | Subtract quantity locally without re-fetching | |
| Emit success flag only | No re-fetch, UI decides what to do after consume | |

**User's choice:** Re-fetch full item
**Notes:** Backend recalculates quantity from batches — optimistic update would be inaccurate.

---

## FoodController Query Breadth

| Option | Description | Selected |
|--------|-------------|----------|
| Full query model (recommended) | All FoodItemQuery fields: category, location, status, search, sort, pageSize, page | ✓ |
| Minimal — ROADMAP spec only | Only category/location/status | |

**User's choice:** Full query model
**Notes:** Phase 52 UI gets filter/sort without requiring controller changes later.

---

### Barcode Lookup Placement

| Option | Description | Selected |
|--------|-------------|----------|
| Repository only (recommended) | FoodRepository.lookupBarcode(barcode). Phase 52 scanner calls repo directly | ✓ |
| Method on FoodController | FoodController.searchByBarcode(barcode) sets query, loads results | |

**User's choice:** Repository only
**Notes:** Scanner screen in Phase 52 handles its own flow; no list controller state needed.

---

## Batch Ops Scope in Detail Controller

| Option | Description | Selected |
|--------|-------------|----------|
| FoodDetailController owns all (recommended) | addBatch(), updateBatch(), deleteBatch(), consume() all on FoodDetailController | ✓ |
| FoodBatchController — separate file | Batch CRUD split out; FoodDetailController stays lean | |

**User's choice:** FoodDetailController owns all batch ops
**Notes:** Simpler Phase 52 wiring — one provider per item screen.

---

### Provider Shape

| Option | Description | Selected |
|--------|-------------|----------|
| StateNotifierProvider.family (recommended) | Keyed by itemId — safe for multiple items | ✓ |
| Single StateNotifierProvider with setItem(id) | Simpler but not safe for concurrent screens | |

**User's choice:** `.family` keyed by itemId
**Notes:** Consistent with Riverpod .family convention used in notifications and other features.

---

## Claude's Discretion

- File structure: separate files per controller in `lib/features/food/data/`
- FoodCategoriesController: no pagination (small bounded list)
- Safety alerts + audit log: repository methods only in this phase (no controllers)
- Error state: per-controller `Object? error` + mutation-specific error field

## Deferred Ideas

- FoodStatsController — deferred to Phase 52 (UI decides how stats surface)
- FoodSafetyAlertsController — deferred to Phase 52 or later
- FoodAuditLogController with pagination — deferred to Phase 52 or Phase 61
