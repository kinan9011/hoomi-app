# Wardrobe Flutter Module Implementation Plan

**Status:** planning only; no Wardrobe product code is implemented by this document  
**Prepared:** 2026-08-30  
**Flutter snapshot:** `b697e28d22526b70d2297c6fa3c4d575421b343f`  
**Wardrobe snapshot:** `eef2acb96b677f92b101b5a5b9af0dcff54e8e9f`  
**Target app:** `/home/kinan/Other/Develope/hoomi_app`  
**Backend source:** `/home/kinan/Other/Develope/Hoomi-Modules/wardrobe`

## 1. Outcome

Implement Wardrobe as a native Hoomi Flutter module, using the installed Hoomi API and the app's existing Dio, Riverpod, generated routing, offline, localization, and One UI systems.

The work should ship in dependency order:

1. freeze the real HTTP contract;
2. add the typed Flutter foundation;
3. register the module and its routes;
4. ship the core item journey;
5. add lifecycle and planning workflows;
6. add travel and commerce workflows;
7. add import, export, and sharing;
8. add offline writes and AI only after their backend contracts pass explicit gates;
9. complete localization, accessibility, integration tests, and release verification.

This is deliberately not a single-screen CRUD task. The live route mounter currently registers 152 routes across items, media, search, wear, care, looks, calendar, trips, wishlist, resale, import, export, sharing, offline acknowledgement, perception, and generative suggestions.

## 2. Verified current state

### 2.1 Wardrobe backend

- `backend/handlers/routes_host.go` is the live route authority. It registers 152 routes beneath the host's Wardrobe API mount.
- `module.json` declares 86 endpoints: 58 owner-only, 25 authenticated-read, and 3 public routes.
- A direct comparison found 66 live routes absent from `module.json`; no declared route was stale at the inspected snapshot.
- `docs/api/openapi.yaml` is not a usable Wardrobe contract. It currently documents only a health operation.
- `docs/plan.md` is product intent, not proof that a route or response exists.
- Core item CRUD, search, media, location, timeline, status, wear, care, lending, looks, calendar, reports, resale, trips, wishlist, import, export, sharing, outbox acknowledgement, and AI handlers exist.
- The route mounter constructs some advanced services with unavailable dependencies:
  - assisted import is created with nil provider dependencies;
  - async export jobs are mounted with a nil runner callback;
  - perception proposals are mounted with a nil run callback;
  - AI can intentionally return unavailable when encrypted credential storage is not configured.
- `POST /wardrobe/outbox/ack` records the result of a mutation. It does not perform the mutation. The client must replay the original operation first, then acknowledge its response.
- Backend tenancy is group-scoped. Every authenticated Flutter request must retain the host's active-group header, and backend write authorization remains authoritative.
- The previous live host baseline was not fully green. Before implementing advanced features, rerun the backend's current gates instead of assuming that historical failures still have the same cause.

### 2.2 Flutter app

- No Wardrobe feature, route, model, repository, controller, localization key, or test currently exists in `hoomi_app`.
- `dioProvider` already supplies:
  - the selected server base URL;
  - bearer-token handling and refresh;
  - `X-Group-Id` through `GroupHeaderInterceptor`;
  - centralized error mapping, logging, and request caching.
- The app's active group ID is a UUID string. Local Drift tables use `groupIdHash(...)` to namespace that UUID as an integer; Wardrobe must reuse this bridge and must not parse a UUID as an integer.
- Route input is `lib/core/routing/generated/manifest.yaml`; `dart run build_runner build` generates `manifest.dart`.
- `screenFactories` maps route IDs to widgets. `module_drawer.dart` and `auth_redirect.dart` enforce enabled-module visibility and access.
- Feature models use Freezed and JSON serialization. Feature state commonly uses repository providers plus `StateNotifierProvider`, including family/auto-dispose controllers for detail screens.
- `Food` is the closest basic item/list/detail example. `Recipes` is the closest complex example for child records, photo uploads, calendar integration, and cached repositories.
- Public item sharing already has an unauthenticated standalone Dio pattern in `features/shared`, but it targets the host's generic share API and contains untranslated UI copy. Wardrobe sharing needs its own DTO and endpoint contract while reusing the security pattern.
- `docs/design.md` is the normative One UI contract. EN/DE/AR, RTL, compact-to-expanded layouts, 200% text scale, keyboard/focus behavior, and reduced motion are release requirements.

