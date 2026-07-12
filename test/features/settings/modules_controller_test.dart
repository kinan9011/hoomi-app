import 'dart:async';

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

  test('toggle during PATCH keeps prior pending selection', () async {
    final firstPatch = Completer<void>();
    final patches = <UserPreferences>[];
    const initial = UserPreferences(
      locale: 'en',
      currency: 'USD',
      enabledModules: <String>[],
    );
    final controller = ModulesController(
      read: () => initial,
      patch: (preferences) {
        patches.add(preferences);
        return patches.length == 1 ? firstPatch.future : Future<void>.value();
      },
    );
    addTearDown(controller.dispose);

    controller.toggle('utilities');
    await Future<void>.delayed(const Duration(milliseconds: 450));
    controller.toggle('expenses');
    await Future<void>.delayed(const Duration(milliseconds: 450));

    expect(patches, hasLength(2));
    expect(
      patches.last.enabledModules,
      containsAll(<String>['utilities', 'expenses']),
    );
    firstPatch.complete();
  });
}
