# v7.4 App-Wide Compliance — Audit Baseline

**Date:** 2026-07-12
**Scope:** Full Flutter `lib/` vs Hoomi backend API surface.
**Source of truth:** Static Swagger v2.0 spec at
`/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/swagger.json`
(reachable base `https://hoomi-backend.kinan.me/api`). Live binary not reachable from
`hoomi-backend.kinan.me`; repo spec used.

## 1. Backend surface (canonical)

- 176 paths, 233 operations, 282 schemas, 30 tags.
- Tag groups (ops):
  - `Items` 24 · `Admin` 23 · `Subscriptions` 23 · `Backups` 18
  - `Group` 15 · `Notifications` 14 · `User` 11 · `Subscription` 9
  - `2FA` 9 · `Branding` 7 · `Statistics` 7 · `Locations` 7
  - `Authentication` 7 · `Actions` 6 · `Item Templates` 6
  - `Lending` 5 · `Floor Plans` 5 · `Notifiers` 5 · `Tags` 5
  - `API Keys` 4 · `Items Attachments` 4 · `Sharing` 4
  - `Maintenance` 3 · `Base` 2 · `Item Maintenance` 2
  - `Public` 2 · `MCP` 2 · `Reporting` 2 · `Permissions` 1 · `Webhook` 1

## 2. Method

For every Swagger op, classify Flutter coverage as one of:

- **✓ MATCH** — endpoint + DTO implemented, controller wired.
- **✗ MISS** — backend has it, Flutter has none.
- **⚠ DRIFT** — Flutter has it but path/body/schema diverges (404 risk).
- **? INVENTED** — Flutter has it, backend has no equivalent (deletion candidate).
- **⊘ N/A** — auth-only / SSE / system signal not Flutter-bound.

Tool produces `audit-matrix.json` (group × op × status) plus a Markdown
roll-up with deep-links to Flutter files.

## 3. Cluster plan (gap-driven)

Cluster boundaries chosen so each phase ships a coherent feature surface,
not arbitrary tag-cuts.

| Phase | Cluster | Tags covered | Notes |
|---|---|---|---|
| 113 | Audit baseline (this phase) | — | Pull spec, walk `lib/`, emit matrix |
| 114 | Auth + 2FA + OIDC | Authentication, 2FA, Public | Login/logout/refresh/TOTP/OIDC provider flows |
| 115 | User + Group + Sharing + Permissions | User, Group, Sharing, Permissions | Membership, invites, roles, public shares |
| 116 | Items + Tags + Templates + Attachments | Items, Tags, Item Templates, Items Attachments, Item Maintenance | CRUD + extra-field-defs + barcode + maintenance entries |
| 117 | Locations + Floor Plans + Maintenance | Locations, Floor Plans, Maintenance | Tree, geo, floor plans, maintenance entries |
| 118 | Notifications + Notifiers + Webhook + Reporting + MCP + Actions | Notifications, Notifiers, Webhook, Reporting, MCP, Actions, Base | In-app + email notifiers, MCP JSON-RPC, webhooks, scheduled actions |
| 119 | Backups + Admin + Branding + API Keys + Subscriptions | Backups, Admin, Branding, API Keys, Subscriptions, Subscription, Statistics | Storage backups, admin panel members/keys, branding, billing stats |
| 120 | Statistics + remaining surfaces | Statistics, Expenses deferred (107–111 v7.4) | Wrap-up: existing expenses gaps, l10n, E2E ship gate |

## 4. Constraints

- No backend changes. Consume API as-is.
- All prior tests must remain green after each phase.
- `flutter analyze --no-fatal-infos` clean at every commit boundary.
- One atomic commit per plan; worktree per phase.
- TDD RED baseline mirrored from v7.2/v7.3/v7.4 pattern: stubs first, then impl.

## 5. Deliverables

- `audit-matrix.json` — path × method × status (machine-readable)
- `AUDIT-APP.md` — human-readable matrix with Flutter file refs
- `REQUIREMENTS-APP.md` — numbered gap requirements (GAP-NNN)
- Per-cluster `PLAN-NN.md` following the v7.4 template
- Final `SHIP-GATE.md` summarizing totals and known exclusions

## 6. Out of scope

- Frontend (Vue/Nuxt) parity — user deferred to a later cycle.
- Backend development — backend is read-only source.
- Repo restructuring (`lib/core/api/*`) — accept incremental additions;
  cluster phases may consolidate if a layer becomes unwieldy.
