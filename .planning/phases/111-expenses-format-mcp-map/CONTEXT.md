# Phase 111 — Format preferences + MCP + Map view

## Scope
Implement the last three module sub-features of the v7.4 expenses milestone:

- **MOD-14 / API-14 / UI-14** — Format preferences (`/settings/format`, GET + PUT)
- **API-15 / UI-15** — MCP JSON-RPC 2.0 endpoint info screen (`/mcp`)
- **API-16 / UI-16** — Server-side map tile proxy (`/map/tiles/{provider}/{z}/{x}/{y}`, binary PNG/JPEG) + map view widget that renders transaction geo-points fetched from `/transactions/map`

Reuses from earlier phases:
- **API-02 / UI-03** — `resetCategoryDefaults` + `reorderCategories` (already in `ExpensesRepository` and `ExpensesCategoryReorderScreen`, delivered Phase 110).
- `TransactionMapPoint` model (Phase 102) — used by map view marker list.

## Source-of-truth mirrors
Backend OpenAPI (`Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`):

- `FormatPreferences` — required: `dateFormat`, `timeFormat`, `numberFormat`, `firstDayOfWeek`, `calendarSystem`. Optional: `decimalPrecision`, `negativeFormat`, `fiscalYearStart`.
- `JsonRpcRequest` / `JsonRpcResponse` — JSON-RPC 2.0. Request: `jsonrpc: "2.0"`, `method`, optional `id` (string|int), optional `params`. Response: `jsonrpc: "2.0"`, `id`, optional `result`, optional `error`.
- `JsonRpcError` — `code: int`, `message: string`, optional `data`.
- `fetchMapTile(provider, z, x, y)` — returns binary PNG/JPEG bytes (Dio `ResponseType.bytes`).
- Map providers (enum from path param): `osm`, `maptiler`, `stamen`.

## Map UI choice
`flutter_map` is **not** in `pubspec.yaml` and per Phase 111 constraints we MUST NOT add heavy map deps. The map view is therefore implemented as a coordinate-list widget (`ExpensesTransactionsMapView`) that:
- lists `TransactionMapPoint` rows (lat / lng / tx id),
- exposes a "Open in external maps" link (lat,lng → https://www.openstreetmap.org/?mlat=...&mlon=...&zoom=15) via `url_launcher`,
- shows a 3×3 tile preview using `fetchMapTile` for a fixed centre point (read-only, no gestures) so the binary tile proxy is exercised end-to-end.

This is honest about scope: real panning/zooming would require `flutter_map`, deferred to a future phase.

## Files added

| Layer | File |
|---|---|
| Models | appended to `lib/features/expenses/models/expenses_models.dart` (FormatPreferences, JsonRpcRequest, JsonRpcResponse, JsonRpcError, enums TimeFormat, FirstDayOfWeek, CalendarSystem, NegativeFormat, MapTileProvider) |
| Repository | appended to `lib/features/expenses/data/expenses_repository.dart` (fetchFormatPreferences, setFormatPreferences, callMcp, fetchMapTile) |
| Controllers | new files in `lib/features/expenses/data/`: `format_preferences_controller.dart`, `mcp_info_controller.dart`, `transactions_map_controller.dart` |
| UI | new screens in `lib/features/expenses/ui/`: `expenses_format_preferences_screen.dart`, `expenses_mcp_info_screen.dart`, `expenses_transactions_map_view.dart` |
| Router | updated `lib/core/routing/app_router.dart` (3 new routes) |
| l10n | appended to `lib/l10n/app_en.arb`, `app_de.arb`, `app_ar.arb` |
| Tests | new files under `test/features/expenses/` (model, repo, controller, widget smoke) + extended `MockAdapter` to support binary `fetch()` |

## Verification gate
- `flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/` → 0 errors
- `flutter test test/features/expenses/` → all green (existing 28 tests + new ones)