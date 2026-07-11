# Phase 98: Missing UI surfaces — Context

**Gathered:** 2026-07-11
**Status:** Ready for execution

<domain>
## Phase Boundary

Add the user-facing screens for the missing domains (manufacturers CRUD, extra-field-defs CRUD), add UX improvements to existing surfaces (printer polling, dashboard low-stock via endpoint, bulk archive), and wire up navigation entry points.

### New screens to create
1. `lib/features/printing/ui/printing_manufacturers_screen.dart` — list/manufacturers
2. `lib/features/printing/ui/printing_manufacturer_form_screen.dart` — create/edit
3. `lib/features/printing/ui/printing_extra_field_defs_screen.dart` — list with entity-type segmented control
4. `lib/features/printing/ui/printing_extra_field_def_form_screen.dart` — create/edit

### Existing surfaces to enhance
5. `lib/features/printing/ui/printing_printers_list_screen.dart` — 10s polling + manual refresh
6. `lib/features/printing/ui/printing_printer_detail_screen.dart` — section for auto-tracked jobs (calls fetchSpoolJobs via printer match)
7. `lib/features/printing/ui/printing_dashboard_screen.dart` — replace local 10% threshold calc with `fetchLowStockSpools()`; add bulk actions sheet
8. `lib/features/printing/ui/printing_spool_detail_screen.dart` — archive/unarchive buttons

### Navigation wires
9. Add routes for new screens in `lib/core/routing/navigation_destinations.dart` (or whatever router file handles printing)
10. From `printing_materials_screen.dart`, add a "Manufacturers" tab/link
11. From `printing_settings_screen.dart`, add "Extra field definitions" link

</domain>

<decisions>
## Implementation Decisions

### Locked
- **Manufacturers screen** flat list (no tabs) — total count typically <50.
- **Extra-field-defs screen** uses 3-segment switch for entity type (manufacturer / filament / spool); refetches on switch.
- **Printer list polling** uses StreamProvider/periodic Stream instead of full rebuild; 10s interval; cancel on dispose.
- **Dashboard low-stock** reads `settings.lowStockThreshold` and calls `fetchLowStockSpools()`. Backend handles threshold comparison — Flutter just displays the result.
- **Bulk actions** appears as a multi-select toolbar on the dashboard spool section; supports archive/unarchive/delete via `bulkUpdateSpools(action, ids)` (already typed in 95).
- **Printer detail auto-jobs** reuses existing `fetchSpoolJobs` per spool assigned to this printer (no new endpoint needed).

### Discretion
- "Add spool" sheet when batch-creating from dashboard — reuse existing `printing_spool_create_screen.dart`.
- Sort/filter UI for manufacturers — defer (basic list only).
- Whether extra-field-defs editor needs JSON preview — defer (use simple key/value fields).

</decisions>

<code_context>
## Files referenced (read these patterns first)
- `lib/features/printing/data/printing_manufacturers_controller.dart` (created in 97-04) — manufacturer CRUD foundation
- `lib/features/printing/data/printing_extra_field_defs_controller.dart` (do not yet exist) — must create
- `lib/features/printing/data/printing_printer_detail_controller.dart` — for polling pattern
- `lib/features/printing/data/printing_printers_controller.dart` — for list polling pattern
- `lib/features/printing/data/printing_spools_controller.dart` — for low-stock wiring
- `lib/features/printing/data/printing_settings_controller.dart` — for `lowStockThreshold` read
- `lib/features/printing/ui/printing_materials_screen.dart` — example of list+search screen pattern
- `lib/features/printing/ui/printing_printer_form_sheet.dart` — example of a sheet that's actually a screen
- `lib/features/printing/ui/printing_spool_detail_screen.dart` — for archive buttons
- `lib/features/printing/ui/printing_dashboard_screen.dart` — for low-stock + bulk actions
- `lib/core/routing/navigation_destinations.dart` — router file
- `lib/features/printing/data/printing_printers_controller.dart` — already typed in 95

### Backend source
- `Hoomi-Modules/printing/backend/repo/repo_extra_field_defs.go` — for field types
- `Hoomi-Modules/printing/backend/repo/repo_manufacturer.go` — for manufacturer body

</code_context>

<deferred>
## Deferred (next phases)
- Full test coverage (phase 99): controllers, screens, smoke script.
- E2E + ship (phase 100).

</deferred>
