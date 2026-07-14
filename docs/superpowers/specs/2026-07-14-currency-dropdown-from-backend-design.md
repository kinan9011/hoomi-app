# Currency Dropdown from Backend — Design

**Date:** 2026-07-14
**Scope:** Replace the free-text currency field in `expenses_account_form_screen.dart` with a dropdown sourced from the backend. Provide a single app-wide provider that all currency pickers consume. Bootstrap the list at app start with a retry gate on failure.

## Goals

1. Make backend currencies the single source of truth for currency selection across the app.
2. Replace the `TextFormField` in `lib/features/expenses/ui/expenses_account_form_screen.dart:164` with a `DropdownButtonFormField<String>`.
3. Wire the same provider into every other currency picker (subscription tracker, onboarding, etc.).
4. Default the dropdown to the active collection's currency.
5. Cache the list to SharedPreferences so subsequent app starts are instant; block first boot on success and surface a retry screen on failure.
6. Keep edit-mode behavior: currency is editable in edit mode.

## Non-Goals

- Offline-mode support beyond a cached read. Per-user clarification: "later we will add offline mode". This design caches the list on disk; if network fails on cold start and cache is empty, the app shows a retry screen.
- Adding more currencies or currency metadata beyond what the backend returns.
- Building a backend endpoint; we consume `/api/v1/currencies` as-is.

## Architecture

### Module placement: `lib/features/_shared/currencies/`

Follows the precedent set by `lib/features/_shared/enabled_modules_store.dart` and `_shared/providers.dart` for cross-feature, app-wide state holders. A new top-level `lib/features/currency/` module would be overkill for a single list; squeezing it into `features/settings/` muddies what "settings" means (this is domain data, not user settings).

### New files

```
lib/features/_shared/currencies/
  currencies_models.dart            # CurrencyDto (freezed)
  currencies_controller.dart        # CurrenciesController + providers
  currencies_bootstrap_screen.dart  # post-auth retry UI

lib/core/api/
  currencies_api_paths.dart         # /api/v1/currencies path const
```

`currencies_controller.dart` is the only place that knows about persistence and refresh. `currencies_bootstrap_screen.dart` is the post-auth gate UI.

### Modified files

- `lib/core/api/settings_api_paths.dart` — add `currencies = '/api/v1/currencies'`.
- `lib/features/settings/data/settings_repository.dart` — add `fetchCurrencies()` method (the endpoint is grouped with `/api/v1/groups` so this repo is the natural home).
- `lib/main.dart` — wire the post-auth bootstrap into the auth-success path.
- `lib/features/expenses/models/expenses_models.dart` — add `currency` field to `AccountUpdate` (nullable).
- `lib/features/expenses/ui/expenses_account_form_screen.dart` — swap `TextFormField` for `DropdownButtonFormField<String>`; default to active collection's currency.
- `lib/features/subscription_tracker/ui/subscription_tracker_create_screen.dart` — read from `currenciesControllerProvider`, drop local `_currencies` const.
- `lib/features/onboarding/ui/wizard/currency_step.dart` — read from `currenciesControllerProvider`, drop hardcoded fallback (gated by the post-auth bootstrap, so currencies are already loaded).
- `lib/l10n/app_localizations*.arb` — add new strings for retry screen and dropdown labels.

## Data model

```dart
@freezed
class CurrencyDto with _$CurrencyDto {
  const factory CurrencyDto({
    required String code,    // "USD"
    required String name,    // "US Dollar"
    required String symbol,  // "$"
  }) = _CurrencyDto;

  factory CurrencyDto.fromJson(Map<String, dynamic> json) =>
      _$CurrencyDtoFromJson(json);
}
```

Backend response shape: `[{ code, name, symbol }, ...]` (array of objects). Confirmed in existing `.planning/research/` and backend docs.

## Providers

In `currencies_controller.dart`:

```dart
final currenciesControllerProvider =
    StateNotifierProvider<CurrenciesController, List<CurrencyDto>>((ref) {
  return CurrenciesController(
    repository: ref.read(settingsRepositoryProvider),
    prefs: ref.read(sharedPreferencesProvider),
  )..hydrateFromCache();
});

class CurrenciesController extends StateNotifier<List<CurrencyDto>> {
  CurrenciesController({
    required SettingsRepository repository,
    required SharedPreferences prefs,
  })  : _repository = repository,
        _prefs = prefs,
        super(const []);

  static const _cacheKey = 'currencies_cache_v1';

  final SettingsRepository _repository;
  final SharedPreferences _prefs;

  /// Reads cached JSON synchronously and seeds state.
  void hydrateFromCache();

  /// Fetches from backend and updates state + cache. Returns true on success.
  /// Callers gate UI on this.
  Future<bool> refresh();
}
```

`hydrateFromCache()` runs lazily on first read; it's cheap (SharedPreferences already in memory). `refresh()` is the network call.

## Bootstrap gate (post-auth)

Login is mandatory in this app (per user clarification). The flow:

1. User authenticates → auth flow navigates to `CurrenciesBootstrapScreen`.
2. `CurrenciesBootstrapScreen` (a small ConsumerWidget) calls `await ref.read(currenciesControllerProvider.notifier).refresh()`.
3. On success → `context.go(Routes.dashboard_)`.
4. On failure → render a full-screen retry UI with localized "Can't reach server" + Retry button.

