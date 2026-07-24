# Stack Research

**Domain:** Offline mode + bidirectional sync for a mature Flutter app (Riverpod + Dio + Freezed, 29 feature modules, Go REST backend)
**Milestone:** v8.0 Offline Mode + Sync (supersedes the MVP-era stack note below for local persistence)
**Researched:** 2026-07-24
**Confidence:** HIGH (package identity/versions verified directly against the pub.dev registry API; architectural fit reasoned from this repo's actual code and `.planning/PROJECT.md`)

> Note: the original MVP stack plan (`docs/superpowers/plans/2026-05-08-hoomi-flutter-app-mvp.md`) already named "Drift with sqlite3/path_provider/path for local cache" as chosen — but it was never implemented (`drift` is absent from `pubspec.yaml` today; confirmed via codebase exploration in the milestone scope doc). This research validates that original instinct was correct and turns it into a concrete, version-pinned plan for v8.0.

## Recommended Stack

### Core Technologies

| Technology | Version | Purpose | Why Recommended |
|------------|---------|---------|-----------------|
| `drift` | ^2.34.2 (drift_dev ^2.34.5) | Local persistent relational store (SQLite) | Only local-DB option that keeps the app's offline **filter/sort/search** capability (today done server-side) without abandoning SQL query semantics. 160/160 pub points, `is:flutter-favorite`, 2,436 likes, ~1.04M downloads/30d, published 2026-07-14 (actively maintained). Ships transparently through `build_runner` — the same codegen pipeline this app already runs for `freezed`/`riverpod_generator`, so no new build tool is introduced. |
| `drift_flutter` | ^0.3.1 | Cross-platform DB opening/isolate helper for Drift | One-liner `driftDatabase(name: ...)` that picks the right platform backend (native isolate on Android/iOS/desktop) and bundles SQLite automatically — matches this app's 5-platform target (Android/iOS/Linux/Windows/macOS) with zero web-specific WASM setup needed (web is explicitly out of scope per PROJECT.md). |
| `uuid` | ^4.6.0 | Client-side ID generation for offline-created entities | RFC4122 v1/v4/v5/v6/v7/v8 generator, 160/160 pub points, ~10M downloads/30d — the de facto standard. Use **v7** (`Uuid().v7()`), not v4: v7 is time-ordered/monotonic, which keeps SQLite primary-key/index locality sane for rows created offline in bulk and gives natural creation-order sort without a separate `createdAt` sort key. |

### Supporting Libraries

| Library | Version | Purpose | When to Use |
|---------|---------|---------|-------------|
| `dio_smart_retry` | ^7.0.1 | Dio interceptor for transient HTTP retry (backoff, retryable status/exception filters) | Wrap the outbox's replay HTTP calls (not the whole app) — 3–5 attempts with exponential backoff for 5xx/timeout/connection-error responses *before* the item is marked failed and handed to the slower, WebSocket-style reconnect-triggered resync. This is the "last mile" retry; it is not a substitute for the outbox itself, which must persist across app restarts and offline periods that outlast any retry budget. 145/160 pub points, ~178k downloads/30d, actively maintained (v7.0.1 current). |
| `sqlite3` | ^3.5.0 (transitive via drift) | Native SQLite bindings | Do not pin/add directly — `drift`/`drift_flutter` already declare it (`^3.4.0`/`^3.0.0`). Since drift 2.32+, an up-to-date SQLite is bundled automatically; no manual `sqlite3_flutter_libs` step is required for the unencrypted case. |
| `crdt` | ^5.1.3 (cachapa/crdt) | HLC-based CRDT primitives — **deferred, not v8.0 scope** | Only reach for this if per-field concurrent-edit merging becomes a proven need (e.g., two household members editing the same item's fields within the same offline window at meaningful frequency). Retrofitting 29 heterogeneous `@freezed` models with CRDT-native merge semantics is disproportionate to a single-tenant-per-device, occasional-multi-device home-inventory workload. Track as a phase-5+ research spike, not a v8.0 dependency. |

### Development Tools

| Tool | Purpose | Notes |
|------|---------|-------|
| `drift_dev` (dev_dependency, ^2.34.5) | Generates Drift table/DAO code | Runs inside the existing `flutter pub run build_runner build`/`watch` pipeline alongside `freezed`/`json_serializable`/`riverpod_generator` — no separate watch process needed. |
| Drift `TypeConverter` + JSON column | Hybrid relational+JSON row shape | For each of the 29 feature entities, store a small set of *real* typed/indexed columns (`id TEXT PK`, `groupId`, `updatedAt`, `deletedAt` tombstone flag, `syncStatus`, `localVersion`) plus one `payloadJson TEXT` column holding the entity's existing `toJson()`/`fromJson()` output. This reuses every `@freezed` model's serialization as-is (zero model rewrite) while still letting Drift index/filter/sort/paginate on the columns the UI actually queries offline (mirrors today's server-side filter/sort). Full per-field relational normalization can be added later per-feature if a specific screen needs it; it is not required to ship v8.0. |

## Installation

```bash
# Core (local DB + sync primitives)
flutter pub add drift drift_flutter uuid dio_smart_retry

# Dev dependency (codegen — joins existing build_runner pipeline)
flutter pub add -d drift_dev
```

No change needed to already-present deps: `connectivity_plus` (^7.1.1 installed; latest ^7.3.1 — bump opportunistically, not required for this milestone), `workmanager` (^0.9.0), `dio_cache_interceptor` (in-memory HTTP cache stays as a short-lived response cache layer; it is not replaced by Drift, which is the durable domain-entity store).

## Alternatives Considered

| Recommended | Alternative | When to Use Alternative |
|-------------|-------------|--------------------------|
| Drift (SQLite, relational) | **Isar** (NoSQL, was fast/ergonomic) | Never for a new dependency today. Official Isar development has stalled; pub.dev/community guidance in 2026 is to avoid it for new projects. `isar_community` (v3.3.2) and `isar_plus` are community forks — viable only if you already have an Isar investment; a fork is "a liability you take on, not a feature you get." |
| Drift (SQLite, relational) | **ObjectBox** (^5.3.2, NoSQL object store) + **ObjectBox Sync** (paid) | Consider only if the team is willing to (a) rewrite all 29 `@freezed`+JSON models as `@Entity`-annotated ObjectBox classes (a much bigger migration than adding a Drift table per entity) and (b) pay for/operate ObjectBox Sync's own sync server, which is unrelated to and does not reuse the Go backend's 170+ REST endpoints. ObjectBox is legitimately faster for raw object CRUD, but that isn't this app's bottleneck — matching the existing JSON-shaped API contract is. |
| Hand-rolled outbox + sync engine on Drift | **PowerSync** (Dart SDK ^2.3.2) | Reconsider only as a dedicated future spike, and only if the backend team is willing to expose Postgres logical replication (`wal_level = logical`, a replication-role DB user, a `powersync` publication) and run/operate the PowerSync Service, then re-implement the existing X-Group-Id/JWT tenant-scoping logic as PowerSync "Sync Rules" per bucket, across 29 modules. PowerSync is the most mature "point-and-shoot" read-sync product available (Postgres/MySQL/MongoDB/SQL Server → SQLite), and writes can still flow through the existing REST API — but adopting it means standing up new backend infrastructure, which conflicts with this milestone's explicit "Backend implementation changes" out-of-scope constraint (per PROJECT.md) and this app's decision to keep hand-crafted Dio repos as the source of truth. |
| Hand-rolled outbox + sync engine | **Brick** (`brick_offline_first_with_rest` ^4.0.1, or `_with_supabase` ^2.1.0) | Brick is the closest purpose-built match on paper — it ships a REST adapter, not just Supabase — and does route local-first reads/writes through Drift/SQLite under the hood. But: (1) it is a niche package (10 likes, effectively single-maintainer bus factor, vs. drift's 2,436), (2) it imposes its own repository/provider abstraction and a **third** code generator alongside freezed+riverpod_generator+drift_dev, and (3) it assumes a fairly uniform resource-per-model REST shape, whereas this app's 27 hand-crafted Dio repos intentionally hold bespoke endpoints (barcode lookup, bulk edit, atomic use/measure, CSV import, etc.) that a generic REST-CRUD adapter does not model well. Revisit only if the hand-rolled outbox proves unmaintainable at 29-module scale. |
| Simple version/`updatedAt`-based optimistic concurrency + surfaced conflict UI | **CRDT libraries** (`crdt` ^5.1.3, `crdt_sync`, `crdt_lf`) | Use when the product genuinely needs automatic, silent, field-level merge of concurrent edits from multiple writers editing the *same* record within the *same* offline window at real frequency (e.g., real-time collaborative shared documents). A single-user-per-device home-inventory app with occasional two-device edits does not have this profile; the cost of teaching all 29 models CRDT-shaped state outweighs the benefit. The item form controller already partially handles 409 conflict IDs from the server — extend that pattern, don't replace it with a CRDT engine. |
| Drift (SQL, queryable) | **Hive CE** (`hive_ce` ^2.19.3, actively maintained fork of abandoned Hive) | Use only for pure key-value blobs with no query/filter/sort needs (this app already covers that case with `shared_preferences` for small JSON drafts). Not a fit for the domain-entity cache: it has no SQL-style indexing/filtering, so every "offline filter/sort" the UI needs today would have to be re-implemented in Dart over an in-memory list instead of the database engine — worse ergonomics and worse performance at scale than Drift. |

## What NOT to Use

| Avoid | Why | Use Instead |
|-------|-----|--------------|
| Adding `sqlite3_flutter_libs` or `sqlcipher_flutter_libs` directly to `pubspec.yaml` | Both are published with a `+eol` version suffix on pub.dev (currently `0.6.0+eol` / `0.7.0+eol`) — pub.dev's marker that this bundling approach is sunset in favor of drift/sqlite3's newer built-in bundling (since drift 2.32 + sqlite3 3.x, SQLite ships automatically). `drift_flutter` still pulls these in transitively for now; adding them explicitly just risks a version pin fighting drift's own transitive constraint. | Just depend on `drift` + `drift_flutter`; let them manage the native SQLite binary. Only reach for explicit `sqlite3`/cipher packages if you need `SQLite3MultipleCiphers`-based at-rest encryption (see below). |
| A generic OpenAPI/path client or code-generated REST client for the outbox's replay calls | This project already made and validated the opposite decision (see PROJECT.md Key Decisions: "Replace generated `hoomi_api` package with hand-crafted Dio repositories"). Reintroducing a generated client for sync replay would fork the API-calling convention in two places. | Reuse the 27 existing hand-crafted repos as the outbox's replay target — the outbox stores *intent* (entity type + operation + payload JSON), and a small dispatcher maps that to the matching repo method. |
| Isar (official) for any new code | Development has stalled; not recommended for new projects as of 2026. | Drift (or, if truly needed, one of the maintained forks `isar_community`/`isar_plus` — but only if migrating *existing* Isar data, which this app doesn't have). |
| ObjectBox Sync as the sync transport | Paid product, requires ObjectBox as the *primary* local store (not additive to Drift), and needs its own server unrelated to the Go backend. Adopting it would mean re-modeling all 29 entities away from the JSON-based Freezed contract this app is built around. | Drift + hand-rolled outbox reusing the existing Dio repos. |
| Silent last-write-wins with no conflict surfacing | For a multi-device (not just multi-user) app, a delete-vs-edit or field-loss LWW resolution silently discards user data with no recovery path — this is the #1 offline-sync trust-breaker. | Version/`updatedAt` optimistic concurrency: outbox replay sends the last-known server version; a mismatch produces a `sync_conflicts` Drift row with metadata for both versions, surfaced in the offline-status UI for user resolution (keep-local / take-server / manual merge), not auto-resolved. |

## Stack Patterns by Variant

**If the backend cannot support delta/`updated_since` cursors, idempotency keys, client-supplied IDs, or tombstones (the milestone's flagged backend-dependency audit):**
- Sync degrades gracefully to: full list re-fetch on reconnect (upsert into Drift by primary key, diff-and-tombstone anything missing from the server response for that group) + best-effort 409 handling on push, exactly as the scope doc already anticipates.
- This still works with the Drift + hand-rolled-outbox stack recommended above — it does not require PowerSync/Brick/ObjectBox Sync, and it does not require the `crdt` package. The stack choice in this document is backend-readiness-agnostic; only the sync *engine's* fetch strategy changes.

**If at-rest encryption of the local Drift database becomes a hard requirement** (e.g., for the Expenses module's financial data under a compliance ask):
- Use drift's `SQLite3MultipleCiphers` integration (current drift docs recommend this over the older `sqlcipher_flutter_libs` path, which is the `+eol` package above). This is additive to the same Drift database, not a different local-DB choice.
- Until that requirement is explicit, rely on the platform-level protections already in place for app-private storage (Android app-sandboxed storage, iOS Data Protection) — auth tokens already get the stronger `flutter_secure_storage` treatment separately, and that does not change with this milestone.

**If a specific feature module's offline query needs are richer than "filter by a few indexed columns"** (e.g., cross-entity joins, full-text search across items):
- Promote that entity's `payloadJson` fields to real typed Drift columns incrementally, feature by feature, rather than up front for all 29 modules. This keeps the initial persistence-foundation phase small (per the milestone's own phased rollout: pilot on `items`, then extend).

## Version Compatibility

| Package A | Compatible With | Notes |
|-----------|------------------|-------|
| `drift@2.34.2` | `sqlite3@^3.4.0` (drift core), `sqlite3@^3.0.0` (via `drift_flutter@0.3.1`) | Both resolve fine against the current `sqlite3@3.5.0`; no manual pin needed. |
| `drift_flutter@0.3.1` | `drift@^2.30.0` | Current drift (2.34.2) satisfies this; no upgrade coupling risk today. |
| `drift_dev@2.34.5` | Existing `build_runner@^2.4.13`, `freezed@^2.5.7`, `json_serializable@^6.8.0`, `riverpod_generator@^2.6.3` | All are independent `build_runner` builders; no known conflicts. Run one `build_runner build`/`watch` for all of them, as today. |
| `uuid@4.6.0` | Dart 3.11.3 (this project's SDK) | No constraint issues; `uuid@4.x` is a from-scratch rewrite of `3.x` but keeps a compatible top-level API for `v1()/v4()/v5()`; `v7()` is new in the 4.x line. |
| `dio_smart_retry@7.0.1` | `dio@^5.7.0` (this project's version) | `dio_smart_retry` wraps `Dio`'s `Interceptor` API directly; compatible with the installed Dio major version. |

## Sources

- pub.dev API (`https://pub.dev/api/packages/<name>` and `/score`) — direct version/score/like/download verification for: `drift` (2.34.2, published 2026-07-14, 160/160 points, flutter-favorite, 2,436 likes), `drift_flutter` (0.3.1), `drift_dev` (2.34.5), `uuid` (4.6.0, 160/160, ~10M dl/30d), `dio_smart_retry` (7.0.1, 145/160), `crdt` (5.1.3, 150/160, cachapa.net), `objectbox`/`objectbox_flutter_libs`/`objectbox_sync_flutter_libs`/`objectbox_generator` (5.3.2), `isar_community` (3.3.2), `hive_ce` (2.19.3), `powersync` (2.3.2), `powersync_attachments_helper` (0.7.0), `brick_offline_first_with_rest` (4.0.1, 130/160, 10 likes), `brick_offline_first_with_supabase` (2.1.0), `brick_sqlite` (4.1.0+1), `brick_offline_first` (4.0.2), `sqlite3` (3.5.0), `sqlite3_flutter_libs` (0.6.0+eol), `sqlcipher_flutter_libs` (0.7.0+eol), `sembast` (3.8.9+1), `flutter_data` (2.0.0), `connectivity_plus` (7.3.1 latest; 7.1.1 installed), `workmanager` (0.9.0+3). — HIGH confidence (primary registry data).
- WebSearch — general findings cross-checked against pub.dev registry data above: Isar official stall / community-fork guidance (`isar/isar` GitHub, Flutter Gems, luci-studio.com 2026 Flutter local-DB landscape survey); ObjectBox Sync pricing model (objectbox.io/sync-pricing); PowerSync self-hosted requirements — `wal_level=logical`, replication role, `powersync` publication (docs.powersync.com/usage/installation/database-setup/other-self-hosted), Open Edition vs Enterprise Self-Hosted tiers (powersync.com); Brick's local-first-via-Drift/SQLite architecture and REST-vs-Supabase adapter split (supabase.com/blog/offline-first-flutter-apps, GetDutchie/brick GitHub); drift's automatic SQLite bundling since 2.32+ and the `sqlcipher_flutter_libs`→`SQLite3MultipleCiphers` migration note (drift.simonbinder.eu/platforms/encryption, GitHub simolus3/drift#3702). — MEDIUM confidence (web search synthesis, cross-checked against registry facts where possible; no Context7/MCP docs tool was available in this environment, so provider tier defaults to `websearch`/LOW-MEDIUM per the classify-confidence seam rather than HIGH).
- This repository — `pubspec.yaml` (current dependency versions/absence of any local-DB package), `.planning/PROJECT.md` (milestone scope, out-of-scope backend-change constraint, prior architecture decisions re: hand-crafted Dio repos), `~/.claude/plans/i-want-you-to-harmonic-mountain.md` (codebase exploration findings: repo pattern, WebSocket backoff, workmanager wiring, no client IDs/outbox today). — HIGH confidence (primary project sources).

---
*Stack research for: Offline mode + bidirectional sync (hoomi_app v8.0 milestone)*
*Researched: 2026-07-24*