## 3. Contract authority and allowed APIs

Use this source order whenever two files disagree:

1. installed host behavior and `backend/handlers/routes_host.go`;
2. handler request decoding and response writing;
3. service DTOs and handler/service tests;
4. `module.json` endpoint declarations;
5. recovery and failure documents as historical risk evidence;
6. `docs/plan.md` only as future product intent.

Allowed Flutter integration APIs:

- `dioProvider` from `lib/core/api/dio_provider.dart`;
- `GroupHeaderInterceptor`; do not manually add or override `X-Group-Id`;
- `AppException` and the central API error mapper;
- Freezed plus `json_serializable` for wire models;
- Riverpod repository, `StateNotifierProvider`, family, and auto-dispose patterns already used by Food and Recipes;
- `ApiDate` for date-only values and integer minor units for money;
- route declarations in `generated/manifest.yaml`, generated `Routes`, and `screenFactories`;
- `enabledModulesProvider` and the existing module guard;
- active-group `AuthUser.groupRole` and `AuthUserPermissions.can/canAny` for presentation gating;
- `groupIdHash`, cached-read decorators, the outbox controller, attachment queue, and conflict store only in the dedicated offline phase;
- existing One UI and shared widgets, including responsive scaffolds, cards, error/empty/loading views, image viewer, confirmation sheets, and minimum tap targets.

Do not use `isOwnerProvider` as the only Wardrobe write gate. It decodes the global `is_owner` claim, while Wardrobe ownership is tied to the active group. Build one Wardrobe capability provider from the active user's `groupRole` and published permissions, and still treat backend 403 responses as final.

## 4. Backend capability map and release slices

| Slice | Capability families | Initial release decision |
| --- | --- | --- |
| Core MVP | items, search, saved views, photos, location, status/timeline, wear, cost-per-wear | Implement first |
| Lifecycle | care, wash, damage notes, lending, borrowing | Implement after core MVP |
| Planning | looks, rules, sets, calendar plans, reports | Implement after lifecycle |
| Travel and commerce | trips/packing, wishlist, resale, dedup | Implement after planning |
| Acquisition and portability | paste/barcode/file/URL/spreadsheet import, synchronous and async export, style profile | Gate each provider/job path independently |
| Sharing | owner share management and public redacted viewer | Block public release until unauthenticated routing is proven |
| Offline | cached reads, queued mutations, attachment queue, outbox acknowledgement/conflicts | Online-only first; add after replay contract tests |
| AI | perception, OCR, suggestions, flags, audit, provider settings | Feature-flagged and last |

## 5. Target Flutter architecture

Create bounded repositories rather than one 152-method class:

```text
lib/core/api/
  wardrobe_api_paths.dart

lib/features/wardrobe/
  models/
    wardrobe_core_models.dart
    wardrobe_lifecycle_models.dart
    wardrobe_planning_models.dart
    wardrobe_transfer_models.dart
    wardrobe_ai_models.dart
    *.freezed.dart
    *.g.dart
  data/
    wardrobe_items_repository.dart
    wardrobe_lifecycle_repository.dart
    wardrobe_planning_repository.dart
    wardrobe_transfer_repository.dart
    wardrobe_ai_repository.dart
    cached_wardrobe_items_repository.dart
    wardrobe_capabilities_provider.dart
  controllers/
    wardrobe_dashboard_controller.dart
    wardrobe_items_controller.dart
    wardrobe_item_detail_controller.dart
    wardrobe_looks_controller.dart
    wardrobe_calendar_controller.dart
    wardrobe_trips_controller.dart
    wardrobe_wishlist_controller.dart
    wardrobe_transfer_controllers.dart
    wardrobe_ai_controllers.dart
  ui/
    wardrobe_home_screen.dart
    items/
    lifecycle/
    looks/
    calendar/
    trips/
    wishlist/
    resale/
    transfer/
    sharing/
    ai/
    widgets/
```

