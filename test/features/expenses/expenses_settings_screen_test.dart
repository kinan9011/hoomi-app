// Phase 115 — UI-15 settings hub smoke test.

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/expenses/ui/expenses_settings_screen.dart';

void main() {
  group('SettingsTab', () {
    test('urlKey values match the v2 settings.vue tab keys', () {
      expect(SettingsTab.tags.urlKey, 'tags');
      expect(SettingsTab.templates.urlKey, 'templates');
      expect(SettingsTab.exchangeRates.urlKey, 'exchange-rates');
      expect(SettingsTab.explorer.urlKey, 'explorer');
      expect(SettingsTab.import.urlKey, 'import');
      expect(SettingsTab.preferences.urlKey, 'preferences');
    });

    test('fromUrlKey maps known keys', () {
      expect(SettingsTab.fromUrlKey('tags'), SettingsTab.tags);
      expect(SettingsTab.fromUrlKey('templates'), SettingsTab.templates);
      expect(
        SettingsTab.fromUrlKey('exchange-rates'),
        SettingsTab.exchangeRates,
      );
      expect(SettingsTab.fromUrlKey('explorer'), SettingsTab.explorer);
      expect(SettingsTab.fromUrlKey('import'), SettingsTab.import);
      expect(SettingsTab.fromUrlKey('preferences'), SettingsTab.preferences);
    });

    test('fromUrlKey falls back to tags for null or unknown keys', () {
      expect(SettingsTab.fromUrlKey(null), SettingsTab.tags);
      expect(SettingsTab.fromUrlKey(''), SettingsTab.tags);
      expect(SettingsTab.fromUrlKey('unknown'), SettingsTab.tags);
    });

    test('values has 6 entries in the v2 order', () {
      expect(SettingsTab.values.length, 6);
      expect(SettingsTab.values, [
        SettingsTab.tags,
        SettingsTab.templates,
        SettingsTab.exchangeRates,
        SettingsTab.explorer,
        SettingsTab.import,
        SettingsTab.preferences,
      ]);
    });
  });
}
