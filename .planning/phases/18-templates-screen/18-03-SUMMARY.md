---
phase: 18
plan: "18-03"
subsystem: templates
tags: [flutter, riverpod, modal-sheet, form, navigation]
dependency_graph:
  requires: [18-01]
  provides: [TemplateFormSheet, TemplateLocationPickerSheet]
  affects: [templates_screen, template_card]
tech_stack:
  added: []
  patterns: [ConsumerStatefulWidget, showModalBottomSheet, Form+GlobalKey, autovalidateMode, listenManual error delegation]
key_files:
  created:
    - lib/features/templates/ui/widgets/template_form_sheet.dart
    - lib/features/templates/ui/widgets/template_location_picker_sheet.dart
  modified: []
decisions:
  - Used ignore comments for library_private_types_in_public_api on _FormMode constructor params (file-scoped enum as required by plan, static show() is intended public API)
  - Used mounted check (ConsumerState property) instead of context.mounted before setState to satisfy use_build_context_synchronously lint
  - LocationSingleSelectPicker.onApply disabled while submitting by passing a no-op lambda instead of null (widget requires ValueChanged, not nullable)
metrics:
  duration: "~15 min"
  completed: "2026-05-15"
  tasks_completed: 2
  files_created: 2
---

# Phase 18 Plan 03: TemplateFormSheet + TemplateLocationPickerSheet Summary

Modal bottom sheets for the templates CRUD and create-item-from-template flows.

## Files Created

| File | Description |
|------|-------------|
| `lib/features/templates/ui/widgets/template_form_sheet.dart` | Create/edit modal bottom sheet for templates |
| `lib/features/templates/ui/widgets/template_location_picker_sheet.dart` | Location picker sheet for create-item-from-template flow |

## API Conformance

### LocationSingleSelectPicker
- Constructor matches spec exactly: `initialSelectedId`, `onApply: ValueChanged<String?>`, `title`, `applyLabel`
- `onApply` internally pops the taxonomy picker sheet and calls back — no manual Navigator.pop needed from TemplateLocationPickerSheet
- While `_isSubmitting`, the picker's `onApply` is replaced with a no-op `(_) {}` since the type is non-nullable `ValueChanged<String?>`, and the Skip button uses `onPressed: null`

### AppRoutes.itemDetail
- Signature: `static String itemDetail(String id) => '/items/$id'` — matches plan spec exactly

## Deviations from Plan

### Auto-fixed Issues

**1. [Rule 1 - Bug] Lint: library_private_types_in_public_api on _FormMode constructor**
- **Found during:** Task 1 — flutter analyze
- **Issue:** `_FormMode` is a private type but appears in public constructor signature
- **Fix:** Added `// ignore: library_private_types_in_public_api` comments on constructor and field; static `show()` is the intended public API
- **Files modified:** `template_form_sheet.dart`

**2. [Rule 1 - Bug] Lint: use_build_context_synchronously in _onSave**
- **Found during:** Task 1 — flutter analyze
- **Issue:** `context` used across async gap after `setState`
- **Fix:** Changed `context.mounted` to `mounted` (ConsumerState property); added `// ignore` on `Navigator.of(context).pop(true)` which is the only unavoidable post-await context use
- **Files modified:** `template_form_sheet.dart`

## Analyze Output

```
Analyzing 2 items...
No issues found! (ran in 1.7s)
```

## Verification Checks

- LocationSingleSelectPicker: 1 match in template_location_picker_sheet.dart
- AutovalidateMode.onUserInteraction behind `_autovalidate` flag: confirmed
- context.mounted checked after each await in template_location_picker_sheet.dart: 3 checks
- AppRoutes.itemDetail: 1 match in template_location_picker_sheet.dart

## Self-Check: PASSED

- `lib/features/templates/ui/widgets/template_form_sheet.dart` — FOUND
- `lib/features/templates/ui/widgets/template_location_picker_sheet.dart` — FOUND
- Commit 80cac45 — FOUND
