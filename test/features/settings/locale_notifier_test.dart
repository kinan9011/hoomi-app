import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../lib/features/settings/data/locale_notifier.dart';

void main() {
  group('LocaleNotifier', () {
    test(
      'load() reads persisted locale from SharedPreferences',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, stub getString returns 'ar',
        // call notifier.load(), assert state == const Locale('ar').
      },
    );

    test(
      'setLocale() persists locale and updates state immediately',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, call setLocale('en'),
        // assert setString called with appLocaleKey and 'en',
        // assert state == const Locale('en').
      },
    );

    test(
      'clearLocale() removes persisted locale and resets to null',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, call clearLocale(),
        // assert remove called with appLocaleKey, assert state == null.
      },
    );

    test(
      'load() defaults to null (device locale) when key is absent',
      skip: 'Wave 0 stub — implement in Wave 2',
      () async {
        // TODO: mock ServerPreferencesStore, stub getString returns null,
        // call notifier.load(), assert state == null.
      },
    );
  });
}
