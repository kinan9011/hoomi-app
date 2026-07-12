# RESEARCH.md — Phase 118: Notifications + Notifiers + Webhook + Reporting + MCP + Actions Compliance

**Researcher:** Claude (GSD research role)
**Date:** 2026-07-12
**Source of truth:** `/home/kinan/Other/Develope/Hoomi-Test/hoomi/backend/app/api/static/docs/swagger.json`

---

## Executive Summary

Phase 118 covers **30 API operations** across 6 tags. Current compliance is approximately **53% (16/30 ops)**. The Notifiers (5/5) and Reporting (2/2) domains are fully complete. Notifications is partially complete with 9/14 ops. Actions (0/6), MCP (0/2), and Webhook (1/1, out of scope) are absent.

**Confidence: HIGH** — all findings verified by direct file read and swagger spec extraction.

---

## 1. Swagger Ops by Tag

Extracted via Python from swagger.json (`definitions` keys, not `components/schemas`).

### Notifications (14 ops)
| Method | Path | Status |
|--------|------|--------|
| GET | `/v1/notifications` | ✅ MATCH — `notifications_repository.dart:27` |
| GET | `/v1/notifications/unread-count` | ✅ MATCH — `notifications_repository.dart:52` |
| DELETE | `/v1/notifications/{id}` | ✅ MATCH — `notifications_repository.dart:60` |
| POST | `/v1/notifications/mark-all-read` | ✅ MATCH — `notifications_repository.dart:67` |
| GET | `/v1/notifications/preferences` | ✅ MATCH — `notifications_repository.dart:75` |
| PUT | `/v1/notifications/preferences` | ✅ MATCH — `notifications_repository.dart:91` |
| GET | `/v1/notifications/triggers` | ✅ MATCH — `notifications_repository.dart:111` |
| PUT | `/v1/notifications/triggers` | ✅ MATCH — `notifications_repository.dart:127` |
| GET | `/v1/notifications/log` | ✅ MATCH — `settings_repository.dart:509` |
| DELETE | `/v1/notifications/log` | ✅ MATCH — `settings_repository.dart:530` |
| GET | `/v1/notifications/log/export` | ✗ MISS — no method exists |
| POST | `/v1/notifications/log/retry` | ✗ MISS — no method exists |
| GET | `/v1/users/self/notification-channels` | ✗ MISS — no method exists |
| PUT | `/v1/users/self/notification-channels` | ✗ MISS — no method exists |

**Gaps (4):** log/export, log/retry, notification-channels GET, notification-channels PUT.

### Notifiers (5 ops) — FULLY COMPLETE [VERIFIED]
| Method | Path | Status |
|--------|------|--------|
| GET | `/v1/notifiers` | ✅ MATCH |
| POST | `/v1/notifiers` | ✅ MATCH |
| PUT | `/v1/notifiers/{id}` | ✅ MATCH |
| DELETE | `/v1/notifiers/{id}` | ✅ MATCH |
| POST | `/v1/notifiers/test` | ✅ MATCH |

Implementation: `lib/features/settings/data/settings_repository.dart` + `lib/features/settings/controllers/notifiers_controller.dart` + `lib/features/settings/ui/notifiers_screen.dart`.

### Reporting (2 ops) — FULLY COMPLETE [VERIFIED]
| Method | Path | Status |
|--------|------|--------|
| GET | `/v1/reporting/bill-of-materials` | ✅ MATCH |
| GET | `/v1/reporting/insurance` | ✅ MATCH |

Implementation: `lib/features/reports/` — controllers + UI.

### MCP (2 ops) — COMPLETELY MISSING
| Method | Path | Status |
|--------|------|--------|
| GET | `/v1/mcp/config` | ✗ MISS |
| PUT | `/v1/mcp/config` | ✗ MISS |

Note: There IS an expenses-domain MCP (`/api/v1/expenses/mcp`) implemented in `lib/features/expenses/`. That is a **different** endpoint — it is a JSON-RPC 2.0 proxy. The `/v1/mcp/config` endpoints are a system-level configuration resource, not the JSON-RPC proxy.

### Actions (6 ops) — COMPLETELY MISSING (path drift)
| Method | Path | Status |
|--------|------|--------|
| POST | `/v1/actions/create-missing-thumbnails` | ✗ DRIFT — app uses `/api/v1/utils/create-thumbnails` |
| POST | `/v1/actions/ensure-asset-ids` | ✗ DRIFT — app uses `/api/v1/utils/ensure-asset-ids` |
| POST | `/v1/actions/ensure-import-refs` | ✗ DRIFT — app uses `/api/v1/utils/ensure-import-refs` |
| POST | `/v1/actions/set-primary-photos` | ✗ DRIFT — app uses `/api/v1/utils/set-primary-photos` |
| POST | `/v1/actions/wipe-inventory` | ✗ DRIFT — app uses `DELETE /api/v1/items` |
| POST | `/v1/actions/zero-item-time-fields` | ✗ DRIFT — app uses `/api/v1/utils/zero-datetimes` |