Create matching tests under `test/features/wardrobe/` and one authenticated integration journey under `integration_test/wardrobe_e2e_test.dart`.

Repository rules:

- every API path lives in `WardrobeApiPaths` and begins with `/api/v1/wardrobe`;
- repositories receive `Dio`; they do not create authenticated Dio instances;
- the public-share repository receives a standalone Dio without auth or group interceptors;
- every method accepts `CancelToken?` where a screen can be disposed or a search can be superseded;
- expected Dio failures go through the app's existing error mapper;
- request and response types are separate when the backend shape differs;
- dates and money are normalized only at the repository boundary;
- controllers own loading, refresh, mutation feedback, cancellation, and invalidation;
- widgets do not call Dio or decode JSON directly.

## 6. Phase 0 — Freeze the real backend contract

### Objective

Produce a client contract that the Flutter executor can code against without guessing.

### Tasks

1. Record both repository commit hashes and rerun the live-route versus manifest comparison.
2. Add a planning artifact or test fixture under `test/features/wardrobe/fixtures/contracts/` that lists every route selected for the current release slice.
3. For each selected route, inspect:
   - the method and path in `routes_host.go`;
   - the request decoder in its handler;
   - the exact JSON/stream response;
   - owner/member/public behavior;
   - status codes for invalid, missing, forbidden, conflict, and unavailable states.
4. Capture sanitized successful and failing JSON fixtures from handler tests or a real local host. Never copy tokens, API keys, private measurements, or real user data.
5. Define explicit enums, date-only fields, RFC3339 timestamps, nullable money in minor units, pagination/cursor rules, and response envelopes.
6. Create a contract-drift test that compares `WardrobeApiPaths` with the selected contract fixture. Do not try to expose all 152 routes in the first slice.
7. Open backend follow-up tickets for contract defects rather than teaching the Flutter client to accept contradictory shapes.

### Mandatory backend blockers to resolve or explicitly defer

- Live route declarations and `module.json` are 66 endpoints out of sync.
- OpenAPI is incomplete and cannot drive code generation.
- Public share routes are described as unauthenticated but are mounted with `userMW`; prove the installed host behavior before building a public deep link.
- Assisted import providers, async export runner, and perception runner may be unavailable because nil callbacks/dependencies are mounted.
- Revalidate active-group owner enforcement; do not rely on global `User.IsOwner` behavior.
- Revalidate the previous table-name, proposal, import-inbox, and style-profile failures against the current host before treating them as fixed or current.

### References to copy from

- Wardrobe: `backend/handlers/routes_host.go:18-310`.
- Core item request decoding: `backend/handlers/wardrobe_items.go:34-130`.
- Existing endpoint-risk inventory: `docs/wardrobe/WARDROBE_RECOVERY_PLAN.md:222-278`.
- Current known-failure baseline: `docs/wardrobe/KNOWN-FAILURES-FIX-PLAN.md:17-56`.
- Flutter contract style: `lib/core/api/pantry_api_paths.dart` and `lib/features/food/data/food_repository.dart`.

### Verification

- Every implemented repository method has a fixture for success plus at least one meaningful failure.
- No selected method/path exists only in `docs/plan.md`.
- No Dart model is based solely on a TypeScript type or UI assumption.
- The contract ledger says `implemented`, `blocked`, or `deferred` for every selected capability.

### Anti-pattern guards

- Do not generate Dart from the current OpenAPI file.
- Do not silently support multiple incompatible response shapes.
- Do not interpret a documented UI idea as a live endpoint.
- Do not weaken tenancy, owner checks, public-token validation, URL allowlists, or redaction to make a fixture pass.

## 7. Phase 1 — Typed transport, models, and permissions

### Objective

Build the reusable client foundation before any production screen depends on it.

### Tasks

1. Add `WardrobeApiPaths` for only the Phase 3 MVP endpoints first.
2. Add Freezed request/response models for:
   - item list, detail, create, update, and delete outcome;
   - item attributes and optional purchase information;
   - photos and photo patches;
   - location and movement;
   - search query, hit, cursor, and saved view;
   - status/timeline and wear summary;
   - structured API/field errors where the host returns them.
