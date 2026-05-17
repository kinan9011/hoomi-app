---
status: partial
phase: 31-cross-cutting-real-time-updates-global-search-polish
source: [31-VERIFICATION.md]
started: "2026-05-17T18:30:00.000Z"
updated: "2026-05-17T18:30:00.000Z"
---

## Current Test

[awaiting human testing]

## Tests

### 1. WebSocket reconnection banner
expected: Disconnect network → banner appears in shell, reconnects when network restored
result: [pending]

### 2. Global search end-to-end
expected: Tap search icon → type query → results from server → tap result navigates to item
result: [pending]

### 3. Quick create FAB
expected: Tap FAB on dashboard → bottom sheet with item/location/tag → each option navigates correctly
result: [pending]

### 4. Keyboard shortcuts (desktop)
expected: Ctrl+F opens search, Ctrl+N opens quick create, Ctrl+S saves form, Ctrl+/ shows dialog
result: [pending]

### 5. macOS shortcut swap
expected: On macOS, Cmd replaces Ctrl for all shortcuts
result: [pending]

## Summary

total: 5
passed: 0
issues: 0
pending: 5
skipped: 0
blocked: 0

## Gaps
