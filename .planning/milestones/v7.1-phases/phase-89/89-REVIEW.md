---
phase: 89
reviewed: 2026-07-05T22:30:00Z
fixed_at: 2026-07-05T22:55:00Z
depth: standard
files_reviewed: 11
files_reviewed_list:
  - lib/features/printing/models/printing_models.dart
  - lib/features/printing/data/printing_repository.dart
  - lib/features/printing/data/printing_printers_controller.dart
  - lib/features/printing/data/printing_printer_detail_controller.dart
  - lib/features/printing/ui/printing_printers_list_screen.dart
  - lib/features/printing/ui/printing_printer_detail_screen.dart
  - lib/features/printing/ui/widgets/printing_printer_form_sheet.dart
  - lib/features/printing/ui/widgets/printing_printer_card.dart
  - lib/features/printing/ui/printing_dashboard_screen.dart
  - lib/core/routing/app_router.dart
  - lib/l10n/app_en.arb
findings:
  critical: 5
  major: 5
  minor: 3
  total: 13
fixed:
  critical: 5
  major: 5
  minor: 0
  total: 10
status: fixed
fix_commits:
  - 372d73f fix(89): MJ-03 localize printer card status
  - 064e9f2 fix(89): CR-02 + CR-03 + MJ-01 + MJ-02 + MJ-04 form sheet
  - af28257 fix(89): CR-05 + MJ-05 printers controller hardening
  - d384ea4 fix(89): CR-04 + CR-05 detail screen fixes
  - 1c7deed fix(89): CR-01 wire Add button to form sheet
  - 7f3eb77 fix(89): CR-03 omit empty apiKey from create body
  - b2cd308 fix(89): add 6 new printer ARB keys (en + ar)
---

# Phase 89: Code Review Report — Printers (Klipper/Moonraker)

**Reviewed:** 2026-07-05T22:30:00Z
**Fixed:** 2026-07-05T22:55:00Z
**Depth:** standard
**Files Reviewed:** 11
**Status:** fixed

> All 5 critical and 5 major findings remediated in 7 atomic commits on
> branch `gsd-reviewfix/89-686825`. Minor findings (MN-01, MN-02, MN-03)
> were not in scope for this fix pass.

## Summary

Phase 89 ships the Printer management flow (list, detail, form sheet, controllers, three-state apiKey, clearActiveSpool, dedicated /toggle endpoint, live status overlay). The data layer and divergence helpers are solid — `printerUpdateToJson` correctly expands the three-state apiKey and clearActiveSpool flags, `PrinterOut` only carries `hasApiKey: bool` (never the secret), and the dedicated `/toggle` endpoint is used. The security boundary (apiKey never round-tripped in responses, never logged) is respected.

The functional gaps were concentrated in the UI layer; all 10 critical + major findings have been addressed.

## Critical Issues

### CR-01: "Add printer" button is a stale Plan-02 placeholder — FIXED (1c7deed)

`PrintingPrinterFormSheet` is now opened directly from both the AppBar
action and the empty-state CTA. The stale `Padding(Text(...))` placeholder
and `ponytail:` comment are gone.

### CR-02: Form-sheet validators show literal "Cancel" as error text — FIXED (064e9f2)

Validators now use `printingPrinterNameRequired`,
`printingPrinterUrlRequired`, and the existing `invalidServerUrlError`
key. Two new ARB keys added (en + ar).

### CR-03: Form-sheet hides apiKey field in create mode — FIXED (7f3eb77, 064e9f2)

The apiKey `TextFormField` is rendered directly in create mode (no
SegmentedButton — there is no existing key to Keep/Clear). On the wire
side, `printerCreateToJson` (parallel to `printerUpdateToJson`) omits
`apiKey` from the create body when empty so the backend stores no key.

### CR-04: Detail screen renders "Save" as the API-key indicator — FIXED (d384ea4)

Indicator now uses `printingPrinterApiKeyStored` ("Stored") /
`printingPrinterApiKeyNotSet` ("Not set"). Two new ARB keys added.

### CR-05: List controller not refreshed after detail-screen delete — FIXED (d384ea4, af28257)

`PrintingPrintersController.deletePrinter(id)` (new) routes the delete
through the list controller and refreshes via `load()`. The detail
screen's `_confirmDelete` now calls into this method (spool pattern).
The detail controller's `delete()` is preserved for non-list callers.

## Major Issues

### MJ-01: Form-sheet `_onTestConnection` catches with raw `error.toString()` — FIXED (064e9f2)

Added file-local `_printerErrorMessage(l10n, error)` helper that extracts
`AppException.message` and falls back to
`printingPrinterSaveErrorSnackbar`. Mirrors the detail-screen helper.

### MJ-02: No success snackbar after create / update — FIXED (064e9f2)

After a successful save, the form sheet captures the parent
`ScaffoldMessenger` before pop, then shows
`printingPrinterCreatedSnackbar` / `printingPrinterUpdatedSnackbar`.
Capturing the messenger first avoids using a context that is gone after
the sheet closes.

### MJ-03: Printer card renders raw status string — FIXED (372d73f)

Lifted the 6-case status switch into
`lib/features/printing/ui/printer_status_label.dart` as
`localizedPrinterStatus()`. Both list row and detail-screen header card
use it.

### MJ-04: Form-sheet spool-picker dialog mislabels — FIXED (064e9f2)

Spool picker button label, dialog title, and empty fallback now use
`printingPrinterPickSpool` / `printingPrinterNoSpoolsAvailable`. Two new
ARB keys added.

### MJ-05: `createPrinter` load() failure flips mutationStatus — FIXED (af28257)

`load()` is now wrapped in its own `try/catch` inside `createPrinter` (and
inside the new `deletePrinter`). A load failure after a successful POST
no longer flips `mutationStatus` to failure and rethrows.

## Minor Issues (not fixed in this pass)

### MN-01: PopupMenuButton with a single delete item is overkill

### MN-02: Detail-screen `_onToggle` shows `printingPrinterSaveErrorSnackbar` on toggle failure

### MN-03: `_RunConnectionTest` has no in-flight guard

---

_Reviewed: 2026-07-05T22:30:00Z_
_Reviewer: gsd-code-reviewer_
_Depth: standard_
_Fixed: 2026-07-05T22:55:00Z_
_Fixer: gsd-code-fixer_