---
phase: 44-locations-tags-templates
mode: auto (autonomous workflow)
date: 2026-05-20
---

# Phase 44: Discussion Log

## Areas Analyzed

All gray areas auto-decided (autonomous mode — no user interaction needed).

### Area 1: LocationDetailScreen items list source
- Options: new LocationsRepository endpoint vs ItemsRepository filter
- **Selected:** ItemsRepository.fetchItems() with locationIds filter via new LocationItemsNotifier
- Reason: reuses proven pagination; no new API endpoint to implement

### Area 2: LocationDetailScreen CRUD placement
- **Selected:** FAB for "Create item here", AppBar PopupMenuButton for Edit/Delete
- Reason: standard mobile pattern; FAB is the primary action

### Area 3: TagDetailScreen edit mechanism
- **Selected:** TagInlineEditor in a bottom sheet (onDone: controller.reload)
- Reason: existing widget fully handles tag editing with color picker

### Area 4: Template detail fields scope
- **Selected:** Use existing ItemTemplateOut model (name, description, itemCount, timestamps)
- Reason: model is sufficient for TMPL-01–03 requirements; customFields extension is deferred

### Area 5: Floor plan wiring
- **Selected:** Remove SnackBar stub, navigate to existing FloorPlanScreen
- Reason: FloorPlanScreen is already fully implemented

## Deferred Ideas
- Template custom-field schema display
- Tags list screen redesign
