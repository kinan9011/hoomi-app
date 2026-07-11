---
phase: 44-locations-tags-templates
gathered: 2026-05-20
status: Ready for planning
---

# Phase 44: Locations, Tags & Templates - Context

<domain>

## Phase Boundary

LocationDetailScreen, TagDetailScreen, and FloorPlanScreen reach full web parity (LOC-01–LOC-03). A new TemplateDetailScreen is created for `/template/:id` (TMPL-01–TMPL-03).

Out of scope: Tags list screen redesign, Floor plan marker UX improvements, Template custom-field schema editing.

</domain>

## Implementation Decisions

### LOC-01: LocationDetailScreen Completeness

**D-01:** Paginated items at this location — new `LocationItemsNotifier` (StateNotifier) that calls `ItemsRepository.fetchItems(query: ItemsQuery(locationIds: [locationId], pageSize: 25, page: N))`. Reuses proven ItemsRepository pagination; no new API endpoint required.

**D-02:** State shape: `{status, items, total, page, isLoadingMore, error}` — identical pattern to `TagDetailController`.

**D-03:** CRUD placement:
- FAB: "Create item here" → `context.push(AppRoutes.createItem)` with `locationId` query param (pre-selects the location in ItemFormScreen)
- AppBar trailing: `PopupMenuButton` with "Edit location" (opens `LocationFormSheet`) and "Delete location" (opens `LocationDeleteDialog`)

**D-04:** Items list renders `ItemCard` (existing widget, `isSelectionMode: false`, `isSelected: false`, no PopupMenuButton callbacks needed for this view). Tap → `context.push(AppRoutes.itemDetail(item.id))`.

**D-05:** Items section header shows "ITEMS AT THIS LOCATION" with item count.

**D-06:** Floor plan link — remove the SnackBar stub in `_openFloorPlan`, replace with `context.push(AppRoutes.floorPlan(locationId))` passing `locationName: location.name`.

### LOC-02: TagDetailScreen Completeness

**D-07:** Description display — add a `Text` widget below the tag name in the existing header card. Only render when `state.tag?.description?.isNotEmpty == true`.

**D-08:** Edit action — add `IconButton(Icons.edit_outlined)` in AppBar trailing. Tapping opens a `showModalBottomSheet` containing `TagInlineEditor(initialTag: state.tag, onDone: () => controller.reload())`. TagInlineEditor already handles name + description + color editing and calls `taxonomy_controller.updateTag`.

**D-09:** Delete action — add `IconButton(Icons.delete_outline)` in AppBar trailing. Tapping calls `TagDeleteDialog.show(context, tagName: ..., itemCount: ..., onConfirm: () => controller.deleteTag())`.

**D-10:** Add `deleteTag()` and `reload()` to `TagDetailController`:
- `deleteTag()` calls `TagsRepository.deleteTag(state.tagId)` → on success: pop the route via the global navigator key or pass a BuildContext callback
- `reload()` re-runs `load()` from initial state to refresh after inline edit

**D-11:** `TagsRepository` already has `deleteTag(id)` and `updateTag(id, input)` — no repository changes needed.

### LOC-03: Floor Plan Wiring

**D-12:** `FloorPlanScreen` is COMPLETE — view/upload/replace/pin markers all implemented. Only task is removing the SnackBar stub in `LocationDetailScreen._openFloorPlan` and navigating to `FloorPlanScreen`.

**D-13:** Route needed: `AppRoutes.floorPlan(locationId)` — add route constant `/locations/:id/floor-plan` and a GoRoute in `app_router.dart` that builds `FloorPlanScreen(locationId: ..., locationName: ...)`.

**D-14:** "View floor plan" link in header already conditionally shown when `state.floorPlan != null`. "Upload floor plan" button needed when `state.floorPlan == null` — shown as an outlined button below the header card.

### TMPL-01/02/03: Template Detail Screen

**D-15:** New `fetchTemplate(String id)` → `GET /api/v1/templates/:id` → `ItemTemplateOut`. Add to `TemplatesRepository`.

**D-16:** New `TemplateDetailController` (StateNotifier, `.family<..., String>`):
- State: `{status, template, error}` where status ∈ {initial, loading, loaded, notFound, failure}
- `load()` calls `repository.fetchTemplate(id)` 
- `deleteTemplate(BuildContext)` calls `repository.deleteTemplate` → pop on success

**D-17:** New `TemplateDetailScreen` (`lib/features/templates/ui/template_detail_screen.dart`):
- AppBar title: template name
- AppBar trailing: PopupMenuButton — "Edit" (opens `TemplateFormSheet(template: state.template)`) + "Delete" (ConfirmDeleteSheet)
- Body: metadata card (name, description, item count, created date)
- FAB: "Create item from this template" → opens `TemplateLocationPickerSheet` (already exists, handles the full create-item flow)

**D-18:** `TemplateFormSheet` constructor — check if it accepts an existing `ItemTemplateOut`/`ItemTemplateSummary` for edit mode (it exists, confirm in plan).

**D-19:** Route: `AppRoutes.templateDetail(id)` → `/templates/:id`. Add route constant and GoRoute in `app_router.dart`.

**D-20:** `TemplateCard` (existing list card) should tap-navigate to `context.push(AppRoutes.templateDetail(template.id))` — verify/wire in `templates_screen.dart`.

### Claude's Discretion

- `ItemCard` in location items list: pass `onTap: () => context.push(AppRoutes.itemDetail(item.id))`, `onLongPress: null`, no selection mode
- Location items "load more": button at bottom when `hasMore` is true, same pattern as TagDetailController
- Error/empty states: use existing `EmptyStateView` and `ErrorView` widgets
- l10n keys: add new keys for "Items at this location", "Upload floor plan", "Create item here"

</domain>

## Existing Code Insights

### Reusable Assets
- `LocationFormSheet` — edit location (name, parent, description)
- `LocationDeleteDialog` — delete location with confirmation
- `TagInlineEditor` — inline tag name/description/color editing
- `TagDeleteDialog` — delete tag via ConfirmDeleteSheet
- `TemplateFormSheet` — create/edit template fields
- `TemplateLocationPickerSheet` — location picker for create-item-from-template flow
- `FloorPlanScreen` + `FloorPlanCanvas` — fully implemented floor plan view/edit
- `ItemCard` — existing card widget used in items list
- `ItemsRepository.fetchItems()` — reusable for location items filter
- `ConfirmDeleteSheet` — generic delete confirmation bottom sheet

### Established Patterns
- StateNotifier family provider: `StateNotifierProvider.family<Controller, State, String>`
- Paginated list: state has `items, total, page, isLoadingMore, hasMore`; `loadMore()` appends
- ConsumerStatefulWidget for screens with side effects (init load)
- GoRouter `context.push` for navigation, `context.pop` after delete
- SnackBar for success/error feedback

### Integration Points
- `app_router.dart`: add `/locations/:id/floor-plan` and `/templates/:id` routes
- `TemplatesScreen`: wire TemplateCard tap to templateDetail route
- `LocationDetailScreen`: wire floor plan link + add items list + CRUD actions
- `TagDetailScreen`: add description + edit/delete actions

## Specific Ideas

- Template detail FAB: use `FloatingActionButton.extended` with "Create item" label — same pattern as item detail
- Location items empty state: `EmptyStateView(icon: Icons.inventory_2_outlined, title: 'No items at this location')`

## Deferred Ideas

- Template custom-field schema display (requires backend model extension)
- Tags list screen redesign
- Floor plan zoom/pan gesture improvements
