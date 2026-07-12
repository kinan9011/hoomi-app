import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/core/api/user_preferences_api_paths.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';

class _MockDio extends Mock implements Dio {}

void main() {
  late _MockDio dio;
  late PreferencesRepository repository;

  setUp(() {
    dio = _MockDio();
    repository = PreferencesRepository(PreferencesApi(dio));
  });

  test('GET /api/v1/users/self/preferences decodes to UserPreferences',
      () async {
    when(
      () => dio.get<Map<String, dynamic>>(UserPreferencesApiPaths.preferences),
    ).thenAnswer(
      (_) async => Response<Map<String, dynamic>>(
        requestOptions: RequestOptions(path: UserPreferencesApiPaths.preferences),
        statusCode: 200,
        data: const {
          'locale': 'ar',
          'currency': 'AED',
          'enabled_modules': ['utilities', 'expenses'],
          'dashboard_layout': <String, dynamic>{},
        },
      ),
    );

    final prefs = await repository.get();
    expect(prefs.locale, 'ar');
    expect(prefs.currency, 'AED');
    expect(prefs.enabledModules, ['utilities', 'expenses']);
  });

  test('PATCH sends and returns merged body', () async {
    when(
      () => dio.patch<Map<String, dynamic>>(
        UserPreferencesApiPaths.preferences,
        data: any(named: 'data'),
      ),
    ).thenAnswer(
      (inv) async {
        final body = inv.namedArguments[#data] as Map<String, dynamic>;
        return Response<Map<String, dynamic>>(
          requestOptions: RequestOptions(path: UserPreferencesApiPaths.preferences),
          statusCode: 200,
          data: body,
        );
      },
    );

    final updated = await repository.patch(const UserPreferences(
      locale: 'de',
      currency: 'EUR',
      enabledModules: [],
      dashboardLayout: {},
    ));
    expect(updated.locale, 'de');
    expect(updated.currency, 'EUR');
  });
}