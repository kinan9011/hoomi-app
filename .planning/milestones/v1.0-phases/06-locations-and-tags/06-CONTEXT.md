# Phase 06: Locations and Tags - Context

**Gathered:** 2026-05-12T13:56:49+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 6 replaces the locations placeholder and Phase 5's temporary manual location/tag ID inputs with real taxonomy management: location and tag models, hand-crafted Dio repositories, location tree CRUD, tag CRUD, searchable selector widgets, and integration back into item filters and supported bulk actions. This phase must not implement item detail, item create/edit forms, floor-plan upload/markers, QR label generation, scanner flows, subscription gating, or backend changes.

</domain>

<decisions>
## Implementation Decisions

### Location Tree Behavior
- **D-01:** The location tree opens collapsed to top-level locations only; users tap to expand children.
- **D-02:** Parent locations show recursive item totals that include all child locations.
- **D-03:** Expanded/collapsed state is remembered within the current app session only; do not persist it across app restarts.
- **D-04:** When there are no locations, show an empty-state card with a "Create first location" action.

### Location CRUD Interactions
- **D-05:** Create and edit location flows use bottom sheets, consistent with existing sheet-based item filter and bulk-edit UI.
- **D-06:** The create/edit bottom sheet includes a parent picker with "No parent" plus searchable tree/list options.
- **D-07:** Location delete always requires confirmation and should explain child/item impact using available counts.
- **D-08:** After create, edit, or delete succeeds, refresh the tree from the backend and preserve current expansion state where possible.

### Tag Management
- **D-09:** Tags are presented as a responsive chip board with color chips, item counts, and quick actions.
- **D-10:** Tag create/edit uses inline affordances inside the chip board rather than full-screen forms or bottom sheets.
- **D-11:** Tag colors use a curated app-safe palette with optional hex entry as an escape hatch.
- **D-12:** Tag delete requires a confirmation dialog showing item usage count where available.

### Item Filter Integration
- **D-13:** Replace Phase 5's manual location/tag ID filter fields with searchable multi-select pickers for locations and tags.
- **D-14:** Reusable picker widgets are owned by the locations/tags feature and consumed by the items UI.
- **D-15:** The same pickers replace manual values for Phase 5 bulk actions: set location, add tags, and remove tags.
- **D-16:** After location/tag CRUD mutations, refresh taxonomy options and prune deleted IDs from active item filters with a visible note.

### Backend Route Correction
- **D-17:** The source plan calls tag endpoints "labels", but the inspected backend exposes `/api/v1/tags`; downstream agents must use tags, not labels, for Phase 6.
- **D-18:** Floor-plan routes and labelmaker routes are out of Phase 6 even though they are adjacent to locations in the backend route file.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 6 goal, task outline, requirement coverage, and parallelization note.
- `.planning/REQUIREMENTS.md` — Phase 6 requirement IDs `LOCT-01` through `LOCT-04` and integration notes `INTG-02`, `INTG-03`, and `INTG-05`.
- `.planning/PROJECT.md` — MVP architecture, backend dependency, design dependency, supported platforms, and out-of-scope boundaries.
- `.planning/STATE.md` — current project sequencing; Phase 6 can be planned ahead, but executable focus may remain earlier phases.
- `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md` — authenticated shell and placeholder route precedent for replacing feature placeholders.
- `.planning/phases/04-dashboard/04-CONTEXT.md` — dashboard item/location summary display precedent.
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md` — temporary manual location/tag filter and bulk action inputs that Phase 6 replaces.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — original Phase 6 tasks, location tree reference, and tag management scope; treat listed `labels` endpoints as stale and verify against backend `tags` routes.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — feature-first architecture and expected `locations/` and `tags/` feature-module pattern.

### External Design References
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-modules.jsx` — `ScreenLocations` reference for location cards, hierarchy feel, top actions, and warm inventory module styling.
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` — Terracotta palette, density, spacing, card, and color-token guidance.
- `/home/kinan/Other/Develope/Design/hoomi app/project/ui.jsx` — shared card, chip, section, and icon-button styling cues.

### Backend References
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` — authoritative route registration for `/api/v1/locations`, `/api/v1/locations/tree`, and `/api/v1/tags`.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_locations.go` — location tree, list, create, get, update, delete behavior and `withItems` query parameter.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_tags.go` — tag list, create, get, update, and delete behavior.

