---
phase: 43-items-list-completeness
status: partial
created: 2026-05-20
---

# Phase 43: Items List Completeness — Human UAT

## Status

total: 9
passed: 0
issues: 0
pending: 9
skipped: 0
blocked: 0

## Verification Items

### 1. #assetId search flow
expected: Type `#ABC123` in search bar — either navigates to item detail or shows "No item found for asset ID ABC123" snackbar
result: [pending]

### 2. Search tips sheet
expected: Tap info icon in search bar — bottom sheet opens with "Search Tips" title, rows including `#assetId` tip
result: [pending]

### 3. Custom-field filter UI
expected: Tap filter icon → custom-field section visible → tap "Add field filter" → dropdown populates with field names → chip appears in ActiveFilterChips after Apply
result: [pending]

### 4. Negate tags flow
expected: Select tags → toggle "Exclude selected tags" ON → Apply → tag chips show "NOT: tagName" prefix; items excluded from results
result: [pending]

### 5. ItemCard PopupMenuButton hidden in selection mode
expected: Long-press item to enter selection mode → no more_vert icon visible on ItemCard
result: [pending]

### 6. Save as Template from ItemCard
expected: Tap more_vert → "Save as Template" → SnackBar "Template saved." within 2s
result: [pending]

### 7. Duplicate from ItemCard
expected: Tap more_vert → "Duplicate Item" → DuplicateItemDialog opens → on confirm, list refreshes and SnackBar shows
result: [pending]

### 8. Export selected via BulkActionSheet
expected: Long-press item → "Choose action" → OutlinedButton "Export selected" visible → tap → share sheet opens with CSV file
result: [pending]

### 9. Photo filter and sort
expected: Filter "Only with photo" shows only items with photos; sort by Name changes order alphabetically
result: [pending]

## Summary

All 10 ITEMS requirements satisfied (ITEMS-01 through ITEMS-10). Automated code-path verification passed. Human testing required for UI rendering, API calls, and OS share sheet behavior.

**SC5 Note:** Export is CSV-only (intentional planning decision per CONTEXT.md). ITEMS-07 uses "or" — requirement is satisfied.
