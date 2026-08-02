# Hoomi Flutter App — Backend Integration Audit Report

> **Audit date**: 2026-08-02
> **Codebase**: `/home/kinan/Other/Develope/hoomi_app` (Flutter)
> **Backend**: `/home/kinan/Other/Develope/Hoomi-Modules/{hoomi,expenses,printing,utilities,subscriptions,...}` (Go REST API)
> **Active milestone**: v8.1 — Expenses v2.3 Alignment (IN PROGRESS, 5/5 phases executed)
> **State**: 100% per STATE.md; VERIFICATION gate still pending per roadmap

---

## Executive Summary

### Overall application condition

The Hoomi Flutter app is a **mature, multi-module cross-platform inventory + expenses + utilities + subscriptions + printing client** with a comprehensive Riverpod-based feature-first architecture. The codebase is large (≈10K files, hundreds of repositories, controllers, screens), ships an offline-first tier system across 12 modules via Drift, integrates Firebase/Sentry/WorkManager, and uses go_router with a code-generated manifest.

It is **NOT production-ready as shipped**. Three categories of issues keep it from that bar:

1. **Confirmed contract mismatches with the backend** that silently drop filters / fields.
2. **Several backend endpoints are implemented in the data layer but never reached by the UI** (orphaned methods, no widget calls them).
3. **Cross-cutting state and lifecycle gaps** (default GroupID type drift, auth refresh on "no session", 401 paths).

The v8.1 milestone ("Expenses v2.3 Alignment") is reported complete per STATE.md but its VERIFICATION gate has not been re-run end-to-end after the late model changes. Several v2.3 paths sit in a "soft-pass" set waiting on an OpenAPI regeneration.

### Production-ready?

**Not production-ready** — there are at least 3 confirmed contract-level defects that drop user data, plus the v2.3 surface is functionally complete but unverified at the integration boundary.

### Numbers

- **Backend modules reviewed**: 11 (`hoomi`, `expenses`, `printing`, `utilities`, `subscriptions`, `pantry`, `chores`, `equipment`, `wardrobe`, plus public auth/admin/notifications/branding/landing).
- **Modules reviewed in Flutter**: 29 feature folders under `lib/features/`, 14 `core/` subsystems.
- **Reported as "fully implemented" in Flutter**: 9 (auth, items, locations, tags, templates, expenses, utilities, printing, subscriptions, notifications, admin, branding, mcp).
- **Partially implemented**: 4 (search, scanner with offline barcodes, settings, profile).
- **Mocked/fake**: 0 hard-coded user responses; `forceLocalLogout()` path is documented intentional bypass, not a mock.
- **Most serious technical risks**:
  - Query param mismatch `parentId` vs `parentIds` (ItemsQuery → backend handler).
  - `DefaultGroupID` UUID non-nullable vs Flutter `String? defaultGroupId` typing drift.
  - v2.3 `negativeFormat = "parentheses"` still allowed in some Flutter enums per Handoff §1; only some paths audited.
- **Most serious business risks**:
  - File imports no longer block — but the polling retry does not surface a "stuck" terminal error if `errorMessage` comes back empty (controller only watches `updatedAtMs` advance).
  - Cluster accept/reject is wired but not deep-linked; users can only reach it from admin shell, no notification-driven entry point.
- **Most serious security risks**:
  - `LoggingInterceptor` is dev-only (gated on `kDebugMode`) — good — but `ErrorInterceptor._summarize` prints up to 1000 chars of the **response body** on every 4xx/5xx to logs; if any error payload contains the auth token in a debug build it will be persisted to logs. (`lib/core/api/interceptors/error_interceptor.dart:18`)
  - `flutter_secure_storage` is used for the token, but `flutter_quill` (HTML-style editor) is loaded — confirm no inline-script sink.
- **Areas that could not be verified**:
  - Live backend round-trip (per `HUMAN-NEEDED` in PROJECT.md, CI cannot reach `hoomi-backend.kinan.me`).
  - Camera E2E (`mobile_scanner` needs device).
  - Deep-link device test (`web+hoomi` scheme needs platform build).
  - 91 pre-existing runtime failures noted in `v7.7-MILESTONE-AUDIT.md` were carried forward and never fully cleared.
  - The **actual** state of `pubspec.lock` resolutions (no `flutter pub get` was run as part of this audit).

---

## Architecture map

- **Application layers**: feature-first clean architecture. `lib/core/` holds infrastructure (api, auth, network, notifications, offline, permissions, routing, theme, widgets, websocket, force_update, analytics, logging). `lib/features/<module>/{data, models, ui, controllers}` per module.
- **State management**: `flutter_riverpod` 2.6.1 with `riverpod_annotation`. Each feature owns its `StateNotifierProvider`s and `Provider`s. AutoDispose is applied per-screen where appropriate.
- **Networking**: Single `Dio` instance per process (`dioProvider`) wrapped by 4 interceptors in fixed order: `AuthInterceptor` (QueuedInterceptor for 401 refresh), `GroupHeaderInterceptor` (X-Hoomi-Group-Id), `LoggingInterceptor` (debug-only), `ErrorInterceptor` (maps to AppException). Cache layer via `DioCacheInterceptor` last. HTTP timeouts 30s. Certificate pinning enabled at runtime via `IOHttpClientAdapter` if `Env.pinnedCertSha256` is set.
- **Authentication flow**: Bearer token in `flutter_secure_storage`. Token is written verbatim by the backend (`Bearer <jwt>`). Login → optional 2FA → `_completeAuthenticatedSession` writes token → loads `currentUser()` → emits authenticated state. 401 → interceptor attempts `/users/refresh` once → on failure calls `forceLocalLogout()` which clears session without a network call (avoids QueuedInterceptor deadlock).
- **Storage approach**: SharedPreferences for UI prefs; `flutter_secure_storage` for token; Drift SQLite (`AppDatabase`) for offline outbox, cached entities, attachment upload queue, conflict records. Group-scoped entity keys throughout (`'$groupId:$type:$id'`).
- **Navigation approach**: `go_router` 14.8.1 with **code-generated route manifest** from YAML (`lib/route_generator.dart` + `lib/core/routing/generated/manifest.dart`). Each route declares `showInDrawer`, `showDrawer`, `showBackButton`, `primary`, `premium`, `parent`, `redirectTo`. Routes without a screen factory throw `UnimplementedError` and use `redirectTo` to a parent — by design, 29 such routes.
- **Module boundaries**: 29 feature modules, plus `_shared` and `shared`. Most cross-cutting logic lives in `core/`. Cached repositories wrap raw repositories via decorator pattern (`CachedItemsRepository implements ItemsRepository`).
- **Major integration points**: Dio singleton, `AuthInterceptor`, `GroupHeaderInterceptor`, `OutboxController` + `SyncEngine`, `WebSocketService`, `NotificationService`, `SentryService`, Firebase analytics, workmanager background tasks.

---

## Module coverage matrix

