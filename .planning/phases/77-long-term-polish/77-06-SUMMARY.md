---
phase: 77-long-term-polish
plan: "06"
subsystem: routing/deep-links
tags: [deep-links, routing, android, ios, sec-12]
dependency_graph:
  requires: ["77-01"]
  provides: [deep-link-items, deep-link-locations, deep-link-shared]
  affects: [lib/app.dart, android/app/src/main/AndroidManifest.xml]
tech_stack:
  added: []
  patterns: [switch-on-host-deep-link, per-host-intent-filter]
key_files:
  created:
    - ios/Runner/apple-app-site-association
    - android/app/src/main/res/raw/assetlinks.json
  modified:
    - lib/app.dart
    - android/app/src/main/AndroidManifest.xml
decisions:
  - "Used switch(uri.host) replacing rigid if-guard to cleanly support multiple hosts"
  - "Kept sharedView navigation as string interpolation since AppRoutes.sharedView is a String constant not a method"
  - "Per-host intent-filter blocks satisfy SEC-12 — no host merging"
metrics:
  duration: "~8 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  files_changed: 4
---

# Phase 77 Plan 06: Deep Link Expansion (PROD-09) Summary

**One-liner:** Extended `_handleDeepLink` with switch(uri.host) for items/locations/shared; added 3 SEC-12-compliant Android intent-filters and iOS/Android Universal Links templates.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Extend _handleDeepLink for items, locations, shared | 3d1b4be | lib/app.dart |
| 2 | Add Android intent-filters + iOS/Android templates | bc8eae9 | AndroidManifest.xml, apple-app-site-association, assetlinks.json |

## What Was Built

### Task 1 — lib/app.dart

Replaced the rigid early-return if-guard (which only handled `subscription/confirm`) with a `switch(uri.host)` block covering four hosts:

- **subscription**: existing logic preserved — refreshes subscription status, navigates to dashboard, shows snackbar
- **items**: guards `pathSegments.isEmpty`, calls `router.go(AppRoutes.itemDetail(id))`
- **locations**: guards `pathSegments.isEmpty`, calls `router.go(AppRoutes.locationDetail(locationId))`
- **shared**: guards `pathSegments.isEmpty`, calls `router.go('${AppRoutes.sharedView}/$token')`
- **default**: logs unhandled host, returns without navigation

GoRouter redirect handles auth — no custom auth checks in `_handleDeepLink`.

### Task 2 — Android/iOS

**AndroidManifest.xml**: Three new separate `<intent-filter>` blocks added after the subscription filter, each with one host (SEC-12 compliance):
- `android:host="items"`
- `android:host="locations"`
- `android:host="shared"`

**ios/Runner/apple-app-site-association**: Template JSON for iOS Universal Links. Requires server hosting at `https://hoomi.app/.well-known/apple-app-site-association` and Associated Domains in Xcode. TEAMID is a placeholder.

**android/app/src/main/res/raw/assetlinks.json**: Template for Android App Links. Requires server hosting and SHA256 cert fingerprint replacement. `android:autoVerify` NOT added (only needed for HTTPS scheme App Links, not the custom `hoomi://` scheme).

## Deviations from Plan

None — plan executed exactly as written.

## Threat Model Coverage

| Threat ID | Mitigation Applied |
|-----------|-------------------|
| T-77-06-01 | `pathSegments.isEmpty` guard on all new cases |
| T-77-06-02 | GoRouter redirect enforces auth — no change needed in handler |
| T-77-06-03 | Accepted — custom scheme, no sensitive data in URL |
| T-77-06-04 | Three separate intent-filter blocks, one host each |

## Self-Check: PASSED

- lib/app.dart: exists, `case 'items'` count = 1
- AndroidManifest.xml: `android:host="items"` count = 1, `android:host="locations"` count = 1, `android:host="shared"` count = 1
- ios/Runner/apple-app-site-association: exists
- android/app/src/main/res/raw/assetlinks.json: exists
- flutter analyze lib/app.dart: No issues found
- Commits: 3d1b4be (Task 1), bc8eae9 (Task 2)