3. Preserve backend distinctions:
   - date-only versus timestamp;
   - nullable price versus zero price;
   - omitted optional purchase section versus an empty section;
   - create/update request versus read response;
   - soft-deleted/not-found versus forbidden.
4. Implement `WardrobeItemsRepository` using injected `Dio` and `_guard` behavior copied from Food/Recipes.
5. Implement `wardrobeCapabilitiesProvider` from the active user's group role and permissions. Expose named capabilities such as `canRead`, `canManageItems`, `canManageSharing`, and `canManageAI`; do not spread string checks across widgets.
6. Add repository contract tests with mocked Dio requests. Assert method, full `/api/v1/wardrobe/...` path, query/body, group/header inheritance, decoding, and error mapping.

### References to copy from

- Dio setup: `lib/core/api/dio_provider.dart:23-116`.
- Group header: `lib/core/api/interceptors/group_header_interceptor.dart:3-21`.
- API paths: `lib/core/api/pantry_api_paths.dart:9-308`.
- Basic repository: `lib/features/food/data/food_repository.dart:10-362`.
- Complex media repository: `lib/features/recipes/data/recipes_repository.dart:11-560`.
- Model style: `lib/features/recipes/models/recipe_models.dart`.
- Permission helpers: `lib/core/permissions/auth_user_permissions.dart:1-10` and `lib/features/auth/models/auth_models.dart`.

### Verification

```bash
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed \
  lib/core/api/wardrobe_api_paths.dart lib/features/wardrobe test/features/wardrobe
flutter analyze lib/core/api/wardrobe_api_paths.dart lib/features/wardrobe test/features/wardrobe
flutter test test/features/wardrobe/data test/features/wardrobe/models
```

### Anti-pattern guards

- Do not instantiate authenticated Dio in a Wardrobe repository.
- Do not manually set Authorization or `X-Group-Id`.
- Do not use `dynamic` as the persisted model for a known response.
- Do not expose raw exception text to users.
- Do not let presentation gating replace backend authorization.

## 8. Phase 2 — Module registration, routing, shell, and localization foundation

### Objective

Make Wardrobe discoverable only when the backend reports the `wardrobe` module as enabled, with stable typed routes and a small mobile information architecture.

### Tasks

1. Add module `wardrobe` to `generated/manifest.yaml` with one drawer entry and a hanger icon supported by the route generator.
2. Add routes incrementally. Recommended route tree:
   - `/wardrobe` dashboard;
   - `/wardrobe/items/new`;
   - `/wardrobe/items/:id` and `/edit`;
   - `/wardrobe/today`;
   - `/wardrobe/looks` and look detail/edit;
   - `/wardrobe/calendar`;
   - `/wardrobe/trips` and trip detail;
   - `/wardrobe/wishlist` and detail;
   - `/wardrobe/reports`;
   - `/wardrobe/import`, `/export`, `/shares`, and `/settings`;
   - AI routes only when Phase 7 is enabled.
3. Register each route ID in `screenFactories`; regenerate `manifest.dart` rather than editing it.
4. Add module-guard, drawer, typed-route, parameter-passing, and deep-link tests.
5. Build `WardrobeHomeScreen` as an orientation page with current status, quick actions, and grouped destinations. Do not put every backend domain in the global drawer.
6. Add all shared Wardrobe keys to EN, DE, and AR before writing screens. Generate localization outputs.
7. Define navigation behavior for compact, medium, and expanded widths using existing responsive primitives.

### References to copy from

- Route source: `lib/core/routing/generated/manifest.yaml:1-170`.
- Route generator: `lib/route_generator.dart:1-140` and `build.yaml:1-16`.
- Screen registration: `lib/core/routing/screen_factories.dart:138+`.
- Module guard: `lib/core/routing/auth_redirect.dart` and `test/routing/module_guard_test.dart`.
- Drawer: `lib/core/routing/module_drawer.dart`.
- Route tests: `test/routing/route_generator_test.dart`.
- Design authority: `docs/design.md`.

### Verification

```bash
dart run build_runner build --delete-conflicting-outputs
dart run tool/routing/validate_manifest.dart
flutter test test/routing/route_generator_test.dart test/routing/module_guard_test.dart
flutter test test/core/routing/module_drawer_test.dart
```

