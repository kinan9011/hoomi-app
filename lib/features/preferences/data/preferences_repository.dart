import '../models/user_preferences.dart';
import 'preferences_api.dart';

class PreferencesRepository {
  PreferencesRepository(this._api);
  final PreferencesApi _api;

  Future<UserPreferences> get() async {
    return UserPreferences.fromJson(_unwrap(await _api.get()));
  }

  Future<UserPreferences> patch(UserPreferences prefs) async {
    return UserPreferences.fromJson(_unwrap(await _api.patch(prefs.toJson())));
  }

  // ponytail: backend wraps preferences payloads in `{item: ...}` — see
  // integration_test/onboarding_modules_e2e_test.dart for the wire contract.
  // Throw on a bare root so a future wire-format regression fails loud
  // instead of silently dropping every preference field.
  static Map<String, dynamic> _unwrap(Map<String, dynamic> json) {
    final item = json['item'];
    if (item is Map<String, dynamic>) return item;
    if (item is Map) return Map<String, dynamic>.from(item);
    throw StateError(
      'Preferences response missing "item" envelope; got keys=${json.keys.toList()}',
    );
  }
}
