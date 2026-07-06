# Phase 92: Backup + Labels + Events - Context

**Gathered:** 2026-07-05
**Status:** Ready for planning
**Mode:** Auto-generated (autonomous --auto, smart discuss accepted agent's discretion)

<domain>
## Phase Boundary

Add three features to the Printing module: (1) backup export + import UI with size cap and merge-strategy semantics surfaced, (2) per-spool barcode label generation via the labelmaker, (3) WS event subscription for `printing.spool.low` and `printing.spool.empty` to surface as notifications.

## Scope Boundary

**In scope (this phase):**

Backup:
- Repository: `exportBackup()` returns `BackupExportResponse`; `importBackup(payload)` returns `BackupImportResult`
- Screen: `printing_backup_screen.dart` with two sections — "Export" and "Import"
- Export action: trigger `GET /backup/export` → save/share via system file picker (desktop) or share sheet (mobile)
- Import action: file picker → validate ≤ 25 MiB before upload (divergence #11) → `POST /backup/import` → display "Imported N" as informational (divergence #10), note that duplicates silently skipped (divergence #12)
- New ARB keys

Labels:
- Action on spool detail: "Spool label" menu item
- On tap: fetch `/labelmaker/spool/{id}` PNG bytes, show preview sheet with "Save" and "Print" actions
- Print action: send to default printer via `?print=true` (per spec)
- Save action: write bytes to system file picker
- Use `PrintingApiPaths.spoolLabel(id)` (already exists)

Events:
- WS push handler relays `printing.spool.low` and `printing.spool.empty` to the existing `EventBus` → `NotificationService` path
- On receipt: build a localized notification "Spool X is low (Y% remaining)" or "Spool X is empty"
- Wire into existing WS subscription (no new transport)

**Out of scope:**
- Bulk label print (PDF assembly) — not in spec
- Per-event filtering rules — durable events fire per threshold; no rich UX yet

</domain>

<decisions>
## Implementation Decisions

### Backup export
- Use `file_picker` or `share_plus` for save/share.
- On desktop: system save dialog with default filename `printing-export-YYYY-MM-DD.json`.
- On mobile: native share sheet.
- File extension: `.json`.
- Success snackbar: "Backup exported to <path>" (path shortened for snackbar).

### Backup import
- File picker restricted to `.json`.
- Read file → check size ≤ 25 MiB client-side (divergence #11) → show preview of top-level entity counts.
- Confirm dialog: "Import this backup? Existing items with the same UUID will be skipped silently."
- On confirm: POST → display result.
- Result display: "Imported N items" + "Skipped M" (if any) + first 3 errors (if any).
- Divergence #10: imported count is informational, not authoritative — phrase as "Approximately N items merged" not "N items imported".

### Labels
- "Spool label" menu item in spool detail's overflow menu.
- Sheet shows PNG preview (use `Image.memory(bytes)`).
- "Save" → file picker default name `spool-<id>-label.png`.
- "Print" → POST `?print=true`, snackbar "Sent to default printer".

### Events
- Locate existing WS push handler in the app. Likely in `lib/core/realtime/` or similar.
- Add subscription to `printing.spool.*` topics (wildcard) or specifically the two topics.
- On receipt: parse payload → call existing notification service with localized title/body.
- Localized strings: "Low spool" / "Empty spool" + dynamic body with spool name + percent/empty state.
- Notification deep-link: tap → navigate to spool detail.

### Routing
- `/printing/backup` — backup screen
- (labels + events have no routes — surface via existing entry points)

</decisions>

## Existing Code Insights

### Reusable Assets
- `PrintingApiPaths.spoolLabel(id)` exists (Phase 87).
- `PrintingApiPaths.backupExport` + `backupImport` added in Phase 88.
- `BackupExportResponse` + `BackupImportResult` freezed models exist (Phase 88).
- `printing_spool_detail_screen.dart` — overflow menu gains "Spool label" entry.
- Existing WS push handler — extend with new topic subscriptions.
- Existing `NotificationService` — use for surfacing events.
- `EventBus` — use for in-app pub/sub.
- `share_plus` and `file_picker` likely already in `pubspec.yaml` (check before adding deps).

### Established Patterns
- AsyncNotifier for the backup screen.
- File pickers via `file_picker` package.
- Share via `share_plus` package.
- PNG display via `Image.memory`.
- Notification service injection via Riverpod.
- AppLocalizations for all strings.

### Integration Points
- Spool detail screen's overflow menu.
- WS push handler — find the right hook point.
- Notification service — already supports custom payloads.
- Routes in `app_router.dart`.

</code_context>

<specifics>
## Specific Ideas

- For events, register the subscription in app startup (after auth) so it's persistent.
- For backup import, show a preview BEFORE confirm so user knows what they're about to merge.
- For labels, on mobile the print action might not work — show snackbar with message if backend returns error.

</specifics>

<deferred>
## Deferred Ideas

- Bulk label print (PDF assembly) — not in spec.
- Per-event filtering UX — durable events fire per threshold; can add filtering later.

</deferred>