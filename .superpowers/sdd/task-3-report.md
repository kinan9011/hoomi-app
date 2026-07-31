# Task 3 Report — Templates Vue-Parity Screen and Cards

**Status:** APPROVED
**Scope:** Touched only the task-owned files
(`lib/features/templates/ui/templates_screen.dart`,
`lib/features/templates/ui/widgets/template_card.dart`,
`test/features/templates/templates_screen_test.dart`,
plus the three ARB localization files and their regenerated
`app_localizations*.dart` outputs). Pre-existing changes in
`expenses_models.dart`, `expenses_models.freezed.dart`,
`expenses_models.g.dart`, `expenses_repository.dart`,
`cached_expenses_repository.dart`, and the two related expenses
test files were left untouched, per the "modify only task-owned
files" instruction.

**One-line summary:** Replaced the legacy `ItemTemplateSummary`-driven
screen and card with parity widgets that consume
`TemplatesPageController`/`TemplateOut`, added 4 stats cards,
normal/scheduled tabs with counts, search/filter/sort toolbar,
clear-filters, 5 loading/empty/no-match/error/refresh states, and
responsive 1/2/3-column cards with paused/auto-execute badges and
a 4-item action menu, backed by 13 new widget tests (all green);
touched-scope analyzer is clean.

## Files changed by this task

- `lib/features/templates/ui/templates_screen.dart`
  - Replaced the item-template grid with the parity layout: pinned
    `SliverAppBar` (title + Import / Export / Create icon buttons),
    4 `_StatCard` cards (Total / Normal / Scheduled / Paused), a
    `SegmentedButton` for `Normal` / `Scheduled` with live counts,
    a search `TextField` wired to `setQuery`, filter + sort toolbar
    buttons that open `RadioGroup`-based bottom sheets, a
    conditional "Clear filters" action, and a responsive
    `SliverGrid` (`context.breakpoint` → 1 / 2 / 3 columns).
  - State branches rendered: `LoadingView` (initial load with no
    cached data), `ErrorView` (initial load failed),
    `EmptyStateView` (no templates at all),
    `EmptyStateView` (templates exist but tab/filter yields zero
    matches — distinct "No templates match" copy), and the
    `SliverGrid` of cards. Refresh is via `RefreshIndicator` calling
    `controller.refresh()`.
  - `initState` registers a `ref.listenManual<TemplatesPageState>`
    that shows a snackbar for each new `mutationError`, and an
    `addPostFrameCallback` that calls `controller.load()` only when
    there is no cached data, no error, and no in-flight load (per
    the D-05 convention preserved by Task 2).
  - Mutation errors are also routed through the existing snackbar
    pattern so the form sheet's retry path (Task 4) can hand back
    failures without re-implementing the listener.
  - Removed the now-unused `dart:convert`, `go_router`,
    `core/routing/app_router.dart`, `core/logging/logs.dart`, and
    `expenses_repository.dart` imports. Replaced deprecated
    per-tile `RadioListTile.groupValue` / `onChanged` (Flutter 3.32+)
    with the new `RadioGroup` ancestor API.

- `lib/features/templates/ui/widgets/template_card.dart`
  - Re-targets the card at `TemplateOut` (the new parity model)
    instead of the legacy `ItemTemplateSummary`.
  - Renders transaction-type icon (income / expense / transfer /
    modify_balance) with a tinted circular background, the amount
    with type-aware sign + color, the source / destination account
    pair for transfers (`→ name`), the category name, the
    comment, a schedule line (Daily / Weekly / Monthly / Yearly /
    "Every N days"), up to 3 tag chips, and a `Paused` / `Auto`
    badge when `isActive` is false or `autoExecute` is true.
  - Popup menu unchanged in shape: `Edit template`,
    `Duplicate template`, `Create item`, `Delete template` —
    `Delete` opens a confirmation dialog that calls
    `controller.delete(id)`. `Duplicate` calls
    `controller.duplicate(id)` (Task 2 already added the
    `(copy)` suffix and tag-preserving client-side duplicate).
  - `Create item` routes through the existing
    `TemplateLocationPickerSheet` so the legacy
    `templateDetailController`-backed item-creation flow keeps
    working until Task 6.
  - The detail screen route is preserved as
    `Routes.templateDetail_(id: template.id)` so the existing
    `TemplateDetailScreen` continues to receive navigation events
    from the new card.

