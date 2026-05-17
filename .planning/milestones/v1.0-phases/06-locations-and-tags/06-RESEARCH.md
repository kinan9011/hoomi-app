# Phase 06 Research: Locations and Tags

**Created:** 2026-05-12
**Phase:** 06 - Locations and Tags

## Research Complete

Phase 6 can be planned against existing app infrastructure. The current Flutter app already has the feature-first structure, shared Dio provider, typed error mapping, Material 3 Hoomi tokens, localized copy, authenticated shell routing, the Items feature, and temporary manual taxonomy ID inputs that this phase replaces.

## Phase Goal

Build location and tag taxonomy management for the Hoomi inventory app:

- Location and tag models for backend taxonomy JSON.
- Hand-crafted Dio repositories for `/api/v1/locations`, `/api/v1/locations/tree`, and `/api/v1/tags`.
- Location tree screen with collapsed roots, session-only expansion state, recursive item totals, create/edit sheets, and guarded delete.
- Tag management chip board with curated colors, inline create/edit, guarded delete, and item counts where available.
- Reusable searchable location/tag pickers consumed by Items filters and bulk actions.
- Stale taxonomy handling that prunes deleted IDs from item filters and shows a localized note.

## Backend Findings

Authoritative routes in `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go`:

| Endpoint | Method | Use |
|----------|--------|-----|
| `/api/v1/locations` | GET | Flat location list, optional `filterChildren`, direct `itemCount` only |
| `/api/v1/locations` | POST | Create location |
| `/api/v1/locations/tree` | GET | Location tree, optional `withItems` |
| `/api/v1/locations/{id}` | GET | Single location details with parent/children and `totalPrice` |
| `/api/v1/locations/{id}` | PUT | Update location |
| `/api/v1/locations/{id}` | DELETE | Delete location |
| `/api/v1/tags` | GET | Tag list |
| `/api/v1/tags` | POST | Create tag |
| `/api/v1/tags/{id}` | GET | Single tag |
| `/api/v1/tags/{id}` | PUT | Update tag |
| `/api/v1/tags/{id}` | DELETE | Delete tag |

Do not use backend-adjacent floor-plan or labelmaker routes in Phase 6.

### Location Shapes

`repo_locations.go` defines:

- `LocationCreate`: `name`, `parentId`, `description`
- `LocationUpdate`: `id`, `name`, `parentId`, `description`
- `LocationSummary`: `id`, `name`, `description`, `createdAt`, `updatedAt`
- `LocationOutCount`: `LocationSummary` plus `itemCount`
- `LocationOut`: `parent`, `children`, `totalPrice`
- `TreeItem`: `id`, `name`, `type`, `children`
- `TreeQuery`: `withItems`

Important constraint: `GET /api/v1/locations/tree` does not expose `itemCount`. When `withItems=true`, the tree includes nodes with `type: item`. The Flutter repository/model layer should normalize raw tree nodes into location-only nodes and compute direct and recursive item counts from descendant item nodes. This satisfies the Phase 6 recursive count decision without backend changes.

### Tag Shapes

`repo_labels.go` is the repository implementation for tag routes despite the filename. It defines:

- `TagCreate`: `name`, `description`, `color`
- `TagUpdate`: `id`, `name`, `description`, `color`
- `TagSummary`: `id`, `name`, `description`, `color`, `createdAt`, `updatedAt`
- `TagOut`: wraps `TagSummary`

The backend does not expose tag item usage counts on `/api/v1/tags`. Phase 6 should model `itemCount` as optional or default `0`, use available counts when present, and show localized count-unavailable fallbacks where needed.

## Current App Patterns

### Data Access

Use the existing hand-crafted repository pattern from `ItemsRepository` and `DashboardRepository`:

- Provider reads `dioProvider`.
- Repository methods call exact backend paths.
- Dio failures map through `ApiErrorMapper`.
- Models are immutable `freezed`/`json_serializable` types.
- Tests use a local recording `HttpClientAdapter` to assert paths, query parameters, request bodies, and error mapping.

### Controllers

The app uses `StateNotifierProvider` with explicit immutable state objects. `ItemsController` and `DashboardController` show the preferred behavior:

- Preserve loaded data during refresh.
- Use focused status enums.
- Keep operation-specific error fields.
- Provide retry methods rather than embedding request logic in widgets.

Phase 6 should use one taxonomy controller or two tightly scoped controllers. A single `TaxonomyController` is preferable because locations, tags, pickers, mutation notes, and stale item-filter pruning need a shared taxonomy refresh boundary.

### UI

The current UI uses:

- `HoomiCard`, `LoadingView`, `ErrorView`, `EmptyStateView`.
- `BuildContext.breakpoint` and `BoxConstraints.breakpoint`.
- Material 3 controls with Hoomi spacing and theme tokens.
- English and Arabic ARB keys for all visible copy.

