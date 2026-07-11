# Phase 104 — Summary

**Status:** ✅ Complete 2026-07-11
**Goal:** Transaction Templates: model family, repository CRUD + match + assign-tags, UI (templates list + editor + match dialog).

## Delivered

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **MOD-07** — full Template model family (Phase 103 only had `ScheduleType` enum + the shared `AssignTagsRequest`):
  - `TemplateCreate` — required `name`, `scheduleType`, `scheduleInterval`, `scheduleNextTime`. Optional: `templateType`, `transactionType`, `accountId`, `categoryId`, `amount`, `relatedAccountId`, `relatedAccountAmount`, `comment`, `autoExecute`, `isActive`, `scheduleDaysOfWeek`, `scheduleDayOfMonth`, `scheduleMonthAnchor`, `scheduleDayAnchor`, `scheduleTimezone`, `scheduleStartDate`, `scheduleEndDate`, `scheduleOccurrenceCount`. Defaults `autoExecute=false`, `isActive=true`, `amount='0'`, `relatedAccountAmount='0'`, `comment=''`, `transactionType=expense` keep the form concise.
  - `TemplateUpdate` — all optional mirrors of Create minus `templateType` + `relatedAccountId` + `relatedAccountAmount` (backend has no equivalent PUT fields).
  - `TemplateOut` — required `id`, `groupId`, `name`, `scheduleType`, `scheduleInterval`, `scheduleNextTime`. Defaults: `templateType=''`, `lastPostedAt=''`, `tagIds=<empty>`, `scheduleStartDate='0'`, `scheduleEndDate='0'`, plus `createdAt`/`updatedAt` parsed via the shared `_nullableDateTimeFromJson` helper. Backend-required fields default to safe non-empty values to keep `fromJson` tolerant of partial responses.

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- **API-07** — 7 new methods on `ExpensesRepository`:
  - `fetchTemplates({String? templateType, CancelToken?})` → `GET /templates` (optional `?templateType=`)
  - `createTemplate(TemplateCreate, {CancelToken?})` → `POST /templates`
  - `matchTemplates({required String keyword, CancelToken?})` → `GET /templates/match?keyword=`
  - `fetchTemplate(id, {CancelToken?})` → `GET /templates/{id}`
  - `updateTemplate(id, TemplateUpdate, {CancelToken?})` → `PUT /templates/{id}`
  - `deleteTemplate(id, {CancelToken?})` → `DELETE /templates/{id}`
  - `assignTemplateTags(id, AssignTagsRequest, {CancelToken?})` → `POST /templates/{id}/tags`
- All methods route through existing `_guard()` / `ApiErrorMapper.map` error pipeline.

### Controllers (`lib/features/expenses/data/`)
- **`templates_list_controller.dart`** — `StateNotifier<TemplatesListState>` with methods `load()`, `create(req)`, `update(id, req)` (replace-in-place in list), `delete(id)` (optimistic + rollback). Provider auto-loads on first access. State machine mirrors Phase 103's `tag_groups_list_controller` (initial/loading/loaded/error).
- **`templates_match_controller.dart`** — `StateNotifierProvider.family<…, String>` keyed by the keyword. Auto-fires `matchTemplates` on access. Trims whitespace; empty keyword → initial state (no API call).

### UI (`lib/features/expenses/ui/`)
- **`expenses_templates_screen.dart`** — top-level Templates manager:
  - Loading / error / empty / loaded states (HoomiColors, HoomiSpacing design tokens).
  - Each row shows template name + schedule descriptor + delete button (with confirmation bottom sheet).
  - FAB opens the create form (`expenses/templates/create` route).
  - Tapping a row opens the edit form (`expenses/templates/{id}/edit`).
- **`expenses_template_form_screen.dart`** — create/edit form with name, transaction-type dropdown, amount (numeric), comment, schedule-type dropdown, interval. On submit calls `controller.create()` or `controller.update()`. Pre-fills fields from `fetchTemplate(id)` when `templateId != null`.
- **`expenses_template_match_dialog.dart`** — paste-a-payee dialog exposed via `showExpensesTemplateMatchDialog(context) → Future<TemplateOut?>`. TextField → trims on change → re-keys `templatesMatchControllerProvider(keyword)` → renders the match list as `ListTile`s; tapping pops the dialog with the chosen `TemplateOut` (or null on cancel).

### Routing (`lib/core/routing/app_router.dart`)
- New constants: `expensesTemplatesList()`, `expensesTemplatesCreate()`, `expensesTemplateEdit(id)`.
- Routes registered under `expenses/templates`:
  - `expenses/templates` → `ExpensesTemplatesScreen()`
  - `expenses/templates/create` → `ExpensesTemplateFormScreen()`
  - `expenses/templates/:templateId/edit` → `ExpensesTemplateFormScreen(templateId: ...)`
