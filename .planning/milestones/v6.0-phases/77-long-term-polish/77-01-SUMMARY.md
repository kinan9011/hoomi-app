---
phase: 77-long-term-polish
plan: "01"
subsystem: auth
tags: [security, session-timeout, lifecycle]
dependency_graph:
  requires: []
  provides: [session-inactivity-timeout]
  affects: [lib/app.dart]
tech_stack:
  added: []
  patterns: [WidgetsBindingObserver, SharedPreferences epoch timestamp]
key_files:
  created: []
  modified:
    - lib/app.dart
decisions:
  - "Write timestamp on both paused and inactive states to cover partial background transitions"
  - "Skip logout when not AuthStatus.authenticated to prevent redirect loops on login screen"
  - "Silent redirect via logout() — no dialog; GoRouter redirect handles navigation"
metrics:
  duration: "5 minutes"
  completed: "2026-06-14"
---

# Phase 77 Plan 01: Session Inactivity Timeout (SEC-16) Summary

**One-liner:** 15-minute background session timeout via WidgetsBindingObserver + SharedPreferences epoch timestamp in root app state.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Add WidgetsBindingObserver and session timeout logic | a985fcb | lib/app.dart |

## What Was Built

`_HoomiAppState` in `lib/app.dart` now mixes in `WidgetsBindingObserver`:

- `initState`: registers observer via `WidgetsBinding.instance.addObserver(this)`
- `dispose`: removes observer via `WidgetsBinding.instance.removeObserver(this)`
- `didChangeAppLifecycleState`: calls `_writeTimestamp()` on `paused`/`inactive`, calls `_checkSessionTimeout()` on `resumed`
- `_writeTimestamp()`: stores `DateTime.now().millisecondsSinceEpoch` to SharedPreferences key `last_active_timestamp`
- `_checkSessionTimeout()`: guards on `AuthStatus.authenticated`, reads stored timestamp, calls `logout()` if elapsed > 15 minutes

Constants added: `_kSessionTimeoutKey = 'last_active_timestamp'`, `_kTimeoutMs = 15 * 60 * 1000`.

## Deviations from Plan

None - plan executed exactly as written.

## Threat Model Compliance

| Threat | Mitigation |
|--------|-----------|
| T-77-01-01: Elevation of Privilege | AuthStatus.authenticated guard in `_checkSessionTimeout()` prevents logout loop on login screen |
| T-77-01-02: Spoofing of timestamp | Accepted — manipulation only causes premature logout, no privilege gain |

## Known Stubs

None.

## Threat Flags

None — no new network endpoints, auth paths, or schema changes introduced.

## Self-Check: PASSED

- lib/app.dart: modified and committed at a985fcb
- `flutter analyze lib/app.dart`: No issues found
- `_kSessionTimeoutKey` constant present
- `WidgetsBindingObserver` mixin applied
- `didChangeAppLifecycleState`, `_writeTimestamp`, `_checkSessionTimeout` all present