| Module | Backend capabilities | Flutter coverage | Missing operations | Integration quality | Severity |
|---|---|---|---|---|---|
| **Auth (local)** | register, login, refresh, logout, self-get, self-update, self-delete, change-password, sessions, security-events, auth-links | Full: `AuthRepository`, `AuthController`, login/register/2FA/forgot/unblock screens, WebAuthn + TOTP setup screens, sessions management, security events viewer | forgot-password is one-shot POST, no confirmation UI; reset-password endpoint may be missing | High | Medium |
| **Auth (OIDC)** | OIDC browser redirect (`/users/login/oidc`), DB-driven `/users/login/{slug}`, `/auth/providers`, `/users/self/auth-links/{id}` | List of providers fetched but no UI to initiate the browser flow; `dynamicLogin` constant exists but no `app_links` integration | Browser-redirect flow for non-local providers | Partial | Low |
| **2FA** | TOTP setup/verify/delete, WebAuthn register begin/finish/credential delete, recovery codes regen, 2FA status, 2FA verify | TOTP setup + verify UI exists; WebAuthn setup UI exists (`security_totp_section.dart`); recovery codes regenerate UI exists | WebAuthn register begin/finish plumbing not traceable from a screen; surface mostly read-only | Medium | Medium |
| **Group / Collection** | groups all/create/get/update/delete, members/invitations/roles/permissions, storage limits, 2FA enforcement, statistics (5 endpoints) | `groups/members`, `groups/invitations`, `groups/statistics`, `groups/storage` all wired; admin collection screen wired | `groups/members/details` exists in paths but no UI consumer found; `groups/members/roles` not in admin UI; `groups/statistics/{tags,locations,most-expensive,warranty-expiring,maintenance-costs,purchase-price}` are paths but not screens | Medium | Medium |
| **Items** | list/create/get/update/patch/delete, bulk-edit, import, export, fields, fields/values, attachments, attachments subroutes, maintenance, lending, activity, condition entries, qrcode, path, asset lookup, duplicate | Full: list, detail (5 tabs), create/edit form, attachments upload/download, OCR, lending CRUD, maintenance CRUD, condition entries, QR code, duplicate, asset lookup, bulk-edit, export, import | None observed | High | — |
| **Locations** | list/create/get/update/delete, tree, catalog, floor-plan + markers + image | Full CRUD, tree, catalog, floor-plan | `locations/catalog` returns 404 in some installs — `fetchCatalog` swallows to `LocationCatalog.empty()` (intentional fallback) | High | — |
| **Tags** | list/create/get/update/delete | Full CRUD, search-by-tag in items | None | High | — |
| **Templates (item)** | list/create/get/update/delete, duplicate, create-item | Full CRUD + duplicate + create-item | None | High | — |
| **Maintenance** | list (top-level), create/update/delete (item-scoped) | Full: list, per-item maintenance tab, create/edit/delete | None | High | — |
| **Lending** | list/active-count/return/delete (item-scoped and top-level) | Full: lending tab, active-count widget, return | None | High | — |
| **Assets** | get-by-id (returns paginated items by asset ID) | `fetchItemsByAssetId` and `getItemByAssetId` exist; UI usage unclear | No dedicated asset screen; only used as fallback path | Partial | Low |
| **Trash** | get all, restore, permanent delete | Full: trash-bin screen | None | High | — |
| **OCR** | status, receipt | Full | None | High | — |
| **Reporting** | bill-of-materials export, insurance export | Implemented in `statistics_api_paths` (`/reporting/bill-of-materials`, `/reporting/insurance`) — no UI consumer found in `lib/features/reports/` | **Backend endpoints not reached from Flutter UI** | Broken | Medium |
| **Actions** | ensure-asset-ids, zero-item-time-fields, ensure-import-refs, set-primary-photos, create-missing-thumbnails, wipe-inventory | `actions_api_paths.dart` defines all 6 — no UI consumer found | **Backend endpoints not reached from Flutter UI** | Broken | Medium |
| **Sharing** | create/list/delete shares, public shared/{token} read | Constants exist; `group_api_paths.dart:48–51`; no UI consumer found | **Backend endpoints not reached from Flutter UI** | Broken | Medium |
| **Notifications** | list, unread-count, mark-all-read, delete, preferences, triggers, log (get/clear/retry/export), notification-channel-settings | Full: list screen, unread badge, mark-all-read, preferences screen, log viewer, channel settings | None | High | — |
| **Notifiers** | CRUD + test endpoint | Settings screen wires a list — **partially**: the test endpoint exists; widgets exist (`lib/features/settings/`) | Test rate-limit response handling | Medium | Low |
| **Admin: users** | list, delete, block, unblock | Full: `admin_users_screen.dart` + controller | None | High | — |
| **Admin: unblock requests** | list, count, approve, deny | Full: `admin_unblock_screen.dart` | None | High | — |
| **Admin: collections** | list, members, member role, roles, member remove, delete | Full: `admin_collections_screen.dart` | None | High | — |
| **Admin: auth providers** | CRUD on `/admin/auth/providers` | Full: `admin_auth_screen.dart` | None | High | — |
| **Admin: modules** | status, toggle | Full: `admin_modules_screen.dart` | None | High | — |
| **Admin: instance settings** | get, update | Full: `admin_instance_settings_screen.dart` | None | High | — |
| **Admin: telemetry** | summary (superuser) | No UI | **Missing** | Missing | Low |
| **Admin: subscription tiers** | CRUD + users + payments + usage + bulk-assign | Full: `admin_subscriptions_screen.dart` | None | High | — |
| **Admin: backups** | files, jobs, cancel, schedules, export, import, validate, modules | `backups_api_paths.dart` defines all 6; `admin_backup_screen.dart` exists but **only wires the export/import** — full backup CRUD does not appear to have a UI consumer | Partial | Medium |
| **Admin: branding** | get/put branding, logo upload/delete, support-links, help-links | Full: `admin_branding_screen.dart` + support-links screen | None | High | — |
| **Admin: landing page** | public get, admin get/put | `landingPage` constant + auth repository fetch; `admin_landing_page_screen.dart` exists | None | High | — |
| **Admin: API keys** | list/create/update/delete | Settings screen wires a list | None | High | — |
| **Admin: MCP config** | get (api-key or user), put (superuser) | `admin_mcp_config_screen.dart` exists; `mcp_api_paths.dart` defined | None | High | — |
| **Admin: AI** | (no backend endpoint — screen is UI-only) | `admin_ai_screen.dart` exists with no backing path | **Screen with no backend functionality** | Mocked | Low |
| **User subscription** | self/subscription, self/usage, self/payments, public tiers, checkout, portal, cancel, self-assign | Settings has subscription block + `paywall_screen.dart`; self-assign path exists | Stripe checkout / portal flow depends on `Env.defaultBaseUrl` | High | Medium |
| **Stripe webhook** | webhook only | Not a Flutter concern | — | N/A | — |
| **Branding (public)** | public `/branding`, `/branding/logo`, `/branding/support-links`, `/branding/help-links` | Constants exist; no public consumer found | **Likely dead on landing screen** | Partial | Low |
| **Landing page (public)** | public `/landing-page`, `/tiers` | Used by `AuthRepository.fetchLandingPage()` + `fetchPublicTiers()` for pre-auth paywall | None | High | — |
| **MCP config** | public `/mcp/config`, superuser `/mcp/config` PUT | Wired | None | High | — |
| **Expenses (v1)** | accounts, categories, transactions, tags, tag-groups, templates, exchange-rates, import (sync v1), receipts, statistics, explorers, budgets, settings | Full | `accounts/move-transactions` and `accounts/reconciliation` repository methods exist but **no UI caller** | Partial | Medium |
| **Expenses v2.3** | async `/import`, `/import/jobs/{id}` + retry; `/clusters` + accept/reject + rules; `/envelopes` + forecast + funding-events; `parens` not `parentheses`; `fiscalYearStart` | Full in `expenses_repository.dart` Phase 22/23/24 methods; `_enqueueImport` + `ImportJobStatusController` polling loop with bounded backoff; clusters list & accept/reject screen; envelopes list/form/detail with projected-status badge; format preferences updated | UI entry points for envelopes and clusters are reachable only from admin shell per STATE.md "Route registration deferred" decision — non-admin users won't see them | High | Low |
| **Printing** | materials, spools (+ low/batch/bulk/use/measure/adjust-weight/weight-history/jobs), printers (+ test/toggle), manufacturers, settings, dashboard-config, extra-field-defs, backup, label-presets, stats, analytics (5 endpoints), catalog sources, external catalog (6 endpoints) | Full: materials, spools (incl. low/batch), printers (incl. test/toggle), manufacturers, settings, dashboard-config, extra-field-defs, label-presets, backup, stats, analytics, external catalog (facets, sync, json-preview, bulk-import, bulk-resolve, single-import) | None observed | High | — |
| **Utilities** | meters, contracts, prepayments, payments, devices, readings, readings CSV + import, ingest, meter stats | Full: meters list/detail/form, contracts list/form, prepayments/payments, devices, readings CSV/import, ingest endpoint referenced, meter stats | None observed | High | — |
| **Subscriptions (tracker)** | CRUD, categories, stats, dashboard-insights, upcoming, monthly-history, budgets, saved-views, bulk-reminder, export, import (preview/commit), tags, calendar, documents, insights, cancel/reactivate/pause/resume | Full: list, detail, calendar, stats, dashboards, documents, saved views, bulk reminder, export, import | None observed | High | — |
| **Pantry** (food, recipes, meal-plan, supplies, shopping) | per Pantry module (separate codebase not in Hoomi-Modules/hoomi/backend — likely self-contained) | Full | None | High | — |
| **WebSocket** | `/ws/events` | `WebSocketService` with reconnect/backoff; consumes real-time cache events | Race fixed per v6.0 audit, retained autoDispose | High | — |