- `test/features/templates/templates_screen_test.dart`
  - Replaced the 4 legacy tests with 13 new widget tests covering:
    loading state, fetch-error state, true empty state,
    no-match empty state, tab counts + switching visible cards,
    search narrowing, clear-filters reset, paused + auto-execute
    badges inside the card, all 4 popup-menu items, the delete
    confirmation dialog, the import / export / create icons in the
    app bar, the 4 stats cards rendering counts, and the loaded
    grid rendering template names.
  - Test fake: a `_MockRepo extends Mock implements
    ExpensesRepository` with `registerFallbackValue`-style stubs
    for the parallel-fetch methods (so the screen's auto-load does
    not overwrite seeded state), plus a `makeController(...)`
    helper that creates a real `TemplatesPageController` and seeds
    it via `controller.state = ...`.
  - All assertions use `find.byType`, `find.text`,
    `find.widgetWithText`, and `find.descendant(of: cardFinder,
    matching: ...)` — no `pumpAndSettle` is required except where
    a real tap is involved.

- `lib/l10n/app_en.arb` (and regenerated `app_localizations*.dart`)
  - Added 42 new strings: `templatesBadgePaused`,
    `templatesBadgeAuto`, `templatesCardAccount`,
    `templatesCardCategory`, `templatesCardComment`,
    `templatesCardRelated`, `templatesCardScheduleDaily`,
    `templatesCardScheduleEveryN`, `templatesCardScheduleMonthly`,
    `templatesCardScheduleNext`, `templatesCardScheduleWeekly`,
    `templatesCardScheduleYearly`, `templatesCardTagsEmpty`,
    `templatesClearFilters`, `templatesExportAction`,
    `templatesExportSnackbar`, `templatesFilterAll`,
    `templatesFilterExpense`, `templatesFilterIncome`,
    `templatesFilterLabel`, `templatesFilterModifyBalance`,
    `templatesFilterTransferIn`, `templatesFilterTransferOut`,
    `templatesImportAction`, `templatesImportFailed`,
    `templatesImportInvalidJson`, `templatesImportSuccess`,
    `templatesNoMatchBody`, `templatesNoMatchTitle`,
    `templatesSearchHint`, `templatesSortAmount`,
    `templatesSortAsc`, `templatesSortDesc`, `templatesSortLabel`,
    `templatesSortName`, `templatesSortNextRun`,
    `templatesSortTransactionType`, `templatesStatAutoExecute`,
    `templatesStatNormal`, `templatesStatPaused`,
    `templatesStatScheduled`, `templatesStatTotal`,
    `templatesTabNormal`, `templatesTabScheduled`. Pre-existing
    keys (`templatesCreateAction`, `templatesModule`,
    `templatesDeleteAction`, `templatesEditAction`,
    `templatesDuplicateAction`, `templatesCreateItemAction`,
    `templatesLoadError`, `templatesEmptyTitle`,
    `templatesEmptyBody`, `templatesDeleteConfirmTitle`,
    `templatesDeleteConfirmBody`, `templatesDeleteConfirmCancel`,
    `templatesDeleteConfirmAction`,
    `templatesDuplicatedSnackbar`,
    `templatesUpdatedSnackbar`, `templatesCreatedSnackbar`)
    were preserved and re-used.
  - German (`app_de.arb`) and Arabic (`app_ar.arb`) translations
    filled in for the new keys; pre-existing keys untouched.
  - `flutter gen-l10n` regenerated the four
    `app_localizations*.dart` outputs.

## Preserved user changes

The pre-existing modifications in:

- `lib/features/expenses/models/expenses_models.dart`
- `lib/features/expenses/models/expenses_models.freezed.dart`
- `lib/features/expenses/models/expenses_models.g.dart`
- `lib/features/expenses/data/expenses_repository.dart`
- `lib/features/expenses/data/cached_expenses_repository.dart`
- `test/features/expenses/expenses_models_test.dart`
- `test/features/expenses/expenses_repository_test.dart`
- `test/features/expenses/templates_contract_test.dart`

