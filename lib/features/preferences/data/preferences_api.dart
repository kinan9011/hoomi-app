import 'package:dio/dio.dart';

import '../../../core/api/user_preferences_api_paths.dart';

/// Thin wrapper around the user-preferences HTTP endpoints.
///
/// Returns raw decoded JSON maps so the repository owns the freezed mapping.
/// `data` on PATCH is sent straight through Dio's body handling — the server
/// treats all fields as optional.
class PreferencesApi {
  PreferencesApi(this._dio);
  final Dio _dio;

  Future<Map<String, dynamic>> get() async {
    final r = await _dio.get<Map<String, dynamic>>(
      UserPreferencesApiPaths.preferences,
    );
    return r.data ?? const <String, dynamic>{};
  }

  Future<Map<String, dynamic>> patch(Map<String, dynamic> body) async {
    final r = await _dio.patch<Map<String, dynamic>>(
      UserPreferencesApiPaths.preferences,
      data: body,
    );
    return r.data ?? body;
  }
}
