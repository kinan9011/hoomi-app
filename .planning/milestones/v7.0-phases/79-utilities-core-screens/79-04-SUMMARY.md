---
phase: 79
plan: 04
subsystem: utilities
tags: [devices, riverpod, flutter, l10n, routing]
dependency_graph:
  requires: [79-01]
  provides: [device-list-screen, device-list-controller]
  affects: [app_router, l10n]
tech_stack:
  added: []
  patterns: [StateNotifierProvider.autoDispose.family, optimistic-delete, Dismissible, AlertDialog-StatefulWidget]
key_files:
  created:
    - lib/features/utilities/data/utilities_device_list_controller.dart
    - lib/features/utilities/ui/utilities_device_list_screen.dart
  modified:
    - lib/core/routing/app_router.dart
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "Used StatefulWidget (not ConsumerStatefulWidget) for _DeviceDialog — dialog passes onSave callback, not provider access"
  - "onSaveError callback instead of rethrow pattern: dialog closes on error and parent SnackBar shows"
  - "separatorBuilder uses named params (context2, index2) to satisfy no_leading_underscores_for_local_identifiers lint"
metrics:
  duration: "~25 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 2
  files_modified: 6
---

# Phase 79 Plan 04: Device List Screen + Controller Summary

Device list feature for a utility meter: add, edit, delete devices connected to a meter via FAB dialog and swipe-to-delete with bottom sheet confirmation.

## Tasks Completed

| # | Task | Commit | Files |
|---|------|--------|-------|
| 1 | DeviceListController | ea39a40 | utilities_device_list_controller.dart |
| 2 | Device list screen + router + l10n | ea39a40 | utilities_device_list_screen.dart, app_router.dart, app_en.arb, app_ar.arb |

## What Was Built

**DeviceListController** (`autoDispose.family<String>`):
- `load()`: fetches devices, sets loading/loaded/empty/failure status, DioException cancel guard
- `refresh()`: resets to initial and calls load
- `add(MeterDeviceCreate)`: calls createDevice, prepends returned item to list
- `rename(deviceId, MeterDeviceUpdate)`: calls updateDevice, replaces matching item in-place
- `delete(deviceId)`: optimistic splice — removes immediately, rolls back on API error
- `clearBackgroundError()`: clears background error flag

**UtilitiesDeviceListScreen** (`ConsumerWidget`):
- Three state guards: loading (empty list) → LoadingView, failure (empty list) → ErrorView, empty status → empty state with FAB
- Data view: `ListView.separated` with `Dismissible` rows (swipe endToStart)
- `confirmDismiss` → `_showDeleteSheet` bottom sheet (returns `bool?`)
- `onDismissed` → controller.delete (optimistic)
- `ListTile` with leading icon, title (Semantics button), subtitle (power + notes), trailing chevron
- Row tap → `_showDeviceDialog` pre-filled for edit

**_DeviceDialog** (`StatefulWidget`):
- Fields: name (required, autofocus), powerWatts (optional, decimal keyboard), notes (optional, 2 lines)
- Name validation: shows errorText, blocks submit
- Submitting state: spinner replaces save label, buttons disabled
- onSave callback + onSaveError callback pattern — dialog closes on error, parent shows SnackBar

**app_router.dart**:
- Import added for `UtilitiesDeviceListScreen`
- GoRoute `path: 'devices'` added nested inside `meters/:id` routes

**L10n** (25 keys each in app_en.arb + app_ar.arb):
- `utilitiesDevicesTitle`, `utilitiesDevicesEmpty`, `utilitiesDevicesEmptyBody`
- `utilitiesAddDeviceTooltip`, `utilitiesDeviceNameLabel/Hint/Required`
- `utilitiesDevicePowerLabel/Hint`, `utilitiesDeviceNotesLabel/Hint`
- `utilitiesDeviceAddTitle`, `utilitiesDeviceRenameTitle`, `utilitiesDeviceSave`, `utilitiesDeviceSaveError`
- `utilitiesDeleteDeviceTitle/Body/Confirm/Cancel/Success/Error`, `utilitiesDevicesLoadError`

## Deviations from Plan

None — plan executed exactly as written. The following was pre-done by parallel plans and required no modification:
- `AppRoutes.utilitiesDevices(id)` constant already present (79-02/03 added it)
- Devices action row already in `utilities_meter_detail_screen.dart` (79-02/03 added it)
- Import block in app_router.dart only needed `UtilitiesDeviceListScreen` added

## Known Stubs

None. No hardcoded mock data or placeholders in any file.

## Threat Flags

None. No new trust boundaries introduced beyond those in the plan's threat model (T-79-04-01 through T-79-SC).

## Self-Check: PASSED

- FOUND: lib/features/utilities/data/utilities_device_list_controller.dart
- FOUND: lib/features/utilities/ui/utilities_device_list_screen.dart
- FOUND: deviceListControllerProvider (1 occurrence in controller)
- FOUND: utilitiesDevicesTitle (1 occurrence in app_en.arb)
- FOUND: devices (2 occurrences in app_router.dart)
- FOUND: commit ea39a40
