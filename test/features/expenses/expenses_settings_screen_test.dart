// Phase 115 — UI-15 settings hub smoke test.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_settings_screen.dart';

void main() {
  group('SettingsTab', () {
    test('urlKey values match the settings tab keys', () {
      expect(SettingsTab.tags.urlKey, 'tags');
      expect(SettingsTab.templates.urlKey, 'templates');
      expect(SettingsTab.exchangeRates.urlKey, 'exchange-rates');
      expect(SettingsTab.explorers.urlKey, 'explorers');
      expect(SettingsTab.import.urlKey, 'import');
      expect(SettingsTab.preferences.urlKey, 'format');
    });

    test('values has 6 entries in tab order', () {
      expect(SettingsTab.values, [
        SettingsTab.tags,
        SettingsTab.templates,
        SettingsTab.exchangeRates,
        SettingsTab.explorers,
        SettingsTab.import,
        SettingsTab.preferences,
      ]);
    });
  });
}
