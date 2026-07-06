# Phase 91: Weight History + Bulk + Batch - Context

**Gathered:** 2026-07-05
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous --auto, smart discuss accepted agent's discretion)

<domain>
## Phase Boundary

Add three features to the Printing module: (1) per-spool paginated weight history view, (2) bulk-delete spools via multi-select with reconcile feedback, (3) batch spool creation form with per-row errors and the 500-ID cap.

## Scope Boundary

**In scope (this phase):**

Weight History:
- Repository: `fetchSpoolWeightHistory(spoolId, {page, limit})` — uses Phase 88's `spools/{id}/weight-history` path
- Screen: `printing_weight_history_screen.dart` — paginated list (newest first), entry point from spool detail
- Controller: `printing_weight_history_controller.dart` (paginated AsyncNotifier family)
- Route: `/printing/spools/{id}/weight-history`

Bulk delete:
- Multi-select state on the spools list screen (existing `printing_spools_widget.dart` or wherever the list lives)
- Toolbar action: "Delete selected" → confirm dialog → `POST /spools/bulk` with `action: "delete"`
- Reconcile on response: if `affected < requested.length`, re-list spools, show "Removed N/M" snackbar (divergence #1 — 0-affected for foreign IDs is NOT an error)
- Per-spool delete is already implemented (Phase 87); bulk reuses the same DELETE flow at the server

Batch creation:
- New `printing_batch_spool_form_sheet.dart` — form with N rows (dynamically added), each row = filament + quantity + initial weight + notes
- Submit: `POST /spools/batch` with array of spools
- Per-row errors surfaced inline (don't fail entire batch)
- Defensive client-side 500-ID cap (warn + prevent submit if > 500 rows)

**Out of scope:**
- Bulk unarchive (per spec, only delete is the actionable bulk operation; archive/unarchive are per-spool)
- Bulk label print
- Weight history export

</domain>

<decisions>
## Implementation Decisions

### Weight history
- Use `ReorderableListView`? No — list is server-ordered, not user-reorderable. Use a simple `ListView.builder` with pagination footer.
- Pagination: client-driven via "Load more" button at bottom; on tap, fetch next page using current `page + 1`.
- Each row: source icon, delta (signed number with +/- prefix), resulting weight, timestamp.
- Source icon mapping: manual=edit, print_job=print, auto_track=auto_awesome.
- Tap print_job row → navigate to spool detail's job section (deep link).
- Empty state: "No weight changes yet for this spool."

### Bulk delete UX
- Spools list gains a `SelectionMode` (long-press to enter), with a checkbox on each row.
- AppBar swaps to contextual actions: "Delete (N)" + "Cancel".
- Confirm dialog: "Delete N spools? This cannot be undone."
- On confirm: call bulk delete endpoint, then re-fetch spools list (to reconcile what was actually deleted).
- Show snackbar: "Removed X of N" (or "Removed N spools" if X == N).
- Per divergence #1: 0-affected is not an error — show "Removed 0 of N" if all IDs were foreign/inaccessible.

### Batch creation
- Entry point: new "Batch create" button in spools list (or dashboard) — only visible if user has write permission.
- Form: dynamic list of rows; "Add row" button at bottom.
- Each row: filament picker (dropdown of user's filaments), quantity (number), initial weight (g, number), notes (text, optional).
- Client-side cap: max 500 rows. Disable "Add row" at 500, show helper text.
- Submit: build array of `SpoolCreate` bodies, POST to `/spools/batch`.
- Per-row errors: server returns per-index errors; show inline error on the failing row, keep form open.
- Success: close sheet, refresh spools list, show "Created N spools" snackbar.

### Controllers
- `printing_weight_history_controller.dart` — AsyncNotifier family by spool id; `loadMore()` method.
- Spools controller gains `bulkDelete(ids)` method (re-fetch after).
- New `printing_batch_spool_controller.dart` — manages the batch form state + submit.

</decisions>

## Existing Code Insights

### Reusable Assets
- `PrintingApiPaths` from Phase 88: `spools/{id}/weight-history`, `spools/bulk`, `spools/batch` constants.
- `SpoolCreate` and `SpoolCreateList` freezed models (Phase 88) — already exist for batch payload.
- `printing_spools_widget.dart` — target of the multi-select changes.
- `printing_spool_detail_screen.dart` — add entry point to weight history.
- `printing_spool_create_screen.dart` — pattern for batch form.
- `printing_spool_create_controller.dart` — pattern for batch controller.
- `printing_repository.dart` — `_guard` with statusMap.
- Reusable `HoomiListTile` + `HoomiCard`.

### Established Patterns
- AsyncNotifier + AsyncNotifier.family for paginated data.
- `ReorderableListView` / `ListView.builder` patterns.
- ReorderableListView for the weight history list (read-only — no reorder) — actually use ListView.builder.
- Confirm dialogs via AlertDialog.
- AppLocalizations for all strings.

### Integration Points
- Spools list screen must be modified for selection mode (significant UI change).
- Spool detail screen must gain a "View weight history" entry point.
- New routes in `app_router.dart`.

</code_context>

<specifics>
## Specific Ideas

- The "ReorderableListView" in the batch form should be the list of rows (so users can reorder rows visually before submit).
- Bulk delete should require double-confirm for safety (first confirm + "type DELETE" if > 10 spools? skip — out of scope).
- Per-row error display in batch form: red border + inline error text below the failing field.

</specifics>

<deferred>
## Deferred Ideas

- Bulk archive/unarchive (not requested, can be added later).
- Weight history export (not in spec).

</deferred>