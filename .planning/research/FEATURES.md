# Feature Research: Offline Mode + Bidirectional Sync

**Domain:** Offline-first mobile CRUD app (home inventory / asset management), mapped onto hoomi_app's 29 feature modules
**Researched:** 2026-07-24
**Confidence:** HIGH (architecture patterns cross-checked against PowerSync, Linear, Notion offline engineering write-ups; MEDIUM on hoomi-specific complexity estimates, which are inferred from PROJECT.md + scope doc rather than a fresh code audit)

> Note: this replaces the v1.0-era FEATURES.md (MVP feature set), which is superseded — this milestone (v8.0) adds offline mode + sync on top of that already-shipped feature set. See `.planning/PROJECT.md` for the full shipped feature list.

## How Offline-First Products Actually Scope This

Every mature offline-first product studied (Linear, Notion, Todoist/Things-class task apps, PowerSync/Replicache reference architectures) converges on the same sequencing, regardless of domain:

1. **Local-first reads ship before local-first writes.** Read-through cache (instant load from local DB, background refresh) is a self-contained, low-risk phase that immediately fixes "app is unusable offline." Writes come after, because writes need an outbox + reconciliation story that reads don't.
2. **Writes get an outbox before they get a sync engine.** Optimistic local apply + persistent queue is built and tested against a *single* device first; multi-device reconciliation (pull + conflict merge) is a separate, harder phase layered on top.
3. **Conflict resolution starts crude (last-write-wins + visible marker) and only grows into real merge/CRDT machinery if the domain has genuine concurrent-edit pressure.** Linear and Notion invested in CRDTs because their core object is a *collaboratively edited document/issue* — that pressure does not exist for a single-household inventory list edited by 1-3 people who are rarely editing the exact same item at the exact same second.
4. **Not every module goes offline.** Every case study explicitly carves out a "server-authoritative, online-only" tier: billing/payments, admin/moderation actions, and heavy server-computed aggregates (analytics, search-at-scale) are consistently excluded or degraded to "read cached snapshot, refresh requires connectivity" rather than fully offline-capable.
5. **Binary/attachment sync is always a separate pipeline from the mutation queue** — different retry semantics, different payload size, different urgency (a photo upload failing should never block a text-field edit from syncing).

hoomi_app's committed scope (all 29 modules, full read+write+sync) is broader than any single case study attempts in one pass. The realistic reading of the case studies is not "don't do all 29" as a hard rule, but "don't do all 29 *the same way in the same phase*" — segment modules by data criticality and concurrency risk, and explicitly downgrade a handful to read-only-offline or online-only rather than pretending they're equivalent to `items`.

## Module Clusters (mapped to `lib/features/*`)

