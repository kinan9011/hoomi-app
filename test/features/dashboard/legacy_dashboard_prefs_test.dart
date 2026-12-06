import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/env.dart';
import 'package:hoomi_app/features/dashboard/data/legacy_dashboard_prefs.dart';
import 'package:hoomi_app/features/shell/data/shell_layout_store.dart';
import 'package:hoomi_app/features/shell/models/shell_layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _legacy = <String, Object>{
  Env.keyDashboardSectionOrder: ['inventory', 'expenses'],
  Env.keyDashboardHiddenSections: ['printing'],
  Env.keyDashboardDiscoverDismissed: true,
};

Future<SharedPreferences> _prefs(Map<String, Object> values) async {
  SharedPreferences.setMockInitialValues(values);
  return SharedPreferences.getInstance();
}

void main() {
  test('keeps the legacy keys until a shell layout is saved', () async {
    final prefs = await _prefs(_legacy);
    expect(await clearLegacyDashboardPrefs(prefs), isFalse);
    for (final key in kLegacyDashboardPrefKeys) {
      expect(prefs.containsKey(key), isTrue, reason: key);
    }
    // The migration can still read them.
    final legacy = await const ShellLayoutStore().readLegacyDashboard();
    expect(legacy?.order, ['inventory', 'expenses']);
  });

  test('keeps them when the saved layout would not load', () async {
    final prefs = await _prefs({..._legacy, Env.keyShellLayout: '{not json'});
    expect(await clearLegacyDashboardPrefs(prefs), isFalse);
    expect(prefs.containsKey(Env.keyDashboardSectionOrder), isTrue);
  });

  test('removes them once the migrated layout is saved', () async {
    final prefs = await _prefs({
      ..._legacy,
      Env.keyShellLayout: jsonEncode(defaultShellLayout().toJson()),
      'unrelated': 'kept',
    });
    expect(await clearLegacyDashboardPrefs(prefs), isTrue);
    for (final key in kLegacyDashboardPrefKeys) {
      expect(prefs.containsKey(key), isFalse, reason: key);
    }
    expect(prefs.getString(Env.keyShellLayout), isNotNull);
    expect(prefs.getString('unrelated'), 'kept');
    expect(await const ShellLayoutStore().readLegacyDashboard(), isNull);
    // Nothing left to remove on the next launch.
    expect(await clearLegacyDashboardPrefs(prefs), isFalse);
  });
}
