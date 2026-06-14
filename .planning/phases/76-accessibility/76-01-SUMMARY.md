---
phase: 76-accessibility
plan: 01
subsystem: accessibility
tags: [a11y, semantics, l10n, talkback, voiceover]
dependency_graph:
  requires: []
  provides: [A11Y-01]
  affects: [dashboard, shopping, subscription_tracker, tags, printing, maintenance, calendar, shell, templates, food, supplies]
tech_stack:
  added: []
  patterns: [Semantics(label: l10n.key, button: true, child: GestureDetector/InkWell)]
key_files:
  created: []
  modified:
    - lib/l10n/app_en.arb
    - lib/l10n/app_ar.arb
    - lib/features/dashboard/ui/widgets/stat_card.dart
    - lib/features/dashboard/ui/widgets/recent_items_section.dart
    - lib/features/dashboard/ui/widgets/active_shopping_list_widget.dart
    - lib/features/shopping/ui/widgets/shopping_list_card.dart
    - lib/features/shopping/ui/widgets/shopping_item_row.dart
    - lib/features/shopping/ui/widgets/shopping_trip_item_row.dart
    - lib/features/shopping/ui/widgets/shopping_template_card.dart
    - lib/features/subscription_tracker/ui/widgets/subscription_card.dart
    - lib/features/subscription_tracker/ui/widgets/pause_subscription_sheet.dart
    - lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart
    - lib/features/tags/ui/widgets/tag_chip.dart
    - lib/features/tags/ui/widgets/tag_inline_editor.dart
    - lib/features/printing/ui/printing_spool_create_screen.dart
    - lib/features/maintenance/ui/widgets/maintenance_entry_card.dart
    - lib/features/calendar/ui/widgets/calendar_event_card.dart
    - lib/features/shell/widgets/collection_switcher.dart
    - lib/features/templates/ui/widgets/template_card.dart
    - lib/features/food/ui/food_item_create_screen.dart
    - lib/features/supplies/ui/supply_item_create_screen.dart
decisions:
  - "Use Semantics(label: l10n.key, button: true) wrapper over GestureDetector/InkWell; leave tooltipped IconButtons unwrapped (tooltip auto-bridges to semantics)"
  - "Reuse semanticsSelectTag for food and supplies category picker InkWells (closest semantic match for picker activation)"
metrics:
  duration: ~30 minutes
  completed: 2026-06-14
  tasks_completed: 3
  files_modified: 21
---

# Phase 76 Plan 01: Accessibility Semantics Wrappers Summary

Annotated 19+ widget files with `Semantics(label: l10n.key, button: true)` so TalkBack/VoiceOver announces a meaningful action label for every interactive GestureDetector and InkWell across dashboard, shopping, subscription_tracker, tags, printing, maintenance, calendar, shell, templates, food, and supplies modules.

## What Was Done

### Task 1: ARB keys
Added 17 new semantic label keys to both `app_en.arb` and `app_ar.arb`:
`semanticsOpenShoppingList`, `semanticsOpenShoppingItem`, `semanticsOpenShoppingTemplate`, `semanticsOpenSubscription`, `semanticsPauseSubscription`, `semanticsResumeSubscription`, `semanticsSelectTag`, `semanticsRemoveTag`, `semanticsOpenMaintenanceEntry`, `semanticsOpenCalendarEvent`, `semanticsSwitchCollection`, `semanticsOpenTemplate`, `semanticsOpenStatCard`, `semanticsOpenRecentItem`, `semanticsOpenActiveShoppingList`, `semanticsAddSpoolMaterial`, `semanticsOpenShoppingTrip`.

### Task 2: Dashboard + Shopping modules
Wrapped bare interactive widgets in 7 files: `stat_card.dart`, `recent_items_section.dart`, `active_shopping_list_widget.dart`, `shopping_list_card.dart`, `shopping_item_row.dart`, `shopping_trip_item_row.dart`, `shopping_template_card.dart`.

### Task 3: Remaining modules + spot-check
Wrapped bare interactive widgets in 10 plan-listed files. Also spot-checked food, recipes, supplies, notifications, admin:
- `food_item_create_screen.dart`: category picker `InkWell` wrapped with `semanticsSelectTag`
- `supply_item_create_screen.dart`: category picker `InkWell` wrapped with `semanticsSelectTag`
- recipes/notifications/admin: no bare `GestureDetector`/`InkWell` found

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Fixed missing closing paren in calendar_event_card.dart**
- Found during: Task 3 analyze run
- Issue: `InkWell` child parameter was at wrong indentation level, causing analyzer error "Expected to find ')'"
- Fix: Corrected indentation of `child: Padding(...)` inside `InkWell`
- Files modified: `lib/features/calendar/ui/widgets/calendar_event_card.dart`
- Commit: ded8fe8

**2. [Rule 1 - Bug] Fixed missing closing paren in template_card.dart**
- Found during: Task 3 analyze run
- Issue: `Container` child parameter was at wrong indentation level inside `GestureDetector`
- Fix: Corrected indentation of `Container` params and added missing closing paren
- Files modified: `lib/features/templates/ui/widgets/template_card.dart`
- Commit: ded8fe8

**3. [Rule 2 - Missing coverage] food and supplies category pickers**
- Found during: spot-check grep of food/supplies UI
- Issue: `food_item_create_screen.dart` and `supply_item_create_screen.dart` each had one bare `InkWell` for category picker with no Semantics ancestor
- Fix: Wrapped with `Semantics(label: l10n.semanticsSelectTag, button: true)` — reused existing key (closest semantic match)
- Files modified: `lib/features/food/ui/food_item_create_screen.dart`, `lib/features/supplies/ui/supply_item_create_screen.dart`
- Commit: ded8fe8

**4. [Note] printing_spool_create_screen.dart path**
- Plan referenced `lib/features/printing/ui/screens/printing_spool_create_screen.dart` but actual path is `lib/features/printing/ui/printing_spool_create_screen.dart` (no `screens/` subdirectory). File located and annotated correctly.

## Commits

| Hash | Description |
|------|-------------|
| c05c3b5 | feat(76-01): add 17 new accessibility semantic label keys to ARB locale files (Task 1) |
| 76b52dc | feat(76-01): add Semantics wrappers to dashboard and shopping interactive widgets (Task 2) |
| ded8fe8 | feat(76-01): add Semantics wrappers to subscription_tracker, tags, printing, maintenance, calendar, shell, templates (Task 3) |

## Known Stubs

None — all interactive widgets are wired to real callbacks; Semantics labels come from l10n (no hardcoded placeholders).

## Threat Flags

None — Semantics labels are action descriptions from l10n ARB files only; no PII or user-controlled content in label construction.

## Self-Check: PASSED

- All 17 ARB keys present in app_en.arb and app_ar.arb
- All plan-listed files contain `Semantics(` with `button: true`
- `flutter analyze` on all modified modules: zero errors
- Spot-check of food/recipes/supplies/notifications/admin completed; 2 bare InkWells found and wrapped
