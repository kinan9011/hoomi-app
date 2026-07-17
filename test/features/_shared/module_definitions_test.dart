import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/features/_shared/module_definitions.dart';

void main() {
  test('four core modules are always marked isCore', () {
    expect(coreModules.length, 4);
    expect(HoomiModule.inventory.isCore, true);
    expect(HoomiModule.scanner.isCore, true);
    expect(HoomiModule.utilities.isCore, false);
  });

  test('module id equals enum name', () {
    expect(HoomiModule.expenses.id, 'expenses');
    expect(HoomiModule.subscriptionTracker.id, 'subscriptionTracker');
  });

  test('all modules expose a non-null icon', () {
    for (final m in HoomiModule.values) {
      expect(m.icon, isNotNull, reason: 'icon missing for $m');
    }
  });
}