Do not import from removed `lib/src` or generated `packages/hoomi_api`.

## Integration Findings

Phase 5 temporary manual taxonomy inputs are located at:

- `lib/features/items/ui/widgets/items_filter_sheet.dart`
- `lib/features/items/ui/widgets/bulk_action_sheet.dart`
- `lib/features/items/ui/widgets/tokenized_id_input.dart`
- `lib/features/items/ui/widgets/active_filter_chips.dart`

`ItemsQuery` already stores `locationIds` and `tagIds` and serializes them to backend query parameters `locations` and `tags`. Phase 6 should preserve this query contract and replace only how IDs are selected/displayed.

`BulkEditAction` already supports `set_location`, `add_tags`, `remove_tags`, and `set_field`. Phase 6 should preserve `ItemsController.applyBulkEdit(BulkEditAction action, String value)` and feed picker-selected values into the existing string format:

- `set_location`: one location ID
- `add_tags`: comma-separated tag IDs
- `remove_tags`: comma-separated tag IDs

The controller currently lacks a method to prune stale taxonomy IDs from `ItemsQuery`; Phase 6 should add one and call it after taxonomy delete/refresh when deleted IDs are no longer available.

## Routing Findings

There is no dedicated locations route yet. The authenticated shell has placeholder module routes including `/pantry`, while `/items` is the inventory route. Phase 6 can replace an existing placeholder with a real taxonomy surface by adding a route constant such as `/locations` and/or wiring the inventory module entry to the locations screen. Because the UI-SPEC says "replace the relevant Phase 3 location/module placeholder", the conservative plan is:

- Add `AppRoutes.locations = '/locations'`.
- Add it to protected paths.
- Add a GoRoute that builds `LocationsScreen`.
- Add or update destination metadata so authenticated users can reach Locations from the module drawer without disrupting the five primary tab order.

The existing tests in `test/core/routing/app_router_test.dart` need provider overrides for new taxonomy controllers once the route is added.

## UI Contract Findings

The approved UI-SPEC requires:

- Collapsed root-only location tree on initial load.
- Recursive item totals for parent rows.
- Session-only expanded state memory.
- Create/edit location as bottom sheet/constrained modal.
- Delete confirmations with child and item impact.
- Tag chip board with curated color palette and optional hex entry.
- Inline tag create/edit, not full-screen or bottom-sheet tag forms.
- Searchable reusable pickers consumed by Items filters and bulk actions.
- Arabic directionality support for tree indentation, chip order, actions, and picker state.

## Validation Architecture

Phase 6 needs validation across models, repositories, controller state, widget rendering, route integration, l10n/codegen, and full app analysis.

Recommended focused commands:

- `flutter test test/features/locations`
- `flutter test test/features/tags`
- `flutter test test/features/items`
- `flutter test test/core/routing/app_router_test.dart`
- `flutter gen-l10n`
- `dart run build_runner build --delete-conflicting-outputs`
- `flutter analyze --no-fatal-infos`
- `flutter test`

## Planning Recommendations

Split implementation into six executable plans:

1. Add location and tag models with normalization helpers for `withItems` tree data and optional counts.
2. Add taxonomy repositories and controller state for loading, refresh, CRUD, mutation notes, expansion state, and stale ID detection.
3. Build the real `LocationsScreen`, location tree UI, location form sheet, parent picker, and delete dialog.
4. Build tag board UI, inline editor, color validation/palette, and delete dialog.
5. Build reusable searchable taxonomy pickers for locations and tags.
6. Integrate pickers into Items filters/bulk actions, add route/drawer wiring, localization generation, and final verification.

## Risks

| Risk | Impact | Mitigation |
|------|--------|------------|
| Assuming tree endpoint has counts | Parent totals display wrong or blank | Fetch tree with `withItems=true` and normalize counts client-side |
| Using stale "labels" endpoint wording | Runtime 404 | Use `/api/v1/tags` only |
| Tag usage counts absent | Delete confirmation overpromises precision | Treat counts as optional and localize count-unavailable fallback |
| Replacing Items query semantics | Phase 5 regressions | Keep `ItemsQuery.locationIds`, `ItemsQuery.tagIds`, `locations`, and `tags` unchanged |
| Taxonomy deletes leave stale item filters | Confusing empty results | Add prune method and visible stale-filter note |
| Router tests start loading new controllers | Test failures | Override taxonomy providers in router/widget tests |

## Out of Scope

- Backend route or schema changes.
- Floor plans and floor-plan image/marker routes.
- Labelmaker and QR workflows.
- Item detail, item create/edit, item delete, photos, attachments.
- Scanner flows.
- Subscription gating or permissions UX.

