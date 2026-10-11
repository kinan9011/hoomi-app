import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/l10n/app_localizations_en.dart';

void main() {
  final l10n = AppLocalizationsEn();

  test('isPremium matches the manifest premium flag for each root route', () {
    // Premium flags are ignored while the app is free.
    const p = Env.paymentsEnabled;
    expect(HoomiModule.inventory.isPremium, false);
    expect(HoomiModule.wardrobe.isPremium, p);
    expect(HoomiModule.expenses.isPremium, p);
    expect(HoomiModule.maintenance.isPremium, false);
    expect(HoomiModule.subscriptionTracker.isPremium, p);
  });

  test('every module has a non-empty description', () {
    for (final m in HoomiModule.values) {
      expect(
        m.description(l10n).isNotEmpty,
        true,
        reason: 'description missing for $m',
      );
    }
  });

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
