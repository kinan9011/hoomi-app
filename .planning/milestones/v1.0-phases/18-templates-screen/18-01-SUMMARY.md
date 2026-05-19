---
phase: 18
plan: "18-01"
title: "Data layer: models, repository, controller"
subsystem: templates
tags: [data-layer, freezed, riverpod, state-notifier]
dependency_graph:
  requires: []
  provides: [TemplatesRepository, TemplatesController, TemplatesState, ItemTemplateSummary, ItemTemplateOut, TemplatesPage, TemplateCreateBody, TemplateUpdateBody]
  affects: [lib/features/items/models/item_models.dart]
tech_stack:
  added: []
  patterns: [StateNotifier, freezed, _guard, PaginatedController]
key_files:
  created:
    - lib/features/templates/data/templates_repository.dart
    - lib/features/templates/data/templates_controller.dart
  modified:
    - lib/features/items/models/item_models.dart
decisions:
  - "TemplateCreateBody/TemplateUpdateBody used (not TemplateCreateRequest — collision at line 734)"
  - "appendError kept separate from mutationError for ItemsPaginationFooter compatibility"
  - "clearAppendError bool flag added to TemplatesState.copyWith (extends MaintenanceState pattern)"
metrics:
  duration: "~10 minutes"
  completed: "2026-05-15"
  tasks_completed: 4
  files_count: 3
---

# Phase 18 Plan 01: Data layer — models, repository, controller Summary

**One-liner:** Freezed models + TemplatesRepository (6 endpoints, _guard) + TemplatesController (StateNotifier, paginated, full CRUD + duplicate + createItem)

## Files Created/Modified

| File | Action | Description |
|------|--------|-------------|
| `lib/features/items/models/item_models.dart` | Modified | Added 5 new Freezed models (Phase 18 section) |
| `lib/features/templates/data/templates_repository.dart` | Created | TemplatesRepository with 6 API methods |
| `lib/features/templates/data/templates_controller.dart` | Created | TemplatesController + TemplatesState + provider |

## Classes Defined

### item_models.dart (new)
- `ItemTemplateSummary` — id, name, description?, itemCount?, createdAt, updatedAt
- `ItemTemplateOut` — same shape as ItemTemplateSummary (full detail response)
- `TemplatesPage` — items (List<ItemTemplateSummary>), total, page, pageSize with @Default
- `TemplateCreateBody` — name (required), description? with @JsonKey(includeIfNull: false)
- `TemplateUpdateBody` — same fields as TemplateCreateBody

### templates_repository.dart
- `templatesRepositoryProvider` — Provider<TemplatesRepository>
- `TemplatesRepository` — 6 methods: fetchTemplates, createTemplate, updateTemplate, deleteTemplate, duplicateTemplate, createItemFromTemplate
- `_guard` — identical to MaintenanceRepository (DioException → ApiErrorMapper)

### templates_controller.dart
- `TemplatesLoadStatus` — enum: initial, loading, loaded, failure
- `TemplatesState` — plain Dart class with copyWith (clearError, clearMutationError, clearAppendError flags)
- `templatesControllerProvider` — StateNotifierProvider (no ..load() call)
- `TemplatesController` — load, loadMore, refresh, createTemplate (bool), updateTemplate (bool), deleteTemplate, duplicateTemplate, createItemFromTemplate (ItemSummary?)

## Deviations from Plan

**1. [Rule 2 - Missing] Added `clearAppendError` flag to copyWith**
- Found during: Task 3 implementation
- Issue: appendError is a separate field from mutationError/error; needs its own clear flag to properly reset on loadMore retry
- Fix: Added `bool clearAppendError = false` parameter to TemplatesState.copyWith, mirroring clearError/clearMutationError pattern
- Files: templates_controller.dart
- Commit: 134e3cc

All other tasks executed exactly as planned.

## Code-gen Output

`dart run build_runner build --delete-conflicting-outputs` — 178 outputs written, exit 0, 24s build time.

## Analyze Output

`flutter analyze lib/features/templates/ lib/features/items/models/item_models.dart` — No issues found.

## Threat Mitigations Applied

- **T-18-01:** `createItemFromTemplate` passes `const <String, dynamic>{}` when locationId is null — never serializes `{'locationId': null}`
- **T-18-03:** `loadMore()` guard checks `!hasMore || status == loading || isLoadingMore` before issuing request

## Self-Check: PASSED

- [x] lib/features/items/models/item_models.dart — exists, 5 new classes confirmed
- [x] lib/features/templates/data/templates_repository.dart — exists, 6 methods confirmed
- [x] lib/features/templates/data/templates_controller.dart — exists, all methods confirmed
- [x] Commits: 583e8fa, 0402118, 134e3cc
- [x] flutter analyze: no issues
