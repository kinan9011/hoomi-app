# Phase 01: Project Setup and Design System - Context

**Gathered:** 2026-05-08T23:58:04+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 1 delivers the Flutter app foundation for the fresh Hoomi MVP roadmap: a cleaned project structure, dependency reset, Material 3 design-system tokens, minimal shared foundation widgets, English/Arabic localization seeds, and a runnable placeholder app. This phase clarifies setup and reusable UI foundations only; product features such as auth, routing shell, dashboard, item lists, and CRUD belong to later phases.

</domain>

<decisions>
## Implementation Decisions

### Cleanup Boundary
- **D-01:** Remove existing uncommitted feature and routing code under `lib/src/features/` and `lib/src/routing/`; rebuild from the MVP plan rather than migrating old screens.
- **D-02:** Delete `packages/hoomi_api/` in Phase 1 as planned. Later phases should use hand-crafted Dio repositories, not the generated OpenAPI path package.
- **D-03:** Preserve the current `.planning/` tree. The older source plan's instruction to remove `.planning/` must not be applied to this fresh GSD planning state.
- **D-04:** Remove only app-stale support directories such as `conductor/`, `tools/`, and `configs/` if the Phase 1 plan verifies they are not needed by the new MVP app.
- **D-05:** After cleanup, leave a minimal runnable app shell rather than preserving old auth/navigation screens.

### Design-Token Interpretation
- **D-06:** Use Terracotta as the default Hoomi brand accent, matching `tokens.jsx`.
- **D-07:** `HoomiCard` defaults to the elevated card style from the design reference.
- **D-08:** Define compact, comfortable, and cozy density tokens in Phase 1, but do not add a runtime density setting yet.
- **D-09:** Approximate OKLCH token values from the design reference into stable Flutter `Color` constants. Exact OKLCH parity is not required in this phase.

### Foundation Widget Conventions
- **D-10:** `LoadingView` should be a simple centered spinner with an optional localized message. Do not keep shimmer presets as the primary Phase 1 loading primitive.
- **D-11:** `ErrorView` should take a required localized message and an optional retry callback. It should not accept raw exceptions or perform exception mapping internally.
- **D-12:** `EmptyStateView` should expose icon, title, optional subtitle, and optional action.
- **D-13:** `HoomiCard` should support `child`, `style`, `padding`, and optional tap handling only in Phase 1. Defer selected, disabled, loading, header, and footer variants until real feature needs appear.

### Localization Scope
- **D-14:** Seed localization keys for auth, navigation, settings, common actions, item count, and total value.
- **D-15:** Add matching Arabic translations for every new English key.
- **D-16:** New core app code and new shared widgets should avoid hardcoded user-facing strings where practical.
- **D-17:** The placeholder app should display the localized app title and a localized setup-complete message.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 1 goal, plan outline, dependency position, and verification standard.
- `.planning/REQUIREMENTS.md` — Phase 1 requirement IDs `FOUND-01` through `FOUND-05`, `DSGN-01` through `DSGN-04`, and `L10N-01` through `L10N-02`.
- `.planning/PROJECT.md` — MVP context, architectural constraints, source-plan decisions, and preserved/out-of-scope boundaries.
- `.planning/STATE.md` — current project state and confirmation that Phase 1 is ready for planning.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — detailed MVP implementation plan and original Phase 1 task breakdown. Apply this plan with the explicit override that current `.planning/` must be preserved.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — architecture, design-system, localization, and convention details for the Flutter MVP.

### External Design References
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` — accent palette, semantic colors, density presets, card styles, and shadows.
- `/home/kinan/Other/Develope/Design/hoomi app/project/ui.jsx` — shared UI primitive behavior and visual reference, especially cards, chips, top bars, and buttons.
- `/home/kinan/Other/Develope/Design/hoomi app/project/Hoomi Mobile App.html` — complete visual reference artboards.
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-auth.jsx` — auth-screen visual references for localization key seeding and later Phase 2 UI.
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-modules.jsx` — inventory/module visual references for later feature phases.
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-more.jsx` — settings/profile visual references for localization key seeding and later Phase 8 UI.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/src/theme/hoomi_colors.dart`, `lib/src/theme/hoomi_spacing.dart`, `lib/src/theme/hoomi_typography.dart`, and `lib/src/theme/app_theme.dart`: existing theme foundation to move/refine under `lib/core/theme/`, replacing blue-first tokens with Terracotta-based Hoomi tokens.
- `lib/src/env.dart` and `lib/src/services/secure_storage_provider.dart`: preserve and move into the new `lib/core/` structure.
- `lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`, and generated localization files: preserve and extend with the agreed key scope.
- `assets/`: preserve asset tree; add `assets/images/` if needed by the MVP plan.

### Established Patterns
- Current code uses Flutter, Riverpod, GoRouter, Dio, shared preferences, secure storage, Material 3 theming, generated localizations, and ARB files.
- Existing `lib/src/common_widgets/` contains loading, error, and empty-state widgets, but the agreed Phase 1 direction is to rebuild minimal core primitives under `lib/core/widgets/` instead of preserving richer stale variants.
- Current source contains stale feature/routing implementations from the prior roadmap. Treat those as removable implementation history, not as constraints for the new MVP architecture.

### Integration Points
- New app entry should route from `lib/main.dart` to `lib/core/app.dart`.
- Shared core folders should be created under `lib/core/api`, `lib/core/auth`, `lib/core/cache`, `lib/core/routing`, `lib/core/theme`, and `lib/core/widgets`.
- Feature folders should be created under `lib/features/` but Phase 1 should not implement product feature screens.

</code_context>

<specifics>
## Specific Ideas

- The user explicitly wants Phase 1 cleanup to follow the new MVP plan rather than preserve the current uncommitted feature work.
- The fresh `.planning/` directory is a protected planning artifact and must survive Phase 1 cleanup.
- Phase 1 UI should be intentionally minimal: localized title plus localized setup-complete placeholder, not a design-token demo or preserved product shell.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>

---

*Phase: 01-Project Setup and Design System*
*Context gathered: 2026-05-08T23:58:04+02:00*
