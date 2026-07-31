# Templates Page Vue-Parity Design

## Goal

Make `lib/features/templates/ui` functionally equivalent to the working Vue expenses templates page, including normal and scheduled templates and every available action and option.

## Architecture

Use the existing expenses template domain as the single source of truth rather than extending the unrelated item-template API. Riverpod owns loading, mutations, filters, sorting, import/export, tag presets, and import-rule state. Reuse existing expense models, repositories, routing, localization, account/category/tag APIs, and shared Hoomi UI primitives.

UI boundaries:

- Templates screen: header, summary, tabs, toolbar, loading/error/empty states, responsive card layout.
- Template card: metadata, tags, paused/automation badges, edit/duplicate/create-item/delete actions.
- Create/edit sheet: transaction fields, conditional category/transfer fields, comment, advanced automation, schedule controls, tags, validation, and preview.
- Frequency picker: schedule type, interval, recurrence v2 fields, date range/count/timezone.
- Tag picker and presets dialog.
- Import-rule builder dialog.
- JSON import/export helpers using the platform file APIs already present in the project.

## Behavior

- Split templates by normal versus scheduled, using the same schedule detection rule as Vue.
- Search name, comment, transaction type, account, related account, and category.
- Filter by modify balance, income, expense, transfer out, and transfer in.
- Sort by name, amount, transaction type, or next scheduled run.
- Create and edit support name, transaction type, amount, account, category, related account, comment, tags, schedule type, interval, next run date, recurrence v2 fields, auto-execute/reminder-only, and active/paused state.
- Category options depend on income/expense type; transfer destination excludes the source account.
- Validate required name, non-negative numeric amount, transfer account requirements/difference, and scheduled frequency/interval/next date.
- Preserve form state on failed mutations and report failures inline or through the existing snackbar pattern.
- Duplicate retains all template fields and tags with a copy name.
- Delete requires confirmation.
- Import accepts a JSON array, creates valid templates, restores tags, reports parse/operation outcomes, and refreshes data. Export writes the current template collection as JSON.
- Tag presets create missing tags in the selected group. Rule builder lists, creates, and deletes payee/category/priority rules.

## Responsive UI

Use a single-column layout on narrow screens and multi-column cards/form preview on wide screens. Keep all actions reachable through overflow menus and preserve accessible labels and minimum touch targets.

## Verification

Add controller tests for classification, search/filter/sort, validation, schedule payload mapping, duplicate/delete/import behavior, and tag/rule mutations. Add widget tests for loading/error/empty states, tabs, toolbar, conditional form fields, and confirmation dialogs. Run formatting, static analysis, and the repository test suite.

## Scope boundary

Do not create a second template API or duplicate Vue-only business logic. If an endpoint/model is absent from the Flutter expenses domain, add the smallest repository/model method needed to match the existing backend contract.