| Cluster | Modules | Offline Verdict | Complexity | Why |
|---------|---------|------------------|------------|-----|
| **Core inventory (Tier 1 — full offline CRUD)** | `items`, `locations`, `tags` | Full offline read+write+sync | LOW–MEDIUM | Simple entity graphs, already the reference implementation named in the scope doc (`items_repository.dart` is the exemplar), lowest relationship fan-out. This is the pilot cluster every phase should validate against first. |
| **Household operations (Tier 1 — full offline CRUD)** | `food`, `supplies`, `shopping`, `expenses` | Full offline read+write+sync | MEDIUM | Same CRUD shape as Tier 1 but with more cross-entity relationships (expenses ↔ budgets ↔ recurring rules ↔ debts; food ↔ recipes ↔ shopping-list generation). Expenses' exchange-rate refresh is the one online-only sub-feature inside an otherwise-offline module — cache the last-known rate, mark it stale rather than silently reusing it forever. |
| **Scheduled/derived (Tier 2 — offline CRUD, careful conflict design)** | `maintenance`, `calendar`, `recipes`, `templates` | Full offline read+write+sync, but design conflict handling deliberately | MEDIUM | These reference Tier-1 entities (maintenance→items, recipes→food ingredients, calendar reminders→maintenance/expenses). Getting Tier 1 sync right first is a hard prerequisite — do not parallelize these before Tier 1 is proven. Calendar recurrence expansion done locally must match server rules exactly or events will double-fire. |
| **Physical-counter/device-linked (Tier 2 — partial, sequencing-sensitive)** | `utilities`, `printing` | Offline logging yes; server-computed derived state no | MEDIUM–HIGH | `utilities`: meter *readings* can be queued and created offline; the *cost engine* and HomeAssistant ingestion are inherently server-side aggregation — cache last-computed result read-only, badge as stale. `printing`: filament *inventory* (spool CRUD, locations) is Tier-1-shaped and fine offline; the atomic `/use` + `/measure` weight-decrement primitives and the SpoolmanDB external catalog import are **not** — concurrent offline decrements against a shared physical spool are a genuine multi-writer conflict risk (two devices decrementing the same filament weight offline both "win" and double-deduct). Recommend: queue `/use` mutations but require the *reconciliation* step to run additive-merge (sum deltas), not last-write-wins overwrite, specifically for this primitive. External catalog browse/import stays online-only (already network-dependent by design). |
| **Read-mostly / reference (Tier 3 — offline read of cache, no offline write need)** | `search`, `dashboard`, `notifications` | Offline read of last-cached result; writes N/A or deferred | LOW–MEDIUM | `search`: once Tier 1/2 data is in Drift, local full-text/filter search against the cache is nearly free — genuinely a *differentiator*, not just table stakes, if delivered well (see below). `dashboard`: show last-fetched aggregate stats with a visible "as of [time]" marker; do not attempt to recompute dashboard aggregates client-side. `notifications`: in-app/local notification *delivery* already works offline (flutter_local_notifications); server-driven push (FCM) inherently requires connectivity — no new work needed here beyond making sure locally-queued reminders still fire. |
| **Account/session (Tier 3 — light CRUD, low priority)** | `profile`, `settings`, `preferences` | Low-value, low-complexity — nice-to-have, not urgent | LOW | Single-record-per-user entities. Cheap to make offline-editable but genuinely low user value (rarely edited while offline). Defer to a late phase or fold into the Tier 1/2 rollout mechanically once the base repo pattern exists — don't spend dedicated design effort here. |
| **Explicitly EXCLUDE from offline scope** | `payments`, `subscription_tracker`, `admin` | Online-only, by design, permanently | N/A (excluded) | See "Recommendation: Modules to Exclude" below — this is the flag to raise back to the user against the stated "all 29 modules" scope. |
| **Effectively already handled / not this milestone's problem** | `auth`, `onboarding` | Auth must stay online for login/2FA (session persistence + biometric unlock are already local per existing architecture); onboarding already ships local-first draft persistence with post-login flush (see PROJECT.md Key Decisions) | N/A | No new offline work required. Auth's *session* is already offline-durable; the *login act* is inherently a network operation everywhere (Notion, Linear, Todoist all require connectivity to authenticate). |
| **`reports` module** | `reports` | Read-only cached snapshot; regeneration is online-only | MEDIUM (mostly a *scoping* decision, not build complexity) | Insurance/BOM/label-sheet reports assume server-side aggregation across the full dataset (some of which may not be locally cached, e.g. cross-household rollups). Cache the last-generated report file/result; block "regenerate" behind connectivity with a clear message rather than faking a partial offline regeneration. |
| **`scanner` module** | `scanner` | Split: capture works offline, external lookup does not | MEDIUM | Barcode/QR *capture* and "scan to find in local cache" work fully offline (camera + local DB lookup, no network). "Scan to add via external product database" inherently requires connectivity — queue the scan for lookup-when-online rather than silently failing or fabricating a match. |

## Table Stakes (Must Feel "Real" Offline)

