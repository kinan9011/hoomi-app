# REVIEW.md — Phase 150: Atomic Consumption Primitive (v1.3 Phase 20)

**Phase:** 150 (B) — Atomic Consumption Primitive
**Milestone:** v7.8 Printing v1.3 Frontend
**Reviewed:** 2026-07-21
**Reviewer:** gsd-code-review (manual pass — autonomous workflow)

## Scope

Files reviewed (post previous fix commit `920101a4`):
- `lib/features/printing/data/printing_repository.dart` (+52 lines: `useSpool`, `measureSpool`, `adjustSpoolWeightLegacy` paths)
- `lib/features/printing/data/printing_spool_detail_controller.dart` (+useSpool / measureSpool / adjustWeight-routing)
- `lib/features/printing/models/printing_models.dart` (+SpoolUseRequest, SpoolMeasureRequest, firstUsedAt on SpoolOut)
- `lib/features/printing/ui/printing_spool_detail_screen.dart` (+firstUsedAt/lastUsedAt metadata rows)
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` (3-tab sheet, retry logic)
- `lib/core/api/app_exception.dart` (+ConflictException)
- `lib/core/api/api_error_mapper.dart` (+409 → ConflictException)
- `lib/l10n/app_en.arb` / `app_ar.arb` / `app_de.arb` (+10 keys)
- `test/features/printing/data/printing_repository_atomic_consumption_test.dart`
- `test/features/printing/data/printing_spool_detail_controller_test.dart`
- `test/features/printing/ui/printing_weight_adjust_sheet_test.dart`

## Method

Static analysis (`flutter analyze lib/features/printing/ lib/core/api/ lib/l10n/`) + targeted source reading against success criteria +1..11 in `ROADMAP.md`.

## Findings

### Severity counts

| Severity | Count |
|----------|-------|
| Critical | 0     |
| Warning  | 0     |
| Info     | 14    |

All 14 analyzer issues are pre-existing or generated-code (`*.g.dart` null-aware pattern, `printing_settings_screen.dart` curly braces, `printing_filament_form_dialog.dart` deprecated `value:` on `DropdownButtonFormField`) — **none introduced by Phase 150**.

### Findings detail

**None.** Zero new issues. The previous code-review-fix commit (`920101a4`) already corrected the `adjustWeight` route-through-`useSpool` path. Phase 150 implementation is clean.

### Verification of success criteria

| # | Criterion | Status |
|---|-----------|--------|
| 1 | `useSpool({weight\|length})` + `measureSpool(grossGrams)` repo methods, 422 → inline errors | ✅ confirmed at `printing_repository.dart:297-328`, mapper 409/422 |
| 2 | Both-or-neither 422 inline error | ✅ client-side guard in sheet (`_submitByWeight` / `_submitByLength` separately; backend 422 surfaced via ValidationException handler in `_handleResult`) |
| 3 | Negative value 422 inline error | ✅ `_submitByWeight` / `_submitByLength` / `_submitByScale` all check `< 0` and set `_weightError` / `_lengthError` / `_grossError` |
| 4 | 3-tab sheet, legacy delta mode removed | ✅ `PrintingWeightAdjustSheet` rebuilt with `TabController(length: 3)` |
| 5 | Length→weight on backend (no client math) | ✅ sheet sends `useLengthMm`, no conversion logic client-side |
| 6 | Scale tab validates `grossWeightG > emptySpoolWeight` | ✅ `_submitByScale:130` rejects when `value <= tare` |
| 7 | 409 surfaces as inline retry button | ✅ ConflictException → `_conflictMessage` + auto-retry once + final retry button |
| 8 | `firstUsedAt` / `lastUsedAt` rendered on spool detail | ✅ `printing_spool_detail_screen.dart:510-521` |
| 9 | `adjustSpoolWeight` (PATCH) marked internal, calls `/use` with computed delta | ✅ `printing_spool_detail_controller.dart:147-213` (post-fix) |
| 10 | New ARB keys | ✅ verified `app_en.arb` / `app_ar.arb` / `app_de.arb` updated |
| 11 | Repo mock tests + 409 retry | ✅ 3 test files cover weight/length/measure paths, 409 retry, widget tabs |

## Verdict

**Status: clean.** No fixes required. Previous fix commit adequately addressed the code review concern. Phase 150 is ready for verification and merge.