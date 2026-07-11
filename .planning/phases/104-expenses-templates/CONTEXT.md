# Phase 104 — Expenses: Transaction Templates

**Status:** In progress
**Goal:** Template model family, repository CRUD + match + assign-tags, UI (list + editor + match dialog).

## Source-of-truth schemas

Backend OpenAPI (`Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`) defines:

- `TemplateCreate` (lines 2278–2312): required `name`, `scheduleType`, `scheduleInterval`, `scheduleNextTime`. Optional: `templateType`, `transactionType`, `accountId`, `categoryId`, `amount`, `relatedAccountId`, `relatedAccountAmount`, `comment`, `autoExecute`, `isActive`, `scheduleDaysOfWeek`, `scheduleDayOfMonth`, `scheduleMonthAnchor`, `scheduleDayAnchor`, `scheduleTimezone`, `scheduleStartDate`, `scheduleEndDate`, `scheduleOccurrenceCount`.
- `TemplateUpdate` (2313–2340): all optional, mirrors Create minus `templateType`, `relatedAccountId`, `relatedAccountAmount`.
- `TemplateOut` (2341–2386): all Create+Update fields + server-managed `id`, `groupId`, `templateType` (note: schema requires it!), `lastPostedAt`, `tagIds: List<UUID>`, `createdAt`, `updatedAt`.

Endpoints (895–1010):
- `GET /expenses/templates?templateType=` → `TemplateOut[]`
- `POST /expenses/templates` (body `TemplateCreate`) → `201 TemplateOut`
- `GET /expenses/templates/match?keyword=` → `TemplateOut[]` (up to 5)
- `GET /expenses/templates/{id}` → `TemplateOut`
- `PUT /expenses/templates/{id}` (body `TemplateUpdate`) → `TemplateOut`
- `DELETE /expenses/templates/{id}` → `204`
- `POST /expenses/templates/{id}/tags` (body `AssignTagsRequest`) → `204`

## Reused

- `ScheduleType` enum (Phase 103) — every-n-days → `everyNdays`.
- `AssignTagsRequest` (Phase 102) — unchanged; tags are `List<String>`.
- Path constants already in `lib/core/api/expenses_api_paths.dart`: `templates`, `templatesMatch`, `template(id)`, `templateTags(id)`.

## Approach

1. Models: append `TemplateCreate`, `TemplateUpdate`, `TemplateOut` to `expenses_models.dart` (Freezed, `Int64String → String`, snake-case for explicit `@JsonKey(name: ...)` fields, schedule fields as plain types — backend JSON uses camelCase `scheduleType` etc., already in-snake for `transactionType`).
2. Repository: 7 methods on `ExpensesRepository` (`fetchTemplates`, `createTemplate`, `matchTemplates`, `fetchTemplate`, `updateTemplate`, `deleteTemplate`, `assignTemplateTags`).
3. Controllers: one list controller (load/create/update/delete + optimistic-delete rollback), one match controller (request by query → returns matches).
4. UI: `ExpensesTemplatesScreen` (list + delete) + `ExpensesTemplateFormScreen` (create/edit) + `ExpensesTemplateMatchDialog` (paste payee → call matchTemplates → present selectable result that returns the chosen template via `Navigator.pop`).
5. Routes: `/expenses/templates`, `/expenses/templates/create`, `/expenses/templates/:id/edit`, `/expenses/templates/match` (modal/dialog).
6. l10n: ~14 keys (en + ar). No new keys for full tag UI (reuse existing `expensesAddTagGroupCta`/`expensesTags*` only if needed; tag assignment inside templates uses `expensesTagsTitle`).
7. Tests: model parity (4 tests), repository (7 tests), controller (state tests), widget smoke (renders rows + empty state + dialog renders match list).

## Out-of-scope

- Drag-reorder of templates (backend has no `displayOrder` and no reorder endpoint).
- Tag assignment UI inside template form (backend endpoint covered, but full multi-select tag picker is deferred — `assignTemplateTags` is exposed via repo so callers can wire it later; Phase 112 polish).
- Bulk-create / clone / import of templates.

## Deviations from backend defaults

- `templateType` defaults to `''` if backend omits it (out schema marks it required but is forgiving in practice; matches other models where required-but-tolerated fields default to safe empty).
- Schedule-related optional fields use sensible defaults (`autoExecute: false`, `isActive: true`) to reduce editor boilerplate.
