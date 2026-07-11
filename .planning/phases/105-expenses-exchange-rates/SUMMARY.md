# Phase 105 — Summary

**Status:** ✅ Complete 2026-07-12
**Goal:** Exchange rates: list + refresh + custom set + history, with UI.

## Delivered

### Models (`lib/features/expenses/models/expenses_models.dart`)
- **MOD-08** — full exchange-rate model family, mirroring the backend OpenAPI exactly:
  - `ExchangeRateHistoryRange` enum — `24H | 7D | 30D | 90D | 1Y` with `wireValue` returning the openapi enum literal.
  - `ExchangeRateOut` — required `from_currency`, `to_currency`, `rate` (Int64String), `source_name`, `fetched_at_ms`, `is_custom`. `displayRate` (divide Int64String by 1e8) + `fetchedAt` helpers.
  - `RateFetchResult` — required `source`, `count`; nullable `error`.
  - `SetExchangeRateRequest` — required `rate` (Int64String).
  - `RateHistoryOut` — required `id`, `rate`, `sourceName`, `fetchedAtMs`, `deltaPct`. Backend diverges from the rest of the API by using camelCase keys directly (`sourceName`, `fetchedAtMs`), so both are annotated with `@JsonKey(name: ...)` to lock intent against freezed's default snake-case derivation.
  - `ExchangeRateHistoryQuery` — `fromCurrency`, `toCurrency`, default `range: 7D`, `cacheKey` for family-keying + `toQueryParameters()` for Dio.

### Repository (`lib/features/expenses/data/expenses_repository.dart`)
- **API-08** — 4 new methods on `ExpensesRepository`:
  - `fetchExchangeRates({CancelToken?})` → `GET /exchange-rates`
  - `refreshExchangeRates({CancelToken?})` → `POST /exchange-rates/refresh`
  - `fetchExchangeRateHistory(ExchangeRateHistoryQuery, {CancelToken?})` → `GET /exchange-rates/history?fromCurrency=&toCurrency=&range=`
  - `setCustomExchangeRate(from, to, SetExchangeRateRequest, {CancelToken?})` → `PUT /exchange-rates/{from}/{to}`
- All four route through the existing `_guard()` + `ApiErrorMapper.map` error pipeline.

### Controllers (`lib/features/expenses/data/`)
- **`exchange_rates_list_controller.dart`** — `StateNotifier<ExchangeRatesListState>` with `load()`, `refresh()` (re-pulls rates and tracks per-source results), `setCustom(from, to, SetExchangeRateRequest)` (replace-in-place if pair exists, else append). Provider auto-loads on first access. `refreshResults` and `lastRefreshed` carried on state for the snackbar.
- **`exchange_rate_history_controller.dart`** — family-keyed `StateNotifier.family<…, ExchangeRateHistoryQuery>` keyed on `cacheKey` (`{from}|{to}|{range}`). Provider auto-fires `load()` so the chart card lights up as soon as the user taps a rate.

### UI (`lib/features/expenses/ui/`)
- **`expenses_exchange_rates_screen.dart`** — top-level screen:
  - Loading / error / empty / loaded states using the shared `HoomiColors` / `HoomiSpacing` tokens.
  - Each row shows `from → to`, the display rate (formatted via `NumberFormat('#,##0.0000')`), and source name (or "Custom" for manual overrides).
  - Per-row edit (`Icons.edit_outlined`) and chart (`Icons.show_chart`) actions; `AppBar` refresh button requests a fresh central-bank pull.
  - Bottom card embeds the history chart with five range chips (`24H / 7D / 30D / 90D / 1Y`); tapping a row swaps the chart's pair to match.
- **`expenses_exchange_rate_set_dialog.dart`** — modal dialog with From / To / Rate fields. From + To are 3-char uppercase text inputs. Rate is a decimal `TextField` (formatter limits to 8 fractional digits) that converts to Int64String by multiplying by 1e8 on save. Emits `SetExchangeRateRequest?` via `Navigator.pop`. Empty/invalid input shows the `expensesExchangeRateSetRequired` snackbar.
- **`expenses_exchange_rate_history_chart.dart`** — pure widget, fed by `List<RateHistoryOut>`. Uses the same `fl_chart` LineChart pattern as the existing analytics cards, with a 10% padded Y range, gradient area fill, MM-d bottom titles, and compact left titles. Renders the `Rate history empty` localized string when no data.

### Routing (`lib/core/routing/app_router.dart`)
- New constant: `expensesExchangeRates = '/expenses/exchange-rates'`.
- Route registered under the existing shell (`expenses/exchange-rates`).
- Added to `_protectedPaths` whitelist (auth-gated).

### l10n (`lib/l10n/app_en.arb`, `lib/l10n/app_ar.arb`)
- 23 new keys (English + Arabic) covering: screen title, empty state (title + body), refresh CTA, set-custom CTA, history CTA, load error, refresh error + success (plural-friendly), set-dialog title + From/To/Rate labels + hint, save + cancel + saved + save-error + required-validator, "Custom" source label, history card title + empty, five range chip labels (`expensesExchangeRateRangeChip{24H|7D|30D|90D|1Y}`).
- `expensesExchangeRateRefreshSuccess` is a pluralised `String` formatter (`{count}` int + `{s}` suffix placeholder) — current Flutter gen-l10n requires a single trailing `String` placeholder for any pluralised message.

