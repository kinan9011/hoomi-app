import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  group('settings UI safety and localization contract', () {
    test('does not render raw controller or async errors', () {
      final source = Directory('lib/features/settings/ui')
          .listSync(recursive: true)
          .whereType<File>()
          .where((file) => file.path.endsWith('.dart'))
          .map((file) => file.readAsStringSync())
          .join('\n');

      expect(source, isNot(contains('AuthErrorBanner(message: e.toString())')));
      expect(source, isNot(contains('message: state.sectionError!')));
    });

    test('every string the settings UI uses is translated', () {
      final en = _readArb('lib/l10n/app_en.arb');
      final de = _readArb('lib/l10n/app_de.arb');
      final ar = _readArb('lib/l10n/app_ar.arb');
      final used = RegExp(r'l10n\.([a-zA-Z0-9_]+)')
          .allMatches(
            Directory('lib/features/settings')
                .listSync(recursive: true)
                .whereType<File>()
                .where((f) => f.path.endsWith('.dart'))
                .map((f) => f.readAsStringSync())
                .join('\n'),
          )
          .map((m) => m.group(1)!)
          .where((k) => k != 'localeName')
          .toSet();

      expect(used, isNotEmpty);
      for (final key in used) {
        expect(en[key], isA<String>(), reason: 'Missing English $key');
        expect(de[key], isA<String>(), reason: 'Missing German $key');
        expect(ar[key], isA<String>(), reason: 'Missing Arabic $key');
        expect(
          de[key],
          isNot(startsWith('[de]')),
          reason: 'German $key still uses a placeholder translation',
        );
      }
    });

    test('new settings messages have German and Arabic translations', () {
      final en = _readArb('lib/l10n/app_en.arb');
      final de = _readArb('lib/l10n/app_de.arb');
      final ar = _readArb('lib/l10n/app_ar.arb');
      const keys = <String>[
        'collectionCurrencyRequired',
        'collectionLoadError',
        'collectionNameRequired',
        'collectionWarrantyDaysRange',
        'currencyAed',
        'currencyCny',
        'currencyEgp',
        'currencyEur',
        'currencyGbp',
        'currencyInr',
        'currencyJpy',
        'currencySar',
        'currencyTry',
        'currencyUsd',
        'membersLoadError',
        'notifiersLoadError',
        'roleNameRequired',
        'rolesLoadError',
        'rolesManagePermissionHint',
        'rolesReadOnlyHint',
        'settingsActionError',
        'toolsCsvImportSuccess',
      ];

      for (final key in keys) {
        expect(en[key], isA<String>(), reason: 'Missing English $key');
        expect(de[key], isA<String>(), reason: 'Missing German $key');
        expect(ar[key], isA<String>(), reason: 'Missing Arabic $key');
        expect(
          de[key],
          isNot(startsWith('[de]')),
          reason: 'German $key still uses a placeholder translation',
        );
        expect(ar[key], isNot(en[key]), reason: 'Arabic $key is untranslated');
      }
    });
  });
}

Map<String, Object?> _readArb(String path) {
  return jsonDecode(File(path).readAsStringSync()) as Map<String, Object?>;
}