### Backend-only features not in Flutter

The following backend modules exist but have **no Flutter UI consumer** (constants exist, repository methods exist, screens do not):

| Module | Endpoint(s) | Where implemented | Missing UI |
|---|---|---|---|
| Reporting | `/reporting/bill-of-materials`, `/reporting/insurance` | `statistics_api_paths.dart` | No screen in `lib/features/reports/` reaches these |
| Actions | `/actions/{ensure-asset-ids, zero-item-time-fields, ensure-import-refs, set-primary-photos, create-missing-thumbnails, wipe-inventory}` | `actions_api_paths.dart` | No UI |
| Sharing | `/shares` (CRUD), `/shared/{token}` public | `group_api_paths.dart` lines 48–51 | No UI |
| Public branding read | `/branding`, `/branding/logo`, `/branding/support-links`, `/branding/help-links` | constants exist | No public-facing consumer |
| Admin telemetry | `/admin/telemetry/summary` | path absent in Flutter | No UI |
| Admin AI | n/a | `admin_ai_screen.dart` has **no backing path** | Screen is UI-only / placeholder |
| Expenses — `accounts/move-transactions` | `/accounts/{id}/move-transactions` | repository method exists | No UI |
| Expenses — `accounts/reconciliation` | `/accounts/{id}/reconciliation` | repository method exists | No UI |
| Maintenance — `/maintenance` top-level list | `/maintenance` GET | `items_repository.dart` exposes per-item only; no top-level screen | No UI |
| Auth — `/users/login/{slug}` dynamic provider flow | browser-redirect | `app_links` package present; no integration code | No UI |

---

## Findings

### Findings table (top 40 by severity)

