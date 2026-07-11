---
phase: 73-input-validation-security
plan: "01"
subsystem: android-manifest
tags: [security, android, deep-link, backup]
dependency_graph:
  requires: []
  provides: [hardened-android-manifest]
  affects: [android-build]
tech_stack:
  added: []
  patterns: [android-intent-filter-narrowing, allowBackup-disabled]
key_files:
  created: []
  modified:
    - android/app/src/main/AndroidManifest.xml
decisions:
  - "Used sibling <data> elements (not single element with two attributes) per Android intent filter AND semantics"
metrics:
  duration: "5 minutes"
  completed: "2026-06-14"
  tasks_completed: 1
  tasks_total: 1
---

# Phase 73 Plan 01: AndroidManifest Security Hardening Summary

**One-liner:** Disabled adb backup via `android:allowBackup="false"` and narrowed hoomi:// deep link to `subscription` host only.

## What Was Done

### Task 1: AndroidManifest SEC-11 + SEC-12

Two targeted edits to `android/app/src/main/AndroidManifest.xml`:

**SEC-11 — Disable ADB Backup:**
Added `android:allowBackup="false"` to the `<application>` element. This prevents `adb backup` from extracting app data (tokens, preferences, databases) from the device. Without this flag, Android defaults to `allowBackup="true"`, allowing any USB-connected host with adb access to dump the app's private data.

**SEC-12 — Narrow Deep Link Host:**
Added `<data android:host="subscription"/>` as a sibling element alongside the existing `<data android:scheme="hoomi"/>` inside the VIEW intent-filter. In Android, multiple `<data>` elements within the same `<intent-filter>` combine as AND conditions — so the filter now only matches URIs where scheme=hoomi AND host=subscription (i.e., `hoomi://subscription/*`). The previously broad `hoomi://*` match is eliminated, closing the intent hijacking surface.

## Files Modified

| File | Change |
|------|--------|
| `android/app/src/main/AndroidManifest.xml` | +3 lines: allowBackup=false on application, host=subscription on deep link data element |

## Must-Have Satisfaction

| Truth | Status |
|-------|--------|
| `android:allowBackup="false"` present on `<application>` | SATISFIED — grep returns 1 |
| `android:host="subscription"` in hoomi:// intent-filter | SATISFIED — grep returns 1 |
| No broad unscoped `hoomi://` handler remains | SATISFIED — host constraint added |
| No `android:allowBackup="true"` anywhere | SATISFIED — grep returns 0 |

## Commits

| Hash | Message |
|------|---------|
| 22faca3 | feat(73-01): harden AndroidManifest — SEC-11 + SEC-12 |

## Deviations from Plan

None — plan executed exactly as written.

## Threat Surface Scan

No new network endpoints, auth paths, file access patterns, or schema changes introduced. This plan only removes attack surface (backup exposure, broad intent filter match). No threat flags.

## Self-Check: PASSED

- `android/app/src/main/AndroidManifest.xml` — exists and contains both security attributes
- Commit 22faca3 — verified in git log
- No unexpected file deletions
