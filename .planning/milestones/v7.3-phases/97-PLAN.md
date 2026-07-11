# Phase 97: Form/sheet UX correctness — Plan

**Goal:** Align 5 form sheets/dialogs with backend semantics so the user sees correct input constraints and the submit payload is sent in the right shape.

**Approach:** TDD red-green. For each sheet:
1. Write a test asserting the new behavior (red).
2. Refactor the sheet to satisfy it (green).
3. Repeat.

## Sub-plan 97-01 — Weight-adjust sheet (absolute weightRemaining UX)

### Goal
Replace the relative-delta UX ("how much did you print?") with an absolute-setpoint UX ("what's the remaining weight now?"). The backend expects `weightUsed` (absolute).

### Files
- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` — major rewrite
- `test/features/printing/ui/printing_weight_adjust_sheet_test.dart` — extend / rewrite

### UX
- Spool's `weightTotal` shown (read-only)
- Big slider + numeric input for new `weightRemaining`, range 0..weightTotal
- Gauge preview (existing gauge widget reused)
- "Advanced" toggle expands a secondary field: "Delta from current" optional override
- Submit sends `weightUsed = weightTotal - newRemaining`
- Validation: `0 <= newRemaining <= weightTotal`

### Tests (replace existing)
- Submitting with newRemaining=N sends `weightUsed = weightTotal - N`
- Slider clamps within 0..weightTotal
- Out-of-range input shows error and disables Save
- "Advanced" delta works (still sends derived absolute weightUsed)

### Acceptance
- Sheet submits a `WeightAdjustment(weightUsed: ...)` body matching backend expectation.
- Existing dashboard's "Adjust weight" button still opens this sheet.

## Sub-plan 97-02 — Job form sheet (status enum + fit-check + source/printer)

### Goal
Make `printing_job_form_sheet.dart` match backend enum, surface fit validation, and add the missing `source`/`printerId` fields.

### Files
- `lib/features/printing/ui/widgets/printing_job_form_sheet.dart`
- `test/features/printing/ui/printing_job_form_sheet_test.dart` — extend (likely new file)

### UX changes
- **Status dropdown**: `{ completed, failed, cancelled }` only.
  - When value is NOT 'completed', the Save button is enabled regardless of fit (per backend semantics).
  - When value IS 'completed', fit-check applies (see fit-check below).
- **Fit-check** (only relevant for completed jobs):
  - `currentSpool.weightTotal - currentSpool.weightUsed` = `remainingG`
  - If `form.weightUsed > remainingG`: disable Save, show inline error
- **Source field**: dropdown `{ manual, auto }` — UI defaults to `manual`. (For auto-tracked jobs the backend fills this in; we shouldn't expose auto to users but allow them to know.)
- **Printer picker**: optional dropdown of the user's printers (via `printing_printers_controller`). Nullable "none" option.
- **Date field**: keep `printedAt` as date picker.

### Body sent to backend
```
PrintJobCreate {
  name: <name>,
  weightUsed: <double>,
  status: 'completed' | 'failed' | 'cancelled',
  durationMins: <int?>,
  printedAt: <DateTime?>,
  printerName: <string?>,    // free text, used if no printerId selected
  source: 'manual',          // always 'manual' from this form
  moonrakerJobId: null,      // UI never sets this
  printerId: <uuid?>,
  notes: <string?>,
}
```

### Tests
- Status dropdown contains only 3 values
- 'completed' with weightUsed > remaining disables Save and shows error
- 'failed'/'cancelled' Save is enabled regardless of weightUsed value
- Submit serializes all fields including `source: 'manual'`
- printerId picker includes only printers from controller; null is allowed

## Sub-plan 97-03 — Printer form sheet (URL validation + ws://wss:// support)

### Goal
Accept Moonraker URLs in any scheme (`http`, `https`, `ws`, `wss`); reject loopback / link-local preflight; tighten test probe.

### Files
- `lib/features/printing/ui/widgets/printing_printer_form_sheet.dart`
- `test/features/printing/ui/printing_printer_form_sheet_test.dart` — extend

### Behavior
- TextField accepts any URL-like input; internal validator passes both `http(s)://` and `ws(s)://`.
- **SSRF preflight** before calling `/printers/test`:
  - Reject hostnames: `localhost`, `*.localhost`, `127.x.x.x`, `::1`, IPv6 link-local `fe80::/10`, link-local IPv4 `169.254.0.0/16`, `169.254.169.254` (cloud metadata).
  - Show localized error message: "Cannot test a printer on a loopback or link-local address"
- Otherwise send to `/printers/test` as before.
- Stored `moonrakerUrl` keeps the user-entered form (don't normalize in UI).

### Tests
- Loopback URL rejected with preflight error (no Dio call)
- Public IP/hostname passes preflight and calls `/printers/test`
- ws:// URL accepted in field (no scheme replacement)
- http:// URL accepted
- mixed-case localhost variants rejected

## Sub-plan 97-04 — Filament form dialog (full backend fields) + Batch sheet (cap 50)

### Goal
Expose the full backend Filament DTO on the create/edit dialog. Add price + extra-fields column to batch sheet, enforce 50-row cap.

### Files
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` — extend form
- `test/features/printing/ui/printing_filament_form_dialog_test.dart` — extend
- `lib/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart` — cap and additional col
- `test/features/printing/ui/printing_batch_spool_form_sheet_test.dart` — extend cap test

### Filament form new fields

Sectioned by group:
- **Basics**: name (req), material (req, e.g. PLA/PETG/…), manufacturerId (dropdown from `printing_manufacturers_controller`), type (filament/resin radio), density (req, double, gt=0)
- **Color**: colorName (text), colors[] (multi-pick swatches — each hex string; max 5)
- **Filament temps** (only when type=filament): diameter (1.75/2.85 default), printTempMin, printTempMax, bedTempMin, bedTempMax
- **Resin fields** (only when type=resin): wavelength (405/395 nm), exposureTime, bottomExposureTime, viscosity
- **Costs/misc**: price, netWeight, spoolWeight, articleNumber
- **Notes**: comment, extraFields dynamic key/value editor (phase 98 will improve)

### Batch sheet changes
- Cap rows at 50 (UI shows `n / 50`)
- Add `price` column per row (single float input)
- When type changes per row, react accordingly (already present)

### Tests

#### Filament form
- All required fields validated
- Submit produces JSON with backend JSON keys (`manufacturerId` not `manufacturer`, `colors` not `colorHex`, all temp/density/etc)
- Resin fields hidden when type=filament
- Filament temps hidden when type=resin
- colors[] array length capped at 5

#### Batch sheet
- 51st row button disabled when 50 already added
- Cap displayed correctly
- Submit body has each row count and price when provided

## Verification

After all 4 sub-plans:
1. `flutter analyze lib/features/printing/` — clean.
2. `flutter test test/features/printing/ui` — all green.
3. Total new tests added this phase: ~25-35.
4. Atomic commit per sub-plan: `feat(97-01)..(97-04)`.

## Out of scope (next phases)
- Manufacturer + extra-field-defs CRUD UI screens (98)
- Printers list 10s polling (98)
- Bulk archive/unarchive/delete UI (98)
- Dashboard low-stock switch to fetchLowStockSpools endpoint (98)
- Spool detail archive buttons (98)
- Full controller/screen widget test coverage (99)