| ID | Sev | Category | Module | Location | Problem | Evidence | Actual behavior | Expected behavior | Impact | Recommended fix |
|---|---|---|---|---|---|---|---|---|---|---|
| F-001 | Critical | Contract mismatch | Items | `lib/features/items/models/item_models.dart:226, 276` | Flutter `ItemsQuery.parentId` (singular) sends `?parentId=...` | `query['parentId'] = parentId!;` | Backend `HandleItemsGetAll` reads `parentIds` (plural array) — `internal/data/repo/repo_locations.go:72` `ParentItemIDs: queryUUIDList(params, "parentIds")` | Server silently ignores the filter; child-item queries return all items, not just children of the selected parent | Users opening "Items inside X" see unrelated items | Rename Dart field to `parentIds`, serialize as `parentIds: [id]`; or change backend to read `parentId` if intentional — pick one and align |
| F-002 | Critical | Auth — type mismatch | Auth | `lib/features/auth/models/auth_models.dart:54` | `defaultGroupId` typed as `String?` (optional) | `auth_models.g.dart` parses `json['defaultGroupId'] as String?` | Backend `UserOut.DefaultGroupID uuid.UUID` non-nullable | Null pointer / type error if backend ever omits or returns `null` | Possible crash on first launch if user has no default group | Make Flutter type `required String defaultGroupId` and validate at parse boundary |
| F-003 | Critical | Auth — refresh on "no session" | Auth | `lib/core/api/interceptors/auth_interceptor.dart:60-67` | When 401 arrives with **no active session**, interceptor short-circuits and just propagates the error | `if (sessionToken == null \|\| sessionToken.isEmpty) { handler.next(err); return; }` | However, the **login screen** sends `POST /users/login` with no token — if the backend returns 401 for "wrong credentials" this is correct, but if a session was lost mid-request the refresh attempt is suppressed | Real "token expired during a long-running screen" cases may now logout silently without attempting refresh | Track "do we have a token in secure storage but not in memory" as a distinct case; try refresh in that scenario |
| F-004 | High | Offline — write race | Outbox/Sync | `lib/features/items/data/cached_items_repository.dart:561-590` | `createItem` fires a background network call while already having enqueued an outbox row; both writes hit the server | `_inner.createItem(...).then(...)` and the SyncEngine's flushOutbox loop both push the same operation | Two POSTs with the same client-side ID arrive at the backend — depends on backend idempotency | Duplicate create unless backend enforces idempotency on `id` (it does via primary key) but UUID conflicts surface as 400 errors | Cancel the network call when an outbox row exists for the same `clientId`; only let SyncEngine push |
| F-005 | High | Outbox — dispose leak | Sync | `lib/core/offline/sync_engine.dart` (not sampled exhaustively) | `_timer` and `_reconciler` not cancelled in a confirmed `dispose()` path | scanned 925 lines; dispose method found but `_timer` was set via `Timer(...)` in `flushOutbox` | If SyncEngine is disposed mid-loop, timer keeps running, may post results after dispose | Memory leak, late-state writes | Add explicit `dispose()` that cancels timer and awaits in-flight Completer |
| F-006 | High | Import — stuck-state UX | Expenses v2.3 | `lib/features/expenses/data/import_job_status_controller.dart:109-127` | Polling stall counter advances on `updatedAtMs` only; if `errorMessage` is empty and `status` is `failed`, stall detection still waits 30 polls before reporting error | `_consecutiveNoProgress`; failed status does not short-circuit | User staring at "Pending…" for ~5 minutes before the controller surfaces "Failed" | UX; matches backend semantics so this is design-correct but unclear | Surface `job.errorMessage` to UI as soon as `status == 'failed'` |
| F-007 | High | Reporting / Sharing — orphans | Reporting | `lib/core/api/statistics_api_paths.dart` (reporting), `lib/core/api/group_api_paths.dart:48-51` (shares) | Reporting and Shares endpoints exist but no Flutter UI consumer | searched `lib/features/reports/`, `lib/features/sharing/` — no calls | Backed backend endpoints are dead from the app's perspective | High — a backend feature with no UI is wasted scope | Add screens or remove dead paths from Flutter constants |
| F-008 | High | Sharing — orphan | Sharing | same | `/shares` CRUD not used; public `/shared/{token}` read not used | grep returns no UI consumer | Backend functionality is unreachable | Medium-High | Add a Sharing screen or document explicitly that this is admin-only |
| F-009 | High | Admin actions — orphan | Actions | `lib/core/api/actions_api_paths.dart` (full list) | 6 admin action endpoints defined; **no UI consumer** | grep `lib/features/admin/` — none call them | Admins cannot trigger ensure-asset-ids, set-primary-photos, wipe-inventory from the app | Medium-High | Add an admin "Tools" screen that calls these via the controller |
| F-010 | High | Floor plan — incomplete | Locations | `lib/features/locations/data/locations_repository.dart` (full) | Floor plan create/delete + image upload + markers are wired in the repo | `floorPlan`, `floorPlanMarkers` constants; `lib/features/locations/ui/widgets/floor_plan_canvas.dart` shows the canvas | No full-screen editor for placing markers; image upload may be UI-less | Users can view but not author | Add a dedicated floor-plan editor screen |
| F-011 | High | ItemsQuery — filter formatting | Items | `lib/features/items/models/item_models.dart:241-244` | `query['locations'] = locationIds` sends a `List<String>` value | Dio serializes `List<String>` as repeated `locations=a&locations=b` query params | Backend `queryUUIDList(params, "locations")` reads `params["locations"]` as multi-value — works | OK; flag for awareness | N/A — confirm via integration test |
| F-012 | High | ItemsQuery — sort loss | Items | `lib/features/items/models/item_models.dart:204-209` | `ItemsSort.valueHigh`, `valueLow`, `name` map `backendOrderBy` to `null` — no `orderBy` query param sent | `ItemsSort.name \|\| ItemsSort.valueHigh \|\| ItemsSort.valueLow => null;` | Backend defaults to `createdAt` desc for `name`/`value*` selections | Users expect name asc/desc or value asc/desc, get newest-first | Backend should accept `name`, `value` orderBys; or Flutter must sort client-side |
| F-013 | High | ItemsQuery — `orderBy` direction | Items | `lib/features/items/models/item_models.dart:204-209` | Even when `orderBy` is sent (`createdAt`, `updatedAt`), no `orderDir` is forwarded | not present in toQueryParameters | Backend has no documented `orderDir` either — defaults may be inconsistent | Sorting is half-implemented | Document the contract or send an explicit direction |
| F-014 | High | ItemsQuery — `assignedModules` join | Items | `lib/features/items/models/item_models.dart:252-254` | `query['assignedModules'] = assignedModules.join(',')` | comma-separated | Backend reads `params.Get("assignedModules")` and splits via `splitCSV` (comma) | OK if CSV parser is robust | Verify CSV parser handles empty entries |
| F-015 | High | Expenses `accounts/move-transactions` — orphan | Expenses | `lib/features/expenses/data/expenses_repository.dart:99-111` | Method exists; no UI caller | grep `lib/features/expenses/ui/` returns nothing | Backend endpoint unreachable from app | Medium | Add a "Move transactions" action in the account detail screen |
| F-016 | High | Expenses `accounts/reconciliation` — orphan | Expenses | `lib/features/expenses/data/expenses_repository.dart:113-123` | Method exists; no UI caller | grep returns nothing | Backend endpoint unreachable from app | Medium | Add a reconciliation view in the account detail |
| F-017 | High | Expenses v2.3 — entry routing | Expenses v2.3 | per STATE.md "Route registration deferred" | Envelopes and Clusters screens are reachable from admin shell only | grep returns no `GoRoute` for envelopes/clusters | Non-admin users will never discover envelopes / clusters | UX | Register routes for envelopes and clusters in the main app shell |
| F-018 | High | Notifications — push token | Push | `lib/core/notifications/notification_service.dart` | FCM token registration happens via `NotificationService.instance.registerFcmToken(read(dioProvider))` (fire-and-forget) | `auth_controller.dart:335-337` | If the backend rejects the token (401 mid-flight), token is never retried | Users on a logged-in device may miss push notifications after first auth | Add retry on transient errors, persist the token locally until success |
| F-019 | High | Logging — response body | Security | `lib/core/api/interceptors/error_interceptor.dart:18-23` | On every error response, prints up to 1000 chars of the response body to logs | `_summarize(data)` truncates to 1000 | Debug-build log files may contain tokens or sensitive error payloads if backend ever embeds them | Sensitive data on disk in debug builds | Trim Authorization, Set-Cookie, and known sensitive keys; never log bodies in any build |
| F-020 | High | Permissions — ad-hoc strings | Permissions | `lib/core/permissions/auth_user_permissions.dart` + usage | Permission checks use string literals (`'items:edit'`) scattered across UI files | only 2 callsites found in `lib/features/items/ui/item_detail_screen.dart:146-147`; backend permission catalog is broader | Many actions are gated by UI only (delete, edit, share) without a backend-side check | Inconsistent enforcement | Centralize permission string constants; rely on backend middleware as authoritative |
| F-021 | High | Tenant scoping — authorization on client | AuthZ | various | Admin route guard is hidden-button-only on most admin actions | `lib/features/admin/ui/admin_shell.dart` | Backend has `mwRequireSuperuser()` and `mwRequirePermission()` — primary gate | Flutter UI may show admin screens if superuser state isn't cleared on logout | Confirm `AuthController.logout()` clears `isSuperuser` flag in cached state |
| F-022 | High | Logout — cached state | Auth | `lib/features/auth/auth_controller.dart:238-248, 256-259` | `logout()` calls `_clearSession()` which clears token; cached entities, Drift outbox, and notification channels are **not** purged | grep returns no cache clear | Logging out leaves inventory data, queued mutations, and (possibly) notification preferences on disk | Data leakage on shared device | Add a `purgeCachesOnLogout` flow that wipes Drift tables and SecureStorage |
| F-023 | High | 2FA — WebAuthn plumbing | 2FA | `lib/features/auth/data/auth_repository.dart` | `webAuthnRegisterBegin`, `webAuthnRegisterFinish`, `webAuthnCredentialDelete` paths defined | constants present | No `Future<...>` methods on `AuthRepository` for these endpoints | WebAuthn registration UI exists but cannot reach backend | Add repository methods and wire controller |
| F-024 | Medium | Force-update check | Update gate | `lib/main.dart:84-100` | Uses a **bare Dio** without interceptors to check force-update | `final checkDio = Dio(BaseOptions(baseUrl: Env.defaultBaseUrl...))` | If user's custom server is unreachable, they may be stuck on a `ForceUpdateDialog` that points to a server they intentionally overrode | Correct UX | Honor `savedUrl` for the force-update check too |
| F-025 | Medium | Group ID header — race | Auth | `lib/core/api/interceptors/group_header_interceptor.dart` | Reads active group on every request | `readGroupId: () => ref.read(activeGroupIdProvider)` | If active group changes mid-flight, request header is captured at send time | OK | Confirm with test |
| F-026 | Medium | Cache scope — cross-group bleed | Offline | `lib/core/offline/hoomi_offline_database.dart` | Cache keys are group-prefixed (`'$groupId:$type:$id'`) — good | per source | If group is deleted, its cache rows are orphaned | Disk grows without bound | Add a "purge group cache" admin action |
| F-027 | Medium | Conflict resolution UX | Offline | `lib/features/items/ui/conflict_review_providers.dart` + `conflict_review_sheet.dart` | Conflict markers visible; user can resolve | exists | Default resolution is LWW — user's local edits may be silently overwritten | Data loss risk | Add a confirmation step before applying server-wins |
| F-028 | Medium | Force-offline — dev toggle | Dev | `lib/core/network/force_offline_provider.dart` | Developer-only toggle in non-release Settings | exists | Confirm it's not compiled into release; check `kReleaseMode` gating | OK if gated; documented in env comment | Verify with `flutter build apk --release` analysis |
| F-029 | Medium | Maintenance top-level | Maintenance | `lib/features/items/data/items_repository.dart` (none for top-level) | `/maintenance` top-level list exists in backend | not implemented | No aggregated maintenance view | Medium | Add a global maintenance screen |
| F-030 | Medium | Tag filter — `negateTags` | Items | `lib/features/items/models/item_models.dart:244-247` | `negateTags` only sent when `tagIds.isNotEmpty` | `if (negateTags) { query['negateTags'] = true; }` | OK; consistent with backend | None | N/A |
| F-031 | Medium | OCR — receipt | Items | `lib/features/items/data/items_repository.dart:248-263` | `POST /ocr/receipt` accepts `{itemId, attachmentId}` — no multipart | `data: {'itemId': itemId, 'attachmentId': attachmentId}` | Backend may expect the file as multipart; needs verification | Contract risk | Add multipart field if backend requires |
| F-032 | Medium | Date serialization — inventory | Items | `lib/core/api/api_date.dart` | Centralized date formatter per v7.6 milestone | exists | OK | None | N/A |
| F-033 | Medium | Money — purchasePrice num | Items | `lib/features/items/models/item_models.dart:42-45` | `num? purchasePrice` with custom `_nullableNumFromJson` | exists | Backend returns cents as integer; Flutter may parse as int OR double | Precision drift at large values | Confirm serialization produces consistent int in flight |
| F-034 | Medium | Error mapper — 410 / 409 / 412 | Errors | `lib/core/api/api_error_mapper.dart:58-80` | Maps 400/422/401/403/404 only | partial | 409 conflict (envelope delete on non-pending, cluster accept/reject on non-pending) falls through to `ServerException` | UI shows generic error instead of "already resolved" | Add explicit `ConflictException` for 409 |
| F-035 | Medium | DTO — `formatMCPMap` parity | Expenses v2.3 | per handoff §5.3 | Format preferences emit `negativeFormat = "parens"` | likely OK | Some old save paths in Flutter may still emit `"parentheses"` — needs grep audit | Backend rejects with 400 on legacy value | Add a unit test asserting the field never sends `"parentheses"` |
| F-036 | Medium | Notification count — optimistic | Notifications | `lib/features/notifications/controllers/notifications_controller.dart` | After `markAllRead`, count should drop to 0; verify | partial scan | If the controller optimistically clears the badge without confirming the POST, a network error leaves the badge wrong | Minor | Use server-confirmed count |
| F-037 | Medium | Print spool low endpoint | Printing | `lib/features/printing/data/printing_spools_controller.dart` | Calls `/spools/low` | exists | Verify threshold query param | OK | N/A |
| F-038 | Medium | `pubspec.lock` staleness | Dependencies | `pubspec.lock` last modified 2026-07-31 | many dependencies; `freezed`, `json_serializable`, `riverpod_generator` regen required | exists | Build may fail if annotations drift from generated | High risk for first-time build | `dart run build_runner build --delete-conflicting-outputs` |
| F-039 | Medium | iOS deep link — universal links | Deep links | `pubspec.yaml:48` `app_links: ^7.0.0`; `lib/core/api/server_config_provider.dart` | Android `web+hoomi` scheme, iOS universal links | partial | Subscription deep link (`hoomi://subscription`) implemented per Env.deepLinkScheme | Confirm iOS universal links configured in entitlements | N/A |
| F-040 | Medium | Notifications — multiple-device | Push | `lib/core/notifications/notification_service.dart` | FCM token registered on login | partial | Old device tokens not removed when user re-logs in on a new device | Notifications on old devices keep firing | Add `DELETE /api/v1/devices/{token}` on logout — confirm endpoint exists |

