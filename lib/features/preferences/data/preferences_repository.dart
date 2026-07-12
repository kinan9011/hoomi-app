import '../models/user_preferences.dart';
import 'preferences_api.dart';

class PreferencesRepository {
  PreferencesRepository(this._api);
  final PreferencesApi _api;

  Future<UserPreferences> get() async {
    final json = await _api.get();
    return UserPreferences.fromJson(json);
  }

  Future<UserPreferences> patch(UserPreferences prefs) async {
    final json = await _api.patch(prefs.toJson());
    return UserPreferences.fromJson(json);
  }
}