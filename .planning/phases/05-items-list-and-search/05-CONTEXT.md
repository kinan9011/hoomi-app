# Phase 05: Items List and Search - Context

**Gathered:** 2026-05-09T22:03:14+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 5 replaces the authenticated `/items` placeholder from Phase 3 with the real inventory browsing surface: item list models, hand-crafted Dio repository calls, controller state for search/filter/sort/pagination, adaptive card-based item results, context-aware empty/error/loading states, and long-press bulk selection with backend-supported bulk edit actions. This phase must not implement item detail navigation, item create/edit forms, photo capture/gallery upload, barcode scanner flows, location/tag management pickers, subscription gating, or backend changes.

</domain>

<decisions>
## Implementation Decisions

### List/Grid Presentation
- **D-01:** Use adaptive cards for item results: rich vertical item cards on phones and a denser responsive card grid on tablet/desktop.
- **D-02:** Item cards should prioritize inventory essentials: thumbnail or placeholder, name, location, quantity, tags, and value.
- **D-03:** Item cards are not tappable for item detail in Phase 5. Keep them display/selection focused until Phase 7 implements item detail.
- **D-04:** Empty states must be context-aware: distinguish no inventory yet from no results for the active search/filter query.

### Search and Filters
- **D-05:** Search uses debounced live backend search through the `q` query parameter.
- **D-06:** The filter panel should expose backend-ready filters in Phase 5, including location IDs, tag IDs, archived/photo toggles, sorting, and page size controls.
- **D-07:** Until Phase 6 provides real location/tag pickers, location and tag filters use tokenized text fields: users type or paste IDs and accepted values become removable chips.
- **D-08:** Active filters appear as chips below the search bar with one-tap removal and a clear-all action.
- **D-09:** Sorting uses a curated product menu rather than raw backend field names. Include newest, updated, name, and value options.

### Pagination Behavior
- **D-10:** Use explicit "Load more" pagination instead of infinite scroll or numbered pages.
- **D-11:** Default page size is 25 items.
- **D-12:** Search, filter, or sort changes reset loaded results and reload page 1.
- **D-13:** If loading an additional page fails after results are already visible, preserve existing items and show an inline bottom error with retry where "Load more" would appear.
- **D-14:** Include pull-to-refresh. It reloads the current query from page 1.

### Bulk Selection Scope
- **D-15:** Bulk actions are limited to backend-supported edit actions: set location, add tags, remove tags, and set custom field.
- **D-16:** Long-press enters selection mode; while selection mode is active, tapping cards toggles selection.
- **D-17:** Bulk action value entry reuses tokenized/manual inputs until Phase 6 provides proper pickers.
- **D-18:** Partial bulk-edit success should show the updated count plus backend errors.
- **D-19:** After successful bulk edit, exit selection mode, clear selected IDs, and refresh the current query.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 5 goal, plan outline, requirement coverage, parallelization note, and verification standard.
- `.planning/REQUIREMENTS.md` — Phase 5 requirement IDs `ITEM-01` through `ITEM-05` and integration notes `INTG-02`/`INTG-05`.
- `.planning/PROJECT.md` — MVP architecture, backend dependency, design dependency, supported platforms, and out-of-scope boundaries.
- `.planning/STATE.md` — current project state and prerequisite sequencing. Phase 5 can run after Phase 3 navigation is in place even if current executable focus remains earlier phases.
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md` — locked foundation decisions: feature-first structure, Terracotta design tokens, localized copy, and reusable foundation widgets.
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md` — locked networking/auth decisions: hand-crafted Dio repositories, token handling, typed exceptions, and auth-driven app flow.
- `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md` — locked navigation decisions: `/items` placeholder route exists inside the authenticated shell and should be replaced by this phase.
- `.planning/phases/04-dashboard/04-CONTEXT.md` — locked dashboard decisions and item-summary display precedent; dashboard recent items remain display-only until Phase 7.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — original Phase 5 task breakdown, endpoint list, intended files, and `ScreenInventory` reference.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — feature-first architecture, repository/provider/UI pattern, and items repository/controller/UI example.

### External Design References
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-modules.jsx` — `ScreenInventory` visual reference for item cards, search bar, filter affordance, chips, and inventory result hierarchy.
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` — Terracotta palette, density, spacing, and card styling.
- `/home/kinan/Other/Develope/Design/hoomi app/project/ui.jsx` — shared primitive styling cues for cards, chips, section surfaces, and icon buttons.

