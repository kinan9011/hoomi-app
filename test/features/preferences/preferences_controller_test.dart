import 'dart:async';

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

  const en = UserPreferences(locale: 'en', currency: 'USD');
  const de = UserPreferences(locale: 'de', currency: 'EUR');

  test(
    'load() swallows errors (pre-auth 401 / offline) and keeps state',
    () async {
      final c = PreferencesController(_FailingRepo());
      await c.load();
      expect(c.state.locale, '');
    },
  );

  test('patch() rethrows so the onboarding draft is kept for retry', () async {
    final c = PreferencesController(_FailingRepo());
    expect(c.patch(de), throwsA(isA<StateError>()));
  });

  test('a load() that started before a patch does not clobber it', () async {
    final repo = _GatedRepo();
    final c = PreferencesController(repo);
    final loading = c.load();
    await c.patch(de);
    repo.getGate.complete(en);
    await loading;
    expect(c.state.locale, 'de');
  });

  test('load() after dispose does not throw', () async {
    final repo = _GatedRepo();
    final c = PreferencesController(repo);
    final loading = c.load();
    c.dispose();
    repo.getGate.complete(en);
    await loading;
  });
}

class _FailingRepo extends PreferencesRepository {
  _FailingRepo() : super(_NoopApi());

  @override
  Future<UserPreferences> get() async => throw StateError('401');

  @override
  Future<UserPreferences> patch(UserPreferences p) async =>
      throw StateError('offline');
}

class _GatedRepo extends PreferencesRepository {
  _GatedRepo() : super(_NoopApi());
  final getGate = Completer<UserPreferences>();

  @override
  Future<UserPreferences> get() => getGate.future;

  @override
  Future<UserPreferences> patch(UserPreferences p) async => p;
}
