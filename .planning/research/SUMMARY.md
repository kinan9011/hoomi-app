# Project Research Summary

**Project:** hoomi_app — v8.0 Offline Mode + Bidirectional Sync
**Domain:** Retrofitting offline-first persistence + sync onto a mature, multi-tenant Flutter home-inventory app (29 feature modules, 27 hand-crafted Dio repos, Riverpod/Freezed, Go REST backend)
**Researched:** 2026-07-24
**Confidence:** HIGH

## Executive Summary

hoomi_app is adding offline mode and bidirectional sync to an already-shipped, feature-complete Flutter app. Every mature offline-first product studied (Notion, Linear, Todoist-class apps, PowerSync/Replicache reference architectures) converges on the same build order regardless of domain: local-first **reads** ship before local-first **writes**; writes get a persistent **outbox** before they get a **sync engine**; conflict resolution starts crude (last-write-wins + a visible marker) and only grows into field-level/additive merge for the specific fields that actually need it; and not every module goes offline — billing, admin, and heavy server-computed aggregates are consistently excluded or degraded to read-only-cached. hoomi's stated "all 29 modules, full read+write+sync" scope is broader than any case study attempts in one pass; the correct reading is to segment modules into tiers (Tier 1 core inventory -> Tier 2 scheduled/derived -> Tier 3 read-mostly) and pilot the entire stack end-to-end on one module (`items`) before rolling out to the rest.

The recommended technical approach is **Drift (SQLite)** as the local persistent store, added via `drift`/`drift_flutter`/`drift_dev` alongside the existing `build_runner` codegen pipeline, with `uuid` (v7) for client-side entity IDs. Rather than a `BaseRepository`/mixin retrofit across all 27 existing Dio repos (a 27-file blast-radius change with no incremental checkpoint), the architecture uses a **decorator pattern**: one new per-feature `Cached{Feature}Repository` class per rolled-out module, composed via Riverpod, leaving the existing plain repos completely untouched. Local data is stored in a single feature-agnostic JSON-blob table (`CachedEntities`) rather than per-feature typed tables, avoiding a `core -> features` circular-import violation of the codebase's existing layering rule. The sync engine, outbox, and background sync reuse existing primitives already proven in this codebase — the WebSocket reconnect backoff formula, `connectivity_plus` stream, and Workmanager's isolate-safe bare-dependency pattern — rather than inventing parallel machinery.

The dominant risk is **not** the general "how does offline sync work" problem — it's this specific app's multi-tenant group-scoping and its 27-repo retrofit blast radius. Two pitfalls are outright critical and easy to miss: (1) the existing `GroupHeaderInterceptor` reads the *live* active-group state per-request, so an outbox that replays a queued mutation after the user switched groups will silently write to the wrong tenant unless group_id is snapshotted at enqueue time; and (2) local caches must be group-scoped from the first schema migration, or a group switch will show stale/cross-tenant data — a regression versus today's online-only behavior. A second risk cluster is data-loss-class: client IDs must be namespaced and reconciled before anything (QR/print/deep-link) durably exports them; idempotency keys are a hard, currently-unresolved backend dependency that gates the outbox/sync-engine phases; and schema migrations touching a non-empty outbox must never be treated as low-stakes, since outbox rows are the user's only copy of unsynced data. The mitigation for all of this is procedural as much as technical: build every layer (persistence -> cache reads -> client IDs/outbox -> sync engine -> conflict resolution) against the single `items` module first, with the specific integration tests named in the pitfalls research, before extending the pattern to any other repo.

## Key Findings

### Recommended Stack

Core additions: `drift` (^2.34.2) + `drift_flutter` (^0.3.1) + `drift_dev` (^2.34.5, dev dep) as the local relational store — chosen over Isar (stalled), ObjectBox (requires abandoning the Freezed/JSON model shape + paid sync server), PowerSync (requires new backend infra, explicitly out of scope), and Brick (niche, single-maintainer, imposes a third codegen tool). `uuid` (^4.6.0, use `.v7()` for time-ordered client IDs) for offline-created entity IDs. `dio_smart_retry` (^7.0.1) as a thin last-mile HTTP retry wrapped around outbox replay calls specifically (not the whole app) — it is not a substitute for the outbox's own durable persistence.

