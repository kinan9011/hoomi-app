# Phase 04: Dashboard - Context

**Gathered:** 2026-05-09T16:30:28+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 4 replaces the authenticated `/dashboard` placeholder from Phase 3 with the real dashboard home screen: dashboard data models, hand-crafted Dio repository calls, an async controller that loads dashboard sections in parallel, a high-fidelity responsive dashboard UI with stats cards, recent items, maintenance-due alerts, pull-to-refresh, and section-level loading/error handling. This phase must not implement item detail, item search/filter workflows, create/add-item behavior, scanner behavior, lending, report generation, module management, or subscription gating.

</domain>

<decisions>
## Implementation Decisions

### Maintenance Alert Meaning
- **D-01:** Dashboard maintenance alerts mean maintenance due only. Do not treat warranty-expiring items as the Phase 4 maintenance-alert source.
- **D-02:** Planner/researcher must verify the exact backend query for maintenance due alerts. The source MVP plan mentions `GET /api/v1/groups/statistics/maintenance`, but the inspected backend exposes `GET /api/v1/maintenance` and statistics routes such as `/groups/statistics/warranty-expiring` and `/groups/statistics/maintenance-costs`.
- **D-03:** Warranty-expiring dashboard content is deferred unless a later phase explicitly adds it; it should not be smuggled into Phase 4 under the maintenance-alert label.

### Dashboard Visual Hierarchy
- **D-04:** Follow the full high-fidelity `ScreenDashboard` visual reference as the desired dashboard feel: header/greeting, home-pulse hero treatment, compact cards, quick-action/module/today-feed styling, warm Terracotta surfaces, and polished mobile-first hierarchy.
- **D-05:** Out-of-phase affordances from the visual reference may appear only as static or disabled UI. Real Scan, Add, Lend, Report, module management, and module feature behavior are outside Phase 4.
- **D-06:** The required Phase 4 sections remain stats cards, recent items, and maintenance alerts. Visual-reference elements should support those sections without expanding the functional scope.

### Recent Item Behavior
- **D-07:** Recent items are display-only in Phase 4. They should not navigate to item detail, open a placeholder detail sheet, or force a cross-tab transition.
- **D-08:** Recent item UI may show readable summary fields available from the backend item summary, but item-detail affordances and actions wait for Phase 7.

### Partial and Error States
- **D-09:** Use a partial dashboard when mixed endpoint loading/errors occur. Sections that loaded successfully should render normally; failed sections should show localized inline error/retry UI.
- **D-10:** Pull-to-refresh should retry the dashboard data load without replacing successfully loaded content with a whole-screen error unless the initial state has no usable dashboard data at all.
- **D-11:** Section-level empty states should be explicit and localized rather than silently hiding failed or empty sections.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 4 goal, plan outline, requirement coverage, parallelization note, and verification standard.
- `.planning/REQUIREMENTS.md` — Phase 4 requirement IDs `DASH-01` through `DASH-05` and integration note `INTG-01`.
- `.planning/PROJECT.md` — MVP architecture, backend dependency, design dependency, supported platforms, and out-of-scope boundaries.
- `.planning/STATE.md` — current project state and prerequisite sequencing. Phase 4 can run after Phase 3 navigation is in place even if current executable focus remains earlier phases.
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md` — locked foundation decisions: feature-first structure, Terracotta design tokens, localized copy, and reusable foundation widgets.
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md` — locked networking/auth decisions: hand-crafted Dio repositories, token handling, typed exceptions, and auth-driven app flow.
- `.planning/phases/03-adaptive-shell-and-navigation/03-CONTEXT.md` — locked navigation decisions: `/dashboard` placeholder route exists inside the authenticated shell and should be replaced by this phase.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — original Phase 4 task breakdown and intended files. Treat the listed `/groups/statistics/maintenance` endpoint as suspect until verified against backend routes.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — feature-first architecture, repository/provider/UI pattern, and dashboard design constraints.