### Current Code
- `lib/core/api/dio_provider.dart` — shared Dio provider and auth/error interceptors for new repositories.
- `lib/core/api/app_exception.dart` and `lib/core/api/api_error_mapper.dart` — typed error handling precedent.
- `lib/core/routing/app_router.dart` — authenticated shell route map where location/tag surfaces must integrate.
- `lib/core/routing/navigation_destinations.dart` and `lib/core/routing/module_drawer.dart` — module/destination metadata and drawer/sidebar patterns.
- `lib/core/widgets/hoomi_card.dart`, `loading_view.dart`, `error_view.dart`, and `empty_state_view.dart` — reusable surfaces for tree cards, inline errors, loading, and empty states.
- `lib/features/items/ui/widgets/items_filter_sheet.dart` — Phase 5 manual location/tag filter inputs to replace with pickers.
- `lib/features/items/ui/widgets/bulk_action_sheet.dart` — Phase 5 manual bulk action value entry to replace for location/tag actions.
- `lib/features/items/models/item_models.dart` — existing item location/tag summary shapes and `ItemsQuery` filter semantics to preserve.
- `lib/features/items/data/items_controller.dart` — active filter state and bulk-edit behavior that must consume refreshed taxonomy options.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/api/dio_provider.dart`: use for hand-crafted `LocationsRepository` and `TagsRepository`.
- `lib/core/widgets/empty_state_view.dart`, `error_view.dart`, `loading_view.dart`, and `hoomi_card.dart`: use for tree loading/error/empty states and location cards.
- `lib/core/theme/breakpoints.dart` and `lib/core/theme/*`: use for adaptive chip boards, tree layout, Terracotta colors, spacing, and shadows.
- `lib/features/items/models/item_models.dart`: reuse or mirror `ItemLocationSummary` and `ItemTagSummary` where selector results overlap item summaries.
- `lib/features/items/ui/widgets/tokenized_id_input.dart`: replace rather than extend for real Phase 6 taxonomy pickers.

### Established Patterns
- Feature code lives under `lib/features/{feature}/models`, `data`, and `ui`.
- Data access uses hand-crafted Dio repositories over generated OpenAPI clients.
- Controllers preserve useful loaded data during refresh and append failures where practical.
- User-facing copy must be localized in English and Arabic.
- Sheet-based interactions already exist in Phase 5 and are acceptable for creation/editing surfaces.

### Integration Points
- Add location/tag models under a Phase 6 feature module, likely `lib/features/locations/models/` and `lib/features/tags/models/` or a combined taxonomy module if planner chooses.
- Add repositories/controllers for `/api/v1/locations`, `/api/v1/locations/tree`, and `/api/v1/tags`.
- Replace the locations placeholder route/screen created by Phase 3 with the real location tree screen.
- Expose reusable searchable location and tag picker widgets to `lib/features/items/ui/widgets/items_filter_sheet.dart` and `bulk_action_sheet.dart`.
- Preserve Phase 5 query parameter semantics: selected location IDs still feed `locations`; selected tag IDs still feed `tags`.
- Add tests for model parsing, repository paths/payloads, tree expansion state, CRUD refresh behavior, tag color validation, delete confirmations, item filter picker integration, bulk action picker integration, and stale filter pruning.

</code_context>

<specifics>
## Specific Ideas

- The location tree should scale to large households by defaulting to top-level collapsed nodes, while still making item counts useful through recursive totals.
- Location CRUD should feel lightweight and local to the tree through bottom sheets, not a separate workflow.
- Tags should feel visual and fast to manage: a chip board, inline edits, app-safe colors, and guarded deletes.
- Phase 6 should remove the honest-but-temporary Phase 5 manual ID fields from both filters and bulk actions.

</specifics>

<deferred>
## Deferred Ideas

- Item detail, item create/edit forms, photo/gallery upload, and attachments belong to Phase 7.
- Floor plans, floor-plan markers, and floor-plan images are backend-adjacent but outside Phase 6.
- QR label generation and labelmaker routes belong to scanner/label workflows, not Phase 6.
- Subscription gating and permissions UX belongs to later subscription/settings work.

</deferred>

---

*Phase: 06-Locations and Tags*
*Context gathered: 2026-05-12T13:56:49+02:00*
