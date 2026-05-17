# Phase 18: Templates Screen — Context

**Gathered:** 2026-05-15
**Status:** Ready for planning
**Mode:** Smart Discuss (autonomous)

<domain>
## Phase Boundary

Add a standalone templates screen for creating and reusing item templates. The screen shows all user templates in a grid layout with full CRUD (create, edit, duplicate, delete) and a "create item from template" flow with a location picker.

API endpoints:
- `GET /templates` — paginated list
- `POST /templates` — create
- `PUT /templates/{id}` — edit
- `DELETE /templates/{id}` — delete
- `POST /templates/{id}/duplicate` — duplicate (inferred from ROADMAP "Duplicate template")
- `POST /templates/{id}/create-item` — create item from template with location

Models: `ItemTemplateSummary`, `ItemTemplateOut`, `ItemTemplateCreate`

Route: `/templates` added to router and module drawer.

</domain>

<decisions>
## Implementation Decisions

### Template List Layout
- **Layout:** Grid (`SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200)`) — matches `items_results_grid.dart` pattern
- **Card fields:** Template name + item-count badge (if API returns count) + placeholder icon
- **Empty state:** `EmptyStateView` with icon + "No templates yet" + "Create template" action button
- **Load strategy:** Paginated (`PaginatedController` pattern, page-based) — same as maintenance screen

### Template Form (Create / Edit)
- **Presentation:** Modal bottom sheet — consistent with `location_form_sheet.dart` and `maintenance_form_sheet.dart`
- **Fields:** Name (required) + Description (optional)
- **Reuse:** Single `TemplateFormSheet` widget handles both create and edit (different title)
- **Validation:** Inline `TextFormField` validator (empty name check)

### Template Card Actions
- **Primary tap:** Opens edit sheet (most common action)
- **Secondary actions:** `PopupMenuButton` (3-dot) on card — Edit, Duplicate, Delete, "Create item"
- **Delete:** `AlertDialog` confirm/cancel (matches `_confirmDelete` in `MaintenanceEntryCard`)
- **Duplicate:** Immediate, no confirmation — snackbar "Template duplicated"

### Create Item from Template Flow
- **Trigger:** "Create item" option in card's popup menu
- **Location picker:** Modal bottom sheet location picker (reuse `LocationPickerSheet`) → call `POST /templates/{id}/create-item`
- **After creation:** Navigate to new item detail (`AppRoutes.itemDetail(newItem.id)`) + snackbar "Item created from template"
- **Location:** Optional — allow null location

### Claude's Discretion
- Controller pattern: `TemplatesController` (`StateNotifier`) following `MaintenanceController` exactly
- Repository: `TemplatesRepository` with same `_guard` pattern as `MaintenanceRepository`
- Mutation-error listeners in `initState` (not in `build`) — prevents duplicate snackbars
- FAB for "New template" on templates screen
- `_isProtectedPath` in `app_router.dart` must cover `/templates/*`
- Module destination icon: `Icons.description_outlined`
- l10n key: `templatesModule`

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `items_results_grid.dart` — `GridView.builder` with `SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200)` pattern
- `maintenance_form_sheet.dart` — modal bottom sheet CRUD form; direct analog for `TemplateFormSheet`
- `location_form_sheet.dart` — second form sheet example
- `MaintenanceEntryCard` — card with `PopupMenuButton`, `AlertDialog` delete confirm, `ref.listenManual` in `initState`
- `MaintenanceController` / `MaintenanceRepository` — exact controller/repository pattern to follow
- `EmptyStateView`, `ErrorView`, `LoadingView` — core widgets for state rendering
- `navigation_destinations.dart` — `pinnedModuleDestinations` list to extend
- `app_router.dart` — `StatefulShellRoute.indexedStack` branches; add GoRoute for `/templates` inside existing branch 0 (not a new branch)
- `LocationPickerSheet` or equivalent from Phase 6/7 — for create-item location selection

### Key Patterns
- Mutation-error listener registered in `initState` via `ref.listenManual` (not `build`) — prevents duplicate snackbars on rebuild
- Delete confirmation uses `AlertDialog` with danger-colored confirm button (`colors.danger`)
- Snackbar shown AFTER await completes and `context.mounted` check
- `activeTab` / status filter state held in controller, not in widget

</code_context>

<specifics>
## Specific Requirements

- Template list is a **grid**, not a list (unlike maintenance screen which is a list)
- **Duplicate** action is instant with snackbar — no confirm dialog
- After "create item from template" succeeds → navigate to item detail (not stay on templates)
- Location is **optional** in the create-item flow
- FAB on templates screen for "New template" (same as maintenance screen FAB pattern)

</specifics>

<deferred>
## Deferred Ideas

None captured during discuss.

</deferred>