### Anti-pattern guards

- Do not edit `generated/manifest.dart` by hand.
- Do not make Wardrobe an always-allowed core module.
- Do not create a second router or navigation system.
- Do not hardcode visible strings or rely on English fallback for DE/AR.

## 9. Phase 3 — Core MVP: items, search, media, location, and wear

### Objective

Ship a complete first user journey: open Wardrobe, find or add an item, view it, attach a photo, place it, update it, log wear, and safely delete it.

### Tasks

1. Implement dashboard and item-list controllers with cancellation, pull-to-refresh, deterministic filters, pagination/cursor support, and race-safe search.
2. Implement list/grid/table presentation only where the app already has responsive primitives. Compact defaults to list/grid; expanded may offer a table.
3. Implement create/edit forms from the frozen request contract:
   - required identity/type fields;
   - categorized attributes;
   - optional purchase and warranty details;
   - date-only input and localized minor-unit money conversion;
   - field-level backend errors.
4. Implement detail sections for attributes, purchase, location, photos, timeline/status, wear, and cost-per-wear.
5. Implement photo list/upload/patch/delete and cutout only if its response contract is proven. Copy multipart mechanics from Recipes and viewing behavior from the shared image viewer.
6. Implement item movement and unknown-location queue.
7. Implement search and saved views. Avoid N+1 detail hydration; if the backend search hit lacks card data, file a backend contract task rather than loading one request per row.
8. Implement log-wear, today count/list, and cost-per-wear. Keep rebuild/admin operations owner-gated and outside normal quick actions.
9. Implement owner-only soft delete with confirmation, stale-state removal, and append-only history preservation.
10. Add loading, empty, offline, forbidden, not-found/deleted, validation, conflict, and retry states.

### References to copy from

- List/controller pattern: `lib/features/food/data/food_controller.dart:20-382`.
- Detail controller: `lib/features/food/data/food_detail_controller.dart:17-330`.
- Cached item pattern: `lib/features/food/data/cached_food_repository.dart`.
- Photo/multipart pattern: `lib/features/recipes/data/recipes_repository.dart:270-350` and `recipe_gallery_manager.dart`.
- Wardrobe routes: `backend/handlers/routes_host.go:56-105`.
- Wardrobe item/media handlers: `backend/handlers/wardrobe_items.go`, `wardrobe_media.go`, `wardrobe_locations.go`, `wardrobe_status.go`, and `wardrobe_timeline.go`.

### Verification

- Repository/controller unit tests cover list, refresh, superseded search, create, edit, delete, photo upload, location move, status, and wear.
- Widget tests cover first item, existing list, no results, member read-only mode, owner actions, 403 fallback, and deleted detail.
- Layout tests cover 320, 600, and 1024 logical pixels, Arabic RTL, and 200% text scale with no overflow.
- The integration test proves owner CRUD and member read-only behavior against a real installed host.

### Anti-pattern guards

- Do not make a second network request per search hit.
- Do not hard-delete history.
- Do not let an optimistic delete remain visible after a failed request.
- Do not upload photos while offline until the attachment replay phase is complete.

## 10. Phase 4 — Lifecycle and outfit planning

### Objective

Connect item ownership to real wardrobe decisions: care, washing, damage, lending, looks, rules, sets, and calendar planning.

### Tasks

1. Add lifecycle models/repository methods/controllers for care, wash events, damage notes, lending, borrowing, and status history.
2. Preserve append-only event semantics. UI may correct through an explicit supported action; it must not rewrite historical rows locally.
3. Build active lending/borrowing lists with due-state messaging and explicit return actions.
4. Add looks CRUD, clone, item swap/remove, rules CRUD, and item-rule visibility.
5. Add sets only after list/move/wear behavior is proven. If set creation/edit is not supported, label it honestly or defer the surface.
6. Add month calendar and plan create/update/delete using the Recipes meal-plan calendar as a composition reference.
7. Add reports for the supported verbs: keep, repair, sell, donate, replace, and buy.
8. Invalidate the affected item, dashboard, look, today, and calendar controllers after each mutation.

