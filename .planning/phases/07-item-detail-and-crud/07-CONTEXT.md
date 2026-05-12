# Phase 7: Item Detail and CRUD - Context

**Gathered:** 2026-05-12T20:15:19+02:00
**Status:** Ready for planning

<domain>
## Phase Boundary

Phase 7 makes inventory items actionable: a full item detail screen, canonical item-detail routing, create/edit item forms, photo capture/gallery, attachment upload/preview/delete, and item delete. It connects prior dashboard/list/taxonomy work into item detail and CRUD without implementing scanner lookup/add flows, QR label generation, lending workflows, move-history workflows, subscription gating, backend changes, floor plans, imports/exports, or broad reporting.

</domain>

<decisions>
## Implementation Decisions

### Detail Screen Shape
- **D-01:** Item detail uses an adaptive opening: phones get the visual hero-photo treatment from `ScreenItemDetail`, while tablet/desktop use a denser split or compact layout.
- **D-02:** Core sections are expanded by default and advanced sections are collapsed. Core includes identity, location, value, tags, photos, and attachments; advanced includes warranty, insurance, custom fields, and similar deeper record data.
- **D-03:** Maintenance history is a prominent full timeline on the detail page, not only a small preview or hidden row.
- **D-04:** Items without photos still show a designed placeholder in the hero/gallery slot, with an add-photo action when editing is allowed.

### Create/Edit Form Flow
- **D-05:** Create/edit uses a single scrollable form rather than a multi-step wizard.
- **D-06:** New items require name, location, quantity, and value before saving.
- **D-07:** Advanced fields are grouped into collapsed sections: Purchase, Warranty, Insurance, Custom Fields, and Notes/Attachments.
- **D-08:** Media handling in the form is hybrid: primary photo/gallery preview appears inline; attachment management opens a focused sheet.

### Photos and Attachments
- **D-09:** On create, save the item first, then upload selected media against the returned item ID.
- **D-10:** Photos are typed attachments using backend type `photo`, but the UI presents them as a dedicated gallery.
- **D-11:** The first uploaded photo becomes the primary photo unless the user changes it.
- **D-12:** Non-photo attachments support upload, preview/download, and delete in Phase 7.

### Actions and Navigation
- **D-13:** Functional Phase 7 actions are edit, delete, share, and media actions.
- **D-14:** Duplicate, QR, move, and lend remain disabled or deferred affordances if shown from the visual reference; they must not become functional Phase 7 scope.
- **D-15:** Delete requires confirmation, then returns to the items list and refreshes previous list/dashboard surfaces.
- **D-16:** Use one canonical shared `/items/:id` detail route for item cards and dashboard recent items.
- **D-17:** After create or edit succeeds, open the saved item detail so users can verify the record and add media.

### Backend Route Correction
- **D-18:** The source plan says `GET /api/v1/items/{id}/full-path`, but the inspected backend registers `GET /api/v1/items/{id}/path`. Downstream agents must use `/path` unless later backend verification proves otherwise.
- **D-19:** Attachment upload uses multipart form data with fields `file`, `name`, optional `type`, and optional `primary`; backend auto-detects photo type by extension when `type` is omitted, but Phase 7 should send explicit type where practical.

### the agent's Discretion
No decisions were delegated to the agent. The user selected explicit options for all discussed areas.

</decisions>

<canonical_refs>
## Canonical References

**Downstream agents MUST read these before planning or implementing.**

### Planning Scope
- `.planning/ROADMAP.md` — Phase 7 goal, task outline, requirement coverage, and dependency on Phases 4, 5, and 6.
- `.planning/REQUIREMENTS.md` — Phase 7 requirement IDs `CRUD-01` through `CRUD-04` and integration notes `INTG-01` through `INTG-03`.
- `.planning/PROJECT.md` — MVP architecture, backend dependency, design dependency, supported platforms, and out-of-scope boundaries.
- `.planning/STATE.md` — current project sequencing; Phase 7 is pending and depends on dashboard, items list, and taxonomy foundations.
- `.planning/phases/04-dashboard/04-CONTEXT.md` — dashboard recent items are display-only until Phase 7 and should link to item detail after this phase.
- `.planning/phases/05-items-list-and-search/05-CONTEXT.md` — item cards are non-navigational until Phase 7; list/search/filter state and item summaries are the launch point for detail navigation.
- `.planning/phases/06-locations-and-tags/06-CONTEXT.md` — taxonomy pickers, location/tag models, and stale-filter behavior to reuse in item create/edit forms.

### Source Plan and Design Specification
- `docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md` — original Phase 7 tasks, endpoint list, intended media dependencies, and `ScreenItemDetail`/create-form references; correct its stale full-path route wording to backend `/path`.
- `docs/superpowers/specs/2026-05-08-hoomi-flutter-app-design.md` — feature-first architecture, item domain scope, attachment/photo model expectations, and phase dependency map.

### External Design References
- `/home/kinan/Other/Develope/Design/hoomi app/project/screens-modules.jsx` — `ScreenItemDetail` and `ScreenAddItem` references for hero photo treatment, sheet-like detail hierarchy, attachment cards, and scrollable add form.
- `/home/kinan/Other/Develope/Design/hoomi app/project/tokens.jsx` — Terracotta palette, density, spacing, card, and color-token guidance.
- `/home/kinan/Other/Develope/Design/hoomi app/project/ui.jsx` — shared primitive styling cues for top bars, chips, cards, buttons, and adaptive navigation.