### External Design References
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-auth.jsx` — `ScreenDashboard` high-fidelity reference. Follow the visual language, but keep quick actions/modules static or disabled when behavior belongs to later phases.
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` — Terracotta palette, semantic colors, spacing, and card styling.
- `/home/kinan/Other/Develope/Design/hoomi app/project/ui.jsx` — shared primitive styling cues for cards, chips, section headers, and buttons.

### Backend References
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` — authoritative route registration for statistics, items, and maintenance endpoints.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_statistics.go` — group statistics, warranty-expiring, most-expensive, and maintenance-cost statistics handlers.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go` — item listing endpoint used for recent items.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_maintenance.go` — maintenance listing endpoint likely needed for maintenance-due alerts.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/dashboard/ui/dashboard_screen.dart`: current Phase 3 dashboard placeholder to replace.
- `lib/core/routing/app_router.dart`: `/dashboard` route already exists in the first `StatefulShellRoute` branch.
- `lib/core/routing/navigation_destinations.dart`: dashboard destination metadata already defines the primary dashboard tab and placeholder copy.
- `lib/core/api/dio_provider.dart`: shared Dio provider with base URL, auth interceptor, error interceptor, debug logging, and typed error mapping.
- `lib/core/api/app_exception.dart` and `lib/core/api/api_error_mapper.dart`: use for repository/controller error handling and section-level retry states.
- `lib/core/widgets/hoomi_card.dart`, `loading_view.dart`, `error_view.dart`, and `empty_state_view.dart`: reusable UI primitives for dashboard cards, partial errors, loading, and empty sections.
- `lib/core/theme/breakpoints.dart`: compact/medium/expanded breakpoint helpers for responsive dashboard layout.
- `lib/core/theme/*`: Terracotta Material 3 theme, spacing, typography, colors, and shadows for dashboard visual fidelity.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`: extend with dashboard-specific strings for greeting, stat labels, recent items, maintenance alerts, empty states, inline errors, and disabled/coming-soon affordances.

### Established Patterns
- The app uses feature-first folders under `lib/features/`; dashboard models/data/controller/UI should live under `lib/features/dashboard/`.
- Data access uses hand-crafted repositories over the shared `Dio` provider, not the removed generated OpenAPI package.
- State management uses Riverpod providers/controllers and generated model code where appropriate.
- Authenticated shell navigation is already route-driven through GoRouter; Phase 4 should replace dashboard content without reshaping the shell or destination registry.
- User-facing copy must be localized in English and Arabic.

### Integration Points
- Add dashboard models under `lib/features/dashboard/models/`.
- Add repository/controller under `lib/features/dashboard/data/`.
- Replace `lib/features/dashboard/ui/dashboard_screen.dart` and add dashboard widget files under `lib/features/dashboard/ui/widgets/`.
- Use `/api/v1/groups/statistics` for top-level stats, `/api/v1/items` with recent-item query parameters for recent items, and a verified `/api/v1/maintenance` query for maintenance-due alerts.
- Keep recent item rows/cards display-only until Phase 7 item detail exists.
- Add tests for model parsing, repository query construction, controller partial failure behavior, localized dashboard rendering, and responsive layout where practical.

</code_context>

<specifics>
## Specific Ideas

- The dashboard should feel close to the high-fidelity `ScreenDashboard` reference, not just a generic stats list.
- Quick-action/module visual elements from the reference are allowed only as static or disabled affordances if included; real behavior belongs to later phases.
- Maintenance alerts should be semantically maintenance due, not warranty-expiry reminders.
- Partial failures should not blank the whole dashboard when other useful sections are available.

</specifics>

<deferred>
## Deferred Ideas

- Real quick-action behavior for Scan/Add/Lend/Report belongs to later feature phases.
- Real module grid management or module feature behavior belongs outside Phase 4.
- Recent item navigation to item detail belongs to Phase 7.
- Warranty-expiring dashboard alerts are deferred unless explicitly scoped later.

</deferred>

---

*Phase: 04-Dashboard*
*Context gathered: 2026-05-09T16:30:28+02:00*
