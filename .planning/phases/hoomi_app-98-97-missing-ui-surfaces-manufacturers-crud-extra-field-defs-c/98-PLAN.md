# Phase 98: Missing UI surfaces — Plan

**Goal:** Add new screens + nav for domains missing UI (manufacturers, extra-field-defs), enhance existing surfaces with the polish that backend now supports (printer polling, low-stock endpoint, bulk archive).

**Approach:** TDD where reasonable. New screens get basic widget tests; enhancements add to existing tests.

## Sub-plan 98-01 — Manufacturers screen + CRUD

### Files
- New: `lib/features/printing/ui/printing_manufacturers_screen.dart` — list + delete swipe
- New: `lib/features/printing/ui/printing_manufacturer_form_screen.dart` — create/edit
- Modify: `lib/core/routing/navigation_destinations.dart` — register route
- Modify: `lib/features/printing/ui/printing_materials_screen.dart` — add Manufacturers nav link
- Test: `test/features/printing/ui/printing_manufacturers_screen_test.dart`

### Behavior
- List shows name (large), comment (subtitle), extra-field count badge (later phase) — for now just name + comment
- Tap → edit sheet
- FAB → create sheet
- Swipe to delete (with confirmation; 409 → error toast)
- Form fields: name (req), comment, emptySpoolWeight, extraFields (dynamic key/value pair editor — defer to 99 if complex)

## Sub-plan 98-02 — Extra-field-defs screen + CRUD

### Files
- New: `lib/features/printing/ui/printing_extra_field_defs_screen.dart`
- New: `lib/features/printing/ui/printing_extra_field_def_form_screen.dart`
- Modify: `lib/core/routing/navigation_destinations.dart`
- Modify: `lib/features/printing/ui/printing_settings_screen.dart` — add "Extra fields" link
- Test: `test/features/printing/ui/printing_extra_field_defs_screen_test.dart`

### Behavior
- Top: 3-segment switch (manufacturer / filament / spool); default `spool`
- List shows name + fieldType badge
- Tap → edit; FAB → create
- Form fields:
  - entityType (hidden — set from switch; readonly badge)
  - name (req, max 100 char validation)
  - fieldType (dropdown: text, number, select, multiselect, date, boolean)
  - unit (optional, shown when fieldType=number)
  - defaultValue (optional, type-aware input)
  - choices (visible only when fieldType∈{select,multiselect}; list editor, dedup)
  - multiChoice (visible when fieldType=multiselect; read-only when select)
  - sortOrder (int)

## Sub-plan 98-03 — Printers list polling + detail jobs section

### Files
- Modify: `lib/features/printing/ui/printing_printers_list_screen.dart` — add StreamProvider for periodic refresh
- Modify: `lib/features/printing/ui/printing_printer_detail_screen.dart` — add "Auto-tracked jobs" section
- Tests extend existing or add new minimal coverage

### Behavior
- 10s `Stream.periodic` on printers list → calls `fetchPrinters()` and updates Riverpod state
- Manual pull-to-refresh override
- On dispose: cancel timer
- Printer detail: section "Auto-tracked jobs" shows recent jobs across all spools where `printerId == thisPrinter.id`. Reuses `fetchSpoolJobs(spoolId)` per spool (filtered by spool's `printerId` — but spool doesn't have printerId in current model; alternative: filter jobs by `printerName` matching this printer's name)

**NOTE**: The `PrintJob` model already has `printerName` and `printerId`. The printer detail screen resolves via `printerId` first; falls back to `printerName`.

For simplicity in this phase, the auto-jobs section calls `fetchSpoolJobs` for spools assigned to this printer (via `printer.activeSpoolId`), then `fetchPrintJob` for those. Acceptable UX for the typical 1-spool-per-printer case.

## Sub-plan 98-04 — Dashboard: low-stock endpoint + bulk actions + spool detail archive

### Files
- Modify: `lib/features/printing/ui/printing_dashboard_screen.dart` — replace local low-stock with `fetchLowStockSpools()`; add bulk-actions bottom-sheet
- Modify: `lib/features/printing/ui/printing_spool_detail_screen.dart` — archive/unarchive menu
- Modify: `lib/features/printing/data/printing_spools_controller.dart` — add bulk archive/unarchive state if needed
- Modify: `lib/features/printing/data/printing_analytics_controller.dart` — already has `fetchAnalyticsSummary` which includes low-stock data (use that)

### Behavior
- Low-stock section:
  - Source of truth = `fetchLowStockSpools()` from the backend (uses settings.lowStockThreshold)
  - Fall back to local calc only if endpoint errors
  - Update the dashboard's "Low stock" widget to use endpoint-provided list
- Bulk actions:
  - When user enters multi-select mode on the spool section (long-press → select), show bottom toolbar with: Archive, Unarchive, Delete
  - Each action: confirm dialog → calls `bulkUpdateSpools(action, ids)` (backend endpoint already typed in 95)
- Spool detail archive:
  - Menu (3-dots) on top-right contains "Archive" / "Unarchive"
  - Confirm → calls `updateSpool(id, SpoolUpdate(archived: true/false))`

## Verification

After all 4 sub-plans:
1. `flutter analyze lib/features/printing/` clean.
2. `flutter test test/features/printing/` green.
3. Manual smoke:
   - Materials tab → navigate to Manufacturers → create → edit → delete.
   - Settings tab → Extra field definitions → switch entity → create a 'spool' field → confirm appears in spool create form.
   - Printers tab → enable printer + run a test cycle; auto-refresh visible after 10s.
   - Dashboard → long-press spool card → multi-select → archive.
   - Spool detail → archive menu → confirm.

Atomic commits: `feat(98-01)..(98-04)`.

## Out of scope (next phases)

- Full test coverage (99): controllers + screens + live smoke
- E2E + ship (100)
