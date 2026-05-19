# Phase 03: Adaptive Shell and Navigation - Context

**Gathered:** 2026-05-09T10:20:20+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 3 delivers the authenticated navigation foundation for the Hoomi Flutter app: `MaterialApp.router`, GoRouter auth routes and authenticated shell routes, adaptive primary navigation across phone/tablet/desktop, a module drawer/sidebar, deep-link-ready placeholder routes, and lightweight placeholder screens for all tab and module destinations. This phase replaces the temporary Phase 2 authenticated placeholder. It must not implement real dashboard data, item search, scanner camera behavior, analytics charts, profile editing, subscription gating, or full settings workflows.

</domain>

<decisions>
## Implementation Decisions

### Auth Route Behavior
- **D-01:** When a logged-out user opens a protected route, preserve the intended location through login and restore it after successful authentication when valid. Fall back to `/dashboard` if the intended route is missing or invalid.
- **D-02:** Authenticated users who manually open auth-only routes such as `/login`, `/register`, or `/verify-2fa` should be redirected to `/dashboard`.
- **D-03:** While stored session auth is still checking, route to a loading screen/state using the existing localized session loading copy. Do not optimistically show login or protected shell content.
- **D-04:** While 2FA is required, force users to `/verify-2fa`; protected shell routes remain inaccessible until final token verification completes.

### Adaptive Shell Feel
- **D-05:** Desktop layouts (`>=900dp`) should use a permanent sidebar that combines the five primary destinations, module sections, and footer actions.
- **D-06:** Tablet layouts (`600-899dp`) should use a compact `NavigationRail` for the five primary tabs plus a hamburger-triggered temporary module drawer.
- **D-07:** Phone layouts (`<600dp`) should use a bottom `NavigationBar` for the five primary tabs plus an explicit app-bar hamburger for the module drawer.
- **D-08:** Each primary tab should preserve its own navigation stack via `StatefulShellRoute` branches.

### Module Drawer Content
- **D-09:** Phase 3 should show pinned modules plus the broader planned "All modules" list, even when most modules are placeholders.
- **D-10:** Not-yet-implemented modules should navigate to placeholder routes. Do not disable them outright and do not show subscription upgrade prompts in Phase 3.
- **D-11:** Hardcoded module definitions should include label, icon, route, section, and status. Avoid subscription tiers, dynamic counts, badges, and full product metadata in this phase unless a static placeholder needs display text.
- **D-12:** Settings and Sign out belong in the drawer/sidebar footer. The Profile tab remains one of the five primary content destinations.

### Placeholder Screens
- **D-13:** The five primary tab placeholders should be lightweight coming-next pages: feature title, short localized description, relevant icon, and disabled primary action where useful.
- **D-14:** Use one reusable feature placeholder component configured per tab/module. Small wrapper screens in feature folders are acceptable if they keep routing imports clean.
- **D-15:** Every visible tab and module placeholder should have a direct route now so the Phase 3 route map is deep-link ready.
- **D-16:** Future actions on placeholders may be visible but disabled with localized coming-soon copy. Do not wire fake behavior or snackbar-only interactions.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 3 goal, plan outline, dependency position, and verification standard.
- `.planning/REQUIREMENTS.md` — Phase 3 requirement IDs `NAV-01` through `NAV-06`.
- `.planning/PROJECT.md` — MVP architecture, supported platforms, design dependency, and out-of-scope boundaries.
- `.planning/STATE.md` — current project state and phase sequencing.
- `.planning/phases/01-project-setup-and-design-system/01-CONTEXT.md` — locked foundation decisions: feature-first structure, Terracotta design tokens, localized copy, and reusable widgets.
- `.planning/phases/02-networking-and-authentication/02-CONTEXT.md` — locked auth decisions: Phase 2 temporary app wiring ends here; Phase 3 introduces `MaterialApp.router`, auth redirects, shell navigation, and module navigation.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — original Phase 3 task breakdown, including GoRouter, `StatefulShellRoute`, `AdaptiveShell`, module drawer, placeholder screens, and app wiring.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — navigation model, feature-first routing folder, static tabs, module drawer, adaptive breakpoints, and route-readiness expectations.

### Current Code
- `lib/core/app.dart` — current `MaterialApp` auth-state home switching to replace with `MaterialApp.router`.
- `lib/features/auth/auth_controller.dart` — `AuthStatus` states that must drive redirects: `checkingSession`, `unauthenticated`, `twoFactorRequired`, `authenticated`, and failure/authenticating states.
- `lib/core/theme/breakpoints.dart` — existing `HoomiBreakpoints` and `LayoutBreakpoint` definitions to reuse for adaptive shell decisions.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb` — existing localized navigation/auth/common keys to extend for module names, placeholder descriptions, and coming-soon copy.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/theme/breakpoints.dart`: provides the phone/tablet/desktop breakpoint constants and helpers that match the selected shell behavior.
- `lib/core/theme/*`: Terracotta Material 3 theme, spacing, typography, colors, and shadows should style navigation surfaces and placeholders.
- `lib/core/widgets/hoomi_card.dart`, `loading_view.dart`, `error_view.dart`, and `empty_state_view.dart`: foundation widgets are available for placeholder and loading states.
- `lib/features/auth/auth_controller.dart`: exposes the auth state machine and current user needed for router redirects, loading route behavior, logout, and 2FA routing.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`: already include five primary tab labels plus settings/sign-out; add matching localized keys for modules and placeholder copy.

### Established Patterns
- The app uses `ConsumerWidget`/Riverpod providers, generated localizations, and `AppTheme` from `lib/core/app.dart`.
- The project uses a feature-first structure under `lib/core/` and `lib/features/`; shared routing belongs under `lib/core/routing/`, while feature placeholders can live in their future feature folders.
- Phase 2 intentionally avoided GoRouter; Phase 3 should replace the temporary `_AuthRoot` home switching with router-driven auth and shell flow.

### Integration Points
- Create routing infrastructure under `lib/core/routing/`, including router configuration, adaptive shell, module drawer/sidebar, and reusable route/module destination definitions.
- Wire `lib/core/app.dart` to `MaterialApp.router` while preserving `onGenerateTitle`, `AppTheme.lightTheme`, `AppTheme.darkTheme`, localization delegates, and supported locales.
- The router redirect logic must read `authControllerProvider` and account for session checking, unauthenticated, 2FA-required, and authenticated states.
- Placeholder routes should be created for `/dashboard`, `/items`, `/scan`, `/analytics`, `/profile`, and every visible module route.
- Tests should cover redirect behavior, branch/tab switching, breakpoint-specific shell selection where practical, drawer/footer actions, and direct links to placeholder routes.

</code_context>

<specifics>
## Specific Ideas

- Desktop should feel like a real inventory workbench with persistent navigation, not a phone/tablet layout stretched wide.
- Placeholders should be polished enough to make the shell feel intentional, but must not preview or implement the later Dashboard, Items, Scanner, Analytics, Profile, Settings, Payments, or module feature phases.
- Module placeholders are navigable now so that later phases can replace route content without reshaping the navigation map.

</specifics>

<deferred>
## Deferred Ideas

- Subscription gating and upgrade prompts for locked modules belong to Phase 9.
- Real feature content for Dashboard, Items, Scanner, Analytics, Profile, Settings, and modules belongs to their later phases.

</deferred>

---

*Phase: 03-Adaptive Shell and Navigation*
*Context gathered: 2026-05-09T10:20:20+02:00*
