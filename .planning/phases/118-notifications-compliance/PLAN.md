# Phase 118 — Notifications + Notifiers + Webhook + Reporting + MCP + Actions Compliance

**Branch:** `gsd/phase-118-notifications-compliance`
**Tags covered:** Notifications, Notifiers, Webhook, Reporting, MCP, Actions
**Goal:** Achieve 100% compliance for these 6 tags — fix 4 missing notification ops, fix Actions path drift (6 endpoints using wrong paths), add MCP config data + UI, and add notification-channels settings.

## Audit Summary

30 API operations across 6 tags. Current coverage: ~53% (16/30).

| Tag | Total ops | Implemented | Gaps |
|---|---|---|---|
| Notifications | 14 | 10 | 4 (log/export, log/retry, notification-channels GET/PUT) |
| Notifiers | 5 | 5 | 0 — COMPLETE |
| Reporting | 2 | 2 | 0 — COMPLETE |
| MCP | 2 | 0 | 2 (config GET/PUT) |
| Actions | 6 | 6 (drift) | 0 functional / 6 path-drift |
| Webhook | 1 | N/A | SKIP — Stripe server-side only |

## Gaps

| ID | Category | Severity | Description |
|----|----------|----------|-------------|
| GAP-118-01 | Path constants | LOW | No `NotificationsApiPaths` / `ActionsApiPaths` / `McpApiPaths` classes |
| GAP-118-02 | Actions path drift | MEDIUM | 6 action calls use `/v1/utils/{slug}` not `/v1/actions/{slug}`; slugs also differ |
| GAP-118-03 | Actions: wipe path | MEDIUM | `wipeInventory` uses `DELETE /api/v1/items`; swagger says `POST /v1/actions/wipe-inventory` |
| GAP-118-04 | Notification log export | LOW | No `GET /v1/notifications/log/export` method (CSV download) |
| GAP-118-05 | Notification log retry | LOW | No `POST /v1/notifications/log/retry` method or UI button |
| GAP-118-06 | Notification channels | MEDIUM | No `GET/PUT /v1/users/self/notification-channels` (push/email/quiet hours) |
| GAP-118-07 | MCP config | MEDIUM | No `GET/PUT /v1/mcp/config` — system-level MCP configuration |
| GAP-118-08 | Webhook | SKIP | `POST /v1/webhooks/stripe` — server-side Stripe callback, no client action needed |

## Plans

| Plan | Name | Wave |
|------|------|------|
| 118-00 | Path constants + data layer (models, repo methods, actions path fix) | 1 |
| 118-01 | UI additions + compliance tests + commit | 2 (after 118-00) |

## Success Criteria

1. `lib/core/api/notifications_api_paths.dart` exists with constants for all 14 notification paths.
2. `lib/core/api/actions_api_paths.dart` exists with constants for all 6 action paths (`/v1/actions/*`).
3. `lib/core/api/mcp_api_paths.dart` exists with 2 MCP paths.
4. `McpConfig` and `NotificationChannelSettings*` Freezed models exist and codegen passes.
5. `NotificationsRepository` has `exportLog()`, `retryFailedNotifications()`, `fetchChannelSettings()`, `updateChannelSettings()`.
6. `SettingsRepository` has `getMcpConfig()` and `updateMcpConfig()`.
7. `SettingsRepository.runUtility()` uses `/api/v1/actions/{slug}` with correct slugs; `wipeInventory()` uses `POST /api/v1/actions/wipe-inventory`.
8. `NotificationLogScreen` has Export CSV and Retry Failed buttons wired to the new methods.
9. `NotificationChannelSettingsScreen` exists with push/email/quiet-hours controls; reachable from account settings.
10. `McpConfigScreen` exists with enable/access-level/admin-ops controls; reachable from admin settings.
11. Compliance test asserts all 30 ops covered by path constants (26 implemented + 4 intentional skips: 1 webhook + 3 notifiers/reporting already in their own repos).
12. `flutter analyze --no-fatal-infos` 0 errors; all pre-existing tests pass.
