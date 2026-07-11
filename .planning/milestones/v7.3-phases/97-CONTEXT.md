# Phase 97: Form/sheet UX correctness — Context

**Gathered:** 2026-07-11
**Status:** Ready for execution

<domain>
## Phase Boundary

Bring the existing form sheets and dialogs to alignment with backend semantics so they (a) send the right body shape and (b) constrain user input to what the backend actually accepts. No new endpoints (those were covered in 95/96). No new UI surfaces (covered in 98). This is a UX/semantics clean-up across the existing sheets.

### Sheets touched (4 in this phase + a 5th minor)

1. `printing_weight_adjust_sheet.dart` — **UX rewrite** to absolute `weightRemaining` setter (was relative delta).
2. `printing_job_form_sheet.dart` — restrict status enum, add fit-check, add `source`/`printerId` fields.
3. `printing_printer_form_sheet.dart` — accept `ws://`/`wss://` Moonraker URLs for probe (and tighten validation).
4. `printing_filament_form_dialog.dart` — surface full backend fields (manufacturerId picker, colors[], density/temps/etc).
5. `printing_batch_spool_form_sheet.dart` — cap rows at 50 (was 500); surface price + extra fields columns; show remaining-slots indicator.

### Backend semantics referenced

- `Hoomi-Modules/printing/docs/api/spools.md` and `repo_spool.go::WeightAdjustment` — PATCH sets absolute `weightUsed`, not delta.
- `Hoomi-Modules/printing/docs/api/print-jobs.md` and `repo_print_job.go` — `status` ∈ `{completed, failed, cancelled}`; `source` default 'manual'; `printerId` optional.
- `Hoomi-Modules/printing/docs/api/printers.md` and `repo_printer.go::TestConnectionRequest` — URL any form; backend normalizes.
- `Hoomi-Modules/printing/docs/api/materials.md` and `repo_filament.go` — full field list (18 fields, 11 optional scalars).
- `Hoomi-Modules/printing/docs/api/spools.md` batch — `count` 1-50.

</domain>

<decisions>
## Implementation Decisions

### Locked
- **Weight-adjust UX**: absolute `weightRemaining` slider+number picker, gauge preview, optional delta helper tucked behind "advanced" toggle. Matches backend `weightUsed` semantics per divergence #3.
- **Job fit-check**: disable Save button when `job.weightUsed > spoolRemaining`; surface inline hint per divergence #15.
- **Status enum**: dropdown with `{completed, failed, cancelled}` only (backend enum). Add help text: backend does not accept `pending`/`in_progress` from clients — auto-tracked jobs use `source='auto'`.
- **Printers URL**: support both `http(s)://` and `ws(s)://`; server normalizes to ws/wss internally. Add local regex check that we reject loopback/link-local BEFORE hitting `/printers/test` (matches SSRF protection per divergence #4).
- **Filament form**: full MaterialCreate/Update field set; show only fields user actually wants via section groups (basics, color, resin if type=resin, temps, costs).
- **Batch cap**: 50 rows; UI shows `12 / 50` indicator; "+" button disabled at cap.

### Discretion
- Filament form's "advanced" toggle exposes density/temps; keep "resin" fields behind type=='resin'.
- Batch sheet: add price column (single float input per row).
- No need to redesign spool-create screen — covered in phase 95-04.

</decisions>

<code_context>
## Files to modify

- `lib/features/printing/ui/widgets/printing_weight_adjust_sheet.dart` — major rewrite
- `lib/features/printing/ui/widgets/printing_job_form_sheet.dart` — enum + fit-check + source/printer
- `lib/features/printing/ui/widgets/printing_printer_form_sheet.dart` — URL accept + SSRF preflight
- `lib/features/printing/ui/widgets/printing_filament_form_dialog.dart` — full fields
- `lib/features/printing/ui/widgets/printing_batch_spool_form_sheet.dart` — cap 50 + UI

### Tests
- New widget tests for each sheet validating the constraints
- Existing `printing_job_form_sheet_test.dart`, `printing_filament_form_dialog_test.dart` extend with new test cases
- `printing_batch_spool_form_sheet_test.dart` already exists (95-04) — extend with cap-50 test
- `printing_weight_adjust_sheet_test.dart` already exists (95-04) — rewrite for absolute semantics

</code_context>

<deferred>
## Deferred (next phases)

- Manufacturers CRUD UI (98)
- Extra-field-defs CRUD UI (98)
- Printers list polling + bulk archive UI (98)
- Tests for controllers + screens (99)

</deferred>
