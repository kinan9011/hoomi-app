import 'package:dio/dio.dart';

import '../../../core/api/api_error_mapper.dart';
import '../../../core/api/app_exception.dart';
import '../models/user_preferences.dart';
import 'preferences_api.dart';

class PreferencesRepository {
  PreferencesRepository(this._api);
  final PreferencesApi _api;

  Future<UserPreferences> get() async {
    return UserPreferences.fromJson(_unwrap(await _api.get()));
  }

  /// A module id the server doesn't know (422 `unknown_module`, e.g. a newer
  /// app against an older server) would fail the whole PATCH forever, so the
  /// rest is saved without `enabled_modules`; modules also live on the device
  /// (`EnabledModulesStore`).
  Future<UserPreferences> patch(UserPreferences prefs) async {
    final body = patchBody(prefs);
    try {
      return UserPreferences.fromJson(_unwrap(await _api.patch(body)));
    } on DioException catch (e) {
      if (_errorCode(e) != 'unknown_module') rethrow;
      return UserPreferences.fromJson(
        _unwrap(await _api.patch({...body}..remove('enabled_modules'))),
      );
    }
  }

  Future<UserPreferences> patchDashboardLayout(
    Map<String, dynamic> layout,
  ) async => UserPreferences.fromJson(
    _unwrap(await _api.patch({'dashboard_layout': layout})),
  );

  static String? _errorCode(DioException e) => switch (e.error) {
    final AppException mapped => mapped.code,
    _ => ApiErrorMapper.map(e).code,
  };

  /// Backend PATCH is partial: omitted fields keep their saved value. Drop
  /// unset fields so a blank locale/currency doesn't 422 (`unknown_locale`),
  /// an empty module list doesn't wipe an account's saved modules (the app
  /// always sends at least the core modules, so empty means "unset": the
  /// onboarding flush uses it to keep an existing account's modules) and an
  /// untouched empty layout doesn't wipe the saved dashboard layout.
  static Map<String, dynamic> patchBody(UserPreferences prefs) => {
    if (prefs.locale.isNotEmpty) 'locale': prefs.locale,
    if (prefs.currency.isNotEmpty) 'currency': prefs.currency,
    if (prefs.enabledModules.isNotEmpty)
      'enabled_modules': prefs.enabledModules,
    if (prefs.dashboardLayout.isNotEmpty)
      'dashboard_layout': prefs.dashboardLayout,
  };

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
