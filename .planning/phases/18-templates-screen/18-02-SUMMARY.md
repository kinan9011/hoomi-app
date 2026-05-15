---
phase: 18
plan: "18-02"
title: "TemplatesScreen + grid + TemplateCard widget"
subsystem: templates
tags: [ui, riverpod, grid, pagination, popup-menu]
dependency_graph:
  requires: [18-01]
  provides: [TemplatesScreen, TemplateCard, _ItemCountBadge]
  affects: [lib/l10n/app_en.arb, lib/l10n/app_ar.arb, lib/l10n/app_localizations.dart]
tech_stack:
  added: []
  patterns: [ConsumerStatefulWidget, ref.listenManual-in-initState, state-machine-body, SliverGridDelegateWithMaxCrossAxisExtent, NotificationListener-pagination]
key_files:
  created:
    - lib/features/templates/ui/templates_screen.dart
    - lib/features/templates/ui/widgets/template_card.dart
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/l10n/app_localizations.dart
    - lib/l10n/app_localizations_en.dart
    - lib/l10n/app_localizations_ar.dart
decisions:
  - "TemplateCard is ConsumerWidget (not ConsumerStatefulWidget) — ref.listenManual not needed because mutation errors are handled by TemplatesScreen's initState listener"
  - "l10n keys added as deviation (31 keys en + ar) — required for compile, plan 18-01 did not add them"
  - "Empty state wrapped in Center widget for proper vertical centering inside ListView-less body"
metrics:
  duration: "~15 minutes"
  completed: "2026-05-15"
  tasks_completed: 2
  files_count: 7
---

# Phase 18 Plan 02: TemplatesScreen + grid + TemplateCard widget Summary

**One-liner:** TemplatesScreen (4-state machine + grid + pagination + FAB) and TemplateCard (PopupMenuButton with 4 actions, delete AlertDialog, item-count badge) with full l10n coverage.

## Files Created/Modified

| File | Action | Description |
|------|--------|-------------|
| `lib/features/templates/ui/templates_screen.dart` | Created | TemplatesScreen ConsumerStatefulWidget — loads, shows states, renders grid |
| `lib/features/templates/ui/widgets/template_card.dart` | Created | TemplateCard + _ItemCountBadge + _TemplateAction enum |
| `lib/l10n/app_en.arb` | Modified | 31 new `templates*` keys added |
| `lib/l10n/app_ar.arb` | Modified | 31 Arabic translations added |
| `lib/l10n/app_localizations.dart` | Modified | Generated — new abstract getters |
| `lib/l10n/app_localizations_en.dart` | Modified | Generated — en implementations |
| `lib/l10n/app_localizations_ar.dart` | Modified | Generated — ar implementations |

## Acceptance Criteria

- [x] TemplatesScreen is a ConsumerStatefulWidget
- [x] initState calls addPostFrameCallback to trigger load()
- [x] initState registers ref.listenManual for mutationError snackbar
- [x] FAB is FloatingActionButton.extended with Icons.add_outlined and l10n.templatesCreateAction
- [x] FAB is null when templates.isEmpty (empty state or loading)
- [x] GridView uses SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200, childAspectRatio: 0.85)
- [x] ItemsPaginationFooter receives all 5 params including appendError: state.appendError
- [x] RefreshIndicator wraps the scrollable body
- [x] NotificationListener triggers loadMore() within 200px of bottom
- [x] _TemplateAction enum: edit, duplicate, createItem, delete (4 values)
- [x] PopupMenuButton items in order: Edit, Duplicate, Create item, Delete
- [x] Delete PopupMenuItem text and icon both use hoomiColors.danger
- [x] GestureDetector.onTap calls _showEditSheet
- [x] _confirmDelete shows AlertDialog with danger-colored confirm TextButton
- [x] _ItemCountBadge only renders when itemCount != null && itemCount! > 0
- [x] Card color: hoomiColors.surfaceVariant, elevation: 0, BorderSide(outlineVariant)
- [x] flutter analyze 0 errors on both files

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 2 - Missing] Added 31 templates l10n keys (en + ar)**
- **Found during:** Task 1 implementation
- **Issue:** All `templates*` l10n keys referenced in plan were absent from app_en.arb and app_ar.arb. Plan 18-01 added the data layer but not the string resources. Both files would fail to compile without these keys.
- **Fix:** Added all 31 keys from UI-SPEC copywriting contract to both ARB files; ran `flutter gen-l10n` to regenerate dart files.
- **Files modified:** lib/l10n/app_en.arb, lib/l10n/app_ar.arb, lib/l10n/app_localizations.dart, lib/l10n/app_localizations_en.dart, lib/l10n/app_localizations_ar.dart
- **Commit:** d8b784d

**2. [Rule 1 - Design] TemplateCard uses ConsumerWidget instead of ConsumerStatefulWidget**
- **Found during:** Task 2 implementation
- **Issue:** Plan spec suggested ConsumerStatefulWidget with ref.listenManual, but mutation errors for delete/duplicate are already handled by TemplatesScreen's initState listener. Adding a second listener in each card would cause duplicate snackbars for every visible card.
- **Fix:** Used ConsumerWidget; mutation-error feedback is centralized in TemplatesScreen.
- **Files modified:** lib/features/templates/ui/widgets/template_card.dart

## Known Stubs

| Stub | File | Reason |
|------|------|--------|
| `_showCreateSheet` body | templates_screen.dart:54 | TemplateFormSheet built in plan 18-03 (parallel wave) |
| `_showEditSheet` body | template_card.dart:19 | TemplateFormSheet built in plan 18-03 (parallel wave) |
| `_showLocationPicker` body | template_card.dart:24 | TemplateLocationPickerSheet built in plan 18-03 (parallel wave) |

These stubs are intentional and documented per plan: "Use TODO stubs for form sheet calls (wired in 18-04)".

## Verification Output

```
flutter analyze lib/features/templates/ui/
Analyzing ui...
No issues found! (ran in 1.7s)
```

grep checks:
- templatesControllerProvider: 8 references in templates_screen.dart (watch, load, loadMore×2, refresh×3, listenManual)
- PopupMenuButton: 1 match in template_card.dart
- SliverGridDelegateWithMaxCrossAxisExtent: 1 match with maxCrossAxisExtent: 200
- appendError: 1 match in templates_screen.dart (ItemsPaginationFooter param)

## Threat Mitigations Applied

- **T-18-04 (Spoofing):** AlertDialog requires explicit danger-colored button tap to confirm delete; Navigator.pop() called before deleteTemplate() to ensure dialog dismissed before state change.
- **T-18-06 (Info Disclosure):** mutationError snackbar checks if error is String; falls back to l10n.templatesCreateError for non-string errors — never exposes raw exception objects.

## Self-Check: PASSED

- [x] lib/features/templates/ui/templates_screen.dart — exists, TemplatesScreen confirmed
- [x] lib/features/templates/ui/widgets/template_card.dart — exists, TemplateCard confirmed
- [x] Commit d8b784d — Task 1 (TemplatesScreen + l10n)
- [x] Commit b331ced — Task 2 (TemplateCard)
- [x] flutter analyze: no issues
