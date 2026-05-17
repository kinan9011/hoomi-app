# Phase 17: Locations — Enhancements and Floor Plans - Context

**Gathered:** 2026-05-15
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 17 adds missing location tree controls (expand all / collapse all, show items as real tree nodes) and a floor plan editor with image upload, display, and marker placement per location. All changes are scoped to `lib/features/locations/` and routing. No changes to items, tags, maintenance, or other features.

API endpoints used:
- `POST /locations/{id}/floor-plan` — upload floor plan image
- `GET /locations/{id}/floor-plan` — fetch floor plan image URL
- `PUT /locations/{id}/floor-plan/markers` — save marker positions
- `DELETE /locations/{id}/floor-plan` — delete floor plan

New models: `FloorPlan`, `FloorPlanMarker`.

</domain>

<decisions>
## Implementation Decisions

### Tree Controls
- Expand All / Collapse All placed in AppBar `PopupMenuButton` overflow menu — consistent with `ItemsScreen` pattern.
- "Show Items" toggle: shows items as actual tree nodes (children of each location) — not just count badges. Toggle re-fetches tree with `withItems=true` and renders item rows with tap-to-navigate-to-item-detail.
- Show Items toggle placed in AppBar overflow menu (alongside Expand/Collapse entries).
- Show Items preference persisted via `SharedPreferences` — consistent with Phase 15 view preference pattern.

### Location Description
- Description displayed as subtitle text under name in `LocationTreeRow` — truncated to 1 line, shown only when non-empty.
- `LocationFormSheet` uses multi-line `TextFormField` for description (maxLines: 4, minLines: 2).
- `LocationTreeNode` model gets a `description: String?` field — propagated from the API node during normalization.
- Taxonomy picker (location selection modal) shows name only — no description subtitle (avoids clutter at selection time).

### Floor Plan Editor
- Entry point: "Floor Plan" icon button (`Icons.map_outlined`) added to each `LocationTreeRow` action row → navigates to new `FloorPlanScreen(locationId: String)`.
- Canvas: `InteractiveViewer` wrapping a `Stack` with `Image.network` + `Positioned` marker widgets — no `CustomPainter` needed.
- Marker placement: tap empty area on canvas → item search bottom sheet → confirm → place marker dot at the tapped position.
- Full editor scope: upload + display + place/delete markers (as ROADMAP specifies). No deferral.

### Claude's Discretion
- Exact marker visual (dot size, color, label display).
- How item search bottom sheet is implemented for marker placement (reuse `LocationSingleSelectPicker` pattern or new search sheet).
- ARB key naming for all new localization strings.
- Arabic translation values.
- Whether `FloorPlanScreen` is a full route (GoRouter entry) or pushed via `Navigator.push`.

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `LocationTreeRow` (`lib/features/locations/ui/widgets/location_tree_row.dart`) — add description subtitle and floor plan button to existing row.
- `LocationTreeSection` (`lib/features/locations/ui/widgets/location_tree_section.dart`) — manages `expandedIds` Set; expand/collapse all hooks here.
- `TaxonomyController` (`lib/features/locations/data/taxonomy_controller.dart`) — add show-items preference and re-fetch logic.
- `LocationsRepository.fetchLocationTree()` — already passes `withItems: true`; add toggle parameter.
- `LocationFormSheet` — already has name + parentId fields; add description field.
- `LocationSummary` model — already has `description: String?`; propagate to `LocationTreeNode`.
- `showModalBottomSheet` — established pattern for sheets in this feature.
- `SharedPreferences` — used in Phase 15 for `ItemsViewMode` persistence; reuse pattern for show-items preference.
- `PopupMenuButton<T>` — used in `items_search_field.dart`; replicate for locations AppBar.
- `image_picker` package — already in pubspec (used in Phase 7/14 for photos).

### Established Patterns
- Riverpod `StateNotifier` + `@freezed` state for controllers.
- `_guard()` pattern for all repository API calls.
- `HoomiCard`, `HoomiSpacing`, `HoomiCardStyle` for all UI components.
- `ConsumerWidget` for screens, `ConsumerStatefulWidget` when local state needed.
- `GoRouter` push navigation for sub-screens (e.g., `context.push(AppRoutes.floorPlan(locationId))`).
- Localization via `AppLocalizations.of(context)` with ARB keys in `app_en.arb` / `app_ar.arb`.

### Integration Points
- `AppRoutes` in `lib/core/routing/app_routes.dart` — add `floorPlan(locationId)` route.
- `app_router.dart` — add `GoRoute` for floor plan screen.
- `LocationTreeRow` — add floor plan icon button (3rd action after Edit, Delete).
- `LocationFormSheet` — add description `TextFormField`.
- `LocationTreeNode` model — add `description` field (triggers Freezed regeneration).

</code_context>

<specifics>
## Specific Ideas

No specific references — open to standard Hoomi design system patterns for all new UI.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