| Feature | Why Expected | Complexity | Notes (hoomi-specific) |
|---------|--------------|------------|------------------------|
| Instant offline read of previously-viewed lists/details | Every offline-first app (Notion, Linear, Todoist, generic PowerSync apps) leads with this — it's the minimum bar for "not broken in airplane mode" | LOW–MEDIUM | Applies to Tier 1/2 clusters. Read-through cache via the planned cache-aware `BaseRepository` mixin; retrofits 27 existing repos per scope doc. |
| Offline create/edit/delete with a visible pending-sync indicator per entity | Users need to *trust* that an offline edit was captured, not silently dropped — this is the #1 offline-mode trust signal across all case studies | MEDIUM | Needs client-side IDs (uuid) + outbox, both currently absent per scope doc. Per-entity status chip (synced/pending/conflict/error) extending `network_banner.dart`. |
| Automatic sync on reconnect, no user action required | Manual "sync now" as the *only* path is a common early-product shortcut that frustrates users; auto-sync-on-reconnect is expected | MEDIUM | Reuse `connectivityService` stream + WebSocket exponential-backoff pattern (`_scheduleReconnect`) already in codebase — same reconnect-detection code path, new payload (outbox flush + delta pull) instead of just WS resubscribe. |
| Clear, non-generic connectivity state (offline-viewing-cache vs. offline-with-pending-changes vs. syncing vs. sync-error) | A single red "no internet" banner (today's state) is not sufficient once writes exist — users need to know *whether their edits are safe* | LOW–MEDIUM | Direct extension of existing `network_banner.dart`; this is explicitly called out as milestone scope ("extended network_banner"). |
| No silent data loss or duplication on reconnect | The single most damaging offline-sync bug class; erodes trust permanently if hit once | MEDIUM–HIGH | Requires idempotency keys + client IDs — flagged in scope doc as a **backend dependency**, not purely client-side. This is a blocking dependency, not a nice-to-have. |
| Never spin forever / never look broken when offline | Loading spinners that wait on a dead network make an app feel "not offline-first" even if data eventually loads | LOW | Read-cache-first pattern handles this automatically once Tier 1 is live; must audit each screen's loading-state logic, since today's pattern is "await server, then render." |

## Differentiators (Where Hoomi Can Stand Out)

| Feature | Value Proposition | Complexity | Notes |
|---------|--------------------|------------|-------|
| Offline-first local search/filter/sort across cached data | Most home-inventory competitors (and hoomi today) push search/filter/sort to the server; once data lives in Drift (SQL), rich local querying is nearly free and works fully offline — a genuine edge over server-dependent inventory apps | LOW–MEDIUM (once Drift is in place) | Directly enabled by the Tier-1 persistence layer decision; do this as a near-immediate follow-on to Tier-1 reads, not a separate late-stage project. |
| Resumable, deferred, non-blocking attachment sync (item photos, receipt images) | Naive attachment sync is a well-known anti-feature (see below); doing it *well* — background, resumable, Wi-Fi-preferred, never blocking the mutation outbox — is differentiated | MEDIUM–HIGH | Separate upload queue from the JSON mutation outbox; reference by attachment ID from the entity record, not inline bytes in the outbox. |
| Additive-merge conflict resolution for physical counters (filament weight, meter readings, expense running balances) | Beyond generic last-write-wins: recognizing that some fields are *deltas* (use 20g of filament) rather than *replacements* (set name to "X") and merging them by summing rather than overwriting is a meaningfully better UX for a physical-inventory app than most task/note apps ever need | MEDIUM–HIGH | Specifically relevant to `printing`'s `/use`/`/measure` primitives and `utilities` meter readings — flagged in the module table above. This is exactly the kind of domain-specific conflict logic that generic sync SDKs (PowerSync/Replicache) leave to the app to implement. |
| Background pre-sync via WorkManager (data is fresh before the user even opens the app) | Most naive offline implementations only sync on reconnect-while-open; scheduling periodic background delta pulls means the cache is warm even after the app was closed overnight | LOW–MEDIUM | `workmanager` is already wired for the 24h notification sync — extending it for periodic delta-sync reuses existing background-task infrastructure, doesn't require new platform plumbing. |
| Manual "force full resync" + a lightweight sync diagnostics view | Power users and self-hosted admins (hoomi supports self-host) want to see what's pending, force-retry failed items, and confirm the last successful sync — this is rare among consumer-grade offline apps and valuable for hoomi's semi-technical self-host audience | LOW–MEDIUM | Natural pairing with the per-entity sync-status UI already planned; expose as a settings-screen sub-page. |

## Anti-Features (Explicitly Do Not Build These, or Only in a Constrained Form)

| Feature/Mistake | Why It Seems Reasonable | Why It's Actually Problematic | Alternative |
|------------------|--------------------------|-------------------------------|-------------|
| Making `payments`/`subscription_tracker` (IAP/Stripe) work offline | "All 29 modules" scope says everything should be offline | App Store/Play Billing and Stripe checkout are inherently network operations at the platform-SDK level; there is no supported "queue a purchase intent offline" pattern in `in_app_purchase`, and doing so risks entitlement fraud (granting premium features before payment is confirmed server-side) | Exclude entirely. Payments screens simply require connectivity to function, same as today — no offline mode needed or wanted here. |
| Making `admin` panel actions offline-capable | Same "all 29 modules" framing | Admin actions mutate *other users'* data across tenant boundaries (role changes, subscription overrides, tenant management). Queuing these client-side creates a window where an admin's device shows stale authority state, and conflicting admin actions from two devices/sessions are a security and audit-trail problem, not just a UX one | Exclude entirely. Admin screens require connectivity; this is standard practice — no case study researched (Notion, Linear, Todoist) makes admin/moderation actions offline-capable. |
| Recomputing `reports`/live analytics aggregates client-side to make them "fully offline" | Feels consistent with the rest of the offline strategy | Duplicates server-side aggregation logic on-device (drift risk between client and server calculations over time), and some reports aggregate across data the device may not have fully cached (cross-household or historical ranges) | Cache the last-fetched report result read-only with a visible "generated as of [time]" stamp; block regeneration behind connectivity with a clear, non-broken message. |
| Syncing binary attachments (photos, receipts, label PDFs) through the same outbox/queue as JSON entity mutations | Simpler to build one queue instead of two | Large payloads block/slow the text-mutation queue, consume mobile data unexpectedly, and don't idempotency-key cleanly (partial uploads, retries duplicating storage) | Separate binary upload pipeline: chunked/resumable, optionally Wi-Fi-gated, referenced by stable ID from the JSON entity — never inline bytes in the mutation queue. |
| Building full CRDT/operational-transform merge machinery on day one | Linear and Notion both use CRDTs, so it looks like "the right way" | Linear/Notion's pressure comes from *real-time collaborative document editing* by multiple simultaneous users on the same object — hoomi's inventory entities are edited by 1-3 household members, rarely at the same literal second on the same field. CRDT investment here is speculative complexity with no evidenced user need | Start with last-write-wins + version/etag detection + a visible conflict marker when detected; only invest in richer per-field merge for the specific physical-counter fields called out above (filament weight, meter readings) where additive-merge is cheap and clearly correct. |
| Auto-resolving every conflict silently (client-wins or server-wins) with no user visibility | Fastest to implement, avoids building conflict UI | Silent auto-resolution is the #1 trust-destroying failure mode in every offline-sync case study reviewed — a user who loses an edit with zero indication stops trusting the app's offline mode entirely | Even simple LWW must surface a toast/badge ("this item was updated elsewhere and your local change was applied on top" / "your change conflicted and was discarded — tap to review") — visibility is cheap, silence is expensive. |
| Rolling out full offline read+write+sync to all 29 modules simultaneously in one phase | Matches the literal "all 29 features" scope statement | "Boil the ocean" — the case studies uniformly sequence by data criticality/relationship complexity (Tier 1 → Tier 2 → Tier 3), and hoomi's own scope doc phase seed already implies this (phase 2 pilots `items` then "core" cluster before "roll out... to all 29 features") | Sequence by the Tier 1/2/3 breakdown above; treat Tier 3 read-mostly modules and the explicit exclusions as later/never rather than parallel Day 1 work. |
| Building the outbox/idempotency layer without confirming backend support first | Client-side work can start immediately, feels like progress | Scope doc already flags this: idempotency keys, client-ID support, delta cursors, and tombstones are **backend dependencies with unknown readiness**. Building a client outbox against a backend that can't dedupe replays or can't accept client IDs will manufacture duplicate/orphaned server records the first time a retry happens | The backend-dependency audit (already scoped as an early gating phase) must complete, or at least return a definitive "not supported" answer with the full-refetch-degradation fallback confirmed, before the outbox/sync-engine phases start building against assumed backend behavior. |
| Treating scanner's "add new item via external barcode database" as something that should silently succeed offline | Scanner already "works" from a UI perspective without connectivity checks today | There is no local mirror of an external product database (e.g. UPC lookup services) — faking a match or silently failing looks like a bug, not graceful degradation | Detect connectivity before attempting external lookup; if offline, queue the scanned code and either notify "will look this up when back online" or fall back immediately to manual entry — never present a fabricated or stale match as authoritative. |

## Feature Dependencies

```
[Local persistence layer: Drift schema + migrations]
    └──requires-before-anything──> [Client-side IDs (uuid)]
                                       └──requires-before──> [Outbox / mutation queue]
                                                                 └──requires-before──> [Sync engine: push outbox → pull deltas]
                                                                                           └──requires-before──> [Conflict resolution UI]

[Cache-aware BaseRepository / offline-first mixin]
    └──built-on──> [Local persistence layer]
    └──piloted-on──> items (Tier 1)
    └──then-extends-to──> locations, tags, food, supplies, shopping, expenses (Tier 1)
                              └──then-extends-to──> maintenance, calendar, recipes, templates (Tier 2 — depends on Tier 1 entities existing locally first, e.g. maintenance references items)
                                                        └──then-extends-to──> utilities, printing (Tier 2 — needs additive-merge conflict logic BEFORE rollout, not after)

[Offline-first local search] ──enhances──> [Local persistence layer] (near-free once Drift exists; do soon after Tier 1 reads, not deferred to "polish")

[dashboard, reports] ──degrades-to──> [read-only cached snapshot with staleness timestamp] (does NOT require the full outbox/sync-engine chain — only needs read-cache, not write-sync)

[payments, subscription_tracker, admin] ──excluded-from──> [entire offline chain] (no dependency relationship — these stay on today's online-only server-wait pattern)

[Backend-dependency audit: idempotency keys, client-ID support, delta cursors, tombstones, version/etag] ──gates──> [Outbox / mutation queue] and [Sync engine]
    (if backend cannot add these, outbox/sync-engine phases must be replanned around full-refetch-pull + best-effort 409 handling — this is a hard branch point, not a soft risk)
```

### Dependency Notes

- **Client IDs must exist before the outbox does anything useful:** offline creates need a stable local identity before the server assigns one; without this, an offline-created item has no key to reference in the UI or in queued follow-up edits.
- **Tier 2 depends on Tier 1 being solid, not just shipped:** maintenance records reference items, recipes reference food ingredients, calendar reminders reference maintenance/expenses. If Tier 1 sync has any duplicate-ID or reconciliation bugs, those bugs propagate into every Tier 2 entity that foreign-keys against Tier 1 records.
- **`printing` and `utilities` conflict logic must be designed before rollout, not discovered after:** these are the only clusters where naive last-write-wins is actively wrong (double-decrementing a physical filament spool, or losing one of two offline meter readings) — additive-merge needs to be a deliberate design decision in the conflict-resolution phase, not an afterthought bug fix.
- **`dashboard`/`reports` don't need the full sync chain:** they only need the read-cache layer (Tier 1 building block #1) plus a staleness timestamp — do not gate these behind the outbox/sync-engine work, they can ship earlier and cheaper as read-only cached views.
- **Excluded modules (`payments`, `subscription_tracker`, `admin`) have no dependency relationship to any of this** — they should be explicitly marked "no change" in the roadmap so nobody accidentally scopes work against them.
- **The backend-dependency audit is a hard gate, not a parallel nice-to-have:** per the scope doc, this must resolve (even if the resolution is "backend can't add X, we degrade to full-refetch") before the outbox and sync-engine phases can be planned with confidence.

## MVP Definition (Phased, Building on the Scope Doc's Seed)

### Phase-1-equivalent: Prove the Pattern (Tier 1 pilot)

- [ ] Local persistence layer (Drift schema, migrations) — foundation for everything else
- [ ] Cache-aware read path piloted on `items` — instant offline read, background refresh
- [ ] Backend-dependency audit resolved (idempotency keys, client IDs, delta cursors, tombstones, version/etag) — gates everything past this point

### Add After Tier 1 Reads Are Proven (v1.x-equivalent)

- [ ] Extend cache-aware reads to the rest of Tier 1: `locations`, `tags`, `food`, `supplies`, `shopping`, `expenses`
- [ ] Client-side IDs (uuid) + outbox/mutation queue, piloted on `items` writes
- [ ] Sync engine (push outbox → pull deltas) for Tier 1 only
- [ ] Per-entity sync-status UI + extended `network_banner` (table stakes — ship alongside first writable offline module, not after all modules are done)
- [ ] Read-only cached snapshots for `dashboard` and `reports` (cheap, high perceived value, no outbox dependency)

### Add After Tier 1 Writes + Sync Are Solid (v1.x-equivalent, continued)

- [ ] Roll write+sync out to Tier 2: `maintenance`, `calendar`, `recipes`, `templates`
- [ ] Conflict resolution: default LWW + visible marker for Tier 1/2 generally
- [ ] Additive-merge conflict logic specifically for `printing`'s `/use`/`/measure` and `utilities` meter readings, before those two modules go fully offline-writable
- [ ] Offline-first local search/filter/sort (differentiator, cheap once Drift exists)

### Future Consideration / Explicitly Excluded (v2+ or never)

- [ ] `profile`, `settings`, `preferences` offline writes — low value, fold in mechanically once the base repo pattern is mature; not worth dedicated phase effort
- [ ] `scanner` external-lookup offline queueing — nice-to-have "queue for when online" UX; not core to the milestone's value
- [ ] Manual force-resync + sync diagnostics view — valuable differentiator, but sequence after core sync engine is trustworthy, not before
- [ ] **`payments`, `subscription_tracker`, `admin` — do not build offline support for these, ever, under this milestone's framing.** Flag this explicitly back to the user against the stated "all 29 modules" scope (see recommendation below).

## Feature Prioritization Matrix (by module cluster)

| Cluster | User Value | Implementation Cost | Priority |
|---------|------------|----------------------|----------|
| Core inventory (`items`, `locations`, `tags`) | HIGH | MEDIUM | P1 |
| Household ops (`food`, `supplies`, `shopping`, `expenses`) | HIGH | MEDIUM–HIGH | P1 |
| Scheduled/derived (`maintenance`, `calendar`, `recipes`, `templates`) | MEDIUM–HIGH | MEDIUM | P2 |
| Physical-counter (`utilities`, `printing`) | MEDIUM | HIGH (conflict design) | P2 |
| Read-cache-only (`dashboard`, `reports`) | MEDIUM–HIGH (cheap win) | LOW | P1 (cheap, do early despite being "Tier 3" in data-criticality terms) |
| Local search/filter | HIGH (differentiator) | LOW–MEDIUM | P2 |
| Account/session (`profile`, `settings`, `preferences`) | LOW | LOW | P3 |
| `scanner` offline-queue-lookup | LOW–MEDIUM | MEDIUM | P3 |
| `notifications` (local delivery) | Already works; verify only | LOW | P3 (verification, not build) |
| `payments`, `subscription_tracker`, `admin` | N/A — excluded | N/A | **Not scoped** |

**Priority key:** P1 = core milestone value, sequence first. P2 = meaningful value, depends on P1 patterns being proven. P3 = low value or verification-only, do opportunistically or defer.

## Recommendation: Modules to Exclude From Offline Scope

The user has confirmed "full read+write+sync, all 29 feature modules" as committed scope. Based on how every offline-first product researched actually scopes this (Notion, Linear, Todoist-class apps, PowerSync/Replicache reference architectures), **three modules should be explicitly excluded** rather than forced into the offline/sync architecture, and this should be flagged back during requirements-writing as a scope amendment, not silently applied:

1. **`payments` / `subscription_tracker`** — IAP and Stripe checkout are platform-level network operations with no supported offline-queue pattern; forcing this creates entitlement-fraud risk (granting features before payment confirms server-side). No case study researched attempts this.
2. **`admin`** — admin actions mutate other users'/tenants' data; offline-queuing these creates authority-conflict and audit-trail problems that are a security concern, not just a UX one.
3. **`reports` (regeneration only, not viewing)** — cache and show the last-generated report read-only with a staleness timestamp; do not attempt to recompute server-side aggregations on-device. This is a softer exclusion than the two above — viewing cached reports offline is fine and recommended; *regenerating* them is the excluded part.

Additionally, **`dashboard`'s live aggregate recompute** should follow the same read-only-cached-snapshot pattern as `reports`, though the module itself isn't fully excluded (most of a dashboard is just displaying Tier-1 cached data, which is fine offline).

If the user insists on literal "all 29 modules, no exceptions" after seeing this tradeoff, the fallback is to scope `payments`/`admin` as "gracefully disabled with a clear online-required message when offline" (which is what already happens today, just needs a friendlier message) rather than "queued and synced" — this satisfies "the module doesn't break offline" without the security/fraud risk of actually queuing these mutations.

## Sources

- [How we made Notion available offline](https://www.notion.com/blog/how-we-made-notion-available-offline) — CRDT migration for offline pages, reference-tracking and rich-text conflict resolution challenges (HIGH confidence, primary engineering source)
- [Linear Interview Guide — Offline-First Sync Engine](https://www.techinterview.org/companies/linear/) — local DB + optimistic writes + sync protocol + merge logic summary (MEDIUM confidence, secondary source describing Linear's public talks)
- [PowerSync: Bringing Offline-First To Supabase, The Right Way](https://powersync.com/blog/bringing-offline-first-to-supabase) — plug-and-play sync engine, developer-controlled conflict resolution philosophy (MEDIUM confidence, vendor blog but technically substantive)
- [Offline-First Done Right: Sync Patterns for Real-World Mobile Networks](https://developersvoice.com/blog/mobile/offline-first-sync-patterns/) — persistent sync queue, delta sync, LWW-vs-CRDT tradeoff framing (MEDIUM confidence)
- [Offline First Mobile Apps Pt 1: The Blueprint](https://jeremyrempel.medium.com/offline-first-applications-pt-1-the-blueprint-9f518aa374dd) — general local-first/sync-later architecture blueprint (MEDIUM confidence)
- hoomi_app internal: `.planning/PROJECT.md` and `/home/kinan/.claude/plans/i-want-you-to-harmonic-mountain.md` (scope doc) — ground truth for module names, current architecture, and backend-dependency flags (HIGH confidence, primary project source)

---
*Feature research for: offline mode + bidirectional sync in hoomi_app (29-module Flutter home-inventory app)*
*Researched: 2026-07-24*