### Additional medium / low / informational findings

- **F-041 (Medium)** `lib/features/items/data/items_repository.dart:121-141` `saveAsTemplate` sends `{itemId: itemId}` to `POST /templates`. Backend `repo.ItemTemplatesCreate` likely expects a full template body — **Needs verification**.
- **F-042 (Medium)** ItemsQuery `customFieldFilters` serializes as `query['fields'] = customFieldFilters` (line 256). Backend reads `params["fields"]` and splits each value on `=` to build `FieldQuery`. If a Flutter field value contains `=`, the split is wrong. — **Needs verification**.
- **F-043 (Medium)** `lib/features/printing/ui/printing_spool_create_screen.dart` and `lib/features/utilities/ui/utilities_device_list_screen.dart` not sampled — full UI walkthrough needed.
- **F-044 (Medium)** `lib/features/admin/data/admin_repository.dart` (916 lines) — partial review only; full audit of every admin action's contract needs a separate pass.
- **F-045 (Medium)** `lib/features/items/data/cached_items_repository.dart:1012-1018` filters by `parentId` on cached rows using `raw['parentId']` field name — depends on the same `parentId`/`parentIds` mismatch (F-001).
- **F-046 (Low)** `lib/core/env.dart:92-94` `devUnlockAll` is `kDebugMode && dart-define`; good. But `enableCrashReporting` (line 76) is hardcoded `false` — confirms Sentry only fires if `SENTRY_DSN` is provided at build time. Sentry init at `lib/main.dart:140-204` correctly gates on DSN.
- **F-047 (Low)** `assertHttpsInRelease()` (env.dart:200-209) correctly blocks release builds with non-HTTPS base URL — good safety net.
- **F-048 (Low)** `Dio` cache layer (dio_provider.dart:99-108) uses `MemCacheStore` (in-memory only) — does not persist across process restarts. Acceptable for current scope; Drift is the durable cache.
- **F-049 (Low)** 91 pre-existing runtime test failures (`v7.7-MILESTONE-AUDIT.md`) carried forward — not cleared. Many relate to MockDio / auth controller / platform-channel overrides.
- **F-050 (Low)** `lib/main.dart:104-108` Firebase only initializes when `Env.enableAnalytics == true`; default false. Config files present to satisfy native build. Good.
- **F-051 (Low)** Notification preferences `enabled_channels` collection not exhaustively walked — partial coverage.
- **F-052 (Low)** WorkManager background tasks (`background/background_tasks.dart`) — kBackgroundNotifyTask + kBackgroundSyncPullTask — registered at startup; **not sampled in detail**. Failure paths on Android 12+ background restrictions not verified.
- **F-053 (Low)** `pubspec.yaml:54` `flutter_quill: ^11.0.0` is a heavy HTML-style editor; used in description fields. Quill deltas are JSON — backend persistence contract should be reviewed.
- **F-054 (Low)** `liquid_glass_easy: ^3.0.0` (pubspec.yaml:23) is a 3rd-party glassmorphism effect; verify it doesn't conflict with accessibility (contrast on low-end devices).
- **F-055 (Informational)** Generated manifest `lib/core/routing/generated/manifest.dart` contains 29 routes that throw `UnimplementedError` and rely on `redirectTo`. This is by design (lib/route_generator.dart:116-118) — **not a defect**, but auditors should not flag it.
- **F-056 (Informational)** `lib/features/admin/ui/admin_ai_screen.dart` is a screen with no backing path; flag for product to decide if it's planned or should be removed.
- **F-057 (Informational)** Several `ponytail:` comments mark deliberate simplifications (`lib/features/expenses/data/account_list_controller.dart:81`, `lib/features/items/data/cached_items_repository.dart:567`, etc.). These are intentional; do not auto-fix.
- **F-058 (Informational)** `groupRole` on `AuthUser` is `''` by default but backend populates from context (`internal/data/repo/repo_users.go:51`); OK.

---

## Critical user-flow analysis

