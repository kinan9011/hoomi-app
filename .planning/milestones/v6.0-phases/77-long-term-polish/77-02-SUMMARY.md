---
phase: 77-long-term-polish
plan: "02"
subsystem: security
tags: [biometric, local_auth, admin, SEC-17]
dependency_graph:
  requires: []
  provides: [BiometricGate]
  affects: [lib/features/admin/ui/admin_instance_settings_screen.dart]
tech_stack:
  added: [local_auth ^2.3.0]
  patterns: [StatefulWidget gate, graceful degradation, platform permission declarations]
key_files:
  created:
    - lib/core/biometric/biometric_gate.dart
  modified:
    - pubspec.yaml
    - pubspec.lock
    - android/app/src/main/kotlin/com/swovo/hoomi/MainActivity.kt
    - android/app/src/main/AndroidManifest.xml
    - ios/Runner/Info.plist
    - lib/features/admin/ui/admin_instance_settings_screen.dart
decisions:
  - "Wrap body Column (not Scaffold) so AppBar remains visible during locked state"
  - "Graceful degradation: _unavailable=true on PlatformException or unsupported device — content shown rather than blocking admin"
  - "biometricOnly: false to allow PIN/pattern fallback and prevent lockout"
metrics:
  duration: "~10 minutes"
  completed: "2026-06-14"
  tasks_completed: 2
  files_modified: 6
  files_created: 1
requirements: [SEC-17]
---

# Phase 77 Plan 02: Biometric Gate (SEC-17) Summary

Biometric / device-PIN gate for admin instance settings screen via `local_auth ^2.3.0`.
`BiometricGate` wraps the admin settings body; graceful degradation on unsupported devices.

## Tasks Completed

| Task | Description | Commit |
|------|-------------|--------|
| 1 | Add local_auth, upgrade FlutterFragmentActivity, add platform permissions | 5cdf6fb |
| 2 | Create BiometricGate widget, apply to admin instance settings screen | e7a007b |

## What Was Built

**BiometricGate** (`lib/core/biometric/biometric_gate.dart`): StatefulWidget that:
- Calls `_authenticate()` immediately in `initState()`
- Checks `canCheckBiometrics` and `isDeviceSupported()`; if neither true, sets `_unavailable = true` (shows content immediately)
- Calls `local_auth.authenticate()` with `biometricOnly: false` (PIN/pattern fallback allowed)
- On success: shows child widget
- On PlatformException or any exception: degrades gracefully (shows child)
- On failure/cancel: shows locked UI — lock icon, "Authentication required", "Try Again" `ElevatedButton`

**Platform changes:**
- `pubspec.yaml`: `local_auth: ^2.3.0` added
- `MainActivity.kt`: `FlutterActivity` → `FlutterFragmentActivity` (required for biometric dialog overlay on Android)
- `AndroidManifest.xml`: `USE_BIOMETRIC` permission added
- `ios/Runner/Info.plist`: `NSFaceIDUsageDescription` added

**Applied to:** `admin_instance_settings_screen.dart` body wrapped with `BiometricGate(child: Column(...))`.

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed curly_braces_in_flow_control_structures lint violations**
- **Found during:** Task 2 verification (`flutter analyze`)
- **Issue:** 3 `if (mounted) setState(...)` calls without surrounding braces violated `curly_braces_in_flow_control_structures` rule
- **Fix:** Wrapped all `if (mounted)` bodies in explicit `{}`
- **Files modified:** `lib/core/biometric/biometric_gate.dart`
- **Commit:** e7a007b (included in same commit)

## Known Stubs

None. BiometricGate invokes the real `local_auth` platform channel.

## Threat Flags

None. All introduced surfaces match the threat model in the plan (T-77-02-01 through T-77-02-SC).

## Self-Check: PASSED

- lib/core/biometric/biometric_gate.dart: FOUND
- lib/features/admin/ui/admin_instance_settings_screen.dart: FOUND
- Commit 5cdf6fb: FOUND
- Commit e7a007b: FOUND
- flutter analyze: 0 issues