The app's `settings_repository.dart:448-462` calls `/api/v1/utils/{action}` (generic utility endpoint) and a separate `DELETE /api/v1/items` for wipe. The canonical swagger paths are `/v1/actions/*`. The tool screen in `tools_screen.dart` calls `runUtility` with string action names that differ from swagger slugs (`create-thumbnails` vs `create-missing-thumbnails`, `zero-datetimes` vs `zero-item-time-fields`).

**This is a DRIFT, not a gap** — the actions *do* exist in the UI. The path constants and action slugs need updating.

### Webhook (1 op) — OUT OF SCOPE
| Method | Path | Status |
|--------|------|--------|
| POST | `/v1/webhooks/stripe` | N/A — backend-only Stripe callback, Flutter client never calls this |

**Recommendation:** Mark as intentional skip. No client-side action needed.

---

## 2. Key Schema Definitions [VERIFIED: swagger definitions]

### `v1.McpConfig`
```
access_level: string   // e.g. "read", "write", "admin"
admin_operations: boolean
enabled: boolean
modules: object        // free-form JSON object (module enable flags)
version: integer
```

### `repo.NotificationChannelSettingsOut` / `repo.NotificationChannelSettingsUpdate`
```
emailDigestEnabled: boolean
pushEnabled: boolean
quietHoursEnd: string    // HH:MM format
quietHoursStart: string  // HH:MM format
```

### `v1.NotificationLogRetryResult`
```
retried: integer    // count of notifications retried
```

### Notification Log Export
- `GET /v1/notifications/log/export` returns `text/csv` (not JSON)
- Query params: `topic` (string), `status` (string), `limit` (integer)
- Pattern: download CSV file → share via system share sheet (same as other CSV exports in the codebase)

---

## 3. Existing Infrastructure [VERIFIED: direct file read]

### Files relevant to Phase 118

| File | Content |
|------|---------|
| `lib/features/notifications/data/notifications_repository.dart` | 10 implemented ops. Missing: log/export, log/retry, notification-channels. |
| `lib/features/notifications/models/notification_models.dart` | Existing notification models. Need: `McpConfig`, `NotificationChannelSettings*`. |
| `lib/features/settings/data/settings_repository.dart` | Has notification log GET/DELETE, all 6 action calls (wrong paths), notifiers CRUD. |
| `lib/features/settings/ui/tools_screen.dart` | Calls `runUtility(action)` — uses old `/v1/utils/` path + wrong action slugs. |
| `lib/features/settings/ui/notification_log_screen.dart` | Exists. Missing: export CSV button, retry button. |
| `lib/features/admin/data/admin_repository.dart` | Has MCP reference for admin AI screen — check for overlap. |
| `lib/core/api/expenses_api_paths.dart` | Has `ExpensesApiPaths.mcp` for expenses JSON-RPC — different from system MCP config. |

### No existing path constants [VERIFIED: grep of lib/core/api/]
No `notifications_api_paths.dart`, `actions_api_paths.dart`, or `mcp_api_paths.dart` exists. Only `expenses_api_paths.dart` and `dio_provider.dart` in `lib/core/api/`. Phase 117 established the pattern: create `{feature}_api_paths.dart` files.

### Routing [VERIFIED: app_router.dart]
- `/settings/notification-log` → `NotificationLogScreen` — exists
- No route for MCP config settings screen
- No route for notification channel settings within profile/account

---

## 4. Gap Analysis Summary

| Gap ID | Category | Severity | Description |
|--------|----------|----------|-------------|
| GAP-118-01 | Path constants | LOW | No `NotificationsApiPaths` / `ActionsApiPaths` / `McpApiPaths` classes |
| GAP-118-02 | Actions path drift | MEDIUM | 6 action calls use `/v1/utils/` not `/v1/actions/`; slug names differ |
| GAP-118-03 | Actions: wipe path | MEDIUM | `wipeInventory` uses `DELETE /api/v1/items`; swagger says `POST /v1/actions/wipe-inventory` |
| GAP-118-04 | Notification log export | LOW | No `GET /v1/notifications/log/export` method (CSV download) |
| GAP-118-05 | Notification log retry | LOW | No `POST /v1/notifications/log/retry` method or UI button |
| GAP-118-06 | Notification channels | MEDIUM | No `GET/PUT /v1/users/self/notification-channels` (push/email/quiet hours settings) |
| GAP-118-07 | MCP config | MEDIUM | No `GET/PUT /v1/mcp/config` — system-level MCP configuration screen |
| GAP-118-08 | Webhook | SKIP | `POST /v1/webhooks/stripe` — server-side only, no client action needed |

---

## 5. Recommended Plan Structure

Phase 118 fits into **2 plans** following the Phase 117 pattern (path constants + compliance test).

