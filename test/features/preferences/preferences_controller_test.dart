import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';

class _StubRepo extends PreferencesRepository {
  _StubRepo(this._initial) : super(_NoopApi());
  UserPreferences _initial;

  @override
  Future<UserPreferences> get() async => _initial;

  @override
  Future<UserPreferences> patch(UserPreferences p) async {
    _initial = p;
    return p;
  }
}

class _NoopApi extends PreferencesApi {
  _NoopApi() : super(_MockDio());
}

class _MockDio extends Mock implements Dio {}

void main() {
  test('controller exposes prefs state via initial load', () async {
    final c = PreferencesController(
      _StubRepo(
        UserPreferences(
          locale: 'en',
          currency: 'USD',
          enabledModules: const [],
        ),
      ),
    );
    await c.load();
    expect(c.state.locale, 'en');
    expect(c.state.currency, 'USD');
  });

  test('controller.patch updates state', () async {
    final c = PreferencesController(
      _StubRepo(
        UserPreferences(
          locale: 'en',
          currency: 'USD',
          enabledModules: const [],
        ),
      ),
    );
    await c.load();
    await c.patch(
      UserPreferences(
        locale: 'de',
        currency: 'EUR',
        enabledModules: const ['utilities'],
      ),
    );
    expect(c.state.locale, 'de');
    expect(c.state.enabledModules, ['utilities']);
  });
}
