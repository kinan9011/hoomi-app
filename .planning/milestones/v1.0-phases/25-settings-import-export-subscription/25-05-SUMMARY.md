---
phase: 25
plan: "05"
subsystem: settings
tags: [ui, trash-screen, riverpod, l10n]
key-files:
  created:
    - lib/features/settings/ui/trash_screen.dart
  modified:
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - Used state.data.when() pattern (AsyncValue) consistent with RolesScreen
  - auth_error_banner import from features/auth/ui (not core/widgets — plan had wrong path)
metrics:
  duration: 8m
  completed: 2026-05-16
  screens_created: 1
  l10n_keys_added: 11
---

# Phase 25 Plan 05: TrashScreen Summary

TrashScreen ConsumerWidget wired to trashControllerProvider with full CRUD restore flow, l10n, and RefreshIndicator.

## Commits

| Task | Commit | Description |
|------|--------|-------------|
| T1 | 5a5d621 | feat(25-05): add TrashScreen — list, restore per-item, Restore All FAB, empty state |

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 3 - Blocking] Wrong auth_error_banner import path in plan**
- **Found during:** Task 1 — plan spec listed `core/widgets/auth_error_banner.dart`
- **Issue:** File lives at `features/auth/ui/auth_error_banner.dart`
- **Fix:** Corrected import path in trash_screen.dart
- **Files modified:** lib/features/settings/ui/trash_screen.dart

**2. [Rule 2 - Missing] l10n keys not yet defined**
- **Found during:** Task 1 — plan uses `l10n.trashTitle`, `l10n.trashEmpty`, etc. but no prior plan added them
- **Fix:** Added 11 trash l10n keys to all three l10n files (app_localizations.dart, _en.dart, _ar.dart)
- **Files modified:** lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart

## Self-Check

PASSED — `flutter analyze` 0 errors on trash_screen.dart + all l10n files.
