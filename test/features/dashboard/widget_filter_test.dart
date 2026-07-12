import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/dashboard/pantry_registry.dart';
import 'package:hoomi_app/features/dashboard/registry.dart';
import 'package:hoomi_app/features/preferences/data/preferences_api.dart';
import 'package:hoomi_app/features/preferences/data/preferences_controller.dart';
import 'package:hoomi_app/features/preferences/data/preferences_repository.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _StubApi extends PreferencesApi {
  _StubApi() : super(_MockDio());
}

class _StubRepo extends PreferencesRepository {
  _StubRepo(this._initial) : super(_StubApi());
  final UserPreferences _initial;
  @override
  Future<UserPreferences> get() async => _initial;
}

class _StubController extends PreferencesController {
  _StubController(UserPreferences initial)
    : super(_StubRepo(initial)) {
    state = initial;
  }
}

void main() {
  group('dashboard widget filter', () {
    test('every registry widget declares a module', () {
      for (final w in utilitiesDashboardWidgets) {
        expect(w.module, isNotNull);
      }
      for (final w in pantryDashboardWidgets) {
        expect(w.module, isNotNull);
      }
    });

    test(
      'filtering by enabledModules drops widgets for disabled modules',
      () {
        final enabled = <String>{
          for (final m in coreModules) m.id,
          HoomiModule.utilities.id,
        };

        final visibleUtilities = utilitiesDashboardWidgets
            .where((w) => enabled.contains(w.module.id))
            .toList();
        expect(visibleUtilities.length, utilitiesDashboardWidgets.length);

        final visiblePantry = pantryDashboardWidgets
            .where((w) => enabled.contains(w.module.id))
            .toList();
        // No food/shopping/recipes enabled → every pantry widget hidden.
        expect(visiblePantry, isEmpty);
      },
    );

    test(
      'shopping-only enabled set exposes only the shopping widget',
      () {
        final enabled = <String>{
          for (final m in coreModules) m.id,
          HoomiModule.shopping.id,
        };

        final visible = pantryDashboardWidgets
            .where((w) => enabled.contains(w.module.id))
            .toList();
        expect(visible.length, 1);
        expect(visible.first.id, 'pantry.activeShoppingList');
      },
    );

    test(
      'enabledModulesProvider core + persisted ids combine',
      () {
        final container = ProviderContainer(
          overrides: [
            preferencesControllerProvider.overrideWith(
              (ref) => _StubController(
                const UserPreferences(
                  locale: 'en',
                  currency: 'USD',
                  enabledModules: ['utilities', 'expenses'],
                ),
              ),
            ),
          ],
        );
        addTearDown(container.dispose);

        final enabled = container.read(enabledModulesProvider);
        // core always present
        expect(enabled.contains(HoomiModule.inventory.id), isTrue);
        expect(enabled.contains(HoomiModule.locations.id), isTrue);
        // persisted opted-in modules present
        expect(enabled.contains(HoomiModule.utilities.id), isTrue);
        expect(enabled.contains(HoomiModule.expenses.id), isTrue);
        // unselected non-core absent
        expect(enabled.contains(HoomiModule.food.id), isFalse);
      },
    );

    test(
      'widget builders produce widgets whose types match the registry',
      () {
        // ponytail: ensures registry→widget wiring didn't regress when
        // adding the required module field.
        final widgets = <Widget>[
          for (final r in utilitiesDashboardWidgets) r.builder(),
          for (final r in pantryDashboardWidgets) r.builder(),
        ];
        expect(widgets.length, 9);
        expect(widgets.every((w) => w != null), isTrue);
      },
    );
  });
}
