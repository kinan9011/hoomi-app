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
/// search overlay.
class RecentSearchesStore {
  /// Maximum number of recent searches to retain.
  static const _maxRecent = 5;

  final SharedPreferencesAsync _prefs = SharedPreferencesAsync();

  /// Loads the persisted recent search list. Returns an empty list when
  /// nothing has been stored yet.
  Future<List<String>> load() async {
    final raw = await _prefs.getString(environment['KEY_RECENT_SEARCHES'] as String);
    if (raw == null || raw.isEmpty) return <String>[];
    final decoded = jsonDecode(raw);
    return (decoded as List<dynamic>).cast<String>();
  }

  /// Adds [query] to the front of the recent list, deduplicating and
  /// truncating to [_maxRecent] entries, then persists the result.
  Future<void> add(String query) async {
    final current = await load();
    current.remove(query);
    current.insert(0, query);
    if (current.length > _maxRecent) {
      current.removeRange(_maxRecent, current.length);
    }
    await _prefs.setString(environment['KEY_RECENT_SEARCHES'] as String, jsonEncode(current));
  }

  /// Clears all persisted recent searches.
  Future<void> clear() async {
    await _prefs.remove(environment['KEY_RECENT_SEARCHES'] as String);
  }
}