**Core technologies:**
- `drift` + `drift_flutter` — durable local SQLite store; slots into the existing `build_runner` pipeline alongside freezed/riverpod_generator with no new build tool
- `uuid` (v7) — time-ordered client-side IDs for offline creates; keeps index locality sane and gives natural creation-order sort
- `dio_smart_retry` — transient HTTP retry wrapper for outbox replay calls only, before falling back to the slower reconnect-triggered resync
- Deferred/not-v8.0: `crdt` package — only if per-field concurrent-edit merging becomes a proven need; disproportionate to this app's 1-3-users-per-household concurrency profile

### Expected Features

Every offline-first product researched segments modules by data criticality and concurrency risk rather than treating all modules equivalently.

**Must have (table stakes):**
- Instant offline read of previously-viewed lists/details (read-through cache)
- Offline create/edit/delete with a visible per-entity pending-sync indicator (not silent)
- Automatic sync on reconnect, no manual action required
- Clear, non-generic connectivity/sync state (offline-viewing-cache vs. offline-with-pending-changes vs. syncing vs. sync-error) — extends existing `network_banner.dart`
- No silent data loss or duplication on reconnect (requires idempotency keys + client IDs — a backend dependency)
- Never spin forever / never look broken offline (audit each screen's "await server, then render" pattern)

**Should have (differentiators):**
- Offline-first local search/filter/sort across cached data — nearly free once Drift exists, a genuine edge over server-dependent competitors
- Resumable, deferred, non-blocking attachment sync — separate pipeline from the JSON mutation outbox
- Additive-merge conflict resolution for physical counters (filament weight, meter readings) rather than generic last-write-wins
- Background pre-sync via WorkManager (cache warm before app is even opened) — reuses existing 24h notification-sync infrastructure
- Manual "force full resync" + sync diagnostics view — valuable for hoomi's self-hosted, semi-technical audience

**Defer / exclude (v2+ or never):**
- `payments`/`subscription_tracker` offline support — IAP/Stripe are inherently network operations; offline-queuing risks entitlement fraud. **Flag back to the user as a scope amendment.**
- `admin` panel offline support — mutates other tenants' data; offline-queuing creates authority-conflict/audit-trail security issues, not just UX ones. **Flag back to the user.**
- `reports`/live dashboard aggregate recomputation client-side — cache last-fetched result read-only with a staleness timestamp; block regeneration behind connectivity
- `profile`/`settings`/`preferences` offline writes — low value, fold in mechanically once the base pattern is mature
- Full CRDT/OT merge machinery — speculative complexity with no evidenced user need at this app's concurrency profile

### Architecture Approach

Decorator-based retrofit: existing 27 Dio repos stay completely untouched; a new per-feature `Cached{Feature}Repository` composes the existing repo + a generic Drift DAO, exposed through the same provider signature the controller already reads. All new offline infrastructure lives under `lib/core/offline/` (generic, feature-agnostic — never imports a feature's `@freezed` model, storing every entity as a JSON blob keyed by `(entityType, entityId)` plus a few generic indexed columns) to preserve the existing "core never imports features" layering rule. The sync engine and outbox reuse existing primitives rather than duplicating them: the WebSocket reconnect backoff formula is extracted into a shared utility; the sync trigger subscribes to the same `connectivity_plus` stream the network banner already uses; background sync follows the exact bare-dependency (no Riverpod `ref`) isolate pattern already proven for the 24h notification task. Optimistic local writes fan out to dependent controllers via a new `LocalMutationEvent` bus — a second instance of the `EventBus<T>` pattern the codebase already uses for WebSocket events — added *additively* alongside the existing direct-call fan-out, not replacing it until proven.

**Major components:**
1. `lib/core/offline/database/app_database.dart` — single Drift DB: generic `CachedEntities`, `OutboxEntries`, `SyncCursors`, `IdMappings` tables
2. `lib/core/offline/read_through.dart` + per-feature `{feature}_offline_repository.dart` — read-through cache decorator, one per rolled-out module
3. `lib/core/offline/outbox/` — persistent ordered mutation queue with idempotency keys, group-id and session-id snapshotted at enqueue time
4. `lib/core/offline/sync/sync_engine.dart` — push outbox -> pull deltas -> reconcile, reusing WS backoff formula and connectivity stream
5. `lib/core/events/local_mutation_bus.dart` — new EventBus implementation for optimistic cross-controller fan-out

### Critical Pitfalls

1. **Outbox replays with the live/current group ID, not the group active when queued** — snapshot `group_id` on every outbox row at enqueue time; sync engine must set `X-Group-Id` explicitly per replay, bypassing the interceptor's live read.
2. **Local cache not partitioned by group** — every local table needs a `group_id` column and every read/write query must filter by the active group; without this, a group switch shows stale cross-tenant data (a regression vs. today).
3. **Client-generated IDs collide with server ID space or leak into durable artifacts (QR/labels/deep links) before reconciliation** — use a namespaced ID scheme (`local:<uuid>`), maintain an ID-mapping table, and block export/print/share for any entity still pending sync.
4. **Idempotency is assumed, not engineered** — retries after a lost response (not just a hard failure) create duplicate server-side records unless a stable idempotency key is attached at enqueue time and the backend can dedupe against it; this is an unresolved backend dependency that gates the sync-engine phase.
5. **Naive last-write-wins silently discards concurrent edits and mishandles delete-vs-edit** — the data-model decision (field-level dirty tracking vs. whole-record) must be made in the persistence-foundation phase, not deferred; delete-vs-edit must be a distinct, explicitly tested conflict type, never silently resolved.

## Implications for Roadmap

Based on combined research, the roadmap should sequence work as a single-module pilot proven end-to-end before any multi-module rollout — this is the strongest, most consistent signal across all four research files.

### Phase 1: Persistence Foundation + Backend-Dependency Audit
**Rationale:** Everything downstream depends on the schema being right the first time; retrofitting group-scoping or field-level conflict tracking after the fact is expensive. The backend-dependency audit (idempotency keys, client-ID support, delta cursors, tombstones, version/etag) is a hard gate for phases 3-5 and should run in parallel from day one.
**Delivers:** Drift schema (`CachedEntities`, `OutboxEntries`, `SyncCursors`, `IdMappings`) with `group_id` on every table from the first migration; non-destructive migration strategy + test harness (including non-empty-outbox fixtures); explicit decision on field-level vs. whole-record conflict data model; definitive backend audit answer (or confirmed full-refetch-degradation fallback).
**Addresses:** Local persistence layer, table-stakes "instant offline read" foundation.
**Avoids:** Pitfall 2 (cache not partitioned by group), Pitfall 6's data-model half (decide up front), Pitfall 10 (migration discipline for the outbox table).

### Phase 2: Cache-Aware Reads, Piloted on `items`
**Rationale:** Read-through cache is self-contained and low-risk; it validates the JSON-blob + generic-indexed-column schema against the richest query surface in the app (`items`' filters) before any other repo depends on the same design.
**Delivers:** `OfflineReadThrough<T>` generic helper + `CachedItemsRepository` decorator; `itemsControllerProvider` wired to it for reads; WS-event-to-cache-patch contract defined (not yet migrated for all 31 call sites).
**Uses:** Decorator pattern (Pattern 1), feature-agnostic JSON-blob table (Pattern 2).
**Implements:** `lib/core/offline/read_through.dart`, first `{feature}_offline_repository.dart`.

### Phase 3: Client IDs + Outbox + Optimistic Apply, still `items`-only
**Rationale:** Offline creates need a stable identity before the server assigns one; the outbox schema decisions here (group_id snapshot, session-id stamp, idempotency key, dual-lane JSON/binary split) are foundational and expensive to retrofit later.
**Delivers:** Namespaced client ID scheme + `IdMappings` table; `OutboxEntries` writes with group_id/session-id/idempotency-key columns; optimistic Drift upsert in `item_form_controller.save()`; `local_mutation_bus` publish added *alongside* (not replacing) the existing direct fan-out.
**Addresses:** "Offline create/edit/delete with visible pending-sync indicator" (table stakes).
**Avoids:** Pitfall 1 (group-id snapshot), Pitfall 3 (ID namespacing), Pitfall 4 (session stamping), Pitfall 5 (idempotency key generation), Pitfall 7 (dual-lane schema for future attachment sync).

### Phase 4: Sync Engine, still `items`-only
**Rationale:** Sync engine correctness (serial flush, backoff, token-refresh handling) must be proven on one module before the retrofit pattern is trusted to repeat 26 more times.
**Delivers:** Push/pull/backoff sync engine reusing the extracted WS backoff formula; connectivity-triggered + Workmanager-triggered background sync (bare-dependency isolate pattern); serial (not concurrent) outbox flush to sidestep the 401-refresh race.
**Uses:** Extracted `backoff.dart` shared with `websocket_service.dart`; `connectivity_plus` stream; Workmanager isolate pattern.
**Avoids:** Pitfall 4 (401-refresh race under concurrent flush — mitigated by serial flush design + session-identity check on outbox rows).

### Phase 5: Conflict Resolution, still `items`-only
**Rationale:** Extending the existing 409-conflict-id snackbar (already present in `item_form_controller.dart`) is lower-risk than building conflict UI from scratch, and this is the last piece needed before the pilot module can be considered a complete reference implementation.
**Delivers:** Default LWW + visible conflict marker; explicit delete-vs-edit conflict handling (distinct from edit-vs-edit); per-entity sync-status UI extending `network_banner.dart`.
**Addresses:** "No silent data loss" (table stakes), conflict-resolution differentiator groundwork.
**Avoids:** Pitfall 6 (naive whole-record LWW discarding non-overlapping concurrent edits; delete-vs-edit mishandling).

**Gate before Phase 6:** Pilot module (`items`) must pass all integration tests named across Pitfalls 1, 2, 4, 6, 9, 10 before any other repo is retrofitted. This is an explicit checkpoint, not a soft recommendation.

### Phase 6: Roll Out to Core + Household-Ops Tier, Decide Online-Only List
**Rationale:** Per-feature retrofit cost should now be small and roughly constant (one new decorator file + provider swap) because schema, outbox semantics, backoff, conflict UI, and event-bus pattern were all proven against `items`. Opening deliverable is the explicit online-only-modules decision, not code.
**Delivers:** Cached-repository rollout to `locations`, `tags`, `food`, `supplies`, `shopping`, `expenses` (Tier 1); read-only cached snapshots for `dashboard`/`reports` (cheap, no outbox dependency); explicit `payments`/`subscription_tracker`/`admin` exclusion decision recorded in the roadmap.
**Addresses:** Feature dependency graph's Tier 1 extension; anti-feature avoidance (big-bang 29-module rollout).
**Avoids:** Pitfall 8 (big-bang retrofit before pattern is proven), Pitfall 9 (per-module WS-invalidate-to-cache-patch migration checklist).

### Phase 7: Roll Out to Scheduled/Derived + Physical-Counter Tiers
**Rationale:** These modules reference Tier 1 entities (maintenance->items, recipes->food) and need additive-merge conflict logic designed *before* rollout for `utilities`/`printing`'s physical-counter primitives — not discovered as a bug afterward.
**Delivers:** `maintenance`, `calendar`, `recipes`, `templates` write+sync; additive-merge (sum-deltas, not overwrite) conflict logic specifically for `printing`'s `/use`/`/measure` and `utilities` meter readings; offline-first local search/filter/sort (differentiator, cheap once Drift exists).
**Uses:** Conflict-resolution patterns from Phase 5, extended with domain-specific additive-merge logic.

### Phase 8: Offline UX Polish + Attachment Sync
**Rationale:** Sequence last, once enough features are wired that the affordance is meaningful; attachments and QR/label export compound the ID-reconciliation and dual-lane-queue risks and should be a late-wave rollout candidate.
**Delivers:** Manual force-resync + sync diagnostics view; attachment/photo resumable upload pipeline (separate lane, content-hash dedupe, Wi-Fi-preferred); gate QR/label/print/deep-link export behind server-reconciliation status.
**Avoids:** Pitfall 3 (premature export of temp IDs), Pitfall 7 (attachments starving JSON mutations).

### Phase Ordering Rationale

- Reads before writes, writes-outbox before sync-engine, sync-engine before conflict-resolution — this ordering is the single most consistent finding across all four research files and directly mirrors both the milestone's own scope-doc seed and every case study studied.
- Single-module (`items`) pilot through all layers before any multi-module rollout — explicitly named as the risk-reduction move in both ARCHITECTURE.md (decorator pattern's incremental-checkpoint advantage) and PITFALLS.md (Pitfall 8).
- Group-scoping (Pitfalls 1, 2) must be designed into the schema from Phase 1, not treated as a rollout-phase afterthought — retrofitting it later would require re-migrating every table.
- The backend-dependency audit is a parallel workstream starting in Phase 1, not a blocking serial phase, but its answer gates how Phases 3-5 are planned in detail (client-side work can proceed on the assumption of eventual backend support, with a full-refetch-degradation fallback if the answer is "no").
- Explicit online-only module decisions (`payments`, `subscription_tracker`, `admin`) should be surfaced back to the user as a scope amendment before Phase 6 begins, not silently applied.

### Research Flags

Phases likely needing deeper research during planning:
- **Phase 1 (Persistence Foundation):** Drift schema/migration strategy design and the field-level-vs-whole-record conflict data-model decision are both foundational, hard-to-reverse choices — warrants a research-phase pass on Drift `MigrationStrategy` patterns specifically for tables holding unsynced user data.
- **Phase 3 (Client IDs + Outbox):** Idempotency-key backend dependency is unresolved; this phase's detailed design depends on the backend audit's answer and may need a follow-up research pass once that answer lands.
- **Phase 4 (Sync Engine):** 401-refresh race under batch replay needs verification against `AuthInterceptor`'s actual concurrency behavior — recommend a spike/research pass before finalizing serial-flush design.
- **Phase 7 (Physical-Counter Tiers):** Additive-merge conflict design for `printing`/`utilities` is domain-specific and not covered by any off-the-shelf sync SDK — needs dedicated design research, not just implementation.

Phases with standard patterns (skip research-phase):
- **Phase 2 (Cache-Aware Reads):** Read-through cache pattern is well-documented (Drift + decorator composition); architecture research already provides a concrete code example.
- **Phase 5 (Conflict Resolution, LWW baseline):** Extending an existing 409-conflict snackbar to a general LWW-with-visible-marker pattern is a well-established, low-ambiguity pattern.
- **Phase 6 (Core Tier Rollout):** Mechanical repetition of the proven Phase 2-5 pattern across additional repos; no new architectural decisions expected.

## Confidence Assessment

| Area | Confidence | Notes |
|------|------------|-------|
| Stack | HIGH | Package identity/versions verified directly against the pub.dev registry API; architectural fit reasoned from this repo's actual code and PROJECT.md |
| Features | HIGH (architecture patterns) / MEDIUM (hoomi-specific complexity estimates) | Cross-checked against Notion/Linear/PowerSync engineering write-ups; per-module complexity/tier assignments are inferred from PROJECT.md + scope doc rather than a fresh code audit of all 29 modules |
| Architecture | HIGH | All claims grounded in direct source-file reads with file:line citations; Drift/offline-pattern claims cross-checked against current web sources |
| Pitfalls | HIGH (app-specific) / MEDIUM (general offline-sync wisdom) | App-specific pitfalls verified directly against source (interceptors, controllers, WS service); general engineering wisdom cross-checked across multiple independent sources |

**Overall confidence:** HIGH

### Gaps to Address

- **Backend idempotency-key/client-ID/delta-cursor/tombstone support is unresolved** — the audit is explicitly flagged as a parallel gating workstream in Phase 1; the roadmap should not finalize Phase 3-5 detailed design until this returns a definitive answer (even if that answer is "not supported, degrade to full-refetch").
- **Concurrent-refresh behavior of `AuthInterceptor` under batch outbox replay is unverified** — flagged as needing explicit test coverage in Phase 4, not assumed correct by inspection alone.
- **Per-module complexity/tier assignments (Tier 1/2/3) are inferred, not exhaustively audited** — FEATURES.md notes this is MEDIUM confidence; a fresh per-module complexity pass may be worth doing during Phase 6/7 planning rather than trusting the tier table blindly.
- **Whether WS payloads can ever be enriched with full entity bodies (vs. ID-only today) is an open backend question** that affects whether true direct-patch (vs. invalidate+refetch-from-cache) becomes viable later — explicitly deferred, not resolved, in this research.

## Sources

### Primary (HIGH confidence)
- pub.dev API — direct version/score/download verification for `drift`, `drift_flutter`, `drift_dev`, `uuid`, `dio_smart_retry`, and all alternatives considered (Isar, ObjectBox, PowerSync, Brick, Hive CE, etc.)
- Direct codebase reads — `lib/core/api/interceptors/{group_header,auth}_interceptor.dart`, `lib/core/websocket/websocket_service.dart`, `lib/features/items/data/{items_repository,items_controller,item_form_controller}.dart`, `lib/features/items/ui/item_form_screen.dart`, `lib/core/api/dio_provider.dart`, `lib/core/network/connectivity_service.dart`, `lib/core/events/event_bus.dart`, `lib/background/background_tasks.dart`, `pubspec.yaml`, `.planning/PROJECT.md`
- Milestone scope doc (`~/.claude/plans/i-want-you-to-harmonic-mountain.md`) — ground truth for module names, current architecture, backend-dependency flags

### Secondary (MEDIUM confidence)
- [How we made Notion available offline](https://www.notion.com/blog/how-we-made-notion-available-offline) — CRDT migration, conflict resolution challenges
- [PowerSync: Bringing Offline-First To Supabase, The Right Way](https://powersync.com/blog/bringing-offline-first-to-supabase) — sync engine architecture, conflict resolution philosophy
- [The Hidden Problems of Offline-First Sync: Idempotency, Retry Storms, and Dead Letters](https://dev.to/salazarismo/the-hidden-problems-of-offline-first-sync-idempotency-retry-storms-and-dead-letters-1no8)
- [Building Offline-First Flutter Apps with Drift — The Complete 2026 Guide](https://flutterstudio.dev/blog/offline-first-flutter-drift.html)
- [Preventing Cross-Tenant Data Leakage in Multi-Tenant SaaS Systems](https://agnitestudio.com/blog/preventing-cross-tenant-leakage/)
- [Migrate to Drift / Drift FAQ — official Drift docs](https://drift.simonbinder.eu/)

### Tertiary (LOW confidence)
- General offline-sync blog synthesis (Linear interview-guide summaries, community forum posts on SQLite mobile sync) — used for pattern corroboration only, not as sole basis for any recommendation

---
*Research completed: 2026-07-24*
*Ready for roadmap: yes*