### References to copy from

- Backend routes: `backend/handlers/routes_host.go:144-199`.
- Calendar UI/state: `lib/features/recipes/data/meal_plan_calendar_controller.dart` and `ui/meal_plan_calendar_screen.dart`.
- Wardrobe handlers: `wardrobe_care.go`, `wardrobe_lending.go`, `wardrobe_look.go`, `wardrobe_rule.go`, `wardrobe_set.go`, `wardrobe_calendar.go`, and `wardrobe_report.go`.

### Verification

- Tests pin every lifecycle state transition and forbidden member write.
- A look mutation refreshes item availability and the calendar where applicable.
- Calendar tests cover locale-first day of week, timezone/date-only boundaries, RTL, and month transitions.
- Sets remain hidden if their real supported workflow is incomplete.

### Anti-pattern guards

- Do not invent set creation/update endpoints.
- Do not infer state transitions client-side when the backend rejects them.
- Do not turn reports into destructive actions without confirmation.

## 11. Phase 5 — Trips, wishlist, resale, and deduplication

### Objective

Deliver secondary workflows without coupling their state to the core item controller.

### Tasks

1. Add trip CRUD, pack-item add/remove/state, add-from-look, warning evaluation, and finding dismissal.
2. Keep trip ID, item ID, and pack-item ID as separate typed fields.
3. Add wishlist CRUD, price events, advice, and fulfill.
4. Add resale lifecycle: listing create/update, price reduction, sold/unmark, description, photos, and export.
5. Present below-floor sale warnings without converting a warning response into a failure; require explicit confirmation for forced sale.
6. Add duplicate comparison/dismissal and feature flag only when the comparison contract is stable. Never auto-merge or delete items.
7. Add cross-feature invalidation after fulfill, sale, or trip changes.

### References to copy from

- Routes: `backend/handlers/routes_host.go:200-247`.
- Trip DTOs: `backend/handlers/wardrobe_trip.go:29-49` and `backend/service/packingsvc/dto.go`.
- Services/handlers: `wardrobe_wishlist.go`, `wardrobe_resale.go`, and `wardrobe_dedup.go`.

### Verification

- Trip tests cover invalid date ranges, pack state transitions, warnings, and owner/member behavior.
- Resale tests cover terminal sold state, unmark conflict, warning/force behavior, and item availability refresh.
- Wishlist tests cover nullable price history and fulfillment.
- Dedup UI never exposes a destructive action without a backend-supported confirmation path.

## 12. Phase 6 — Import, export, and sharing

### Objective

Add data acquisition and portability only where the installed backend dependency is live and secure.

### Tasks

1. Build one staged import journey: source -> upload/input -> preview -> per-field decisions -> apply or reject.
2. Add sources incrementally:
   - paste and barcode first;
   - spreadsheet batch after mapping/limits are frozen;
   - screenshot, receipt, invoice, email, and URL only when provider capability probes succeed.
3. Preserve `source_id`; do not accept a generic `id` alias.
4. Keep attachment downloads authenticated and owner-only. Do not log decrypted bodies or URLs.
5. Add synchronous export for small outputs and use platform save/share APIs without buffering unbounded files in memory.
6. Add async export jobs only after the host runner callback is proven. Show queued/running/completed/failed and validate download size/content type.
7. Display the disclosure manifest before AI/style exports and obtain explicit consent for external data/photo transfer.
8. Add owner share create/list/revoke separately from the public viewer.
9. Add a Wardrobe public-share repository with standalone unauthenticated Dio only after the server proves no auth middleware is required. Reuse the generic shared-view security architecture, not its generic endpoint or DTO.
10. Preserve the backend's redacted public DTO. Never decode a public share into the full private item model.

### References to copy from

- Import routes: `backend/handlers/routes_host.go:77-80` and `122-142`.
- Import request shapes: `backend/handlers/wardrobe_import.go` and `wardrobe_ingest.go`.
- Export routes: `backend/handlers/routes_host.go:104-120`.
- Share routes and intended boundary: `backend/handlers/routes_host.go:249-267`, `wardrobe_share.go`, and `backend/service/sharesvc/redact*.go`.
- Unauthenticated Flutter pattern: `lib/features/shared/data/shared_view_repository.dart:8-52` and `core/routing/standalone_routes.dart:237-242`.

