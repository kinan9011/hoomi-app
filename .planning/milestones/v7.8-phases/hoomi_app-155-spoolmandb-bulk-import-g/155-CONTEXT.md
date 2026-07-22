# Phase 155 Context

## Domain
Extend Materials catalog from singular cached-row import to official sync, one-time public HTTPS JSON preview, persistent multi-select, and partial-success bulk import.

## Locked decisions
- 100-item limit is hard: disable import at zero, block above 100, show inline cap message.
- Selection lives in catalog provider/controller state, survives page changes and is cleared when leaving/resetting catalog; no local persistence.
- Client validates HTTPS, rejects credentials, localhost and obvious private IP literals; backend remains authority for DNS rebinding, redirects, and SSRF.
- Enabling `externalCatalogEnabled` uses explanatory confirmation with Enable/Cancel. Save setting first, then sync official catalog; skip sync when cached catalog is already populated.
- JSON preview is one-time. URL is never persisted. Preview state replaces table data and shows source indicator; Back to official catalog clears preview and reloads official cache.
- Extend existing `PrintingCatalogScreen`/controller list rows rather than rewrite or introduce a new table abstraction. Checkboxes and selection toolbar are layered onto current cards/list.
- Bulk result stays on catalog page and reports imported, skipped with reason, and errors with detail.
- Reuse Phase 154 `printingFilamentCreated` listener invalidation; no new WS topic.
- Error mapping follows existing `_guard`/`ApiErrorMapper`; UI uses existing inline error and snackbar conventions.

## Canonical refs
- `.planning/ROADMAP.md`
- `.planning/REQUIREMENTS.md`
- `lib/features/printing/models/printing_models.dart`
- `lib/features/printing/data/printing_repository.dart`
- `lib/features/printing/data/printing_catalog_controller.dart`
- `lib/features/printing/ui/printing_catalog_screen.dart`
- `lib/features/printing/data/printing_spool_event_listener.dart`
- `lib/core/api/printing_api_paths.dart`
- `../../../../Hoomi-Modules/printing/docs/flutter-handoff-v1.3.md` § Approved Design — External Catalog JSON + Bulk Import, lines 768–1162

## Deferred
- Persisting selected catalog rows across app restarts.
- Periodic custom-source refresh or arbitrary JSON field mapping.