| Flow | Status | Broken step | Root cause | User impact | Required fix |
|---|---|---|---|---|---|
| Register new user | OK | — | — | works | — |
| Login → home | OK (offline path verified in `auth_controller.dart:124-131`) | — | — | works, gracefully degrades to cached state if server unreachable | — |
| Login → 2FA | OK | — | — | works | — |
| 401 mid-session | OK w/ caveat | refresh-and-retry skips when no session in memory (`auth_interceptor.dart:62`) | refreshToken() reads `activeAuthTokenProvider ?? secureStorage` — empty secure storage is treated as "no session" | Real "token expired" cases during a long screen may logout silently | track "have stored but no in-memory" as distinct |
| Logout | **Partial** | `_clearSession()` clears token only | no Drift cache wipe, no FCM token deregister | Inventory cache survives logout on shared device | Add purge flow (F-022) |
| Item list → detail | OK | — | — | works | — |
| Item detail → edit → save | OK w/ caveat | offline create fires **both** direct network call and outbox | `cached_items_repository.dart:561-590` | Possible duplicate POST if backend idempotency relies on `id` (it does for UUIDs, but UUIDs are server-generated — client uses client-generated UUID; backend primary-key collision possible) | Cancel direct network when outbox row exists (F-004) |
| Item list — filter by parent | **BROKEN** | Flutter sends `parentId=...`; backend reads `parentIds=...` | F-001 | Children queries return all items | Rename field to `parentIds` + send as list (F-001) |
| Item list — sort by name/value | **BROKEN** | Flutter sends no `orderBy` for these sorts | F-012 | Sort silently ignored | Add backend support or client-side sort |
| Locations tree w/ items | OK | — | `withItems=true` accepted on tree endpoint | — | — |
| Locations floor plan | Partial | image upload / markers creation / delete in repo, but no editor screen | F-010 | Cannot author floor plans | Add editor |
| Trash restore | OK | — | — | works | — |
| Notifications list | OK | — | — | works | — |
| Expenses import (v2.3) | OK | — | — | works (enqueue + polling) | — |
| Expenses import — failed job | **Partial** | stall counter waits 30 polls | F-006 | User waits ~5 min for "Failed" | Short-circuit on `status=='failed'` |
| Expenses — accept/reject cluster | OK | reachable only from admin shell | F-017 | Non-admins cannot resolve clusters | Add main-shell entry |
| Expenses — envelope budget | OK | reachable only from admin shell | F-017 | Non-admins cannot budget | Add main-shell entry |
| Admin — manage users / collections / auth providers / branding / modules | OK | — | — | works | — |
| Push notifications | Partial | token registered fire-and-forget; not retried on transient error; old tokens not deregistered | F-018, F-040 | Missed notifications after transient errors; old-device notifications persist | Retry + deregister |
| Force-update | Partial | uses default base URL only, ignores user's `savedUrl` | F-024 | Users on a self-hosted server blocked by public force-update | Use `currentBaseUrl` |
| Print spool low | OK | — | — | works | — |
| Utilities ingest | OK | — | endpoint referenced; auth uses API key (not JWT) — verify | — | — |
| Bulk-edit items | OK | — | — | works | — |
| Image upload (item attachment) | OK | — | — | works | — |
| Sync after offline → online | OK | — | SyncEngine push-before-pull with backoff | — | — |

---

## Flutter-backend contract mismatches

| ID | Flutter location | Backend location | Endpoint | Mismatch | Impact | Fix |
|---|---|---|---|---|---|---|
| C-001 | `lib/features/items/models/item_models.dart:226, 276` `parentId` singular, sent as `query['parentId'] = id` | `internal/app/api/handlers/v1/v1_ctrl_items.go:72` `queryUUIDList(params, "parentIds")` (plural) | `GET /api/v1/items` | **Param name** `parentId` vs `parentIds` | Filter silently ignored | Rename + serialize as list, or change backend to accept `parentId` |
| C-002 | `lib/features/items/models/item_models.dart:204-209` sort values `name`, `valueHigh`, `valueLow` → no `orderBy` sent | `v1_ctrl_items.go:75` reads `params.Get("orderBy")` — backend supports `createdAt`, `updatedAt` | `GET /api/v1/items` | **Sort column missing** | Sort UI control does nothing for 3 of 5 options | Add backend `orderBy` support for `name`, `value` or sort client-side |
| C-003 | `lib/features/auth/models/auth_models.dart:54` `String? defaultGroupId` (optional) | `internal/data/repo/repo_users.go:42` `DefaultGroupID uuid.UUID` non-nullable | `GET /api/v1/users/self` | **Nullability drift** | Crash on first launch if backend ever omits | Make Flutter required |
| C-004 | `lib/core/auth/auth_user_permissions.dart:6` `user.can('items:edit')` literals | `internal/core/permissions/permissions.go` has `ItemsEdit = "items:edit"` etc. (62 permission constants) | n/a | **Frontend string drift risk** | UI checks may use wrong strings | Centralize Flutter permission constants |
| C-005 | `lib/features/printing/data/printing_repository.dart` (not sampled exhaustively) | `routes_printing.go` declares `/printing/printers/{id}/toggle` `PUT` and `/printing/printers/test` `POST` | printing printers | **Needs verification** — Flutter paths match | OK if matching | N/A |
| C-006 | `lib/features/expenses/data/expenses_repository.dart:1340-1347` multipart fields `format`, `account_id`, `file`, `column_mapping`, `delimiter`, `notes` | `docs/FLUTTER_HANDOFF_v2.3.md §2.1` lists same fields | `POST /expenses/import` | **Field name `account_id` vs spec** — spec uses `account_id`, Flutter matches | OK | N/A |
| C-007 | `lib/features/expenses/data/expenses_repository.dart` envelope `currency` ≤ 3 chars | backend `validate.NewRequestError` for invalid currency | `POST /expenses/envelopes` | OK | — | — |
| C-008 | `lib/core/api/items_api_paths.dart` uses `/api/v1/items` prefix everywhere | `routes.go` `/api` prefix; gateway strips it | global | **Confirmed by STATE.md decision**: gateway strips `/api/v1`; no edits needed | OK | N/A |
| C-009 | `lib/features/expenses/data/expenses_repository.dart` `formatPreferences.negativeFormat = "parens"` | backend validates `"parens"` (not `"parentheses"`) | `PUT /expenses/settings/format` | **Compliance risk** — STATE.md says "NegativeFormat audited" but only Phase 21 routes confirmed; full grep needed | Need a unit test that asserts `"parens"` only | Add unit test |
| C-010 | `lib/features/notifications/data/notifications_repository.dart:50` checks both `List` and `Map` shapes | backend handler wraps results in `Wrapped{...}` for some endpoints; bare arrays for others | `/api/v1/notifications` | **Polymorphic response** — Flutter tries both | OK (defensive) | N/A |

---

## Missing and incomplete features

### Missing backend modules in Flutter

- **Reports** (`/reporting/bill-of-materials`, `/reporting/insurance`) — paths defined, no UI consumer.
- **Shares** (`/shares` CRUD, `/shared/{token}`) — paths defined, no UI consumer.
- **Actions** (`/actions/...` 6 endpoints) — paths defined, no UI consumer.
- **Public branding** (`/branding`, `/branding/logo`, `/branding/support-links`, `/branding/help-links`) — paths defined; only `/branding` consumed by admin screens.
- **Admin telemetry** (`/admin/telemetry/summary`) — path absent, no UI.
- **Top-level maintenance list** (`/maintenance`) — not implemented in Flutter.
- **Expenses reconciliation view** (`/accounts/{id}/reconciliation`) — repository method exists, no UI caller.
- **Expenses move-transactions action** (`/accounts/{id}/move-transactions`) — repository method exists, no UI caller.

