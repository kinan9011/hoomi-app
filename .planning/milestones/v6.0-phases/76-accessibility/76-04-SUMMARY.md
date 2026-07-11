---
phase: 76-accessibility
plan: "04"
subsystem: scanner
tags: [accessibility, scanner, l10n, mobile-ui]
dependency_graph:
  requires: [76-01]
  provides: [mobile-scanner-manual-entry]
  affects: [lib/features/scanner/ui/scanner_screen.dart, lib/l10n]
tech_stack:
  added: []
  patterns: [TextFormField overlay on camera Stack, GlobalKey<FormState> for manual entry validation]
key_files:
  created: []
  modified:
    - lib/features/scanner/ui/scanner_screen.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - Instruction text bottom adjusted from 120 to 88 to provide visual separation from new manual entry row
  - _manualController.clear() called after submit to reset field for next entry
  - SafeArea wraps the Positioned widget to respect device safe zones
metrics:
  duration: ~10 minutes
  completed: 2026-06-14
---

# Phase 76 Plan 04: Scanner Manual Barcode Entry (A11Y-04) Summary

**One-liner:** Always-visible TextFormField + FilledButton row overlaid at bottom of mobile camera Stack, wired to existing `_handleManualLookup` via new `_submitManual()`, with EN/AR l10n keys.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | Add scanner manual entry l10n keys to both locale files | 944d617 | app_en.arb, app_ar.arb |
| 2 | Add always-visible manual entry field to mobile scanner screen | 944d617 | scanner_screen.dart, app_localizations*.dart |

## Success Criteria Verification

- [x] `_manualController`, `_manualFormKey`, `_submitManual()` present in scanner_screen.dart
- [x] New `Positioned` with `TextFormField` and `FilledButton` in mobile Stack
- [x] `onFieldSubmitted` and `onPressed` both call `_submitManual()`
- [x] `_submitManual()` calls `_handleManualLookup()` which calls `_processValue()`
- [x] No toggle/flag — field always rendered in mobile branch
- [x] Both ARB files contain `scannerManualEntryHint` and `scannerManualEntrySubmit`
- [x] `flutter analyze` passes (0 errors, 5 pre-existing info warnings in unmodified code)
- [x] Smoke test passes (3/3)

## Deviations from Plan

None — plan executed exactly as written.

Pre-existing `use_build_context_synchronously` info warnings in `_processValue()` (lines 245–273) are outside the scope of this plan and were not introduced by these changes.

## Threat Surface Scan

No new network endpoints, auth paths, or trust boundary changes. Manual entry input flows through the existing `_processValue()` pipeline which already handles unknown/malformed barcodes via `ScanResultType.unknown`. T-76-04-02 (DoS via rapid submit) mitigated by pre-existing `_processing` flag.

## Self-Check: PASSED

- [x] lib/features/scanner/ui/scanner_screen.dart — exists, contains `_manualController`, `_submitManual`, `scannerManualEntryHint`
- [x] lib/l10n/app_en.arb — contains `scannerManualEntryHint` and `scannerManualEntrySubmit`
- [x] lib/l10n/app_ar.arb — contains `scannerManualEntryHint` and `scannerManualEntrySubmit`
- [x] Commit 944d617 — verified