This mirrors the existing force-update gate shape in `main.dart`, but is post-auth instead of pre-app.

`refresh()` is also called by other entry points (deep links, group switch) so the cache stays fresh.

## Form wiring

### `expenses_account_form_screen.dart`

Replace the `TextFormField` (lines 164–175) with:

```dart
DropdownButtonFormField<String>(
  initialValue: _currency,
  enabled: !_submitting,
  decoration: InputDecoration(
    labelText: l10n.expensesWalletCurrencyLabel,
    errorText: _currencyError,
  ),
  items: ref.watch(currenciesControllerProvider)
      .map((c) => DropdownMenuItem(
            value: c.code,
            child: Text('${c.code} — ${c.name} (${c.symbol})'),
          ))
      .toList(),
  onChanged: (v) => setState(() {
    _currency = v ?? _currency;
    _currencyError = null;
  }),
),
```

State changes:
- Remove `_currencyController` and `String? _currencyError` (or keep `_currencyError` if backend can reject the value — it can't since it's selected from a known set).
- Replace with `String _currency = ''` (seeded in `initState`).
- `_prefill()` reads `account.currency` into `_currency`.
- `_submit()` reads `_currency` instead of `_currencyController.text`.

In `initState`, default `_currency` to:
- Edit mode: `account.currency` (after prefill).
- Create mode: `ref.read(activeGroupNotifierProvider)?.currency ?? ''`.

Validation: skip free-text validation; if `_currency.isEmpty`, fall back to active collection's currency before submit.

### `AccountUpdate` model

Add `String? currency` field with `@JsonKey(name: 'currency')`. Send when user edits; omit when null. Backend PATCH support for `currency` is a known gap (v7.5.1 audit); if the backend ignores the field on edit, that's the existing backend behavior — the dropdown will be editable client-side without server-side effect, matching today's `AccountUpdate`.

### `subscription_tracker_create_screen.dart`

Swap the `_currencies` const (line 16) for `ref.watch(currenciesControllerProvider)`. Drop the local list. Default selection: `activeGroupNotifierProvider?.currency` if not editing.

### `onboarding/ui/wizard/currency_step.dart`

Swap `_fallbackCurrencies` for `ref.watch(currenciesControllerProvider)`. Since the bootstrap gate runs before onboarding is reachable, the list is always populated. Delete the `_fallbackCurrencies` const and its comment.

## Error handling

| Scenario | Behavior |
| --- | --- |
| First boot, cache empty, network OK | List populates, app proceeds. |
| First boot, cache empty, network fails | `CurrenciesBootstrapScreen` shows error + Retry. |
| First boot, cache has data, network OK | Cache hydrated; refresh runs silently; proceeds. |
| First boot, cache has data, network fails | Cache hydrated; warning logged; proceeds. |
| Mid-session refresh fails | Logged, state retained. No user-facing UI change. |
| User adds a currency server-side later | Refresh on next app start. No manual refresh in MVP. |

## Testing

1. `CurrenciesController` unit test:
   - `hydrateFromCache` populates state from pre-seeded SharedPreferences.
   - `refresh()` success path updates state and writes to SharedPreferences.
   - `refresh()` failure path leaves state untouched, returns false.
2. Widget test on `ExpensesAccountFormScreen`:
   - With `currenciesControllerProvider` overridden to `[{code:'USD',...}, {code:'EUR',...}]`, dropdown renders both items.
   - Preselects `activeGroupNotifierProvider`'s currency in create mode.
   - Preselects `account.currency` in edit mode.
3. Widget test on `CurrenciesBootstrapScreen`:
   - `refresh()` returns true → navigates to dashboard.
   - `refresh()` returns false → shows retry screen; tapping Retry calls `refresh()` again.
4. Widget test on `SubscriptionTrackerCreateScreen`:
   - Currencies come from the provider, not the local const.

## Risks & open questions

- **Backend contract for `/api/v1/currencies`** — assumed shape `[{code, name, symbol}]`. If the backend returns a different shape (e.g., `{items: [...]}` wrapper), the parser must be adapted. Mitigation: confirm shape against a live server before implementation.
- **Backend PATCH for `currency` on account update** — currently not in `AccountUpdate`. Adding the field is forward-compatible (null = don't send). Backend honoring is a separate concern.
- **Onboarding flow timing** — relies on the post-auth bootstrap running before the wizard. If onboarding is reachable pre-auth (legacy behavior), the wizard falls back to an empty list. The user clarified login is mandatory, so this is moot, but we should verify the auth gate covers onboarding in production.

## Out of scope (follow-up tasks)

- Replace hardcoded currency lists in `utilities_contract_form_screen.dart` (`_currencyPresets`) and `settings/ui/collection_screen.dart` (10-currency list). Same provider, separate PRs.
- Offline-mode read-through (currently we only persist for instant cold start; if the cache is good and the network is down, we use the cache — but we don't trigger a "use cache" UX when the network is detected as down).
- Manual "refresh currencies" admin action.