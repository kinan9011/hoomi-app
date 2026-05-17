---
status: partial
phase: 13-item-form-missing-fields-parent-child
source: [13-VERIFICATION.md]
started: 2026-05-15T01:40:00+02:00
updated: 2026-05-15T01:40:00+02:00
---

## Current Test

[awaiting human testing]

## Tests

### 1. Full create-form smoke test
expected: Open create-item form. All new fields render: condition SegmentedButton (New/Good/Fair/Poor), assetId text field, parent item picker row, sync toggle (hidden until parent selected). Tap each field; they respond. Submit form and confirm no crash. Tap condition segments; correct value selected/deselected.
result: [pending]

### 2. Edit form pre-population
expected: Open an existing item that has parentId, assetId, soldTo, soldPrice, soldDate, condition, customFields, insuranceStart, insuranceEnd. Edit form shows all existing values pre-filled correctly in each field.
result: [pending]

### 3. 409 conflict snackbar
expected: Attempt to save an item whose name/asset-id conflicts with an existing item. Server returns 409 with `itemId` in response body. Snackbar appears with "View Item" action navigating to the conflicting item's detail screen.
result: [pending]

### 4. Sub-item locked parent banner
expected: Navigate to an item that was opened as a sub-item (parentId set in ItemFormArgs). Parent picker row shows locked HoomiCard banner (non-editable). Sync child items locations toggle visible. Parent cannot be changed.
result: [pending]

### 5. RTL layout validation
expected: Switch device/app locale to Arabic. Open item form. Custom fields Dismissible swipe direction is right-to-left (startToEnd). Delete background icon appears on the LEFT (not right). Parent picker chevron icon faces correct RTL direction.
result: [pending]

## Summary

total: 5
passed: 0
issues: 0
pending: 5
skipped: 0
blocked: 0

## Gaps