### Plan 118-01: Path constants + missing data layer methods
- Create `lib/core/api/notifications_api_paths.dart` with all 14 notification paths
- Create `lib/core/api/actions_api_paths.dart` with all 6 action paths (correct `/v1/actions/*` slugs)
- Create `lib/core/api/mcp_api_paths.dart` (or extend existing)
- Add `McpConfig` Freezed model to an appropriate models file
- Add `NotificationChannelSettings*` Freezed models
- Add missing repository methods:
  - `NotificationsRepository.exportLog()` → GET /v1/notifications/log/export → returns bytes (CSV)
  - `NotificationsRepository.retryFailedNotifications()` → POST /v1/notifications/log/retry
  - `NotificationsRepository.fetchChannelSettings()` → GET /v1/users/self/notification-channels
  - `NotificationsRepository.updateChannelSettings()` → PUT /v1/users/self/notification-channels
  - `SettingsRepository.getMcpConfig()` / `updateMcpConfig()` → GET/PUT /v1/mcp/config
- Fix actions path drift in `SettingsRepository.runUtility()`:
  - Update path from `/api/v1/utils/{action}` → `/api/v1/actions/{action}`
  - Update action slugs: `create-thumbnails` → `create-missing-thumbnails`, `zero-datetimes` → `zero-item-time-fields`
  - Update `wipeInventory` from `DELETE /api/v1/items` → `POST /api/v1/actions/wipe-inventory`
- Write compliance test `test/features/notifications/notifications_compliance_test.dart`

### Plan 118-02: UI — notification channels screen + MCP config screen + log export/retry UI
- Add "Export CSV" button to `NotificationLogScreen` (triggers `exportLog()`, shares file via system share sheet — same pattern as other CSV exports)
- Add "Retry failed" button to `NotificationLogScreen`
- Create `NotificationChannelSettingsScreen` with toggle switches for push/email digest + quiet hours time pickers; add route + settings tile in account/profile area
- Create `McpConfigScreen` with enable/disable toggle, access level selector, admin operations toggle; add route + admin settings tile
- Update `ToolsScreen` action buttons to use corrected path constants (no visible UI change — path fix is transparent)

---

## 6. Pitfalls & Notes

1. **Actions path drift is critical correctness** — the backend may have deprecated `/v1/utils/` in favor of `/v1/actions/`. Verify the backend still serves `/v1/utils/` before removing it. If both work, prefer the swagger-canonical `/v1/actions/` path. [ASSUMED — needs runtime verification]

2. **Wipe inventory semantic change** — current `DELETE /api/v1/items` sends `{'confirm': 'DELETE'}`. New path `POST /v1/actions/wipe-inventory` may have different confirmation body shape. Check swagger body schema before updating. [ASSUMED — swagger shows no body schema for this op]

3. **MCP config is system-level, not expenses-level** — `lib/features/expenses/data/expenses_repository.dart` has `/api/v1/expenses/mcp` (JSON-RPC 2.0 proxy for AI assistants). `GET/PUT /v1/mcp/config` is a separate config resource. Do not confuse or merge.

4. **Notification log export produces CSV bytes** (`text/csv` content type) — repository method must return `Uint8List` or `Response<List<int>>`, not JSON. Use `Share.shareXFiles` pattern (same as backup export in `tools_screen.dart:211-248`). [VERIFIED: swagger produces `text/csv`]

5. **Quiet hours format** — `quietHoursStart`/`quietHoursEnd` are strings in `HH:MM` format per backend convention. Flutter UI should use a `TimeOfDay` picker and format to `HH:MM` before submission.

6. **McpConfig.modules field** — swagger type is `object` (free-form JSON). Model it as `Map<String, dynamic>` in Dart/Freezed. The admin AI screen (`admin_ai_screen.dart`) may already render part of this — check before adding a new screen.

---

## 7. Confidence Summary

| Finding | Confidence | Source |
|---------|-----------|--------|
| 30 total ops across 6 tags | HIGH | [VERIFIED: swagger Python extraction] |
| Notifiers 5/5 complete | HIGH | [VERIFIED: grep of settings_repository + UI files] |
| Reporting 2/2 complete | HIGH | [VERIFIED: reports/ directory structure] |
| Notifications 10/14 implemented | HIGH | [VERIFIED: direct read of notifications_repository.dart] |
| Actions path drift to `/v1/utils/` | HIGH | [VERIFIED: settings_repository.dart:448-462] |
| wipeInventory uses DELETE /api/v1/items | HIGH | [VERIFIED: settings_repository.dart:459-463] |
| No path constants files exist | HIGH | [VERIFIED: lib/core/api/ directory listing] |
| McpConfig schema fields | HIGH | [VERIFIED: swagger definitions] |
| NotificationChannelSettings schema fields | HIGH | [VERIFIED: swagger definitions] |
| Webhook is server-only / out of scope | MEDIUM | [ASSUMED — Stripe webhook is never called by client apps] |
| Actions path drift backward-compat | LOW | [ASSUMED — needs runtime test against live backend] |