### Verification

- Multipart limits, MIME checks, URL guards, and cancellation are tested.
- Import preview is non-mutating; apply requires owner capability and explicit selection.
- Export tests check filename, MIME type, response streaming, maximum size, and formula-safe CSV behavior.
- Public-share tests prove no Authorization or group header is sent and revoked/expired/unknown tokens fail safely.
- No public response contains private measurements, purchase details, internal IDs outside the DTO, or unapproved photos.

### Anti-pattern guards

- Do not show file/URL import as available merely because a route is mounted.
- Do not load entire large downloads into memory.
- Do not reuse authenticated `dioProvider` for public links.
- Do not work around a 401 public route by sending the current user's token.

## 13. Phase 7 — Offline behavior and AI

### Objective

Add the two highest-risk capabilities only after the online module is stable.

### 7.1 Offline tasks

1. Start with group-scoped cached reads for list and detail using `groupIdHash(activeGroupId)`.
2. Register Wardrobe cache keys and invalidation in the existing pending-sync registry.
3. Define a replay adapter for each supported mutation. An outbox record must include the original endpoint, operation, canonical payload, client ID/idempotency key, session snapshot, and group hash.
4. Replay the original mutation first. Hash the canonical payload and actual response, then call `/api/v1/wardrobe/outbox/ack`.
5. Treat an ack 409 as a conflict that requires explicit review. Do not retry forever or discard either payload.
6. Enable photo queueing only after the attachment queue can preserve file ownership, MIME type, size, group, and cancellation across restarts.
7. Keep import, export, sharing, resale sale completion, and AI online-only unless each gets a dedicated replay design.

References: `lib/core/offline/outbox_controller.dart`, `cached_read_decorator_mixin.dart`, `attachment_upload_queue.dart`, `conflict_record_store.dart`, `group_id_hash.dart`, and `backend/handlers/wardrobe_outbox.go:19-99`.

### 7.2 AI tasks

1. Read feature flags and redacted settings before exposing AI actions.
2. Keep provider configuration and connection tests owner-only.
3. Show `credential_storage_available`, disabled, and unavailable states honestly.
4. Before OCR/perception/generative submission, show exactly which photos and fields leave Hoomi and require explicit consent.
5. Present proposals and suggestions as pending recommendations. Stored data changes only through explicit accept endpoints.
6. Implement accept/reject/undo and audit views with immutable event history.
7. Never render or log provider API keys; GET responses must remain redacted.
8. Keep AI routes hidden when the backend callback/provider is unavailable.

References: `backend/handlers/routes_host.go:269-310`, `wardrobe_ai_settings.go`, `wardrobe_perception.go`, `wardrobe_suggestions.go`, `service/aisettingssvc`, `service/perceptionsvc`, and `service/generativesvc`.

### Verification

- Offline tests cover restart, reconnect, duplicate replay, group switching, logout purge, conflict 409, expired session, and attachment resume.
- AI tests cover member denial, redacted keys, unavailable provider, consent, rejected proposals, undo, and no silent data mutation.
- Network logs and error reports contain no auth tokens, share tokens, decrypted attachments, provider keys, or private AI payloads.

### Anti-pattern guards

- Do not interpret outbox acknowledgement as mutation replay.
- Do not share one cache namespace across groups.
- Do not background-upload AI data without a fresh disclosure decision.
- Do not silently accept or apply AI output.

## 14. Phase 8 — Localization, accessibility, resilience, and release verification

### Objective

Prove the completed slices behave as one Hoomi module and do not regress the rest of the app.

### Tasks

