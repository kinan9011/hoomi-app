import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const profileUiRoot = 'lib/features/profile/ui';

  group('profile UI contract', () {
    test('all profile screens retain optional app bar placeholders', () {
      for (final path in const [
        '$profileUiRoot/profile_screen.dart',
        '$profileUiRoot/edit_profile_screen.dart',
        '$profileUiRoot/security_screen.dart',
      ]) {
        final source = File(path).readAsStringSync();
        expect(source, contains('// final bool showAppBar;'), reason: path);
        expect(source, contains('// this.showAppBar = true,'), reason: path);
        expect(source, contains('// appBar:'), reason: path);
      }
    });

    test('profile navigation preserves the originating route history', () {
      final source = File(
        '$profileUiRoot/profile_screen.dart',
      ).readAsStringSync();

      expect(source, contains('context.push(Routes.settingsEditProfile_)'));
      expect(source, contains('context.push(Routes.profileSecurity_)'));
      expect(source, isNot(contains('context.go(')));
    });

    test('security sections use the controller state contract', () {
      for (final path in const [
        '$profileUiRoot/security_screen.dart',
        '$profileUiRoot/widgets/security_sessions_section.dart',
        '$profileUiRoot/widgets/security_events_section.dart',
      ]) {
        final source = File(path).readAsStringSync();
        expect(source, contains('securityControllerProvider'), reason: path);
        expect(
          source,
          isNot(contains('securityRepositoryProvider')),
          reason: path,
        );
      }
    });

    test('profile UI does not render raw exception strings', () {
      for (final entity in Directory(profileUiRoot).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final source = entity.readAsStringSync();
        expect(
          source,
          isNot(matches(RegExp(r'Text\([^)]*(?:error|exception)\.toString'))),
          reason: entity.path,
        );
        expect(
          source,
          isNot(contains('AuthErrorBanner(message: state.sectionError!')),
          reason: entity.path,
        );
      }
    });

    test('every localized profile message exists in all supported ARBs', () {
      final usedKeys = <String>{};
      final keyPattern = RegExp(r'\bl10n\.([A-Za-z][A-Za-z0-9_]*)');

      for (final entity in Directory(profileUiRoot).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final source = entity.readAsStringSync();
        usedKeys.addAll(
          keyPattern.allMatches(source).map((match) => match.group(1)!),
        );
      }

      for (final path in const [
        'lib/l10n/app_en.arb',
        'lib/l10n/app_de.arb',
        'lib/l10n/app_ar.arb',
      ]) {
        final messages =
            jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
        final missing = usedKeys.where((key) => !messages.containsKey(key));
        expect(missing, isEmpty, reason: '$path is missing $missing');
      }
    });
  });
}