### Backend References
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/routes.go` — authoritative registration for item detail, item create/update/patch/delete, duplicate, QR, path, condition entries, and attachment routes.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items.go` — item detail, create, update, patch, delete, path, condition entries, custom fields, bulk edit, duplicate, and QR behavior.
- `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/handlers/v1/v1_ctrl_items_attachments.go` — multipart attachment upload, attachment type behavior, preview/download headers, update, and delete behavior.

### Current Code
- `lib/core/api/dio_provider.dart` — shared Dio provider and auth/error interceptors for item CRUD and attachment repositories.
- `lib/core/api/app_exception.dart` and `lib/core/api/api_error_mapper.dart` — typed error handling precedent.
- `lib/core/routing/app_router.dart` — authenticated shell route map where canonical `/items/:id` and create/edit routes must be added.
- `lib/features/items/models/item_models.dart` — existing `ItemSummary`, `ItemsQuery`, location/tag summary, pagination, and bulk edit model precedent.
- `lib/features/items/data/items_repository.dart` — existing item list and bulk-edit repository to extend or split for detail/CRUD endpoints.
- `lib/features/items/data/items_controller.dart` — existing list state and refresh behavior that must be invalidated/refreshed after CRUD actions.
- `lib/features/items/ui/items_list_screen.dart` and `lib/features/items/ui/widgets/item_card.dart` — item cards become navigational after Phase 7 while preserving long-press selection behavior.
- `lib/features/dashboard/ui/widgets/recent_items_section.dart` — dashboard recent items should navigate to the canonical detail route after Phase 7.
- `lib/features/locations/ui/widgets/taxonomy_picker.dart` and `taxonomy_picker_field.dart` — reusable location/tag pickers for create/edit item fields.
- `lib/core/widgets/hoomi_card.dart`, `loading_view.dart`, `error_view.dart`, and `empty_state_view.dart` — reusable surfaces for detail sections, loading, error, empty media states, and form feedback.

</canonical_refs>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/features/items/models/item_models.dart`: extend from item summaries toward full item detail, attachments, purchase/warranty/insurance/custom-field shapes, and form payloads.
- `lib/features/items/data/items_repository.dart`: extend or complement with `get`, `create`, `update`, `patch`, `delete`, `path`, attachment upload/delete/download, and possibly custom-field helper calls.
- `lib/features/locations/ui/widgets/taxonomy_picker.dart`: reuse location single-select and tag multi-select pickers in the create/edit form.
- `lib/core/routing/app_router.dart`: add canonical detail and create/edit routes inside the authenticated shell.
- `lib/core/widgets/*` and `lib/core/theme/*`: reuse Hoomi card/loading/error/empty primitives, breakpoints, spacing, shadows, and Terracotta tokens.
- `lib/l10n/app_en.arb` and `lib/l10n/app_ar.arb`: extend with detail, form, delete confirmation, media, attachment, and validation copy.

### Established Patterns
- Feature code lives under `lib/features/{feature}/models`, `data`, and `ui`.
- Data access uses hand-crafted Dio repositories over generated OpenAPI clients.
- Controllers preserve useful loaded data during refresh/failure where practical.
- Phase 5 list cards support long-press selection; normal tap can become detail navigation only when not in selection mode.
- Phase 6 taxonomy state already supports location/tag refresh, stale IDs, and picker fields.
- User-facing copy must be localized in English and Arabic.

### Integration Points
- Add full item detail and create/edit UI under `lib/features/items/ui/`.
- Add item detail routes, likely `/items/new`, `/items/:id`, and edit navigation from detail while preserving authenticated-shell redirects.
- Wire item cards and dashboard recent items to `/items/:id`.
- Refresh or invalidate item list/dashboard recent item data after create, edit, delete, and media mutations.
- Use `/api/v1/items/{id}/path` for full location path.
- Use attachment routes under `/api/v1/items/{id}/attachments` for photo/gallery and non-photo attachment flows.
- Add tests for full item model parsing, CRUD repository paths/payloads, multipart attachment payloads, detail controller loading/error/delete, create/edit validation, media upload sequencing, canonical routing, list/dashboard navigation, and localization.

</code_context>

<specifics>
## Specific Ideas

- Detail should feel close to `ScreenItemDetail` on phones while becoming more information-dense on larger screens.
- The create form should remain fast despite requiring key fields by using a single scroll and collapsed advanced groups.
- Photos are part of the attachment backend model but deserve first-class gallery treatment in the UI.
- The saved item detail screen is the confirmation surface after create/edit and the place users can continue with media.

</specifics>

<deferred>
## Deferred Ideas

- Duplicate item behavior is deferred even though the backend exposes `/items/{id}/duplicate`.
- QR generation/label behavior is deferred to scanner/barcode or label workflows even though the backend exposes item QR routes.
- Move behavior and move history are deferred beyond Phase 7.
- Lend/lending workflows are deferred beyond Phase 7.
- Backend changes, import/export, floor plans, subscription gating, scanner-driven add/find, and reporting stay outside Phase 7.

</deferred>

---

*Phase: 07-Item Detail and CRUD*
*Context gathered: 2026-05-12T20:15:19+02:00*
