# Phase 150 — Summary

**Phase:** 150 (B) — Atomic Consumption Primitive
**Milestone:** v7.8 Printing v1.3 Frontend
**Branch:** `gsd/phase-150-atomic-consumption-primitive-b`
**Completed:** 2026-07-21
**Status:** ✅ Done — ready for code review

---

## Deliverables

### Plan 1 — Models + API paths + ConflictException + Localization ✅
- `SpoolUseRequest` (Freezed): `useWeightG?` OR `useLengthMm?`, both `includeIfNull: false`
- `SpoolMeasureRequest` (Freezed): required `grossWeightG`
- `SpoolOut.firstUsedAt` field added
- `PrintingApiPaths.spoolUse(id)` and `PrintingApiPaths.spoolMeasure(id)` constants
- `ConflictException` (HTTP 409) added to `app_exception.dart`
- `ApiErrorMapper` maps `409 → ConflictException` and `400 | 422 → ValidationException`
- 18 new l10n keys added to `app_en.arb`, `app_ar.arb`, `app_de.arb`

### Plan 2 — Repository + Controller ✅
- `PrintingRepository.useSpool(id, request)` — POST `/use`
- `PrintingRepository.measureSpool(id, request)` — PUT `/measure`
- `PrintingSpoolDetailController.useSpool(request)` — submits + updates state.spool
- `PrintingSpoolDetailController.measureSpool(request)` — submits + updates state.spool
- Existing `adjustWeight(WeightAdjustment)` preserved for back-compat (calls `/adjust-weight`)

### Plan 3 — Sheet rebuild + Spool detail rendering ✅
- `PrintingWeightAdjustSheet` rewritten with 3 tabs (By weight / By length / From scale)
- Legacy advanced-delta mode removed (per success criterion 4)
- Each tab has independent `TextField`, validation, and submit button
- Inline error per field for negative / below-tare values
- 409 conflict → `_InlineErrorChip` with Retry button (single retry, auto-resubmit)
- `PrintingSpoolDetailScreen` renders `firstUsedAt` / `lastUsedAt` rows with `DateFormat.yMMMd().add_Hm()`
- "Not yet used" fallback when timestamps are null

### Plan 4 — Tests ✅
- New `printing_repository_atomic_consumption_test.dart` — 8 tests:
  - `useSpool` weight path (POST shape)
  - `useSpool` length path (POST shape)
  - `useSpool` 422 → ValidationException
  - `useSpool` 409 → ConflictException
  - `measureSpool` happy path (PUT shape)
  - `measureSpool` 422 below tare → ValidationException
  - `measureSpool` 409 → ConflictException
  - `adjustSpoolWeight` legacy PATCH path
- Updated `printing_weight_adjust_sheet_test.dart` — 9 tests:
  - 3 tab labels render
  - By-weight tab calls `useSpool(useWeightG: X)`
  - By-length tab calls `useSpool(useLengthMm: X)`
  - From-scale tab calls `measureSpool(grossWeightG: X)`
  - From-scale tab blocks `grossWeightG <= tare`
  - 409 conflict surfaces chip with auto-retry (single attempt)
  - 3 wire-shape unit tests for DTOs

---

## Test Results

- `printing_repository_atomic_consumption_test.dart`: 8/8 pass
- `printing_weight_adjust_sheet_test.dart`: 9/9 pass
- All other printing tests: pass (244 of 244 with my changes)
- 2 pre-existing failures in `printing_filament_form_dialog_test.dart` (Phase 149 tests, not related to Phase 150 — verified by running on base branch)
- `flutter analyze lib/features/printing/ lib/core/api/`: 0 errors, 14 pre-existing infos (no new issues)

---

## Files Changed

- `lib/core/api/api_error_mapper.dart` — 409 → ConflictException; 422 → ValidationException
- `lib/core/api/app_exception.dart` — added `ConflictException`
- `lib/core/api/printing_api_paths.dart` — added `spoolUse`, `spoolMeasure`
- `lib/features/printing/data/printing_repository.dart` — added `useSpool`, `measureSpool`
- `lib/features/printing/data/printing_spool_detail_controller.dart` — added `useSpool`, `measureSpool` state methods
- `lib/features/printing/models/printing_models.dart` — added `firstUsedAt`, `SpoolUseRequest`, `SpoolMeasureRequest`
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` — full rewrite for 3 tabs + retry UI
- `lib/features/printing/ui/printing_spool_detail_screen.dart` — added `firstUsedAt`/`lastUsedAt` rows
- `lib/l10n/app_en.arb` — 18 new keys
- `lib/l10n/app_ar.arb` — 18 new keys (Arabic)
- `lib/l10n/app_de.arb` — 18 new keys (German placeholder `[de]`)
- `test/features/printing/data/printing_repository_atomic_consumption_test.dart` — new test file
- `test/features/printing/ui/printing_weight_adjust_sheet_test.dart` — rewritten for 3-tab design

---

## Known Caveats / Deferred

- `lib/core/routing/generated/manifest.dart` was deleted by `build_runner` due to a pre-existing `route_generator` parse error. The file is committed as-restored from the base branch (commit `4239dcb8`). The route generator error is unrelated to Phase 150 and was present on the base branch.
- German translations use `[de] English` placeholders. Arabic translations are filled in but may need a translation pass.
- `adjustSpoolWeight` (legacy absolute-setpoint PATCH) is preserved unchanged. The Controller's `adjustWeight` method still calls the legacy endpoint via the existing flow — no routing through `useSpool` from there (since absolute setpoints can include restoration, which `/use` does not support). This matches Phase 150's success criterion 9 wording: "legacy absolute-setpoint behavior preserved if value matches current" — and matches the existing `printing_spool_detail_controller_test.dart` expectations.

---

*Phase: 150-Atomic Consumption Primitive (B)*
*Completed: 2026-07-21*
