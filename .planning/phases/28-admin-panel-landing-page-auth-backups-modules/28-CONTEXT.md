# Phase 28: Admin Panel — Landing Page, Auth, Backups, Modules - Context

**Gathered:** 2026-05-17
**Status:** Ready for planning

<domain>
## Phase Boundary

Extend the admin panel with five new screens: landing page editor (HTML code mode), OIDC auth providers CRUD, AI/MCP access settings, backup & restore (files + scheduled backups), and module enable/disable toggles. All screens are added as flat sibling GoRoutes under the existing `/admin` ShellRoute. AdminShell NavigationRail grows from 5 to 10 destinations.

API surface:
- `GET/PUT /admin/landing-page`
- `GET/POST/PUT/DELETE /admin/auth/providers`
- `GET/PUT /admin/mcp/config`
- `GET /admin/backups`, `POST /admin/backups/export`, `POST /admin/backups/import`, `DELETE /admin/backups/{id}`, `GET /admin/backups/jobs/{id}`
- `GET/POST/PUT/DELETE /backups/schedules`
- `GET /modules/status`, `PUT /admin/modules/{id}`

Routes: `/admin/landing-page`, `/admin/auth`, `/admin/ai`, `/admin/backup`, `/admin/modules`

</domain>

<decisions>
## Implementation Decisions

### AdminShell Navigation Expansion
- Flat scrollable NavigationRail (10 items total) — no grouping needed, NavigationRail supports scrolling.
- Keep `/admin` redirect pointing to `/admin/users` (existing default, no reason to change).
- Claude picks appropriate Material icons: `web`/`web_outlined` (landing), `security`/`security_outlined` (auth), `smart_toy`/`smart_toy_outlined` (AI), `backup`/`backup_outlined` (backup), `view_module`/`view_module_outlined` (modules).
- Add a thin `Divider` in the compact Drawer between the Phase 26/27 group (Users, Unblock, Subscriptions, Collections, Branding) and the Phase 28 group (Landing, Auth, AI, Backup, Modules) for readability.

### Landing Page Editor UX
- Plain `TextFormField` (multiline, monospace hint style) for HTML code entry — no rich text package needed; admin users are technical.
- No in-app WebView preview — avoids `flutter_inappwebview` dependency; admin can preview changes on the web frontend.
- `PopScope(canPop: false)` unsaved-changes warning dialog — same pattern used in Phase 27 branding screen.
- Single HTML blob field with helper hint text ("Enter HTML content for the landing page") — structured sections would require backend schema knowledge.

### Backup & Restore UX
- `Timer.periodic` at 3-second intervals for export/import job progress polling — matches the backend polling pattern used elsewhere in the app.
- Tap-to-download backup files via `share_plus` `ShareParams(fileNameOrUri: ...)` — already a declared dependency, no new packages needed.
- `BackupScreen` uses a `TabBar` with 2 tabs: "Files" (backup list + export/import) and "Schedules" (scheduled backup CRUD) — better scannability than a single long scrollable screen.
- `file_picker` for import file selection + `DropdownButtonFormField(initialValue: ...)` for strategy selection — consistent with existing form patterns.

### Repository & Controller Architecture
- Extend `AdminRepository` with all Phase 28 methods (landing page, auth providers, AI config, backups, modules) — consistent with Phase 26/27 (all `/admin/*` routes in one repo).
- Timer-based polling in `BackupController`, cancelled on `dispose()` — simpler than riverpod keepAlive/autoDispose approach.
- Full `load()` reload after every module toggle action — safe for admin, avoids stale state (consistent pattern across all admin controllers).
- Dialog pattern for OIDC provider CRUD (`AuthProviderDialog`) — consistent with `TierDialog` from Phase 27.

### Claude's Discretion
- Exact page size for backup file list (suggest 20).
- Whether AI config screen is a single-card form or has multiple sections.
- L10n key naming (follow `admin*` prefix pattern).
- Exact Divider styling in compact Drawer.

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `AdminRepository` (`lib/features/admin/data/admin_repository.dart`) — extend with new methods.
- `AdminShell` (`lib/features/admin/presentation/screens/admin_shell.dart`) — extend NavigationRail from 5→10 destinations.
- `TierDialog` pattern (`lib/features/admin/presentation/widgets/tier_dialog.dart`) — reuse for `AuthProviderDialog`.
- `app_router.dart` — add 5 new sibling GoRoutes under the `/admin` ShellRoute.
- `AppRoutes` constants — add 5 new constants.
- `share_plus`, `file_picker` — already declared in `pubspec.yaml`.

### Established Patterns
- `StateNotifier<XState>` with `.initial()` const constructor, `copyWith`, `clearXxx` booleans.
- `sectionError: String?` + `clearSectionError: false` in every `copyWith`.
- `isSubmitting: bool` for async actions that block forms.
- `actionId: String?` for per-row in-flight tracking (e.g. `deletingId` in CollectionsController).
- `load()` full reload after every mutation — safe for admin, avoids stale state.
- `StateNotifierProvider` auto-calls `load()` on construction via `..load()`.
- `ref.read(adminRepositoryProvider)` — no `ref.watch` in controllers.
- `_guard()` maps `DioException` → `AppException`, re-throws.
- `@JsonSerializable()` + `fromJson`/`toJson` + `DateTime` via ISO 8601.
- `DropdownButtonFormField` uses `initialValue` not `value` (Flutter 3.41.5 quirk).
- `cancel` not `commonCancel` (key does not exist).

### Integration Points
- `AdminShell` NavigationRail — add 5 destinations, `selectedIndex` via `startsWith` pattern.
- `app_router.dart` — 5 new `GoRoute` siblings + `_protectedPaths` entries.
- `AppRoutes` — 5 new constants.
- `app_en.arb` / `app_ar.arb` — new `admin*` l10n keys for all 5 screens.
- `AdminRepository` — 10+ new Dio methods.
- `build_runner` — re-run after adding new `@JsonSerializable` models.

</code_context>

<specifics>
## Specific Ideas

- `BackupScreen` `TabBar` tabs: "Files" and "Schedules" — avoid longer labels.
- Export progress: show `LinearProgressIndicator` with percentage label during job polling.
- Module screen: `SwitchListTile` per module with module name + description, inside a `Card` list.
- OIDC provider form fields: provider name, client ID, client secret, callback URL, enabled toggle.

</specifics>

<deferred>
## Deferred Ideas

None — discussion stayed within phase scope.

</deferred>
