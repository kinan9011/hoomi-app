import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/api/server_config_provider.dart';
import '../ui/utilities_stats_screen.dart'; // To access StatsPeriod
import '../models/utilities_models.dart'; // To access StatsGranularity

final utilitiesStatsPreferencesProvider = Provider<_UtilitiesStatsPreferences>((
  ref,
) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return _UtilitiesStatsPreferences(prefs);
});

class _UtilitiesStatsPreferences {
  const _UtilitiesStatsPreferences(this._prefs);

  final SharedPreferences _prefs;

  static const _keyPeriod = 'utilities_stats_period';
  static const _keyShowCost = 'utilities_stats_show_cost';
  static const _keyComparePrior = 'utilities_stats_compare_prior';
  static const _keyGranularity = 'utilities_stats_granularity';
  static const _keyIsCumulative = 'utilities_stats_is_cumulative';

  StatsPeriod get period {
    final str = _prefs.getString(_keyPeriod);
    if (str == null) return StatsPeriod.sevenDays;
    return StatsPeriod.values.firstWhere(
      (e) => e.name == str,
      orElse: () => StatsPeriod.sevenDays,
    );
  }

  Future<void> setPeriod(StatsPeriod value) {
    return _prefs.setString(_keyPeriod, value.name);
  }

  bool get showCost => _prefs.getBool(_keyShowCost) ?? false;

  Future<void> setShowCost(bool value) {
    return _prefs.setBool(_keyShowCost, value);
  }

  bool get comparePrior => _prefs.getBool(_keyComparePrior) ?? false;

  Future<void> setComparePrior(bool value) {
    return _prefs.setBool(_keyComparePrior, value);
  }

  bool get isCumulative => _prefs.getBool(_keyIsCumulative) ?? false;

  Future<void> setIsCumulative(bool value) {
    return _prefs.setBool(_keyIsCumulative, value);
  }

  StatsGranularity? get granularity {
    final str = _prefs.getString(_keyGranularity);
    if (str == null || str.isEmpty) return null;
    return StatsGranularity.values.firstWhere(
      (e) => e.name == str,
      orElse: () => StatsGranularity.day,
    );
  }

  Future<void> setGranularity(StatsGranularity? value) {
    if (value == null) {
      return _prefs.remove(_keyGranularity);
    }
    return _prefs.setString(_keyGranularity, value.name);
  }
}