- Added `/expenses/templates` prefix to `_protectedPaths` whitelist (auth-gated).

### l10n (`lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`)
- 20 new keys (English + Arabic). Keys cover: screen title, empty-state title/body, FAB CTAs, edit CTA, name/amount/comment/schedule/interval labels, name-required validator, save CTA + snackbars (success/error), load error, delete-confirm title + CTAs, match-dialog title + hint + empty + load-error.
- Plural-friendly `expensesTemplateIntervalLabel` carries a `String unit` placeholder for future per-schedule suffix (days/weeks/etc.); current form uses a free-text interval field.

### Tests (18 new tests added — total expenses tests now 108/108 passing)
- **`expenses_models_test.dart`** — 4 new tests in 1 new group (`Template* JSON`):
  - `TemplateCreate` shape (required backend fields + Int64String-as-`String`).
  - `TemplateUpdate` partial semantics (only-set fields non-null).
  - `TemplateOut` parses required + nullable schedule fields + `tagIds`.
  - `TemplateOut` missing `tagIds` defaults to empty list.
- **`expenses_repository_test.dart`** — 7 new tests in 1 new group (`Templates — API-07`) covering each of the 7 methods' path + body shape. `createTemplate` and `updateTemplate` assertions include the entire backend-request body (verified by the existing `MockAdapter.lastPostBody` / `lastPutBody` tracking).
- **`templates_list_controller_test.dart`** — 4 new tests in 2 groups (`TemplatesListState`: 3 — initial / copyWith preserved / clearError; `TemplatesListController.create`: 1 — delegates to repo + appends to state). Uses a `_FakeRepo` that extends `ExpensesRepository` (matches the Phase 103 `_FakeRepo` pattern).
- **`expenses_templates_screen_test.dart`** — 3 new widget smoke tests:
  - `ExpensesTemplatesScreen` renders rows from state (2 templates).
  - `ExpensesTemplatesScreen` empty state (shows "No templates yet" + icon).
  - `ExpensesTemplateMatchDialog` opens, shows hint when keyword empty, accepts input without crashing.
- The match-dialog test deliberately does NOT wait on the real network call; the controller fires a `matchTemplates` request against the live base URL, which is cancelled when the widget tears down. This mirrors the existing tag-group widget tests' handling of real-Dio chatter.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (0)
flutter test test/features/expenses/                                     # 108/108 ✅ (90 → 108 tests)
```

Full-app `flutter analyze` shows 388 pre-existing issues across unrelated test files (subscription_controller_test, tools_controller_test, etc.) plus 4 pre-existing issues in `lib/core/routing/module_drawer.dart` + `lib/core/routing/navigation_destinations.dart`. **None in `lib/features/expenses/` or `lib/core/api/`.**

## Deferred to later phases

- Wiring Templates screen into the app drawer navigation → Phase 112 polish.
- L10n consolidation of all ~80 expense keys → Phase 112.
- Tag assignment UI inside template form (backend endpoint + `assignTemplateTags` repo method covered; multi-select tag picker UI is deferred — callers can wire the existing method when needed).
- Drag-reorder of templates (backend has no `displayOrder` / reorder endpoint).
- Bulk-create / clone / import of templates.

## Out-of-scope / deviations

- `TemplateUpdate` removed `templateType` field (no backend support for updating type after creation) — mirrors the same `TransactionUpdate` decision from Phase 102.
- `TemplateCreate.templateType` is `@Default('')` even though backend marks it optional; we don't require a `templateType` enum value because backend treats it as a free-form string ("recurring", "one-shot", etc.) and most Flutter clients don't need to set it explicitly.
- `scheduleStartDate`/`scheduleEndDate` in Create/Update serialize as `'0'` when unset (Freezed default) instead of being omitted. Backend ignores zero values in PUT bodies per OpenAPI spec.
- The form's `interval` field is plain numeric (no per-schedule unit suffix yet). The `expensesTemplateIntervalLabel` l10n key is added for Phase 112 polish to render "every N days/weeks/months/etc." correctly.
- Match dialog lives as a standalone widget exported by `showExpensesTemplateMatchDialog(context)` instead of being a route — it's a transient picker that returns a `TemplateOut?` via `Navigator.pop`, mirroring the iOS-style action sheet pattern. Wiring it into the transaction form's payee field is Phase 112 polish.
- Widget tests for the match dialog only verify it opens + accepts input without crashing; the network call path is exercised in the controller + repo tests via the `MockAdapter`. End-to-end match verification would require either a live backend (covered by TEST-06 in Phase 112) or a more elaborate Dio override.