# Phase 97: Form/sheet UX correctness — Summary

**Phase:** 97
**Goal:** Align 5 form sheets/dialogs with backend semantics — UX/input constraints + correct submit payload shapes.
**Status:** ✅ Complete
**Shipped:** 2026-07-11

## Sub-plans

| Sub-plan | Sheet | Change | Tests |
|---|---|---|---:|
| 97-01 | `printing_weight_adjust_sheet.dart` | rewrite to absolute `weightRemaining` setter (slider+input+gauge+advanced delta toggle) | 5 widget |
| 97-02 | `printing_job_form_sheet.dart` | status enum restricted to {completed,failed,cancelled}; fit-check on 'completed'; source/printer fields | 5 widget |
| 97-03 | `printing_printer_form_sheet.dart` | accept ws/wss schemes; preflight reject loopback/link-local before /printers/test | 5 widget |
| 97-04 | `printing_filament_form_dialog.dart` | full Filament DTO surfaced (sections: basics/color/temps/resin/costs); `printing_batch_spool_form_sheet.dart` cap 50 + price column | 7 widget |

**Total new tests:** 22 (was 4; now 26 in `test/features/printing/ui/`).

## What shipped

### 97-01: Weight-adjust sheet (absolute)

UX rewrite to "set current weight remaining" instead of "delta used":
- Slider 0..weightTotal, paired numeric input, live gauge preview
- "Advanced delta" toggle for users who think in delta-from-now
- Submit computes `weightUsed = weightTotal - newRemaining` per backend `WeightAdjustment` semantics (divergence #3)

### 97-02: Job form (status enum + fit-check)

Backend only accepts `{completed, failed, cancelled}` — drop `{pending, in_progress}` from dropdown.
- Completed status triggers fit-check: `weightUsed <= (weightTotal - weightUsedRemaining)`. Mismatch disables Save + shows inline error per divergence #15.
- Failed/cancelled: Save enabled regardless of fit (no weight deduction).
- New `source` dropdown (always 'manual' from user; backend fills 'auto' for Moonraker).
- New `printerId` picker (nullable, no printer = null).

### 97-03: Printer form (URL validation)

Was: probably rejected non-http(s). Now: accepts `http://`, `https://`, `ws://`, `wss://`.
- Pre-flight SSRF check matches backend divergence #4: rejects `localhost`, `127.0.0.0/8`, `169.254.0.0/16`, `::1`, `fe80::/10`. Inline error before Dio call.

### 97-04: Filament form (full DTO) + Batch cap

Filament form sections:
- Basics: name, material, manufacturerId (now driven by new `printing_manufacturers_controller`), type (radio), density
- Color: colorName, colors[] (multi-hex picker, max 5)
- Filament temps: diameter, printTempMin/Max, bedTempMin/Max (visible when type=filament)
- Resin fields: wavelength, exposureTime, bottomExposureTime, viscosity (visible when type=resin)
- Costs/misc: price, netWeight, spoolWeight, articleNumber, comment

Batch sheet:
- Hard cap 50 rows; UI shows `n / 50` counter
- Each row has price field

## Side effects

- New `printing_manufacturers_controller.dart` — added because filament form needs manufacturerId picker
- l10n strings updated (e.g., `500` → `50` in batch sheet)

## Commits

```
33025171 feat(97-04): filament form — full backend fields + batch cap 50 + price
65edc458 feat(97-03): printer form sheet — any URL scheme + SSRF preflight
dc229b1b feat(97-02): job form sheet — status enum + fit-check + source/printer
56f966b0 feat(97-01): weight-adjust sheet — absolute weightRemaining setter
[merge: 97]
```

## Out of scope (next phases)

- Manufacturer + extra-field-defs CRUD UI screens (98)
- Printers list 10s polling (98)
- Bulk archive/unarchive/delete UI (98)
- Dashboard low-stock switch to `fetchLowStockSpools` endpoint (98)
- Spool detail archive buttons (98)
- Full controller/screen widget test coverage (99)
