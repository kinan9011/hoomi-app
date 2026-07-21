---
phase: 154
plan: 01
status: complete
date: 2026-07-21
commit_count: 4
---

# Plan 154-01: WS Event Union + Listener Handler Map

## Outcome

- WsEvent union extended with **16 new durable WS topics** from backend v1.3 § DOC-02: `printingFilament{Created,Updated,Deleted}`, `printingManufacturer{...}`, `printingSpool{Created,Deleted,Batch}`, `printingPrinter{...}`, `printingSettingsUpdated`, `printingLabelPreset{...}`. All `durable: true` (server contract). Existing 3 spool variants (`printingSpoolLow`/`Empty`/`Updated`) untouched.
- `printing_spool_event_listener.dart` `_onEvent` map extended to dispatch all 19 topics. Each new CRUD topic invalidates the matching Riverpod list provider (controllers' auto-load factories cover the refetch).
- `printingSpoolBatch` handler aggregates: one list invalidation + one invalidation per detail-family id, regardless of `action` field.
- Regression coverage for `printing.spool.low` / `.empty` / `.updated` preserved (notification plugin + snackbar handler untouched).

## Test Results

- **Round-trip tests:** 21/21 pass (3 existing + 16 new + 2 extra PrinterCreated variants covering the optional `moonrakerUrl` field).
- **Listener tests:** 12/12 pass (10 invalidation topics + 1 spool-batch aggregate + 1 regression for `printingSpoolUpdated` when no snackbar handler is registered).
- **Analyzer:** clean for `lib/core/websocket/websocket_event.dart` and `lib/features/printing/data/printing_spool_event_listener.dart`.

## Commits

1. `docs(154): capture phase context and 4 execution plans`
2. `test(154-01): add WS event round-trip and listener invalidation tests`
3. `feat(154-01): extend WsEvent union with 16 new v1.3 topics`
4. `feat(154-01): wire all 16 new printing.* WS topics to provider invalidation`

## Deviations

- Listener test harness uses `_Tracking*` stub controllers that expose an incrementing `id` field on each construction. After `ref.invalidate(provider)`, Riverpod disposes the current notifier and the next `container.read(provider.notifier)` constructs a fresh stub with a new id — that's the assertion mechanism. Works for all list providers; for the spool-detail `family<>` provider we use `identical(beforeNotifier, afterNotifier) == false` to assert the family was re-instantiated.
- The listener's `FlutterLocalNotificationsPlugin` init raises `LateInitializationError` in test environment (no platform channels); this is caught by the existing `try/catch` in `_init()` and logged, but does NOT prevent event handlers from running. Test output includes these `[PrintingSpoolEventListener] init failed:` warnings — expected and harmless.

## Requirements Addressed

- EVT-01: 16 new variants in union ✓
- EVT-02: fromJson discriminator via `runtimeType` (freezed-generated) ✓
- EVT-03: existing low/empty/updated unchanged ✓
- EVT-04: handler map extended ✓
- EVT-05: spool.batch aggregate invalidation ✓
- EVT-06: existing notification byte-for-byte preserved ✓
- EVT-07: filament-null tolerance preserved (no new code touches this path) ✓
- EVT-10: round-trip tests (21/21) ✓
- EVT-11: invalidation tests (12/12) ✓
- EVT-12: regression tests for low/empty/updated ✓