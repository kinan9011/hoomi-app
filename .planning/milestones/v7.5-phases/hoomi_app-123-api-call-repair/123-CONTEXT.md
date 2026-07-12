# Phase 123: API Call Repair - Context

**Gathered:** 2026-07-12
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous workflow)

<domain>
## Phase Boundary

Every repository call hits a real backend endpoint, every failure shows an actionable user-facing message, and missing DTO fields never crash.

Scope:
- Audit every repository method against the backend OpenAPI (already done in Phase 121 baseline)
- Fix wrong / invented / deprecated paths
- Surface 401/403/404/5xx as user-facing SnackBar/dialog with localized text
- Defensive null-safety on optional DTO fields

Out of scope (later phases):
- Crash hardening (Phase 124)
- Performance (Phase 125)
- Accessibility (Phase 126)
- Test coverage (Phase 127)

</domain>

<decisions>
## Implementation Decisions

### Approach 1: Migrate inline paths to *_api_paths.dart constants

The 72 inline `/api/v1/...` strings in repositories should use the existing path-constant files where they exist. Top targets:

- `admin_repository.dart` (27 inline) → `admin_collections_api_paths.dart` (only 0 constants!) — gap: most admin paths have no constants. Phase 123 either adds constants OR fixes the inline paths.
- `settings_repository.dart` (25 inline) → mostly settings endpoints; `settings_api_paths.dart` doesn't exist

**Decision:** For Phase 123, **add new constants** to existing `*_api_paths.dart` files (or create new ones) and migrate the 72 inline paths to use them. This is more work than path-only-fixing but creates the single source of truth.

### Approach 2: Defensive null-safety on DTOs

Use `dart fix --apply` to add `?` operators to nullable fields. For high-risk fields identified in the v6.0 audit report (`<field>?.toString() ?? ''` patterns), apply explicit defaults.

### Approach 3: Error message mapping

The existing `lib/core/api/api_error_mapper.dart` already handles status codes → user-facing strings. Phase 123 wires it into every repository's catch block. Add a Riverpod `errorMessagesProvider` so strings can be localized without hardcoding.

### Phase 123 SC scope

- SC1: every repo path matches backend OpenAPI → 148 invented endpoints to triage (mostly real Flutter-only paths; need to confirm with backend or remove)
- SC2: 401/403/404/5xx surface user-facing message → wire `api_error_mapper.dart` into all repos
- SC3: actionable text (not stack traces) → already partially done; verify all repos
- SC4: optional DTO fields defended at read site → `dart fix --apply` + targeted hardening

### Agent's Discretion

- Whether to delete invented Flutter paths that have no backend counterpart, or document them as TODO
- L10n key naming for error messages
- Order of operations (which repo files to fix first)

</decisions>

<specifics>
## Specific Ideas

- **Path constants coverage gap:** `admin_collections_api_paths.dart` has 0 constants despite 27 inline admin paths. Most admin endpoints need to be added.
- **Existing tests** at `test/features/*/` cover many repositories already (175/175 pass per Phase 120). These tests assert specific paths; if I migrate to constants, tests must be updated too.
- **api_error_mapper** exists and is well-tested. Wiring it requires adding `try { ... } on DioException catch (e) { throw apiError(e); }` patterns in repos.

</specifics>

<deferred>
## Deferred Ideas

- Adding entirely new backend endpoints to cover the 84 MISS ops (this is backend work, not Flutter)
- Real-time error reporting to Sentry for 5xx (Phase 124)

</deferred>

<verification>
## Verification

After CONTEXT.md is committed, plan-phase should produce 1-2 plans:

- Plan 01: Add path constants for admin + settings modules; migrate inline paths
- Plan 02: Wire api_error_mapper into all repos; defensive null-safety sweep
- Plan 03: Run flutter analyze, flutter test test/features/ — must show no regressions

Each plan ends with verify step:
- Plan 01: `grep -cE "_dio\.(get|post).*\`?/api/" lib/features/*/data/*_repository.dart` decreases
- Plan 02: `grep -c "api_error_mapper\|ApiError" lib/features/*/data/*_repository.dart` increases
- Plan 03: `flutter analyze` ≤ 128 errors; `flutter test test/features/` all pass

</verification>