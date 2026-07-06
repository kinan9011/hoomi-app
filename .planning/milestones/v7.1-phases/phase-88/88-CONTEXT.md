# Phase 88: Foundations + Divergence Hardening - Context

**Gathered:** 2026-07-05
**Status:** Ready for planning
**Mode:** Auto-generated (infrastructure-only phase, smart discuss accepted agent's discretion)

<domain>
## Phase Boundary

Close the gap between the Flutter Printing frontend (`lib/features/printing/`) and the new `Hoomi-Modules/printing/docs/api/` reference. This phase is pure infrastructure — renames one path constant, hardens the existing repository's error mapping against 5 documented divergences (#2, #3, #15, #17, #26, #27), adds validation to two existing forms (spool weight-adjust, job status change), adds a query parameter to one existing endpoint, adds two missing analytics endpoints, adds new freezed models used by later phases, and adds new `PrintingApiPaths` constants used by later phases. No new screens.

## Scope Boundary

**In scope (this phase):**
- `PrintingApiPaths.extraFieldDefs` constant + downstream repo wiring
- Manufacturer delete 409 → typed `ManufacturerHasFilaments` error (divergence #2)
- Filament delete → typed `FilamentHasSpools` error (divergence #26)
- Spool `weightUsed` adjust-weight sheet validation (0 ≤ input ≤ weightTotal − weightUsed) — divergences #3, #15
- Print job status change confirm dialog warns about spool `weightUsed` adjustment — divergences #16, #17
- Spool jobs endpoint passes `?limit=N` — divergence #14
- Analytics repo: `/analytics/costs` and `/analytics/time` endpoints + models — divergence #24
- Repository error mapping by HTTP status only — divergence #27
- New freezed models: `Settings`, `DashboardConfig`, `WeightHistoryEntry`, `BulkOperationResult`
- New `PrintingApiPaths`: `printers`, `printers/{id}/test`, `printers/{id}/toggle`, `settings`, `dashboard-config`, `backup/export`, `backup/import`, `spools/bulk`, `spools/batch`, `spools/{id}/weight-history`

**Out of scope (later phases):**
- Printer screens (89), settings screen (90), dashboard-config UI (90), weight history UI (91), bulk UI (91), batch UI (91), backup UI (92), labels (92), events (92)

</domain>

<decisions>
## Implementation Decisions

### the agent's Discretion

All implementation choices for this phase are at the agent's discretion — pure infrastructure phase with no user-facing behavior. Specific choices to make during plan-phase:

- **Pagination limit default** (FOUND-06): use a sensible default like 50 (matches typical mobile page sizes used elsewhere in the app); make the constant configurable on the repository method.
- **Weight-adjust sheet validation placement** (FOUND-04): add to the existing controller's submit handler (already validates input) — no new widget needed unless the existing one lacks the `weightTotal - weightUsed` cap.
- **Confirm dialog wording** (FOUND-05): existing job status change uses a confirm dialog; add a single sentence warning line — do not introduce a new design pattern.
- **New analytics endpoint models** (FOUND-07): minimal freezed models matching the `divergences.md` shape (note divergence #24: `byPrinter` always present, use `hasPrinters` boolean to distinguish empty-vs-no-printers).
- **Error mapping refactor** (FOUND-08): classify by HTTP status; existing substring matching becomes vestigial — remove it cleanly rather than layering.
- **FOUND-01 caveat**: the current `PrintingApiPaths` file has NO `extraFields` constant. The rename requirement is moot — implement as "add `extraFieldDefs` constant pointing at `/api/v1/printing/extra-field-defs`" rather than a rename.

</decisions>

## Existing Code Insights

### Reusable Assets
- `lib/core/api/printing_api_paths.dart` — current path constants file; this is where FOUND-10's new constants go.
- `lib/features/printing/data/printing_repository.dart` — `_guard()` helper already classifies some errors; refactor target for FOUND-08.
- `lib/features/printing/models/printing_models.dart` — existing freezed models; append new ones here (FOUND-09).

### Established Patterns
- Repository methods use `_guard()` for error mapping (per existing pattern).
- Freezed models live in `printing_models.dart` + generated `.freezed.dart` / `.g.dart`.
- Confirm dialogs in printing UI follow existing pattern (job status change already has one).
- Forms in printing feature use `PrintingFormShell` and existing controllers — extend, don't replace.

### Integration Points
- New freezed models → consumed by Phase 89-92 repositories.
- New `PrintingApiPaths` → consumed by Phase 89-92 repositories.
- Fixed error mapping → consumed by every existing repository call site (compile-clean refactor required).

</code_context>

<specifics>
## Specific Ideas

- Document source for each divergence addressed: cite `Hoomi-Modules/printing/docs/api/divergences.md` in code comments where the divergence is handled, so future readers can trace why.
- For FOUND-08 (error mapping), preserve existing typed error names where possible to minimize blast radius.

</specifics>

<deferred>
## Deferred Ideas

None — phase boundary is strict (infrastructure only).

</deferred>