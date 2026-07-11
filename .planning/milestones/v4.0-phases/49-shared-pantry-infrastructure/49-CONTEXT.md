# Phase 49: Shared Pantry Infrastructure - Context

**Gathered:** 2026-05-21
**Status:** Ready for planning

<domain>
## Phase Boundary

Define all shared enums, API path constants, WebSocket event variants, GoRouter sub-route constants, and base l10n keys needed by the 4 pantry domains (Food, Supplies, Shopping, Recipes). No UI, no models, no repositories — pure infrastructure scaffolding consumed by Phases 50–61.

</domain>

<decisions>
## Implementation Decisions

### Claude's Discretion

All implementation choices are at Claude's discretion — pure infrastructure phase.

Key integration points to respect:
- `WsEvent` lives in `lib/core/websocket/websocket_event.dart` — Freezed union; add new factory constructors: `foodMutated`, `suppliesMutated`, `shoppingMutated`, `recipeMutated`
- API paths: existing repos inline strings (e.g. `/api/v1/items`); create `lib/core/api/pantry_api_paths.dart` as a grouped constants class, consistent with the project's pattern of adding structure in core/
- Route constants: add pantry sub-routes to `lib/core/routing/app_router.dart` following existing GoRoute pattern
- l10n: `lib/l10n/app_en.arb` already has `pantryModule`, `shoppingModule`, `recipesModule` keys; add base domain keys for food, supplies, shopping, recipes in both arb files

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/websocket/websocket_event.dart` — Freezed WsEvent union (7 existing variants); extend here
- `lib/core/routing/app_router.dart` — all GoRoute definitions; add pantry sub-routes
- `lib/l10n/app_en.arb` + `app_ar.arb` — 1673-line arb; pantryModule/shoppingModule/recipesModule keys already exist

### Established Patterns
- API paths: inline `/api/v1/<resource>` strings inside repository methods — create a `PantryApiPaths` constants class in `lib/core/api/` to centralise all 78 pantry endpoints
- WsEvent: `@freezed` Dart class with `const factory` constructors; run `dart run build_runner build --delete-conflicting-outputs` after adding variants
- Enums: flat Dart enums in feature or core; for domain-shared enums place in `lib/core/pantry/pantry_enums.dart`

### Integration Points
- Phases 50–61 import `PantryApiPaths`, `PantryUnit`, `MealSlot`, `ShoppingListStatus`, `RecipeReadinessStatus`, and pantry WsEvent variants
- `websocket_service.dart` consumes `WsEvent.fromJson` — new variants picked up automatically via Freezed discriminator
- GoRouter routes registered in `app_router.dart` are discovered by the shell immediately

</code_context>

<specifics>
## Specific Ideas

No specific requirements — infrastructure phase. All decisions at Claude's discretion.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
