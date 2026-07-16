# Slice 3 — Templates folding

**Status:** ✅ Complete
**Branch:** `feat/shopping-parity` (worktree `.worktrees/shopping-parity`)
**Base:** `c420e1bb` (slice-2 tagged)
**HEAD:** `fce5e909`

## Commits

| Task | SHA | Subject | Status |
|---|---|---|---|
| 3.1 | `fce5e909` | `refactor(shopping): drop template routes` | ✅ |
| 3.2 | — | `test(shopping): archive + createFromTemplate` | ⏭️ Skipped (tests already present, see below) |

**Tag:** `slice-3-templates-folded` at `fce5e909`.

## Verification

- `flutter analyze` (full): **415 issues** (down from 424 at slice 2; −9 from deleted template screen + cleaned unused import). No new errors/warnings introduced.
- `flutter test test/features/shopping`: **49/49 pass** (no deltas — tests for archive/saveAsTemplate/createFromTemplate were already present from slice 1.7/1.8).
- Pre-existing shopping-feature errors (untouched, deferred to later slices per `progress.md`): `active_shopping_list_widget.dart` (slice 6), `shopping_analytics_screen.dart` (analytics slice), `shopping_store_detail_screen.dart` (slice 4), `shopping_trip_screen.dart` (slice 5).

## What shipped

### Task 3.1 — `fce5e909` (drop template routes/factories/screen)

**Modified: `lib/core/routing/generated/manifest.dart`**
- Removed `static const shoppingTemplates = RouteRef(...)` + `shoppingTemplates_` path string.
- Removed the `RouteSpec(id: 'shoppingTemplates', ...)` entry.

**Modified: `lib/core/routing/generated/manifest.yaml`**
- Removed the `shoppingTemplates` route block (7 lines).

**Modified: `lib/core/routing/screen_factories.dart`**
- Removed `import '.../shopping_templates_screen.dart';`.
- Removed the `'shoppingTemplates': (c, s) => const ShoppingTemplatesScreen()` factory entry.

**Modified: `lib/core/routing/auth_redirect.dart`**
- Removed `Routes.shoppingTemplates_` from the public-route allowlist (would otherwise be a dangling reference after the manifest edit).

**Modified: `lib/features/shopping/ui/shopping_lists_screen.dart`**
- Dropped import of `shopping_templates_screen.dart` and the now-unused `shopping_models.dart`.
- Dropped the `shoppingTemplatesProvider` watch (the provider called `repository.fetchTemplates()` which was removed in slice 1 — the templates screen and its references were dead code).
- Replaced the `templatesAsync.when(...)` block with a local `final templates = state.items.where((l) => l.isTemplate).toList()` filter and a 3-item preview rendered from `state.items`.
- Changed `SectionHeader(actionLabel: 'See all')` → `'View all'`; `onAction` now calls `controller.applySearch(isTemplate: true)` and `context.go(Routes.shoppingRoot_)` so the user lands on `/shopping` filtered by `isTemplate=true`.
- Card `onUse` callback calls the actual controller method `createFromTemplate` (was a phantom `createListFromTemplate` that never existed — also a no-op-fixup riding on the deletion).

**Deleted: `lib/features/shopping/ui/shopping_templates_screen.dart`** (78 lines)

**Net diff:** +34 / −132 across 6 files. The route table is smaller, the templates screen is gone, and the lists screen reuses the existing controller query path instead of a parallel FutureProvider.

### Task 3.2 — Skipped (no diff)

The three tests required by the brief already exist in `test/features/shopping/shopping_lists_controller_test.dart` from slice 1.7/1.8 work:

- `archive flips archiveStatus and reloads list` (line 181) — stubs `repository.archiveList` (any ID), calls `controller.archive('l1')`, asserts `state.archiveStatus == success` AND `verify(() => repository.archiveList('l1', ...)).called(1)`.
- `saveAsTemplate flips archiveStatus` (line 197) — same shape for `saveAsTemplate`.
- `createFromTemplate flips createStatus and calls repository` (line 213) — same shape for `createFromTemplate`.

These cover the brief's Step 1 intent (status transitions + repository invocation, with the exact argument assertion being a strict superset of what the plan snippet required). All three pass under `flutter test test/features/shopping`. No code change → no commit. Documented here so the report matches the brief's two-commit table.

## Concerns

1. **Templates "View all" filter is in-app state, not URL-encoded.** `applySearch(isTemplate: true)` mutates `shoppingListsControllerProvider`'s query, then `context.go('/shopping')`. There is no `/shopping?isTemplate=true` query string in the route table, so the filter survives only as long as the controller instance does — a hard refresh on the browser loses it. The plan's spec calls for this to "navigate to `/shopping` filtered by `isTemplate=true`"; the current routing layer can't do that without a route refactor. Acceptable for the brief scope (templates are still reachable via the in-screen preview + filter), but a future slice may want to add a query parameter to `shoppingRoot_`.

2. **`shoppingTemplateProvider` removal is silent.** The deleted provider was the only thing the templates screen and the lists screen's old preview used. Anything outside the shopping feature that referenced `shoppingTemplatesProvider` would now be a compile error. `grep -rn shoppingTemplatesProvider` returns only `shopping_templates_screen.dart` and `shopping_lists_screen.dart`, so the deletion is safe.

3. **`_shoppingTemplatesProvider` (private) is intentionally untouched.** `lib/features/shopping/ui/widgets/shopping_create_list_sheet.dart` defines its own `_shoppingTemplatesProvider` that calls `repository.fetchLists(query(isTemplate: true))` — that's the new world (templates are just `ShoppingListOut` with `isTemplate=true`), and the create sheet already uses it. Co-exists cleanly with the deleted public provider because it's private to that file.

4. **Drawer entry never existed.** Plan Step 3 (remove "Templates" drawer entry) was a no-op: `grep` on `module_drawer.dart` found only `expensesTemplates` cases for shopping/templates-related routes. The shopping drawer never linked to `/shopping/templates` directly — users reached it only via the "See all" link in the lists screen.

5. **Manifest is hand-maintained, not generated.** `lib/core/routing/generated/manifest.dart` and `manifest.yaml` were edited in lockstep. No code generator is committed (`find` for `manifest.yaml` references in `tool/`, `scripts/`, or `lib/core/routing/` returned nothing). If/when a generator script lands, both files will need regeneration — but the YAML/JSON shapes match what the rest of the file does, so the manual edit is faithful.

## Done when

- [x] `git tag slice-3-templates-folded` applied at `fce5e909`.
- [x] All 49 shopping-feature tests pass.
- [x] `flutter analyze` exits with 415 issues (down from 424; no new errors).
- [x] One commit lands with subject ≤50 chars matching the brief.
- [x] 3.2 commit intentionally skipped — tests already present from slice 1 (documented above).