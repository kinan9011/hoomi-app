# Templates Vue-Parity Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Replace the incomplete Flutter templates page with native Flutter parity for the working Vue expenses templates page.

**Architecture:** Reuse `features/expenses` template models and repository as the backend contract. Add one focused Riverpod feature controller for page state and mutations, then build the page from focused Flutter widgets and dialogs while retaining existing routing/localization patterns.

**Tech Stack:** Flutter, Riverpod StateNotifier, Dio, Freezed/json_serializable models, file_picker, share_plus, mocktail, Flutter widget tests.

## Global Constraints

- Existing expenses template API/models are the single source of truth.
- No new third-party dependencies.
- Money remains serialized in the backend’s existing string/cents format.
- Reuse existing localization keys; add ARB keys and regenerate localization when missing.
- Preserve form state after failed mutations.
- Run `dart format`, `flutter analyze`, and targeted tests after each task; full tests before completion.

## File Structure

| Concern | File | Role |
|---|---|---|
| Page state | `lib/features/templates/data/templates_page_controller.dart` | Fetch templates plus accounts/categories/tags/groups and manage filters/actions/dialog data |
| API extensions | `lib/features/expenses/data/expenses_repository.dart` | Expose missing tag, preset, import/export, and import-rule calls using existing API paths |
| Models | `lib/features/expenses/models/expenses_models.dart` | Add only missing request/response fields required by Vue parity; regenerate generated files |
| Main page | `lib/features/templates/ui/templates_screen.dart` | Header, stats, tabs, toolbar, responsive grid, state views |
| Cards | `lib/features/templates/ui/widgets/template_card.dart` | Full metadata and action menu |
| Form | `lib/features/templates/ui/widgets/template_form_sheet.dart` | Complete create/edit form, validation, preview, tools |
| Schedule | `lib/features/templates/ui/widgets/template_frequency_picker.dart` | Frequency and recurrence-v2 controls |
| Tags | `lib/features/templates/ui/widgets/template_tag_picker.dart` | Tag selection by group |
| Dialogs | `lib/features/templates/ui/widgets/template_tools_dialogs.dart` | Delete, import rules, tag presets, import/export feedback |
| Tests | `test/features/templates/**` | Controller and widget parity coverage |

## Task 1: Align the expenses contract

**Files:**
- Modify: `lib/features/expenses/models/expenses_models.dart`
- Regenerate: `lib/features/expenses/models/expenses_models.freezed.dart`, `lib/features/expenses/models/expenses_models.g.dart`
- Modify: `lib/features/expenses/data/expenses_repository.dart`
- Modify: `lib/core/api/items_api_paths.dart` or the existing expenses API path file
- Test: `test/features/expenses/templates_contract_test.dart`

- [ ] Add/verify `TemplateOut`, `TemplateCreate`, and `TemplateUpdate` fields for transaction type, account/category IDs, related account, amount, comment, schedule fields, auto-execute, active state, and recurrence-v2 fields.
- [ ] Add repository methods with exact typed signatures for listing accounts/categories/tags/tag groups, setting template tags, listing/creating/deleting import rules, and creating tags.
- [ ] Reuse existing path constants; add only absent endpoints.
- [ ] Write mock repository tests asserting request JSON contains null-safe conditional category/related-account fields and schedule values.
- [ ] Run `dart run build_runner build --delete-conflicting-outputs`, `dart format lib test`, `flutter analyze`, and `flutter test test/features/expenses/templates_contract_test.dart`.

## Task 2: Build page controller with TDD

**Files:**
- Create: `lib/features/templates/data/templates_page_controller.dart`
- Test: `test/features/templates/templates_page_controller_test.dart`

- [ ] Write tests for normal/scheduled classification, text search, transaction filter, all four sort modes, stats, and clear filters.
- [ ] Write tests for validation: name, numeric/non-negative amount, transfer accounts, schedule type, interval, and next date.
- [ ] Implement immutable page state containing raw templates, related lookup data, tab, query, filter, sort, loading/mutation errors, and import/rule/preset state.
- [ ] Implement load/refresh, create/update/delete/duplicate, set tags, import/export conversion, and rule/preset mutations through the expenses repository.
- [ ] Ensure failed mutations do not clear active form data; expose errors for the existing snackbar pattern.
- [ ] Run targeted controller tests and `flutter analyze`.

