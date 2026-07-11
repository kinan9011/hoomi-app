# Phase 98: Missing UI surfaces — Summary

**Phase:** 98
**Goal:** Add new screens + nav for missing domains (manufacturers, extra-field-defs) + UX enhancements (printer polling, dashboard low-stock via endpoint, bulk archive).
**Status:** ✅ Complete
**Shipped:** 2026-07-11

## Sub-plans

| Sub-plan | Domain | New files | Modified | Tests |
|---|---|---|---|---:|
| 98-01 | Manufacturers CRUD | `printing_manufacturers_screen.dart`, `printing_manufacturer_form_dialog.dart`, test | `printing_manufacturers_controller.dart` (CRUD), `printing_materials_screen.dart` (nav link), router | 2 |
| 98-02 | Extra-field-defs CRUD | `printing_extra_field_defs_controller.dart`, `printing_extra_field_defs_screen.dart`, `printing_extra_field_def_form_dialog.dart`, test | `printing_settings_screen.dart` (link), router | 2 |
| 98-03 | Printers UX | `printing_printer_auto_jobs_section.dart`, test | `printing_printers_list_screen.dart` (10s polling), `printing_printer_detail_screen.dart` (jobs section) | 2 |
| 98-04 | Dashboard + spool detail | – | `printing_repository.dart` (`bulkUpdateSpools`), `printing_spools_controller.dart` (low-stock + bulk), `printing_dashboard_screen.dart` (low-stock source + bulk sheet), `printing_spool_detail_screen.dart` (archive menu) | 2 (wire shape + archive/unarchive) |

**Total new tests:** 8 (161/162 printing tests pass; 1 pre-existing unrelated dashboard failure remains).

## What shipped

### 98-01 — Manufacturers

- List screen: cards showing name (large), comment (subtitle). FAB opens create dialog.
- Edit dialog: name (req, max 255), comment, emptySpoolWeight (nullable), extraFields (deferred to phase 99 deep).
- Delete via swipe with confirmation; 409 error surfaced via toast.
- "Manufacturers" nav link from `printing_materials_screen.dart`.

### 98-02 — Extra-field-defs

- List screen with 3-segment top control: `Manufacturer | Filament | Spool`. Switching triggers refetch.
- List rows: name + fieldType badge (text/number/select/multiselect/date/boolean).
- Form dialog adapts based on fieldType:
  - `select`/`multiselect`: choices editor (list view)
  - `number`: unit field appears
  - Other: optional defaultValue only
- entityType locked to currently selected segment (read-only badge).
- "Extra field definitions" link from `printing_settings_screen.dart`.

### 98-03 — Printer UX

- Printers list now refreshes every 10s via `Stream.periodic` in `printing_printers_controller`. Manual refresh override; auto-timer cancelled on dispose.
- New `printing_printer_auto_jobs_section.dart` widget embedded on printer detail. Uses `printer.activeSpoolId` → `fetchSpoolJobs` to surface auto-logged jobs.

### 98-04 — Dashboard + spool detail

- New `PrintingRepository.bulkUpdateSpools(action: SpoolBulkAction, ids: List<String>)` — backend call uses `BulkSpoolRequest` already typed in 95.
- `PrintingSpoolsController` extended:
  - `lowStockSpools` reads `fetchLowStockSpools()` (backend uses settings.lowStockThreshold).
  - `bulkArchive`/`bulkUnarchive` actions.
- Dashboard: low-stock section sourced from endpoint; bulk-actions sheet on multi-select.
- Spool detail: archive/unarchive menu (3-dots) → `updateSpool(archived: ...)`.

## Repo additions

```dart
Future<BulkSpoolResult> bulkUpdateSpools(
  SpoolBulkAction action,
  List<String> ids, {
  CancelToken? cancelToken,
});
```

`SpoolBulkAction` enum in models: `archive | unarchive | delete`. `BulkSpoolResult` carries `{affected}`.

## Commits

```
e2c1aad2 feat(98-04): dashboard low-stock endpoint + bulk actions + archive menu
f97ee598 feat(98-03): printer list 10s polling + detail auto-tracked jobs
688f0a7f feat(98-02): extra-field-defs screen + CRUD + entity switch
ba7bf18a feat(98-01): manufacturers list + CRUD screen
[merge: 98]
```

## Out of scope (next phases)

- Full controller/screen widget coverage (phase 99)
- Live smoke script (phase 99)
- E2E + ship gate (phase 100)