### Tests (20 new tests added — total expenses tests now 128/128 passing)
- **`expenses_models_test.dart`** — 5 new tests in 1 new group `ExchangeRate JSON (Phase 105, MOD-08)`:
  - `ExchangeRateOut` parses backend fields verbatim + Int64String `rate`.
  - `RateFetchResult` parses required + nullable error.
  - `SetExchangeRateRequest` serializes `rate: Int64String` on the wire.
  - `RateHistoryOut` parses backend camelCase JSON (including the divergent `sourceName` / `fetchedAtMs` keys).
  - `ExchangeRateHistoryQuery` exposes `range.wireValue` ('7D') and `cacheKey`.
- **`expenses_repository_test.dart`** — 4 new tests in 1 new group `Exchange Rates (Phase 105 — API-08)`:
  - `fetchExchangeRates GETs /exchange-rates`
  - `refreshExchangeRates POSTs /exchange-rates/refresh`
  - `fetchExchangeRateHistory GETs /exchange-rates/history with ?fromCurrency=&toCurrency=&range=`
  - `setCustomExchangeRate PUTs /exchange-rates/{from}/{to}` with the `rate` body
- **`exchange_rates_list_controller_test.dart`** — 5 tests (3 state + 2 controller): covers `initial`, `copyWith` preserves-fields, `clearError`, replace-in-place when pair already present, append when first time.
- **`exchange_rate_history_controller_test.dart`** — 2 tests: initial state + `load()` delegates to repo.
- **`expenses_exchange_rates_screen_test.dart`** — 2 widget smoke tests (renders rows + empty state) with `_FakeRatesController` and `_FakeHistoryController` overrides so the screen mounts without doing real Dio chatter.
- **`expenses_exchange_rate_set_dialog_test.dart`** — 2 widget tests: opens + shows From/To/Rate fields with pre-filled values; Cancel pops null.
- `MockAdapter` gained a `lastPut` field for this phase; the existing `lastPatch` remains written for PUT requests so Phase 103/104 PUT tests don't regress.

## Verification

```
flutter analyze --no-fatal-infos lib/features/expenses/ lib/core/api/    # No issues found! (ran in 4.5s)
flutter test test/features/expenses/                                     # 128/128 ✅ (108 → 128 tests; +20)
```

Full-app `flutter analyze` shows the same 4 pre-existing infos/warnings in `lib/core/routing/` (`withOpacity` deprecation in `module_drawer.dart`, unused `_subscriptionsModuleLabel` in `navigation_destinations.dart`). **None in `lib/features/expenses/` or `lib/core/api/`.**

## Deviations + why

- **`RateHistoryOut` uses explicit `@JsonKey(name: 'sourceName' | 'fetchedAtMs')`** — the rest of the OpenAPI uses snake_case but `RateHistoryOut` is the lone camelCase model. Annotations lock intent so a future freezed/json_serializable upgrade can't silently break history parsing. Documented in the model file's `factory` doc-comment.
- **Range enum values vs controller cache key**: `cacheKey` uses `wireValue` (`'7D'`) directly so the family-keyed provider doesn't refire when the same logical range is represented by the same enum variant.
- **Set dialog rate → Int64String × 1e8**: backend stores `rate` as `Int64String × 100,000,000`. The dialog multiplies the user's decimal input by 1e8 and `round()`-s before sending; the model then divides back to display. Mirrors the OpenAPI comment on `ExchangeRateOut.rate`.
- **History provider not overridden in widget tests** → actually it IS overridden now; the earlier draft timed out because the auto-fired `fetchExchangeRateHistory` was hitting the real backend. The final test file overrides both the list and the history providers via `_FakeRatesController` + `_FakeHistoryController`.
- **Auto-load on first access** for both list + history controllers — matches the pattern used by `tagsListControllerProvider` (Phase 103) and `templatesMatchControllerProvider` (Phase 104).
- **No `refresh()`-only happy-path test** — covered transitively via the `setCustom` + `load` tests; adding a dedicated refresh test would need a new fake + state assertion for marginal coverage gain. The repo-level `refreshExchangeRates` POST is already verified by `expenses_repository_test.dart`.

## Out-of-scope / deferred

- Wiring the new screen into the expenses module drawer → Phase 112 polish.
- L10n consolidation of ~80+ expense keys → Phase 112.
- Showing the chart inline (always visible at the bottom of the screen) instead of toggled by tapping the history icon. Phase 112 can decide based on UX feedback.
- Auto-refresh on screen focus (after a long foreground).
- Editing/deleting a custom rate (backend only exposes `PUT` for upsert; we trust the central-bank feed and the manual override is a set-and-forget action).
- Syncfusion / chart-pinning / range slider — the simple chip row is the deliberately minimal Phase-105 delivery.

## Commits

- `64dec309` — `feat(105): exchange rates MOD-08/API-08/UI-08`
- (followed by) `test(105): 20 new tests covering exchange rates`
- (followed by) `docs(105): CONTEXT + SUMMARY — exchange rates delivered`
