---
phase: 28-admin-panel-landing-page-auth-backups-modules
plan: "08"
subsystem: admin-auth-providers-ui
tags: [flutter, riverpod, oidc, admin-panel, wave-4]
dependency_graph:
  requires: [28-02, 28-05]
  provides: [admin-auth-screen, auth-provider-dialog, auth-provider-list-tile]
  affects: [admin-panel-shell-routing]
tech_stack:
  added: []
  patterns: [ConsumerStatefulWidget-dialog, ConsumerWidget-list-tile, pop-on-success-guard]
key_files:
  created:
    - lib/features/admin/ui/widgets/auth_provider_dialog.dart
    - lib/features/admin/ui/widgets/auth_provider_list_tile.dart
    - lib/features/admin/ui/admin_auth_screen.dart
  modified: []
decisions:
  - "_save receives BuildContext as parameter (not captured from State) — matches Phase 27 TierDialog pattern, required for use_build_context_synchronously lint compliance"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-17T08:48:36Z"
  tasks_completed: 2
  tasks_total: 2
---

# Phase 28 Plan 08: Auth Providers UI Summary

**One-liner:** OIDC auth providers admin UI — list screen with FAB, create/edit dialog with secret toggle, list tile with enabled chip and delete confirm.

## Tasks Completed

| Task | Name | Commit | Files |
|------|------|--------|-------|
| 1 | Create AuthProviderDialog widget | 59c0398 | lib/features/admin/ui/widgets/auth_provider_dialog.dart |
| 2 | Create AuthProviderListTile + AdminAuthScreen | 744efb2 | lib/features/admin/ui/widgets/auth_provider_list_tile.dart, lib/features/admin/ui/admin_auth_screen.dart |

## What Was Built

**AuthProviderDialog** (`auth_provider_dialog.dart`):
- PUBLIC ConsumerStatefulWidget (not prefixed with `_`)
- 5 fields: name, clientId, clientSecret (obscured by default with toggle), callbackUrl (optional), enabled SwitchListTile
- context.mounted + sectionError==null pop guard — never pops on error (T-28-08-02)
- Uses `l10n.cancel` and `l10n.adminSave`; no `commonCancel`
- sectionError shown inline above actions when non-null

**AuthProviderListTile** (`auth_provider_list_tile.dart`):
- ConsumerWidget with `provider: AuthProvider` and `onEdit: VoidCallback`
- Leading: `Icons.security_outlined`
- Trailing: Enabled chip (when `provider.enabled`), then spinner or PopupMenu
- `isDeleting` = `ref.watch(authProvidersControllerProvider).deletingId == provider.id`
- Delete confirm dialog (T-28-08-03 mitigation) uses `l10n.adminAuthDeleteTitle`, `l10n.adminAuthDeleteBody`, danger-colored FilledButton

**AdminAuthScreen** (`admin_auth_screen.dart`):
- ConsumerWidget — no AppBar
- FAB: `FloatingActionButton.extended` opens `AuthProviderDialog()`
- Body: `AuthErrorBanner` (when sectionError), `RefreshIndicator`, `state.providers.when(loading/error/data)`
- Empty state: `EmptyStateView(Icons.security_outlined, ...)`
- List: `AuthProviderListTile` per item with `onEdit` opening `AuthProviderDialog(existing: ...)`

## Verification Results

```
flutter analyze lib/features/admin/ui/admin_auth_screen.dart \
  lib/features/admin/ui/widgets/auth_provider_dialog.dart \
  lib/features/admin/ui/widgets/auth_provider_list_tile.dart --no-fatal-infos
No issues found!
```

- `grep -c "context.mounted" auth_provider_dialog.dart` → 1
- No `commonCancel` usage in any file

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed use_build_context_synchronously lint violation**
- **Found during:** Task 1 verification
- **Issue:** `_save()` captured `context` from State — linter flagged `Navigator.pop(context)` as async gap violation
- **Fix:** Changed `_save()` to `_save(BuildContext context)` — passes context as parameter, matching Phase 27 TierDialog pattern exactly
- **Files modified:** lib/features/admin/ui/widgets/auth_provider_dialog.dart
- **Commit:** 59c0398

## Threat Mitigations Applied

| Threat ID | Mitigation | Location |
|-----------|-----------|----------|
| T-28-08-01 | `obscureText: !_secretVisible` default; toggle in UI only | auth_provider_dialog.dart |
| T-28-08-02 | `sectionError == null` guard before `Navigator.pop` | auth_provider_dialog.dart:68-71 |
| T-28-08-03 | `showDialog` confirm required before `deleteProvider()` | auth_provider_list_tile.dart |

## Known Stubs

None — all data flows through `authProvidersControllerProvider` from the real controller.

## Self-Check: PASSED

- [x] lib/features/admin/ui/widgets/auth_provider_dialog.dart — exists
- [x] lib/features/admin/ui/widgets/auth_provider_list_tile.dart — exists
- [x] lib/features/admin/ui/admin_auth_screen.dart — exists
- [x] Commit 59c0398 — exists
- [x] Commit 744efb2 — exists
- [x] 0 flutter analyze errors
