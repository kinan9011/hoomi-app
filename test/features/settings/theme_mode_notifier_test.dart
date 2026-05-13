import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../lib/features/settings/data/theme_mode_notifier.dart';

void main() {
  group('ThemeModeNotifier', () {
    test(
      'load() reads persisted theme mode from SharedPreferences',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, stub getString returns 'dark',
        // call notifier.load(), assert state == ThemeMode.dark.
      },
    );

    test(
      'setThemeMode() persists selection and updates state',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, call setThemeMode(ThemeMode.light),
        // assert setString called with themeModeKey and 'light',
        // assert state == ThemeMode.light.
      },
    );

    test(
      'load() defaults to ThemeMode.system when key is absent',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, stub getString returns null,
        // call notifier.load(), assert state == ThemeMode.system.
      },
    );

    test(
      'load() keeps ThemeMode.system on SharedPreferences error',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, stub getString throws,
        // call notifier.load(), assert state == ThemeMode.system (no crash).
      },
    );
  });
}
