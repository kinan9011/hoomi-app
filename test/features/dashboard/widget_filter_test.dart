import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/_shared/enabled_modules_store.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';

class _StubEnabledModulesController extends EnabledModulesController {
  _StubEnabledModulesController(Set<String> optional)
    : super(const EnabledModulesStore()) {
    state = <String>{for (final m in coreModules) m.id, ...optional};
    loaded = true;
  }
}

void main() {
  group('dashboard widget filter', () {
    test('enabledModulesProvider core + persisted ids combine', () {
      final container = ProviderContainer(
        overrides: [
          enabledModulesControllerProvider.overrideWith(
            (ref) => _StubEnabledModulesController({'utilities', 'expenses'}),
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
    });
  });
}