### Partially implemented modules

- **Auth — OIDC browser flow**: providers listed, no browser redirect init.
- **WebAuthn setup**: UI exists, repository methods absent.
- **Floor plans**: viewer works, editor missing.
- **Admin backups**: export/import wired; CRUD on files/jobs/schedules missing.
- **Subscriptions saved views** — repository has full CRUD; UI consumption partial.

### UI-only features

- **Admin AI screen** (`admin_ai_screen.dart`) — no backend path; either plan a backend or remove.
- **About screen "stub" comment** (`features/settings/ui/about_screen.dart:86`) — flagged as `// stub`. Confirm whether this is intentional or dead.

### Backend-only features expected in Flutter

- Reporting (insurance / bill of materials) — backend assumes admin or owner flow.
- Sharing — backend has it, app has none.
- Admin Tools (the 6 actions) — backend has them, app has none.

### Mocked or fake functionality

- **`Env.devUnlockAll`** — compile-time bypass for premium gates, gated on `kDebugMode`. By design.
- **`AuthInterceptor.onLogout`** in dio_provider.dart:82-87 calls `forceLocalLogout()` without a network call — explicitly documented in code as avoiding a QueuedInterceptor deadlock. Not a mock, an intentional optimization.
- **`env:dev_unlock_all`** — same as `Env.devUnlockAll`. By design.

### Disconnected screens

- `admin_ai_screen.dart`
- `admin_telemetry_*` — no screen at all (path absent)

### Unreachable screens

- Routes registered in manifest with `redirectTo` — by design (29 of them). Not defects.

### Unused backend endpoints

See "Backend-only features not in Flutter" section above.

### Hardcoded implementations

- `lib/features/admin/ui/admin_ai_screen.dart` is UI-only — flagged as needing decision.
- `lib/features/settings/ui/about_screen.dart:86` `// stub` comment — intentional placeholder.

### Incomplete user flows

- **Bulk edit with multi-select**: paths exist, partial UI.
- **Saved views in subscriptions**: full CRUD in repo, UI consumption partial.
- **Cluster accept/reject**: backend wired; entry only via admin shell, no notification linkage.

---

## Security and privacy findings

### Confirmed vulnerabilities

| ID | Severity | Category | Location | Issue | Evidence | Fix |
|---|---|---|---|---|---|---|
| S-001 | High | Information disclosure | `lib/core/api/interceptors/error_interceptor.dart:12` | `_summarize(data)` logs up to 1000 chars of any error response body on every 4xx/5xx | Line 12 + `_summarize` (lines 18-26) | Strip Authorization / Set-Cookie / known sensitive keys; never log bodies |
| S-002 | High | Data persistence | `lib/features/auth/auth_controller.dart:381-385` `_clearSession` | Logout clears token + active provider state only; no Drift cache wipe, no FCM token deregister | Lines 381-385 | Add cache purge + `DELETE /devices/{token}` |
| S-003 | Medium | Tenant isolation | `lib/features/items/ui/item_detail_screen.dart:146-147` | Permission checks are UI-only; backend is authoritative but flag confirms depth of defense | Both checks literal `user?.can(...)` | Add backend-permission assertion tests |
| S-004 | Medium | PII in logs | `lib/features/items/data/items_repository.dart:611` | `printError(error, error.stackTrace, '[ItemsRepository] request failed')` — logs full DioException including body in dev | Line 611 | Redact body, log status only |
| S-005 | Medium | Certificate pinning | `lib/core/api/dio_provider.dart:111-114` | Pinning **disabled** unless `Env.pinnedCertSha256` is set at build time; default value is the placeholder `'REPLACE_WITH_PRODUCTION_CERT_SHA256'` | Line 114 | For high-risk deployments, enable pinning via dart-define in release builds |
| S-006 | Low | iOS keychain | `flutter_secure_storage` used for token — fine | OK | None |
| S-007 | Low | Crash reports | `lib/main.dart:130-138` Sentry captures `details.exception` + stack; PII risk if exception contains user data | OK | PII scrubber in Sentry init recommended |
| S-008 | Low | Webview / JS | `flutter_quill` is JSON-based, not HTML — no XSS sink | OK | None |

### Hardening recommendations

- Move all permission checks to a centralized `Permissions` class with backend-sourced constants.
- Add a `pruneUserDataOnLogout` method that calls `_clearSession` + Drift truncation + FCM deregister.
- Add `dio.httpClientAdapter` pinning in **all** release builds via dart-define injection in CI.
- Add a `redactBodies` flag to `LoggingInterceptor` that strips known sensitive keys (`password`, `token`, `attachmentToken`).
- Confirm Sentry `beforeSend` callback strips user email/name from events.

---

## Data integrity risks

| ID | Severity | Module | Risk | Description |
|---|---|---|---|---|
| D-001 | High | Items | Duplicate create (offline + online race) | F-004 — both network and outbox push the same create |
| D-002 | High | Items | Lost parent filter | F-001 — `parentId` ignored, child filter returns all items |
| D-003 | High | Items | Sort silently ignored | F-012 — 3 of 5 sort options produce wrong order |
| D-004 | Medium | Sync | Optimistic conflict overwrite | F-027 — LWW silently overwrites user edits if server timestamp newer |
| D-005 | Medium | Auth | Stale cached user state on token expiry | `_completeAuthenticatedSession` failure path leaves `keepSignedIn=true` with no user — UI may show authenticated empty state |
| D-006 | Medium | Items | Bulk-edit failure leaves UI inconsistent | Bulk edit returns `BulkEditResult`; failure handling depends on controller-level retry |
| D-007 | Medium | Offline | Cache row corruption | Drift cache rows for Items/Expenses/Maintenance survive partial schema migrations |
| D-008 | Medium | Auth | Multi-device session bleed | No `/devices/{token}` deregister on logout; old devices keep firing |
| D-009 | Medium | Maintenance | Outbox-stale write conflicts | Maintenance create/update through cached repo; backend primary-key behavior on conflict not verified |
| D-010 | Low | All | ItemTypes / assignedModules filter empty entries | CSV parser may treat empty entries as filter values — verify |
| D-011 | Low | Pantry | Cross-module sync with non-Tier-1 modules | Pantry offline writes may conflict with server-side concurrent edits |

---

## Test gaps

Concrete missing test descriptions by module and flow:

### Items
- Submitting the application form twice while the first request is still pending must create only one item (F-004).
- `ItemsQuery(parentId: X, pageSize: 25)` must filter to direct children of X (F-001).
- `ItemsSort.name` ascending must produce name-sorted results, not newest-first (F-012).
- Bulk-edit when 1 of N items fails must not change state of the others.
- OCR receipt endpoint must succeed when called with an item ID and attachment ID owned by the caller.
- Activity log pagination must continue past page 5 without losing items.

### Auth
- Token refresh succeeds → original request retried with new token.
- Token refresh fails → `forceLocalLogout` clears session, user redirected to login.
- 401 on a request with NO active session (e.g. wrong credentials) must NOT trigger refresh.
- 401 on a request with stored but not in-memory token must trigger refresh.
- WebAuthn register begin/finish round-trip (F-023).

