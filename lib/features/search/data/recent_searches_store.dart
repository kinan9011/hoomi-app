import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/env.dart';

/// Riverpod provider for [RecentSearchesStore].
final recentSearchesStoreProvider = Provider<RecentSearchesStore>(
  (ref) => RecentSearchesStore(),
);

/// Persists a short list of the user's most recent search queries in
/// [SharedPreferences] so they can be shown as suggestions in the global
/// search overlay. Wiped on logout (`AuthController._clearSession`) so the
/// next user of a shared device never sees them.
class RecentSearchesStore {
  /// Maximum number of recent searches to retain.
  static const _maxRecent = 5;

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  /// Loads the persisted recent search list. Returns an empty list when
  /// nothing has been stored yet.
  Future<List<String>> load() async {
    final raw = await _prefs.getString(Env.keyRecentSearches);
    if (raw == null || raw.isEmpty) return <String>[];
    try {
      return (jsonDecode(raw) as List<dynamic>).whereType<String>().toList();
    } on FormatException {
      return <String>[]; // corrupt entry — start fresh rather than throw
    } on TypeError {
      return <String>[];
    }
  }

  /// Adds [query] to the front of the recent list, deduplicating
  /// case-insensitively ("Milk" replaces "milk") and truncating to
  /// [_maxRecent] entries, then persists the result.
  Future<void> add(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;
    final lower = trimmed.toLowerCase();
    final current = await load()
      ..removeWhere((q) => q.toLowerCase() == lower)
      ..insert(0, trimmed);
    if (current.length > _maxRecent) {
      current.removeRange(_maxRecent, current.length);
    }
    await _prefs.setString(Env.keyRecentSearches, jsonEncode(current));
  }

  /// Clears all persisted recent searches.
  Future<void> clear() async {
    await _prefs.remove(Env.keyRecentSearches);
  }
}