1. Complete EN/DE/AR keys for titles, labels, help, empty/loading/error states, destructive confirmations, backend field errors, accessibility labels, and AI disclosures.
2. Audit RTL for logical padding/alignment, back direction, calendar order, chips, image controls, and mixed numeric/text content.
3. Test 320, 390, 600, 768, and 1024+ widths; portrait/landscape; safe areas; fold-aware panes; and 200% text scale.
4. Verify minimum 48dp targets, traversal/focus order, keyboard-only flows, screen-reader names/roles/state, contrast, and reduced motion.
5. Add golden tests only where the repository already uses a stable golden harness; behavior tests are mandatory regardless.
6. Run the full Flutter gates and record unrelated pre-existing failures separately.
7. Run authenticated integration against an installed Wardrobe host with owner and member users.
8. For public sharing, test a real seeded token in a logged-out app process.
9. Re-run the Wardrobe host gate with one Chromium worker before claiming end-to-end compatibility.

### Verification commands

```bash
dart run build_runner build --delete-conflicting-outputs
dart run tool/routing/validate_manifest.dart
dart format --output=none --set-exit-if-changed lib test integration_test
flutter analyze
flutter test test/features/wardrobe test/core/routing test/core/offline
flutter test
flutter test integration_test/wardrobe_e2e_test.dart -d <device>
git diff --check
```

Backend/host verification, from the Wardrobe integration environment:

```bash
/home/kinan/.local/agent-tmp/opencode/opencode/gate.sh run \
  --project=chromium --retries=0 --workers=1
```

Do not report manual screen-reader, physical-device, deep-link, or public-token checks as passed unless they were actually performed.

## 15. Required test matrix

| Layer | Required proof |
| --- | --- |
| Path constants | exact method/path for every implemented operation |
| Model serialization | sanitized backend fixture round trips; dates, money, enums, null/omission |
| Repository | auth/group inheritance, cancellation, multipart/streaming, errors and status codes |
| Capability provider | owner, member, missing role, explicit permission, stale global owner claim |
| Controller | initial load, refresh, concurrent search, mutation/invalidation, dispose cancellation |
| Widget | loading, empty, error, retry, read-only, destructive confirmation, overflow/RTL/text scale |
| Routing | enabled/disabled module, typed IDs, deep links, public route outside auth shell |
| Offline | group isolation, restart, replay, duplicate, conflict, logout purge, attachment resume |
| Integration | owner core journey, member read-only journey, module disabled redirect, public seeded share |
| Security | no token/key/private DTO leakage; backend 403 remains enforced |

## 16. Parallel execution and dependencies

Safe parallel work after Phase 0 is complete:

- Models/API paths and route/localization scaffolding may run in parallel.
- Within a phase, bounded repository/model domains may run in parallel if they do not edit the same Freezed source or generated file.
- Widget work may run in parallel by route after the repository/controller contract is merged.
- EN/DE/AR translation work may run in parallel only with a single coordinator resolving ARB key/schema conflicts.

Must remain sequential:

- contract freeze before models;
- models/repositories before controllers;
- controllers before production screens;
- online mutation behavior before offline replay;
- backend public-route proof before public viewer;
- AI provider/callback proof before AI UI;
- all source edits before one coordinated build-runner generation.

## 17. Definition of done

The Wardrobe Flutter module is done only when:

- the module appears only when `wardrobe` is enabled;
- owner and member journeys are both intentional;
- core item CRUD, media, location, search, status/timeline, and wear pass against the installed host;
- every shipped secondary route has repository, controller, screen, localization, and tests;
- unavailable import/export/AI capabilities are hidden or clearly unavailable, never simulated;
- public sharing is unauthenticated and redacted by proof, not assumption;
- offline writes preserve group isolation and idempotency and surface conflicts;
- EN/DE/AR, RTL, responsive layouts, accessibility, and 200% text scale pass;
- generated code is current, analyzer/tests pass for the scoped work, and full-suite baseline debt is reported separately;
- no backend tenancy, ownership, append-only, public-share, CSV/URL, or AI disclosure safeguard was weakened.

## 18. Executor start checklist

1. Confirm both repository snapshots and inspect both worktrees before editing.
2. Rerun the route/manifest inventory; Wardrobe is actively changing.
3. Complete Phase 0 and stop if the core request/response contract is still ambiguous.
4. Implement one vertical slice at a time: path -> model -> repository -> controller -> screen -> tests.
5. Regenerate, format, analyze, and run focused tests after each slice.
6. Keep advanced features gated until their backend callback/provider is live.
7. Preserve unrelated user changes and do not commit unless explicitly requested.
