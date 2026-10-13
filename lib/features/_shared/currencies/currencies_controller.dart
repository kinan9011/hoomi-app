import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/server_config_provider.dart';
import '../../../core/logging/logs.dart';
import '../../settings/data/settings_repository.dart';
import 'currencies_models.dart';

/// App-wide list of supported currencies, hydrated from a JSON snapshot in
/// SharedPreferences on first read and refreshed from the backend by
/// [CurrenciesController.refresh].
final currenciesControllerProvider =
    StateNotifierProvider<CurrenciesController, List<CurrencyDto>>((ref) {
      return CurrenciesController(
        repository: ref.read(settingsRepositoryProvider),
        prefs: ref.read(sharedPreferencesProvider),
      )..hydrateFromCache();
    });

/// Holds the supported currencies list and persists it to SharedPreferences.
class CurrenciesController extends StateNotifier<List<CurrencyDto>> {
  CurrenciesController({
    required SettingsRepository repository,
    required SharedPreferences prefs,
  }) : _repository = repository,
       _prefs = prefs,
       super(const []);

  static const _cacheKey = 'currencies_cache_v1';

  final SettingsRepository _repository;
  final SharedPreferences _prefs;

  /// Reads cached JSON synchronously and seeds [state]. Cheap; safe to call
  /// on first provider read.
  void hydrateFromCache() {
    final raw = _prefs.getString(_cacheKey);
    if (raw == null || raw.isEmpty) return;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return;
      state = decoded
          .whereType<Map<String, dynamic>>()
          .map(CurrencyDto.fromJson)
          .toList(growable: false);
    } catch (e, st) {
      printError(e, st, '[CurrenciesController] hydrateFromCache failed');
    }
  }

  /// Fetches from backend and updates [state] + cache. Returns true when a
  /// non-empty list landed in [state]; the bootstrap gate waits on it.
  ///
  /// A failed cache write is logged, not fatal: the list is already in
  /// memory, and failing here locked the user on the bootstrap screen.
  Future<bool> refresh() async {
    final List<CurrencyDto> list;
    try {
      list = await _repository.fetchCurrencies();
    } catch (e, st) {
      printError(e, st, '[CurrenciesController] refresh failed');
      return false;
    }
    // An empty list would pass this gate and bounce straight back to it.
    if (list.isEmpty) return false;
    state = list;
    try {
      await _prefs.setString(
        _cacheKey,
        jsonEncode(list.map((c) => c.toJson()).toList()),
      );
    } catch (e, st) {
      printError(e, st, '[CurrenciesController] cache write failed');
    }
    return true;
  }
}
