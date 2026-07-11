---
phase: 45-reports-tools-shared-links
plan: "01"
subsystem: reports
tags: [label-sheet, advanced-options, state-management, riverpod]
dependency_graph:
  requires: []
  provides: [LabelSheetState-advanced-fields, LabelSheetCard-advanced-options]
  affects: [lib/features/reports/ui/controllers/label_sheet_controller.dart, lib/features/reports/ui/widgets/label_sheet_card.dart]
tech_stack:
  added: []
  patterns: [StateNotifier, ConsumerStatefulWidget, ExpansionTile, DropdownButtonFormField]
key_files:
  modified:
    - lib/features/reports/ui/controllers/label_sheet_controller.dart
    - lib/features/reports/ui/widgets/label_sheet_card.dart
decisions:
  - D-01: Advanced options in collapsible ExpansionTile below existing fields
  - D-02: Replace-Hoomi mode as DropdownButtonFormField with 5 named values
  - D-03: Numeric fields with parse guards per T-45-01-01 threat mitigation
  - D-04: RepaintBoundary preview uses new state values (qrSizePx, cols, sheetWidth/sheetHeight)
metrics:
  duration: ~10m
  completed: "2026-05-20"
  tasks_completed: 2
  tasks_total: 2
  files_modified: 2
---

# Phase 45 Plan 01: Label Sheet Advanced Options Summary

LabelSheetState expanded with 10 new A4-default fields; LabelSheetCard gains a collapsible "Advanced Options" ExpansionTile with 8 numeric fields, 5-mode replace dropdown, and conditional custom text field.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Expand LabelSheetState and LabelSheetController with advanced config fields | df8fd6d | label_sheet_controller.dart |
| 2 | Add Advanced Options ExpansionTile to LabelSheetCard | 0269bbc | label_sheet_card.dart |

## What Was Built

### Task 1 — label_sheet_controller.dart
Added 10 new fields to `LabelSheetState`:
- `sheetWidth` (default 210.0mm), `sheetHeight` (default 297.0mm) — A4 dimensions
- `rows` (default 4), `cols` (default 2) — grid layout
- `topMarginMm` (default 10.0), `leftMarginMm` (default 10.0) — page margins
- `qrSizePx` (default 80.0) — QR code render size
- `startPosition` (default 1) — label numbering start
- `replaceMode` (default 'none') — one of: none/all/hoomi-only/custom/regex
- `customReplaceText` (default '') — pattern/replacement for custom/regex modes

Added 10 setter methods to `LabelSheetController`. `setReplaceMode` auto-clears `customReplaceText` when switching away from custom/regex modes.

### Task 2 — label_sheet_card.dart
Added `ExpansionTile` with title "Advanced Options" after the columns segmented button. Children:
- Sheet width + height side-by-side numeric fields
- Rows + cols side-by-side integer fields
- Top margin + left margin side-by-side numeric fields
- QR size (px) + start position side-by-side fields
- `DropdownButtonFormField` with 5 replace-Hoomi modes
- Conditional `TextFormField` for custom/regex modes (shows label "Regex pattern" or "Replacement text")

`_QrLabelGrid` updated to accept `qrSizePx`, `sheetWidth`, `sheetHeight` as constructor parameters. Preview container dimensions scaled from mm at 72dpi. QR image size driven by `qrSizePx`.

SegmentedButton `onSelectionChanged` now syncs both `setColumns` and `setCols` to keep state consistent.

Helper methods `_numericField` and `_intField` added for DRY input field construction with correct keyboard types and input formatters.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] DropdownButtonFormField deprecated `value` property**
- **Found during:** Task 2 (dart analyze)
- **Issue:** `DropdownButtonFormField.value` deprecated after v3.33.0-1.0.pre — analyzer info warning
- **Fix:** Changed to `initialValue: state.replaceMode`
- **Files modified:** label_sheet_card.dart
- **Commit:** 0269bbc (included in same commit)

## Threat Mitigations Applied

| Threat ID | Applied |
|-----------|---------|
| T-45-01-01 | All 8 numeric/int onChanged callbacks wrap with `double.tryParse`/`int.tryParse` guard — malformed input silently ignored, state unchanged |

## Verification Results

1. `dart analyze label_sheet_controller.dart` → No issues found
2. `dart analyze label_sheet_card.dart` → No issues found
3. `grep -c "sheetWidth|sheetHeight|replaceMode" controller` → 15 (≥3)
4. `grep -c "ExpansionTile|Advanced Options" card` → 4 (≥2)
5. `grep -c "hoomi-only|regex|custom" card` → 8 (≥3)

## Self-Check: PASSED

- label_sheet_controller.dart: exists, contains sheetWidth/replaceMode/customReplaceText
- label_sheet_card.dart: exists, contains ExpansionTile/Advanced Options/hoomi-only
- Commits df8fd6d and 0269bbc both present in git log