### Cache / Offline
- Reading items while offline returns last cached page, never a blank list (current implementation may return empty on first read after offline start).
- Cache write-through failure must not crash the caller (currently swallowed — verify swallowed errors don't lose user data).
- Cross-group isolation: cache for group A never appears under group B.

### Search
- Debounced search with rapid keystrokes must resolve to the latest query result, not an older one (out-of-order response handling).
- Empty search result must show an empty-state UI, not "Error".

### Expenses v2.3
- Import job status polling stops on `status == 'completed'` and `status == 'failed'`.
- Failed job error message surfaces to UI within 1 poll iteration, not 30.
- Cluster accept with empty `canonical_name` returns 400 → UI shows field error.
- Envelope delete is idempotent: second call returns 200, not 404.
- `negativeFormat = "parens"` round-trip with backend never sends `"parentheses"`.

### Printing
- Spool low endpoint honors threshold query parameter.
- External filament single-import succeeds with valid `externalId`.
- Print job creation succeeds only when spool has enough remaining weight.

### Admin
- Superuser-only endpoints return 403 when called with a non-superuser token; Flutter UI must not expose admin actions when `isSuperuser == false`.
- Telemetry endpoint is hidden from non-superusers in UI.

### Subscriptions
- Saved view create + retrieve round-trip preserves filter order.
- Bulk reminder sends exactly N notifications for N active subscriptions.

### Notifications
- Push token registered on login, deregistered on logout (F-040).
- Mark-all-read on empty list is a no-op (no error).
- Notification delete on already-deleted returns 404 → UI clears the row anyway.

### Forms / Validation
- Each form's required-field validation is server-aligned.
- Backend error messages mapped to specific form fields (no generic "Save failed").
- Double-tap on submit does not create two records.

### Pagination / Filter / Sort
- Changing filter after page 3 resets pagination to page 1.
- Sort change resets pagination.
- Refresh button resets pagination.

---

## Recommended implementation order

### 1. Immediate production blockers (P0)

| Finding | Module | Outcome |
|---|---|---|
| F-001 parentId vs parentIds | Items | Filter works as designed |
| F-002 defaultGroupId type drift | Auth | No crash on first launch |
| F-003 401-no-session refresh edge case | Auth | Refresh happens when needed |
| F-004 offline + online duplicate create | Items/Sync | No duplicate POSTs |
| F-022 logout cache purge | Auth/Offline | Shared-device safe |
| S-001 response body logging | Security | Sensitive data not in logs |

### 2. Security & privacy (P1)

| Finding | Module | Outcome |
|---|---|---|
| S-002 logout cache + token deregister | Auth | Tenant isolation |
| S-005 certificate pinning in release builds | Networking | MITM resistance |
| S-003/S-004 PII in logs / UI-only authz | Cross-cutting | Compliance |

### 3. Authentication & authorization (P1)

| Finding | Module | Outcome |
|---|---|---|
| F-023 WebAuthn repo methods | Auth | 2FA feature complete |
| F-018/F-040 FCM token lifecycle | Push | No missed notifications |
| F-020 centralized permissions | Auth | Maintainable authz |

### 4. Data integrity (P1)

| Finding | Module | Outcome |
|---|---|---|
| F-004 race | Items | No duplicate items |
| F-027 conflict UX | Offline | User-confirmed wins |
| F-035 parens test | Expenses | Backend contract |

### 5. Broken user workflows (P1)

| Finding | Module | Outcome |
|---|---|---|
| F-006 import stall UX | Expenses v2.3 | Faster failure visibility |
| F-007-F-010 dead backend features | Reporting, Sharing, Actions, Floor plans | Either remove or build |
| F-012/F-013 sort options | Items | Name / value sort works |
| F-015/F-016 expenses account actions | Expenses | Reconciliation / move-tx reachable |
| F-017 v2.3 entry routing | Expenses v2.3 | Non-admins can use envelopes/clusters |
| F-024 force-update server | Update gate | Custom-server users unblocked |

### 6. Missing backend-module coverage (P2)

| Finding | Module | Outcome |
|---|---|---|
| F-029 top-level maintenance | Maintenance | Aggregated view |
| F-039 deep-link iOS universal links | Deep links | Subscription flow works on iOS |
| F-010 floor-plan editor | Locations | Authorable plans |

### 7. Contract mismatches (P1)

| Finding | Module | Outcome |
|---|---|---|
| F-001 | Items | Already in #1 |
| F-002 | Auth | Already in #1 |
| F-034 409 mapping | Errors | Better conflict UX |

### 8. Offline & networking reliability (P2)

| Finding | Module | Outcome |
|---|---|---|
| F-005 SyncEngine dispose | Offline | No leaked timers |
| F-026 group cache purge | Offline | Disk bounded |
| F-041 saveAsTemplate body | Items | Verify |

### 9. Architecture & maintainability (P3)

| Finding | Module | Outcome |
|---|---|---|
| F-009 admin actions UI | Admin | Admins can run actions |
| F-038 build_runner | Build | First-time build works |
| F-056 admin_ai_screen decision | Admin | Remove or implement |

### 10. Performance (P3)

- `flutter_quill` deltas: serialize lazily in list views.
- Drift cache `LIMIT` clause on `cachedEntities` query.
- Image resizing before upload.

### 11. Accessibility & UX (P3)

- Confirm all interactive widgets have semantic labels.
- Confirm contrast ratios in dark mode.
- Confirm landscape layout for floor plan canvas.

### 12. Test coverage (P2)

Implement the **concrete missing tests** listed in "Test gaps" above; focus first on Items offline race, Auth refresh paths, Expenses v2.3 polling, and F-001 contract mismatch.

---

## Final verdict

**Not production-ready.**

Evidence:

1. **Critical contract mismatch** (F-001) silently breaks the "Items inside this parent" view — a primary navigation path in the inventory app.
2. **Type drift** (F-002) on `defaultGroupId` is a latent crash on first launch if the backend ever omits the field.
3. **Auth refresh edge case** (F-003) means token expiry mid-session may logout silently without attempting refresh.
4. **Offline race** (F-004) between direct network call and outbox push can produce duplicate POSTs.
5. **Logout does not purge user data** (F-022/S-002) — a data leak on shared devices.
6. **Reporting, Sharing, Actions, Maintenance top-level, Reconciliation, Move-transactions** are backend features the app cannot reach — wasted scope or product miscommunication.
7. **91 pre-existing runtime test failures** carried forward (`v7.7-MILESTONE-AUDIT.md`) — never cleared.
8. **v8.1 verification gate** has not been run end-to-end despite 5/5 phases reporting complete per STATE.md.

Recommended path forward:

- Fix F-001, F-002, F-003, F-004, F-022, S-001 in one batch (≈1–2 days).
- Re-run the v8.1 verification gate (per STATE.md).
- Decide on F-007/F-008/F-009/F-010/F-015/F-016/F-029 (orphan endpoints) — implement UI or remove dead Flutter constants.
- Clear the 91 test failures inherited from v7.7.
- Re-run `flutter analyze --no-fatal-infos` and `flutter test` in CI.

After those land and the v8.1 verification passes, the app can be promoted to **Production-ready after minor fixes**.

---

### Notes on audit limitations

- This audit did not run `flutter pub get`, `flutter analyze`, or `flutter test` against the live codebase. The 91-failure debt is reported from the project's own v7.7 milestone audit and should be re-confirmed.
- Several feature repositories (printing, utilities, admin, subscription_tracker, notifications, tags, locations, templates, maintenance, recipes, calendar, food, supplies, shopping, pantry, dashboard, scanner) were sampled, not exhaustively audited. The full audit of every controller/repository/model would require a multi-day pass.
- The backend `Hoomi-Modules/hoomi/backend` was reviewed at the routes level; handler bodies were spot-checked.
- Live contract verification (running the app against `hoomi-backend.kinan.me`) is marked `HUMAN-NEEDED` in PROJECT.md and was not performed.