# Phase 105 — Expenses: Exchange Rates

**Status:** In progress
**Goal:** Exchange-rate list + refresh + custom set + history chart.

## Source-of-truth schemas

Backend OpenAPI (`Hoomi-Test/hoomi/modules/expenses/docs/api/openapi.yaml`) defines:

- `ExchangeRateOut` (lines 2391–2402): required `from_currency`, `to_currency`, `rate` (Int64String), `source_name`, `fetched_at_ms` (int64), `is_custom` (bool). `rate` is `int64 × 100,000,000` per the comment (display divide by 1e8).
- `RateFetchResult` (2403–2409): required `source`, `count`; optional `error`.
- `SetExchangeRateRequest` (2410–2416): required `rate` (Int64String). Server derives from/to from the URL path.
- `RateHistoryOut` (2417–2427): required `id` (UUID), `rate` (Int64String), `sourceName`, `fetchedAtMs` (Int64String), `deltaPct` (number). **Note this diverges from the rest of the API** — uses camelCase keys directly. Need explicit `@JsonKey(name: 'sourceName')` and `@JsonKey(name: 'fetchedAtMs')`.

Endpoints (1014–1104):
- `GET /expenses/exchange-rates` → `ExchangeRateOut[]`
- `POST /expenses/exchange-rates/refresh` → `RateFetchResult[]` (429 cooldown, 503 unavailable)
- `GET /expenses/exchange-rates/history?fromCurrency=&toCurrency=&range=` → `RateHistoryOut[]`; range enum `24H|7D|30D|90D|1Y`, default `7D`
- `PUT /expenses/exchange-rates/{from}/{to}` (body `SetExchangeRateRequest`) → `ExchangeRateOut`

## Reused

- Path constants already in `lib/core/api/expenses_api_paths.dart`: `exchangeRates`, `exchangeRatesRefresh`, `exchangeRatesHistory`, `exchangeRate(from, to)`.
- `fl_chart: ^0.70.2` is in pubspec; existing `LineChart` pattern in `lib/features/dashboard/ui/widgets/analytics_line_card.dart:61`.
- `HoomiColors`, `HoomiSpacing`, `LoadingView`, `ErrorView` shared widgets.
- `_guard()` + `ApiErrorMapper.map` error pipeline in `expenses_repository.dart:753`.
- `mocktail` test framework; existing `MockAdapter` pattern in `expenses_repository_test.dart:747`.

## Approach

- MOD-08 → `ExchangeRateOut`, `RateFetchResult`, `SetExchangeRateRequest`, `RateHistoryOut` + `ExchangeRateHistoryQuery` + `ExchangeRateHistoryRange` enum. Append to `lib/features/expenses/models/expenses_models.dart`. Int64 values as `String`. `RateHistoryOut` uses explicit `@JsonKey(name: 'sourceName')` + `@JsonKey(name: 'fetchedAtMs')` to mirror backend camelCase.
- API-08 → 4 new methods on `ExpensesRepository`, all routed through `_guard()`.
- UI-08 → one screen (`ExpensesExchangeRatesScreen`) with three sections: list (with per-row "Set" button + "History" button), a custom-rate dialog (`ExpensesExchangeRateSetDialog`), and a history line-chart card (default 7D range, range chips swap query).
- Controllers: `exchange_rates_list_controller.dart` (list + refresh + state), family-keyed `exchange_rate_history_controller.dart` keyed on `${from}|${to}|${range}`.
- Routes: `/expenses/exchange-rates` listed under parent shell, added to `_protectedPaths` whitelist.

## Constraints

- Chart library = `fl_chart` (already in pubspec, no new deps).
- All existing expenses tests must continue passing (current baseline 108 tests, 0 analyzer issues on `lib/features/expenses/` + `lib/core/api/`).
- Widget smoke tests cover: list rows render, empty state renders, custom-rate dialog opens + validates, history chart renders without crashing.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/
flutter test test/features/expenses/
```
