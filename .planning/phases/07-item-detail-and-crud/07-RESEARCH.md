# Phase 7: Item Detail and CRUD - Research

**Researched:** 2026-05-13
**Status:** Complete

## Research Question

What do we need to know to plan item detail, create/edit, photos, attachments, delete, and cross-phase navigation well?

## Current App Patterns

- Feature code is organized under `lib/features/items/{models,data,ui}` with hand-written Dio repositories, Riverpod `StateNotifier` controllers, Freezed DTOs, and focused tests.
- Phase 5 already owns item list state, `ItemSummary`, `ItemsQuery`, `ItemsRepository.fetchItems`, `ItemsController.refresh`, adaptive `ItemCard`, and explicit load-more behavior.
- Phase 6 already owns taxonomy repositories, `TaxonomyController`, `LocationSingleSelectPicker`, `TagMultiSelectPicker`, and `TaxonomyPickerField`; Phase 7 should reuse those for item forms instead of adding another picker.
- Phase 4 dashboard recent items are currently display-only rows; Phase 7 should make them navigate to the same canonical item detail route as item cards.
- Routing uses `StatefulShellRoute.indexedStack` with authenticated shell branches and route constants in `AppRoutes`. Protected paths are currently exact-path strings, so nested `/items/:id` routes need protection via either explicit route matching logic or carefully registered shell routes.
- User-facing copy lives in `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`; generated localization files must be regenerated with `flutter gen-l10n`.

## Backend Contracts

Authoritative backend references:

- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items_attachments.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_maint_entry.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_items.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_item_attachments.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_maintenance.go`
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/internal/data/repo/repo_locations.go`

Confirmed endpoints:

| Behavior | Method/Path | Notes |
|----------|-------------|-------|
| Detail | `GET /api/v1/items/{id}` | Returns `repo.ItemOut`. |
| Create | `POST /api/v1/items` | Body is `repo.ItemCreate`; returns `ItemSummary`; duplicate warning may return 409 with `matches`. |
| Full update | `PUT /api/v1/items/{id}` | Body is `repo.ItemUpdate`; returns `ItemOut`. |
| Patch | `PATCH /api/v1/items/{id}` | Body is `repo.ItemPatch`; supports quantity, location, and tags. |
| Delete | `DELETE /api/v1/items/{id}` | Returns 204. |
| Location path | `GET /api/v1/items/{id}/path` | Correct route. Do not use stale `/full-path`. |
| Condition history | `GET /api/v1/items/{id}/condition-entries` | Read-only detail data. |
| Maintenance timeline | `GET /api/v1/items/{id}/maintenance` | Supports `status`; read-only in Phase 7. |
| Attachment upload | `POST /api/v1/items/{id}/attachments` | Multipart `file`, required `name`, optional `type`, optional `primary`; returns updated `ItemOut`. |
| Attachment update | `PUT /api/v1/items/{id}/attachments/{attachment_id}` | Body has `type`, `title`, `primary`; returns updated `ItemOut`. |
| Attachment delete | `DELETE /api/v1/items/{id}/attachments/{attachment_id}` | Returns 204. |
| Attachment preview/download | `GET /api/v1/items/{id}/attachments/{attachment_id}` | Serves file with `Content-Disposition`, `X-Content-Type-Options: nosniff`, `X-Frame-Options: DENY`, strict CSP. |

Important DTO fields:

- `ItemCreate`: `name`, `quantity`, `description`, `locationId`, `tagIds`, `serialNumber`, `itemType`, `condition`, `parentId`, `skipDuplicateCheck`.
- `ItemUpdate`: full detail fields including `name`, `description`, `quantity`, `insured`, insurance provider/policy/date/value/notes, `archived`, `locationId`, `tagIds`, serial/model/manufacturer, lifetime warranty, warranty expiry/details, purchase time/from/price, sold fields, `notes`, `fields`, item type, condition, low-stock threshold, `skipDuplicateCheck`.
- `ItemOut`: extends summary with parent, sync child flag, serial/model/manufacturer, insurance dates/notes, warranty details, purchase fields, sold fields, notes, `attachments`, and `fields`.
- `ItemAttachment`: `id`, `createdAt`, `updatedAt`, `type`, `primary`, `path`, `title`, `mimeType`, `thumbnail`.
- `ItemField`: `id`, `type`, `name`, `textValue`, `numberValue`, `booleanValue`.
- `ItemPath`: `type`, `id`, `name`; values are `location` and `item`.
- `MaintenanceEntryWithDetails`: wraps maintenance entry plus `itemName` and `itemID`.