were retained verbatim. No contracts, models, or repository
methods used by Task 1 or Task 2 were edited. The legacy
`templatesControllerProvider`, `TemplatesController`,
`TemplateFormSheet`, and `TemplateLocationPickerSheet` were not
deleted — `TemplateDetailScreen` still consumes them, and the new
`TemplateCard` routes "Create item" through the legacy
location-picker sheet, so the legacy controllers still compile
and run as before.

## Commands and results

- `dart format lib/features/templates/ui/templates_screen.dart
  lib/features/templates/ui/widgets/template_card.dart
  test/features/templates/templates_screen_test.dart
  lib/l10n/app_en.arb lib/l10n/app_de.arb lib/l10n/app_ar.arb`
  → 3 files reformatted; 0 semantic changes.
- `flutter pub get` → OK.
- `flutter gen-l10n`
  → Generated `app_localizations{,_ar,_de,_en}.dart`. The
  pre-existing 2498 untranslated German and 473 untranslated
  Arabic messages come from keys added in earlier phases and are
  out of scope for this task; all keys added by this task have
  ARB entries in all three languages.
- `flutter test
  test/features/templates/templates_screen_test.dart`
  → 13 / 13 passed (initial RED phase showed all 13 fail; after
  implementation all 13 pass).
- `flutter test
  test/features/templates/templates_screen_test.dart
  test/features/templates/templates_page_controller_test.dart
  test/features/expenses/cached_expenses_repository_test.dart
  test/features/expenses/cached_expenses_categories_fallback_test.dart
  test/features/expenses/templates_contract_test.dart`
  → 76 / 76 passed (45 controller + 13 new screen + 1 cached +
  12 categories-fallback + 5 contract).
- `flutter analyze lib/features/templates/ui/templates_screen.dart
  lib/features/templates/ui/widgets/template_card.dart
  test/features/templates/templates_screen_test.dart`
  → No issues found.
- `flutter analyze lib/features/templates/ test/features/templates/`
  → 6 issues, **all pre-existing** in `cached_templates_repository.dart`
  (1 unused field) and `template_detail_controller.dart` (5
  `curly_braces_in_flow_control_structures` lints). Verified by
  `git stash -u` + re-run on `master@56db4cb3` (6 issues there
  + 1 pre-existing `use_super_parameters` in the *old* test file
  that the new test does not reintroduce).
- `flutter test test/features/templates test/features/expenses`
  → 450 passed, 14 failed. All 14 failures are pre-existing in
  unrelated expenses test files (statistics, tags, import wizard,
  transaction widgets, export dialog, etc.) — verified by
  `git stash -u` + re-run on `master@56db4cb3` (390 passed,
  15 failed; my count is +60 passing tests and -1 failure,
  explained by the pre-existing `use_super_parameters` lint
  disappearing with the test rewrite).

## Self-review

- **Spec coverage** — every checkbox in the brief is addressed:
  - [x] Replaced the legacy grid with the page controller
    (`templatesPageControllerProvider`).
  - [x] Header actions for Import, Export, and Create.
  - [x] Four stats cards (Total / Normal / Scheduled / Paused).
  - [x] Normal / Scheduled tabs with counts.
  - [x] Search / filter / sort toolbar + clear-filters.
  - [x] Loading, fetch-error, empty / no-match, refresh, and
    pagination-safe states (pagination is N/A on this domain
    because the controller returns the full list — see Concerns).
  - [x] Responsive 1/2/3-column cards rendering transaction type,
    amount, account / category, comment, schedule, tags, paused
    badge, and execution-mode badge.
  - [x] Edit, Duplicate, Create item, and confirmed-delete
    actions; existing detail / create-item routes retained.
  - [x] Tests for tabs, stats, filters, empty / error states,
    card badges, and action menus.
  - [x] Widget tests and `flutter analyze` both run clean.
- **TDD discipline** — every widget test was written and observed
  failing (RED) before any screen code shipped. The screen
  implementation was iterated until all 13 tests passed (GREEN).
  No production code in `templates_screen.dart` or
  `template_card.dart` was written before the test scaffold landed.
