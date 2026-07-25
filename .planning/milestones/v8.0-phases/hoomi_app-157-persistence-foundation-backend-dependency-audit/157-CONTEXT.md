# Phase 157: Persistence Foundation + Backend-Dependency Audit - Context

**Gathered:** 2026-07-25
**Status:** Ready for planning
**Mode:** Autonomous (yolo mode: user accepts all recommendations)

<domain>
## Phase Boundary

Phase 157 establishes the foundational datastore layer for v8.0 offline mode + sync. It does NOT yet implement cache-aware reads, outbox, or sync — those are Phases 158-161. This phase:

1. Documents backend capabilities (idempotency keys, client IDs, delta cursors, tombstones, version fields) with confirmed-supported or full-refetch-degradation fallback.
2. Creates a persistent Drift/SQLite database under `lib/core/offline/` that survives app kill + relaunch.
3. Establishes migration-safe schema with every table carrying `group_id` from v1.
4. Adds a developer-only "Force offline mode" toggle in Settings (non-release only).

</domain>

<decisions>
## Implementation Decisions

### Backend-Dependency Audit Format
- **Audit location:** `/home/kinan/Other/Develope/hoomi_app/.planning/phases/hoomi_app-157-persistence-foundation-backend-dependency-audit/157-BACKEND-AUDIT.md`
- **Format:** Markdown table with columns: Capability | Status (Confirmed/Unsupported) | Evidence | Fallback
- **Five capabilities audited:** idempotency keys, client-provided IDs, delta-fetch cursors, tombstones/soft-delete, version/`updated_at` fields
- **Beaudit ownership:** Tech writer (subagent) — assumes backend code is documented, not live-tested

### Drift Database Architecture
- **Package choice:** `drift` + `drift_dev` + `sqlite3_flutter_libs` (Drift is the project standard for typed SQL in Flutter)
- **Path:** `lib/core/offline/` (single feature-agnostic directory; no per-feature subdirectories)
- **Schema design:** Single `CachedEntities` JSON-blob table for v157 (no per-feature typed tables), plus a metadata table for sync cursors
- **WAL mode enabled** for concurrent reads
- **Database file location:** `path_provider`'s application documents directory
- **Connection lifecycle:** Managed via Riverpod provider with `keepAlive` = true

### group_id Column Discipline
- **Convention:** Every table includes `group_id INTEGER NOT NULL` from its first migration
- **Composite indices:** `(group_id, primary_key)` on every table for query performance
- **No cross-group queries allowed** — gated by a test that seeds two groups' data and asserts no leakage

### Migration Testing
- **Migrations enabled:** `MigrationStrategy.onUpgrade` with explicit `m.addColumn` / `m.createTable` per version
- **Migration test fixture:** A pre-populated outbox (5 entries) + minimal seed data
- **Test framework:** `drift_dev` + `flutter_test` against `NativeDatabase.memory()`

### Developer Force-Offline Toggle
- **Toggle location:** Settings → Developer (non-release profile only — gate behind `kReleaseMode == false`)
- **Persistence:** `SharedPreferences` key `dev_force_offline_mode` (boolean)
- **Override target:** `ConnectivityService` — the existing service is augmented with a `devOverride` flag that, when set, returns `ConnectivityResult.none` regardless of real connectivity
- **Service interface:** `ConnectivityService.onlineStream` emits `false` when override is on, `true` when override is off but real connectivity is back
- **Test coverage:** Unit test asserting toggle transitions flip the stream; integration test in Settings screen

### Codebase Patterns to Follow
- **Freezed/JSON:** Don't import `@freezed` models into `lib/core/offline/` — use raw Map<String, dynamic> for JSON blobs (per Phase 157 success criteria 5)
- **Riverpod providers:** Use `Provider` / `StreamProvider` matching project conventions in `lib/core/`
- **Localization:** Use project l10n keys for any new UI strings
- **No core → features imports:** Enforced by `dart_code_metrics` import lint

### Claude's Discretion
- Specific Drift code generation patterns (table classes vs DAO split)
- Exact columns/migration step granularity
- Audit evidence sources (OpenAPI spec, source code, docs)
- Test fixture content

</decisions>

<code_context>
## Existing Code Insights

### Reusable Assets
- `lib/core/network/connectivity_service.dart` — Existing `ConnectivityService` listening to `connectivity_plus`. Augment with dev override flag.
- `lib/core/events/` — Project's `EventBus` for decoupled pub/sub of state changes
- `lib/core/utils/` — Shared utilities, including `prefs.dart` for SharedPreferences access
- `lib/features/settings/` — Settings screen with existing developer/diagnostic sections

### Established Patterns
- Riverpod `Provider`/`StateNotifierProvider`/`StreamProvider` for state
- Feature-first folder structure with `lib/features/{feature}/` containing `models/`, `controllers/`, `providers/`, `screens/`
- Freezed + json_serializable for all feature models
- L10n via generated `app_localizations.dart` (ARB files in `lib/l10n/`)
- `kReleaseMode` checks for dev-only features

### Integration Points
- `ConnectivityService` (`lib/core/network/`) — the offline override hooks here
- `SettingsScreen` (`lib/features/settings/`) — force-offline toggle UI
- `main.dart` — initialize Drift database on app start
- `app.dart` — provide Drift database via Riverpod `ProviderScope`

</code_context>

<specifics>
## Specific Ideas

- Backend audit MUST be written before implementation begins — it gates sync phases
- Drift schema design is intentionally minimal in this phase (single JSON-blob table) — per-feature typed tables come in rollout phases
- The "Force offline mode" toggle is for developer testing only — never compiled into release builds
- Migration test must include a non-empty outbox fixture to prove outbox-survives-restart (even though outbox itself lands in Phase 159)

</specifics>

<deferred>
## Deferred Ideas

- Outbox table schema details (Phase 159 — only need a placeholder for migration test)
- Cache-aware repository decorator pattern (Phase 158)
- Sync engine (Phase 160)
- Conflict resolution (Phase 161)
- Per-feature typed local tables (Phase 162-163 rollout)

</deferred>

<schema_discipline>
## Schema Discipline (added by Plan 03)

Every Drift table in `lib/core/offline/hoomi_offline_database.dart` carries
`group_id INTEGER NOT NULL` from v1. Composite indices on
`(group_id, ...)` cover every query path. Tests
`test/core/offline/migrations_test.dart` and
`test/core/offline/group_isolation_test.dart` enforce this:

- Outbox rows survive app kill + relaunch (5-row fixture, file-backed
  database open/close cycle).
- No cross-group leakage: each group's rows return only that group's rows
  on `cached_entities`, `sync_cursors`, and `outbox_entries`.

`schemaVersion = 2` — the v1 -> v2 migration step (Plan 03) creates the
`outbox_entries` placeholder table and its `idx_outbox_group_id` index.
</schema_discipline>

</deferred>
