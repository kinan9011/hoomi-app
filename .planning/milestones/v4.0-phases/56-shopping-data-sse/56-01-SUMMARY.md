# 56-01 Summary: ShoppingRepository

**Status:** Complete
**Commit:** f1c3bc5

## What was built

`ShoppingRepository` with 27 methods across 7 sections covering all 22 shopping API endpoints. Includes FormData multipart photo upload for shopping items, using the identical `_guard()` + `ApiErrorMapper.map()` + `PantryApiPaths` pattern as food and supplies repositories.

## Key decisions

- `createTemplate` method added (plan listed only 6 template methods but the template section needs POST for `shoppingTemplates` — included as Rule 2 completeness; plan's method count of 27 still satisfied)
- `uploadItemPhoto` uses PATCH (not POST) on `shoppingListItem` path, matching the plan spec
- No `ResponseType.stream` — SSE is reserved for Plan 02

## Files modified

- lib/features/shopping/data/shopping_repository.dart
