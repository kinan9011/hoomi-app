/// Canonical path constant for the supported currencies endpoint.
///
/// Used by [SettingsRepository.fetchCurrencies] to populate every currency
/// dropdown in the app. Returns `[{ code, name, symbol }, ...]`.
abstract final class CurrenciesApiPaths {
  static const String currencies = '/api/v1/currencies';
}
