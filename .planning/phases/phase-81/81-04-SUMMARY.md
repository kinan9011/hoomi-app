---
phase: 81
plan: "04"
subsystem: expenses
tags: [ui, screens, category, router, riverpod, flutter]
dependency_graph:
  requires:
    - lib/features/expenses/data/category_list_controller.dart
    - lib/features/expenses/data/category_form_controller.dart
    - lib/features/expenses/models/expenses_models.dart
  provides:
    - lib/features/expenses/ui/expenses_category_list_screen.dart
    - lib/features/expenses/ui/expenses_category_form_screen.dart
  affects:
    - lib/core/routing/app_router.dart
tech_stack:
  added: []
  patterns:
    - "Pre-flatten list: roots alphabetically, children after each root alphabetically"
    - "Dismissible(direction: endToStart) + EdgeInsetsDirectional.only(start:) for RTL"
    - "GridView.count with shrinkWrap+NeverScrollableScrollPhysics inside SingleChildScrollView"
    - "Semantics(label, selected, button) on swatch and icon cells"
    - "DropdownButtonFormField parent dropdown filtering self exclusion"
key_files:
  created:
    - lib/features/expenses/ui/expenses_category_list_screen.dart
    - lib/features/expenses/ui/expenses_category_form_screen.dart
  modified:
    - lib/core/routing/app_router.dart
decisions:
  - "Parent dropdown excludes only root categories where id != categoryId (no need to also filter children already having parentId == categoryId since those are not root categories)"
  - "Color swatch grid uses GridView.count(crossAxisCount:4) per UI-SPEC; icon grid uses crossAxisCount:5"
  - "DropdownButtonFormField.value used over initialValue — project-wide pattern (deprecated info only, not error)"
  - "create GoRoute declared before :id/edit as sibling routes to prevent path collision"
metrics:
  duration: "~20 minutes"
  completed: "2026-06-20"
  tasks_completed: 2
  files_created: 2
  files_modified: 1
---

# Phase 81 Plan 04: S4 CategoryListScreen + S5 CategoryFormScreen Summary

**One-liner:** S4 flat-hierarchy category list with swipe-delete confirmation sheet and S5 category form with 16-swatch color picker and 30-icon grid, plus 3 GoRouter category routes with AppRoutes constants.

## Tasks Completed

| # | Name | Commit | Key files |
|---|------|--------|-----------|
| 1 | S4 CategoryListScreen | `2ea142e` | expenses_category_list_screen.dart |
| 2 | S5 CategoryFormScreen + GoRouter wiring | `5976fc8` | expenses_category_form_screen.dart, app_router.dart |

## Deviations from Plan

None — plan executed exactly as written.

## Verification Results

- `flutter analyze lib/features/expenses/ui/ lib/core/routing/app_router.dart` — 0 errors (5 info-level warnings, all pre-existing or project-wide patterns)
- `flutter test test/app_smoke_test.dart` — 3/3 tests pass
- `grep -n "'create'" lib/core/routing/app_router.dart` — create route at line 726, before sibling :id/edit at line 730 (nested routes confirm create declared first)
- `grep -c "expensesCategories\|expensesCategoryCreate\|expensesCategoryEdit"` — 6 occurrences (3 constants + 3 route usages)
- `kCategoryColors` count: 16 confirmed via Python count
- `kCategoryIcons` count: 30 confirmed via Python count

## Known Stubs

None — screens wire to real providers (categoryListControllerProvider, categoryFormControllerProvider). No hardcoded empty data or placeholder text in rendered content.

## Threat Flags

None — T-81-07 (HEX parsing), T-81-08 (self-selection prevention), T-81-09 (categoryId path param) all mitigated as planned:
- `_hexToColor` only receives values from `kCategoryColors` preset list (controlled)
- Parent dropdown filters `c.parentId == null && c.id != widget.categoryId`
- `pathParameters['id']` passed directly to `categoryFormControllerProvider` family key

## Self-Check: PASSED

- [x] `lib/features/expenses/ui/expenses_category_list_screen.dart` — FOUND
- [x] `lib/features/expenses/ui/expenses_category_form_screen.dart` — FOUND
- [x] Commit `2ea142e` — FOUND
- [x] Commit `5976fc8` — FOUND
- [x] AppRoutes.expensesCategories, expensesCategoryCreate, expensesCategoryEdit — FOUND in app_router.dart
- [x] `_protectedPaths` updated with expensesCategories and expensesCategoryCreate — FOUND