## Task 3: Implement the parity screen and cards

**Files:**
- Modify: `lib/features/templates/ui/templates_screen.dart`
- Modify: `lib/features/templates/ui/widgets/template_card.dart`
- Test: `test/features/templates/templates_screen_test.dart`

- [ ] Replace the current item-template grid data source with the new page controller.
- [ ] Add header actions for import, export, and create; four stats cards; normal/scheduled tabs with counts; search/filter/sort toolbar and clear-filters action.
- [ ] Add loading, fetch-error, empty/no-match, refresh, and pagination-safe states.
- [ ] Render responsive one/two/three-column cards with transaction type, amount, account/category, comment, schedule, tags, paused badge, and execution-mode badge.
- [ ] Add edit, duplicate, create-item, and confirmed delete actions while retaining existing routes where applicable.
- [ ] Test tabs, stats, filters, empty/error states, card badges, and action menus.
- [ ] Run widget tests and `flutter analyze`.

## Task 4: Implement the complete form and recurrence picker

**Files:**
- Modify: `lib/features/templates/ui/widgets/template_form_sheet.dart`
- Create: `lib/features/templates/ui/widgets/template_frequency_picker.dart`
- Create: `lib/features/templates/ui/widgets/template_tag_picker.dart`
- Test: `test/features/templates/template_form_sheet_test.dart`

- [ ] Write widget tests for conditional category and transfer fields, scheduled-only controls, validation messages, and preview updates.
- [ ] Replace name/description-only form with name, transaction type, amount, account, category, destination account, comment, automation switches, schedule settings, next-run date, recurrence-v2 fields, and tags.
- [ ] Implement frequency picker for interval/type, weekly days, day-of-month, month anchors, timezone, start/end dates, and occurrence count.
- [ ] Implement grouped tag chips with add/remove behavior and deduplicated selections.
- [ ] Map create/update payloads to `TemplateCreate`/`TemplateUpdate`, including normal templates using zero/empty schedule values and scheduled templates using the selected schedule.
- [ ] Preserve values on failure and dismiss only after successful save.
- [ ] Run widget tests and `flutter analyze`.

## Task 5: Add import/export, rules, and tag presets

**Files:**
- Create: `lib/features/templates/ui/widgets/template_tools_dialogs.dart`
- Modify: `lib/features/templates/data/templates_page_controller.dart`
- Modify: `lib/l10n/app_en.arb`, `lib/l10n/app_de.arb`, `lib/l10n/app_ar.arb` only if required
- Test: `test/features/templates/template_tools_dialogs_test.dart`

- [ ] Write tests for valid/invalid JSON import, imported count, export payload, rule add/delete, and preset creation skipping existing tag names.
- [ ] Use `file_picker` for JSON selection and `share_plus`/existing platform file patterns for export; do not add dependencies.
- [ ] Implement rule builder list/add/delete with payee pattern, optional category, and priority.
- [ ] Implement preset selection by tag group for Food, Transportation, Health, Entertainment, and Home.
- [ ] Add missing localized strings through ARB files and regenerate localization.
- [ ] Run targeted tests and `flutter analyze`.

## Task 6: Route integration and regression verification

**Files:**
- Modify: `lib/core/routing/app_router.dart` only if the templates route still points at the old domain
- Modify: existing templates/detail integration files only where compile errors require it
- Test: `test/features/templates/**`, existing template tests

- [ ] Point the requested templates route at the Vue-parity screen and preserve detail/create-item navigation.
- [ ] Remove dead item-template UI/controller references only after all callers are migrated.
- [ ] Run `dart format lib test`.
- [ ] Run `flutter analyze` and resolve all warnings/errors.
- [ ] Run `flutter test test/features/templates test/features/expenses`.
- [ ] Run the full `flutter test` suite.

## Self-review

- Spec coverage: architecture is Task 1/2; tabs/search/filter/sort/stats are Task 3; complete form/scheduling/tags are Task 4; import/export/rules/presets are Task 5; routing and verification are Task 6.
- Placeholder scan: no TODO/TBD implementation steps; every task names files, behavior, tests, and commands.
- Type consistency: controller repository methods are introduced in Task 1 and consumed by Task 2; `TemplateCreate`/`TemplateUpdate` are established before form mapping in Task 4.