## Technical Approach

1. Extend `item_models.dart` rather than creating an unrelated model file. Keep `ItemSummary` as the list/dashboard contract and add full-detail types beside it.
2. Extend `ItemsRepository` with detail and mutation methods. Keep guarded Dio calls and use exact backend paths.
3. Add multipart upload through Dio `FormData` and `MultipartFile`; expose a platform-neutral `ItemMediaUploadDraft` or equivalent so UI can queue files without knowing request internals.
4. Add dedicated detail/form state controllers so Phase 5 list state remains focused on pagination and selection.
5. Use refresh/invalidation hooks after create/edit/delete/media mutations: refresh `ItemsController`, dashboard controller, and taxonomy controller where counts or recent surfaces can change.
6. Make item detail routes canonical and shared: `/items/:id`, plus create/edit routes such as `/items/new` and `/items/:id/edit`.
7. Preserve Phase 5 long-press selection: normal tap navigates only when `isSelectionMode == false`; long-press still enters selection mode.
8. Reuse Phase 6 taxonomy picker fields in the create/edit form for required location and optional tags.

## UI Constraints

- Phone detail: 220-260dp hero/gallery area plus sheet-like content with 16px max top radius.
- Tablet/desktop: denser split layout, keeping gallery, item identity, value, tags, and primary actions visible without a marketing hero.
- Core sections expanded: identity, location, value, tags, photos, attachments.
- Advanced sections collapsed: purchase, warranty, insurance, custom fields, notes.
- Maintenance history is a prominent full read-only timeline, not a tiny preview.
- No-photo states must still reserve the hero/gallery slot and expose `Add Item Photo` when editing is allowed.
- Create/edit is one scrollable form on all breakpoints; no wizard.
- Required fields before saving: item name, location, quantity, and value per phase decision, even though backend `ItemCreate` does not natively expose purchase price. The form should map value to the relevant purchase/value field supported by the chosen payload and keep the validation explicit.

## Security and Reliability Risks

- Attachment preview/download is file handling. Preserve backend security posture, never inline unsafe MIME assumptions in Flutter, and use platform-safe opening/downloading.
- Multipart file names must be user-recognizable but not trusted for paths; backend sanitizes names, UI should still avoid constructing paths from names.
- Delete is destructive and must be confirmed with item name before mutation.
- Duplicate, QR, move, and lend routes exist on the backend but are out of scope; plans must not call them.
- Partial media failure must not hide or roll back the saved item record.
- Nested routes must remain protected; unauthenticated `/items/:id`, `/items/new`, and `/items/:id/edit` must redirect to login.

## Validation Architecture

Phase 7 needs focused automated tests before app-wide checks:

- Model tests: full detail JSON, attachment/photo separation, path parsing, maintenance parsing, create/update payloads, zero dates/null dates.
- Repository tests: exact paths for get/create/update/patch/delete/path/maintenance/attachment upload/update/delete/download.
- Controller tests: load success/not-found/failure, refresh preserves previous detail, delete returns success state, create saves first then uploads queued media, partial media failures remain visible.
- Widget tests: detail loading/error/not-found/loaded sections, form required validation, taxonomy picker integration, photo placeholder/add action, attachment sheet actions, delete confirmation.
- Router/widget integration tests: `/items/:id`, `/items/new`, `/items/:id/edit`, card tap vs long-press behavior, dashboard recent item navigation, unauthenticated redirect.
- Localization generation and app-wide checks: `flutter gen-l10n`, `dart run build_runner build --delete-conflicting-outputs`, `flutter analyze --no-fatal-infos`, focused tests, `flutter test`, and Linux smoke run when feasible.

## Out of Scope Guardrails

- Do not implement scanner add/find, barcode lookup autofill, QR labels, duplicate item behavior, move/lend workflows, floor plans, imports/exports, subscription gating, backend changes, or maintenance editing.
- If deferred actions are visible, they must be disabled, localized, secondary, and must not call backend routes.

## RESEARCH COMPLETE
