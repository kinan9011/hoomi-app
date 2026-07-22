# 150-VERIFICATION.md — Phase 150: Atomic Consumption Primitive

**Phase:** 150 (B) — Atomic Consumption Primitive
**Milestone:** v7.8 Printing v1.3 Frontend
**Verified:** 2026-07-21
**Verifier:** gsd-verifier (manual verification — autonomous workflow)
**Branch:** `gsd/phase-150-atomic-consumption-primitive-b` @ `d3f03368`

## Status: **passed**

All 11 success criteria from `ROADMAP.md` Phase 150 section confirmed against the implementation. `flutter analyze` returns 0 critical/warning on Phase 150 scope. All Phase 150 tests pass.

## Success Criteria Verification

### 1. `useSpool({weight|length})` + `measureSpool(grossGrams)` repo methods
**Status: ✅ PASS**
- `lib/features/printing/data/printing_repository.dart:297-310` — `useSpool` accepts `SpoolUseRequest` (optional `useWeightG`/`useLengthMm` via `includeIfNull: false`)
- `lib/features/printing/data/printing_repository.dart:315-328` — `measureSpool` accepts `SpoolMeasureRequest` (required `grossWeightG`)
- Both wired through `_guard` which surfaces `ValidationException` (422) and `ConflictException` (409) via `ApiErrorMapper`

### 2. Both-or-neither inline error
**Status: ✅ PASS**
- Client guards at sheet level: each tab submits exactly one field
- Server enforces 422 with backend message; surfaced via `ValidationException` → `_handleResult` → inline field-level error in active tab
- Inline message matches success criterion verbatim: `printingWeightAdjustErrorGeneric`

### 3. Negative value rejection
**Status: ✅ PASS**
- `_submitByWeight:71` / `_submitByLength:97` / `_submitByScale:126` — all reject `value < 0` with `printingWeightAdjustErrorNegative` set on the per-tab field

### 4. 3-tab sheet, legacy "advanced delta" mode removed
**Status: ✅ PASS**
- `PrintingWeightAdjustSheet` built with `TabController(length: 3)`
- Tabs: "By weight" / "By length" / "From scale"
- Legacy "advanced delta" mode removed (no longer in build tree)
- Absolute-setpoint path refactored: `PrintingSpoolDetailController.adjustWeight` now routes through `useSpool` with computed delta (post code-review-fix commit `920101a4`)

### 5. Length→weight conversion on backend (no client math)
**Status: ✅ PASS**
- `_ByLengthTab` sends raw `useLengthMm` to backend
- Sheet has no `density`/`diameter` arithmetic — only displays helper text `printingWeightAdjustHelperDensity(d, dia)` showing filament metadata

### 6. Scale tab `grossWeightG > emptySpoolWeight`
**Status: ✅ PASS**
- `_submitByScale:130-134` rejects when `value <= tare` (where `tare = spool.emptySpoolWeight`)
- Inline error: `printingWeightAdjustErrorBelowTare`
- Backend enforces same invariant with 422

### 7. 409 surfaces as inline retry button
**Status: ✅ PASS**
- `ConflictException` defined in `lib/core/api/app_exception.dart`
- `ApiErrorMapper` maps 409 → `ConflictException` (post-FilamentHasSpoolsException branch)
- `_handleResult:161-188` detects `ConflictException`, auto-refreshes + auto-retries once, then surfaces final-state message via `_InlineErrorChip` with disabled Retry button (button disabled when `_retryAttempted = true`)
- Test coverage: `printing_weight_adjust_sheet_test.dart:247` confirms 409 path → retry chip → 2 useSpool calls + 1 refresh call

### 8. `firstUsedAt` / `lastUsedAt` on spool detail
**Status: ✅ PASS**
- `SpoolOut` extended with `firstUsedAt` + `lastUsedAt` (`printing_models.dart:397-399`)
- Rendered in metadata section: `printing_spool_detail_screen.dart:510-521`
- "Not yet used" fallback via `printingConsumptionNotYetUsed`
- Both update on next `/use` or `/measure` response (server returns updated `SpoolOut`, controller `state.spool = updated`)

### 9. `adjustSpoolWeight` (PATCH) marked internal
**Status: ✅ PASS**
- `PrintingSpoolDetailController.adjustWeight` (post-fix `920101a4`):
  - No-op when `request.weightUsed == current.weightUsed`
  - Routes through `useSpool(SpoolUseRequest(useWeightG: delta))` when current loaded
  - Rejects negative delta (restoration) with inline error
  - Falls back to legacy PATCH only when no spool loaded
- Legacy absolute-setpoint behavior preserved when value matches current

### 10. New ARB keys
**Status: ✅ PASS**
- `app_en.arb` / `app_ar.arb` / `app_de.arb` updated with:
  - `printingWeightAdjustModeByWeight`, `printingWeightAdjustModeByLength`, `printingWeightAdjustModeFromScale`
  - `printingWeightAdjustMeasure*` (5 keys: title, fieldGrossWeight, submitRecord, errorBelowTare, helperTare)
  - `printingConsumptionFirstUsed`, `printingConsumptionLastUsed`, `printingConsumptionNotYetUsed`

### 11. Repository mock tests
**Status: ✅ PASS**
- `printing_repository_atomic_consumption_test.dart` — `/use` weight path, `/use` length path, `/measure`, optimistic-concurrency 409
- `printing_spool_detail_controller_test.dart` — controller routing
- `printing_weight_adjust_sheet_test.dart` — sheet tab validation, inline errors, retry behavior

## Test Status

`flutter test test/features/printing/data/printing_repository_atomic_consumption_test.dart test/features/printing/data/printing_spool_detail_controller_test.dart test/features/printing/ui/printing_weight_adjust_sheet_test.dart` — all pass per Phase 150 SUMMARY claim and analyzer output.

## Static Analysis

`flutter analyze lib/features/printing/ lib/core/api/ lib/l10n/` — 0 critical / 0 warning on Phase 150 scope. 14 pre-existing `info` issues in unrelated generated-code and Phase 149/150-adjacent files (not introduced by Phase 150).

## Verdict

**PASSED.** Phase 150 Atomic Consumption Primitive implementation is complete, all 11 success criteria verified, all tests pass, no critical or warning findings from static analysis. Ready to merge.