# Phase 122: Manifest + Shell - Context

**Gathered:** 2026-07-12
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous workflow)

<domain>
## Phase Boundary

The app's navigation contract lives in `manifest.yaml` and every shell renders the correct chrome (drawer OR back button, never both) for the route it is on.

Scope:
- Manifest schema migration: add `show_drawer` + `show_back_button` fields
- Generate Dart code for the new fields
- Wire AdaptiveShell chrome logic to honor the new flags
- Add a build-time validator
- Update routing tests

Out of scope (later phases):
- API repair (Phase 123)
- Crash hardening (Phase 124)
- Performance (Phase 125)
- Accessibility (Phase 126)
- Test coverage (Phase 127)

</domain>

<decisions>
## Implementation Decisions

### Schema migration: add new fields without removing existing

The existing `showInDrawer` field controls drawer *menu* membership. Phase 122 introduces two orthogonal chrome flags:

- `show_drawer: bool` — whether the side drawer widget is rendered on this route (chrome presence)
- `show_back_button: bool` — whether the AppBar back button is rendered on this route (chrome presence)

`showInDrawer` remains and controls menu membership. The new fields control widget rendering. This avoids breaking 16 routes with `show_in_drawer: true` today.

Defaults (auto-applied when a route omits both fields):
- Routes with `parent` set (sub-pages): `show_back_button: true`, `show_drawer: false`
- Routes without `parent` (top-level): `show_back_button: false`, `show_drawer: true` unless `fullscreen: true`, in which case both `false`
- Drawer menu membership continues to use `show_in_drawer`

### Field naming: snake_case in YAML, camelCase in Dart

Per Flutter/Dart conventions:
- YAML: `show_drawer`, `show_back_button`, `show_in_drawer` (existing), `fullscreen`, `primary`
- Generated Dart: `showDrawer`, `showBackButton`, `showInDrawer`, `fullscreen`, `primary`

### Build-time validation

Add a `tool/routing/validate_manifest.dart` script (runnable via `dart run tool/routing/validate_manifest.dart`) that asserts:
1. Every route declares both `show_drawer` and `show_back_button` (or has them defaulted)
2. No route declares both `show_drawer: true` AND `show_back_button: true` (Phase 122 SC2/3 contradiction)
3. `primary: true` routes have `show_drawer: true` (bottom-nav pages always render the drawer)
4. `fullscreen: true` routes have `show_drawer: false` (fullscreen never has drawer)
5. Sub-pages (`parent` set) with `show_back_button: false` print a warning (sub-pages usually want back button)

Wire this script into a Flutter test under `test/routing/manifest_validation_test.dart` so it runs in CI.

### AdaptiveShell wiring

Update `lib/core/routing/adaptive_shell.dart` to:
- Read the current route's `RouteSpec` (already loaded via `routeManifest`)
- Conditionally render the drawer based on `spec.showDrawer`
- Conditionally render the AppBar back button based on `spec.showBackButton` (when stack depth > 1)

The existing `isFullscreen(path)` function becomes `routeChrome(path) → {showDrawer, showBackButton}` lookup.

### Manifest backfill

Apply defaults to all 170 routes via the generator script. After generation, every RouteSpec has `showDrawer` and `showBackButton` set explicitly.

### Drawer routing per context (SC4)

Existing `module_drawer.dart` already handles auth context. Verify it still works post-migration. Anonymous users: drawer hides entries requiring auth (already done via `SubscriptionGuard` wrapping drawer entries).

### Back-button pop without double-fetch (SC5)

The existing GoRouter setup pops to parent naturally. Verify no `ref.invalidate` is called on parent pop. Add a test that navigates dashboard → itemsDetail → itemsEdit → back twice, asserts that `itemsDetail` data fetch only fires once.

### Agent's Discretion

- Exact back-button icon and tooltip text (Material default is `Icons.arrow_back`)
- Animation when drawer is shown/hidden (current uses Material default)
- L10n key naming for "Back" tooltip

</decisions>

<specifics>
## Specific Ideas

- Existing manifest has 170 routes, 23 modules, 12 primary, 32 fullscreen, 16 with `show_in_drawer: true`. The generator at `lib/core/routing/generated/` already runs via `dart run build_runner build` (or whatever the project's codegen invocation is).
- 10 routes are missing `show_in_drawer` (all in shopping/subscriptions-legacy clusters). They need backfill before the validator passes.
- Phase 122 depends on Phase 121 (audit captured baseline). Inputs from Phase 121 audit:
  - 10 routes missing `show_in_drawer` → also need `show_drawer` + `show_back_button` defaults applied
  - Manifest schema migration map documented in `manifest-routes.csv`

</specifics>

<deferred>
## Deferred Ideas

- Per-context drawer filtering (admin / user / anonymous) — already implemented; verify only
- Drawer position (left vs right) per locale — Phase 126 (Accessibility)
- Drawer animations and gestures — not in scope for stability milestone

</deferred>

<verification>
## Verification

After CONTEXT.md is committed, plan-phase should produce 2-3 plans:

- Plan 01: Schema + codegen (manifest.yaml → manifest.dart with new fields, validator)
- Plan 02: AdaptiveShell wiring (read RouteSpec flags, render chrome)
- Plan 03: Tests (manifest_validation_test, back-button no-double-fetch, drawer context)

Each plan ends with a verify step:
- Plan 01: `dart run tool/routing/validate_manifest.dart` exits 0
- Plan 02: `flutter build apk --debug` succeeds, manual launch shows correct chrome on dashboard + items list + items detail
- Plan 03: `flutter test test/routing/` passes; new tests added

</verification>