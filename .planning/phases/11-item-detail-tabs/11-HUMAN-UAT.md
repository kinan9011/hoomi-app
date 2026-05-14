---
status: partial
phase: 11-item-detail-tabs
source: [11-VERIFICATION.md]
started: 2026-05-14T15:00:00.000Z
updated: 2026-05-14T15:00:00.000Z
---

## Current Test

[awaiting human testing]

## Tests

### 1. Tab switching renders correct content
expected: Tapping each of the 5 tabs (Details, Maintenance, Lending, Activity, Condition History) renders the correct tab view with no visual glitches or blank screens
result: [pending]

### 2. Maintenance FAB opens form sheet, save creates entry
expected: FAB in Maintenance tab opens MaintenanceFormSheet; filling name and saving creates a new maintenance entry that appears in the list
result: [pending]

### 3. Swipe-to-delete shows confirmation and removes item
expected: Swiping a maintenance entry triggers confirmation dialog; confirming deletes from server and removes from list; server failure restores item with error SnackBar
result: [pending]

### 4. Lending FAB + required field validation
expected: FAB opens LendItemSheet; submitting without borrower name or lend date shows validation error; filling both and saving creates lending record
result: [pending]

### 5. Mark-returned changes chip from Active to Returned
expected: Swiping an active lending record and marking returned changes its chip label from Active to Returned without removing the row
result: [pending]

### 6. Activity filter chips filter and reset page
expected: Tapping Moves/Field Changes/Condition Changes filter chips clears existing list and fetches page 1 of filtered results
result: [pending]

### 7. Load-more button appends next page
expected: Tapping "Load More" in Activity tab appends next page of events; button disappears when all pages loaded
result: [pending]

### 8. Condition history color-coded timeline
expected: Condition entries display colored dots (green=New, blue=Good, yellow=Fair, red=Poor) in a read-only timeline with no edit or FAB controls
result: [pending]

## Summary

total: 8
passed: 0
issues: 0
pending: 8
skipped: 0
blocked: 0

## Gaps
