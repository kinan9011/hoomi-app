import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/preferences/models/user_preferences.dart';
import 'package:hoomi_app/features/settings/ui/modules_controller.dart';

void main() {
  test('toggle debounces multiple changes into one PATCH', () async {
    final patches = <UserPreferences>[];
    const initial = UserPreferences(
      locale: 'en',
      currency: 'USD',
      enabledModules: <String>[],
    );
    final controller = ModulesController(
      read: () => initial,
      patch: (preferences) async => patches.add(preferences),
    );
    addTearDown(controller.dispose);

    controller.toggle('utilities');
    controller.toggle('expenses');
    controller.toggle('utilities');
    await Future<void>.delayed(const Duration(milliseconds: 500));

    expect(patches, hasLength(1));
    expect(patches.single.enabledModules, <String>['expenses']);
  });
}