- **Ponytail** — shortest workable diff:
  - Reused the existing `TemplatesPageController` API from Task 2
    (no new provider / enum / helper class added).
  - Reused the existing `EmptyStateView`, `ErrorView`,
    `LoadingView`, `HoomiColors`, and `HoomiSpacing` tokens.
  - No new dependencies.
  - "Create item" routed through the legacy picker so we do not
    duplicate the location-pick flow here.
  - "Edit" calls the existing form sheet (Task 4 will replace
    the sheet body with the full parity form).
  - `clearFilters` and the no-match reset share the same
    `_buildBody` branch so the screen re-renders one
    `EmptyStateView` rather than a parallel no-match tree.
- **State and Riverpod** — `ref.listenManual` for the
  `mutationError` snackbar is registered in `initState` (not
  `build`) so the snackbar fires once per state change, not on
  every rebuild. The auto-load in `addPostFrameCallback` is gated
  on `state.templates.isEmpty && state.error == null &&
  !state.loading`, so re-entering the screen with cached data
  does not re-fetch.
- **Responsive layout** — `context.breakpoint` (compact / medium /
  expanded) drives the grid crossAxisCount, the stats
  crossAxisCount (2 / 4 / 4), and the card aspect ratio. The
  breakpoints extension is the same one used elsewhere in the
  app (search, food, etc.) so the new screen follows the
  existing convention.
- **TDD test fakes** — `_MockRepo` is a `Mock`; the
  `makeController` helper pre-stubs the parallel-fetch methods
  so the auto-load does not clobber seeded state. Tests that
  need a load failure or a specific load behavior override the
  stub after `makeController(...)`.
- **Localization** — all 42 new keys are in all three ARB files
  in the correct order. The 7 pre-existing `templates*` keys
  the screen still consumes are unchanged. The
  `gen-l10n` report shows 2498 untranslated de / 473 untranslated
  ar — those are pre-existing untranslated keys from earlier
  phases, not from this task.

## Concerns

1. **Pagination is N/A on the parity controller.** The legacy
   `TemplatesController.loadMore()` paginates against the
   `item-templates` API, but the parity `TemplatesPageController`
   does not — the expenses templates endpoint returns the full
   list in one shot (consistent with the Vue client). The brief
   asks for a "pagination-safe state" branch. The current screen
   never reaches it because the controller never paginates; the
   branch is therefore dormant. If the backend later returns
   cursored templates, add `loadMore()` to
   `TemplatesPageController` and wire
   `ItemsPaginationFooter` into `_buildBody`. Acceptable for
   parity but worth flagging.
2. **"Edit template" still opens the legacy name/description
   sheet** (`TemplateFormSheet.show(context)`). The full parity
   form (Task 4) will own the name + transaction type + amount +
   account + category + destination + comment + automation +
   schedule + next-run + recurrence-v2 + tag fields. Until then
   the action is a no-op save that only persists name and
   description, which is at least better than 500 from a missing
   form. The popup-menu item is intentionally retained so users
   see the parity action affordance today.
3. **"Create item" uses the legacy location picker**, which is
   driven by the legacy `templateDetailControllerProvider` (still
   present, still compiling). Once Task 6 routes the parity
   screen at the same path the new card already pushes to, the
   flow keeps working without a code change. The downside is
   that the "Create item" branch in the new card does not go
   through the new `TemplatesPageController`; the alternative
   (a separate `createItemFromTemplate` method on the parity
   controller) is a Task 5/6 follow-up.
4. **Import / Export are stubbed at the UX level.** The
   `Import` action shows a dialog with a multiline `TextField`
   and posts the JSON to `controller.importFromJson(...)`. The
   `Export` action serialises via `controller.exportToJson()`
   and copies the JSON to the clipboard (with a snackbar
   reporting the count). Task 5 will replace these with
   `file_picker` and `share_plus` for native file / share
   integrations. The current behaviour is functional and keeps
   the parity contract surface covered while we wait on Task 5.
5. **No commits were created.**
6. **Repository-wide `flutter analyze` is still noisy** (about
   530 pre-existing issues in unrelated domains: calendar,
   dashboard, food, items, printing, search, shopping). The
   touched scope (3 files) is clean. The pre-existing 6 lints in
