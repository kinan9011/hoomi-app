import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  const adminUiRoot = 'lib/features/admin/ui';
  const screenPaths = [
    '$adminUiRoot/admin_ai_screen.dart',
    '$adminUiRoot/admin_auth_screen.dart',
    '$adminUiRoot/admin_backup_screen.dart',
    '$adminUiRoot/admin_branding_screen.dart',
    '$adminUiRoot/admin_collections_screen.dart',
    '$adminUiRoot/admin_instance_settings_screen.dart',
    '$adminUiRoot/admin_landing_page_screen.dart',
    '$adminUiRoot/admin_mcp_config_screen.dart',
    '$adminUiRoot/admin_modules_screen.dart',
    '$adminUiRoot/admin_shell.dart',
    '$adminUiRoot/admin_subscriptions_screen.dart',
    '$adminUiRoot/admin_support_links_screen.dart',
    '$adminUiRoot/admin_unblock_screen.dart',
    '$adminUiRoot/admin_users_screen.dart',
  ];

  group('admin UI contract', () {
    test('all admin screens retain optional app bar placeholders', () {
      for (final path in screenPaths) {
        final source = File(path).readAsStringSync();
        expect(source, contains('// final bool showAppBar;'), reason: path);
        expect(source, contains('// this.showAppBar = true,'), reason: path);
        expect(source, contains('// appBar:'), reason: path);
      }
    });

    test('admin destinations expose a One UI viewing area', () {
      for (final path in screenPaths.where(
        (path) => !path.endsWith('admin_shell.dart'),
      )) {
        final source = File(path).readAsStringSync();
        expect(
          source,
          anyOf(
            contains('AdminSectionBody('),
            contains('HoomiOneUiViewingHeader('),
          ),
          reason: path,
        );
      }
    });

    test('admin shell uses scroll-safe navigation for all destinations', () {
      final source = File('$adminUiRoot/admin_shell.dart').readAsStringSync();
      // Hub pattern: the sidebar/drawer menu is a scrolling ListView of
      // shared NavRow rows (was a Material NavigationDrawer).
      expect(source, contains('NavRow('));
      expect(source, isNot(contains('NavigationDrawer(')));
      expect(source, isNot(contains('NavigationRail(')));
    });

    test('admin UI does not expose raw backend failures', () {
      for (final entity in Directory(adminUiRoot).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final source = entity.readAsStringSync();
        expect(
          source,
          isNot(contains('ErrorView(message: e.toString())')),
          reason: entity.path,
        );
        expect(
          source,
          isNot(contains('AuthErrorBanner(message: state.sectionError!')),
          reason: entity.path,
        );
      }
    });

    test('admin UI remains compilable for Flutter web', () {
      for (final entity in Directory(adminUiRoot).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        expect(
          entity.readAsStringSync(),
          isNot(contains("import 'dart:io';")),
          reason: entity.path,
        );
      }
    });

    test('settings and profile UI do not depend on admin implementation', () {
      for (final root in const [
        'lib/features/settings/ui',
        'lib/features/profile/ui',
      ]) {
        for (final entity in Directory(root).listSync(recursive: true)) {
          if (entity is! File || !entity.path.endsWith('.dart')) continue;
          final source = entity.readAsStringSync();
          expect(
            source,
            isNot(contains('features/admin/')),
            reason: entity.path,
          );
          expect(
            source,
            isNot(contains('adminRepositoryProvider')),
            reason: entity.path,
          );
        }
      }
    });

    test('every localized admin message exists in all supported ARBs', () {
      final usedKeys = <String>{};
      final keyPattern = RegExp(r'\bl10n\.([A-Za-z][A-Za-z0-9_]*)');

      for (final entity in Directory(adminUiRoot).listSync(recursive: true)) {
        if (entity is! File || !entity.path.endsWith('.dart')) continue;
        final source = entity.readAsStringSync();
        usedKeys.addAll(
          keyPattern.allMatches(source).map((match) => match.group(1)!),
        );
      }
      usedKeys.remove('localeName');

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
