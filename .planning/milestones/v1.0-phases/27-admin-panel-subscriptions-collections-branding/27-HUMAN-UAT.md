---
status: partial
phase: 27-admin-panel-subscriptions-collections-branding
source: [27-VERIFICATION.md]
started: 2026-05-17T03:40:00Z
updated: 2026-05-17T03:40:00Z
---

## Current Test

[awaiting human testing]

## Tests

### 1. 5-destination navigation smoke test
expected: AdminShell shows 5 rail destinations — Users, Unblock Requests, Subscriptions, Collections, Branding — and each navigates correctly
result: [pending]

### 2. AdminSubscriptionsScreen tabs + FAB + dialog
expected: Tiers tab shows FAB (+), tap opens _TierDialog with 4 fields; Users tab shows no FAB; bulk assign bar appears on user selection
result: [pending]

### 3. AdminCollectionsScreen delete flow
expected: Per-row delete button shows spinner during operation; confirm dialog appears before deletion
result: [pending]

### 4. AdminBrandingScreen form + image picker
expected: Form loads with App Identity, Support Links, Logo sections; tap "Upload logo" opens image picker; form saves correctly
result: [pending]

### 5. flutter analyze --no-fatal-infos exit 0
expected: flutter analyze --no-fatal-infos exits 0 across entire lib/ (no errors in production code)
result: [pending]

## Summary

total: 5
passed: 0
issues: 0
pending: 5
skipped: 0
blocked: 0

## Gaps