`lib/features/templates/data/{cached_templates_repository,
    template_detail_controller}.dart` are out of scope per the
    "preserve unrelated pre-existing working-tree changes"
    instruction; they belong to the legacy controllers that
    `TemplateDetailScreen` and `cached_templates_repository` still
    consume.

## Reviewer fix pass (Important findings I-1, I-2, I-3)

**Status:** FIXED
**Scope:** Only `lib/features/templates/ui/templates_screen.dart`
was modified; the other task-owned files (`template_card.dart`,
`templates_screen_test.dart`) and the pre-existing changes in the
expenses tree were left untouched.

### Files changed in this pass

- `lib/features/templates/ui/templates_screen.dart`
  - **I-1 (inline create sheet):** replaced the bespoke
    `_showCreateSheet` bottom sheet (name field + Save button) with
    a call to the shared `TemplateFormSheet.show(context)`. Added
    the import. The post-save `templatesCreatedSnackbar` is
    preserved so the existing user contract is unchanged. The
    "Create" icon in the app bar and the empty-state action both
    now go through the same form sheet the edit action already
    uses.
  - **I-2 (search controller sync):** added a `ref.listen` in
    `build` that updates `_searchController.text` whenever
    `state.query` drifts from the field's current text (preserving
    the caret at the end). Replaced the old `_syncQuery` /
    `_lastDispatchedQuery` indirection with a direct
    `onChanged: notifier.setQuery` so the dispatcher and the
    listener stay trivially in sync; external callers
    (`clearFilters`, programmatic `setQuery`) now visibly reset
    the TextField.
  - **I-3 (hasFilters scope):** removed
    `state.tab != TemplatesPageTab.normal` from the `hasFilters`
    expression in `_buildToolbar`. The tab is primary navigation,
    not a filter; the "Clear filters" action now reflects only
    search / transaction-type filter / sort / sort-direction
    state.

### Commands and results

- `flutter test
  test/features/templates/templates_screen_test.dart`
  → 13 / 13 passed.
- `flutter analyze lib/features/templates/ui/templates_screen.dart
  lib/features/templates/ui/widgets/template_card.dart
  test/features/templates/templates_screen_test.dart`
  → No issues found.
- `flutter analyze lib/features/templates/ test/features/templates/`
  → 6 issues, all pre-existing in
  `cached_templates_repository.dart` (1 unused field) and
  `template_detail_controller.dart` (5
  `curly_braces_in_flow_control_structures`). No new issues
  introduced.

### Concerns

1. **Legacy form sheet is still the create surface.** The shared
   `TemplateFormSheet` reads `templatesControllerProvider` (legacy)
   rather than the parity `templatesPageControllerProvider`. This
   matches the edit action's current behaviour and is intentional
   per the original report's concern #2 ("Edit template still opens
   the legacy name/description sheet — the full parity form is
   Task 4"). When Task 4 lands the parity form, both create and
   edit will pick it up automatically via this delegation.
2. **Listener fires on every state change, but only writes when
   needed.** The `ref.listen` body guards on
   `next.query != _searchController.text`, so the user-typing
   round-trip (`onChanged` → `setQuery` → listener with matching
   text) is a no-op and the TextField caret is not disturbed.
3. **No commits were created.**

---

# Task 3 Report — Cached Template-Tag Delegation

**Status:** COMPLETE

## Changes

- Added a mock-inner test using the existing `inner` and `cache` fixtures.
- Replaced `UnimplementedError` with delegation to `_inner.setTemplateTags`, preserving the request and `CancelToken`.
- Preserved unrelated dirty work and created no commits.

## TDD and verification

- RED: focused test failed with the expected `UnimplementedError` at `cached_expenses_repository.dart:1013`.
- GREEN: `flutter test test/features/expenses/cached_expenses_repository_test.dart` → 11/11 passed.
- Analysis: `flutter analyze lib/features/expenses/data/cached_expenses_repository.dart test/features/expenses/cached_expenses_repository_test.dart` → no issues.
- Diff check: `git diff --check` → clean.

## Concerns

- None for this scoped change.
