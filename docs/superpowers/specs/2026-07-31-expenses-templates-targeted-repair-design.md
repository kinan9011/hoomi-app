# Expenses Templates Targeted Repair Design

## Goal

Make the existing expenses templates page, controller, widgets, repository integration, and tests work coherently inside `lib/features/expenses` without replacing the user's uncommitted implementation or adding a new template-detail feature.

## Architecture

Keep `TemplatesPageController` as the only page-level state source for the parity templates screen. Keep create and edit in `TemplateFormSheet`; template cards open that sheet rather than navigating into the unrelated item-templates module. Keep repository behavior behind `ExpensesRepository`, with `CachedExpensesRepository` delegating every supported template operation to its inner repository.

## Behavior

- Preserve the current normal/scheduled tabs, search, sorting, stats, import/export, rules, presets, and form structure.
- Transfer-in and transfer-out filters must select a primary account before applying and must pass that account ID to the controller.
- Clearing search/filter/sort state must preserve the currently selected normal/scheduled tab.
- Editing derives scheduled state from `templateType`, preserving all recurrence values.
- Creating a normal template uses harmless zero schedule wire values; creating a scheduled template requires a valid interval and next date.
- Card activation opens the expenses template edit sheet. It must never navigate to `/templates/:id`, which belongs to item templates.
- `CachedExpensesRepository.setTemplateTags` delegates to the wrapped repository instead of throwing.
- Existing dirty-worktree changes are preserved. No unrelated cleanup, model redesign, route expansion, or dependency additions.

## Tests

- Correct all template tests to import the expenses controller and expenses widgets.
- Override `templatesPageControllerProvider` in screen tests so no real repository or HTTP request is used.
- Add focused regressions for preserving the selected tab on clear, primary-account transfer filtering, scheduled edit state, card-to-edit behavior, and cached tag delegation.
- Run targeted template/repository tests, `dart format` on changed Dart files, and `flutter analyze`.

## Scope Boundary

Do not build or register a new expenses-template detail route. Do not refactor the legacy templates list controller used by the transaction form. Do not remove unrelated uncommitted files or changes. Do not commit unless the user explicitly asks.
