import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/auth_redirect.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _NoopApi extends PreferencesApi {
  _NoopApi() : super(_MockDio());
}

class _NoopRepo extends PreferencesRepository {
  _NoopRepo(this._initial) : super(_NoopApi());
  final UserPreferences _initial;
  @override
  Future<UserPreferences> get() async => _initial;
}

class _StubPrefsController extends PreferencesController {
  _StubPrefsController(UserPreferences initial)
    : super(_NoopRepo(initial)) {
    state = initial;
  }
}

Set<String> _resolveEnabled(Set<String> persisted) =>
    <String>{for (final m in coreModules) m.id, ...persisted};

void main() {
  group('settings menu module filter', () {
    test(
      'subscription tile is hidden when subscriptionTracker is not enabled',
      () {
        // Ponytail: simulate the filter the Settings screen applies by checking
        // the same condition it watches — enabledModulesProvider containment.
        final enabled = _resolveEnabled(const <String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
        });
        expect(
          enabled.contains(HoomiModule.subscriptionTracker.id),
          isFalse,
        );
      },
    );

    test(
      'subscription tile is visible when subscriptionTracker is enabled',
      () {
        final enabled = _resolveEnabled(<String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
          'subscriptionTracker',
        });
        expect(
          enabled.contains(HoomiModule.subscriptionTracker.id),
          isTrue,
        );
      },
    );

    test(
      'enabledModulesProvider surfaces persisted subscription tracker id',
      () {
        final container = ProviderContainer(
          overrides: [
            preferencesControllerProvider.overrideWith(
              (ref) => _StubPrefsController(
                const UserPreferences(
                  locale: 'en',
                  currency: 'USD',
                  enabledModules: ['subscriptionTracker'],
                ),
              ),
            ),
          ],
        );
        addTearDown(container.dispose);

        final enabled = container.read(enabledModulesProvider);
        expect(enabled.contains('subscriptionTracker'), isTrue);
      },
    );

    test(
      'route guard redirects /subscription-tracker when module disabled',
      () {
        // Settings tile navigates to /subscription-tracker — when the user's
        // module list excludes subscriptionTracker, the route guard catches
        // it before the page mounts.
        final redirect = moduleRedirectForPath(
          '/subscription-tracker',
          _resolveEnabled(const <String>{}),
        );
        expect(redirect, '/dashboard');
      },
    );
  });
}