### Backend References
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` — authoritative route registration for `/api/v1/items`, `/api/v1/items/export`, `/api/v1/items/bulk-edit`, item detail, QR, attachment, and related inventory endpoints.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go` — item list query parameters, asset-ID search behavior, item bulk edit request/result, and bulk action support.

### Current Code
- `lib/features/items/ui/items_list_screen.dart` — current Phase 3 placeholder to replace.
- `lib/core/routing/app_router.dart` — `/items` route already exists in the authenticated shell.
- `lib/core/routing/navigation_destinations.dart` — items destination metadata and placeholder copy already exist.
- `lib/features/dashboard/data/dashboard_repository.dart` — precedent for hand-crafted Dio repository calls to `/api/v1/items`.
- `lib/features/dashboard/data/dashboard_controller.dart` — precedent for preserving useful data through partial loading/error states.
- `lib/features/dashboard/models/dashboard_models.dart` — existing item-summary parsing precedent from dashboard recent items.
- `lib/features/dashboard/ui/widgets/recent_items_section.dart` — display-only item row/card precedent.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/items/ui/items_list_screen.dart`: current placeholder to replace with the real items screen.
- `lib/core/routing/app_router.dart`: `/items` route already points at `ItemsListScreen` in the second `StatefulShellRoute` branch.
- `lib/core/api/dio_provider.dart`: shared Dio provider with base URL, auth interceptor, error interceptor, debug logging, and typed error mapping.
- `lib/core/api/app_exception.dart` and `lib/core/api/api_error_mapper.dart`: use for repository/controller error handling and retry states.
- `lib/core/widgets/hoomi_card.dart`, `loading_view.dart`, `error_view.dart`, and `empty_state_view.dart`: reusable UI primitives for item cards, loading, errors, and context-aware empty states.
- `lib/core/theme/breakpoints.dart`: compact/medium/expanded breakpoint helpers for adaptive card/list grid behavior.
- `lib/core/theme/*`: Terracotta Material 3 theme, spacing, typography, colors, and shadows for inventory visual fidelity.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`: already include common `items`, `search`, `filter`, `sort`, `delete`, and plural `totalItems` copy; extend with Phase 5-specific item, filter, pagination, empty, and bulk-selection strings.

### Established Patterns
- The app uses feature-first folders under `lib/features/`; items models/data/controller/UI should live under `lib/features/items/`.
- Data access uses hand-crafted repositories over the shared Dio provider, not the removed generated OpenAPI package.
- Dashboard established a useful state pattern for preserving loaded data during reloads and showing inline section failures; apply the same principle to item-page append failures.
- Authenticated shell navigation is already route-driven through GoRouter; Phase 5 should replace `/items` content without reshaping the shell or destination registry.
- User-facing copy must be localized in English and Arabic.

### Integration Points
- Add item models under `lib/features/items/models/`.
- Add repository/controller under `lib/features/items/data/`.
- Replace `lib/features/items/ui/items_list_screen.dart` and add widgets under `lib/features/items/ui/widgets/`.
- Use `GET /api/v1/items` with query parameters for search, filters, sort, `page`, and `pageSize`.
- Use `POST /api/v1/items/bulk-edit` only for supported bulk edit actions.
- Keep cards non-navigational until Phase 7 item detail replaces that behavior.
- Add tests for model parsing, query construction, controller debounced search/filter/sort/page reset behavior, load-more error preservation, pull-to-refresh, localized rendering, adaptive card layout, and bulk-selection state.

</code_context>

<specifics>
## Specific Ideas

- The item list should feel like the `ScreenInventory` reference: search at the top, active chips visible, warm card surfaces, and inventory essentials readable at a glance.
- Tokenized manual location/tag ID entry is intentionally temporary and honest; Phase 6 can replace it with proper pickers without changing backend filter semantics.
- Bulk selection should feel real but narrow: no fake delete/export actions unless backend-selected-item support exists in a later phase.

</specifics>

<deferred>
## Deferred Ideas

- Item detail navigation, full item detail screen, create/edit forms, photo capture/gallery, attachment upload, and delete belong to Phase 7.
- Real location/tag picker UI and location/tag management belong to Phase 6.
- Scanner-driven item lookup or add flows belong to Phase 10.
- Selected-item export or bulk delete should be deferred unless a later phase confirms backend support and product scope.

</deferred>

---

*Phase: 05-Items List and Search*
*Context gathered: 2026-05-09T22:03:14+02:00*
