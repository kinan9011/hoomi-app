import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test(
    'active group id is restored from prefs before any widget builds',
    () async {
      SharedPreferences.setMockInitialValues({kActiveGroupIdPrefKey: 'g-42'});
      final prefs = await SharedPreferences.getInstance();
      final container = ProviderContainer(
        overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      );
      addTearDown(container.dispose);

      expect(container.read(activeGroupIdProvider), 'g-42');
    },
  );

  test('without prefs it is null instead of throwing', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    expect(container.read(activeGroupIdProvider), isNull);
  });
}
