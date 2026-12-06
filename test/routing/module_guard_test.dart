import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/auth_redirect.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';

void main() {
  group('isManifestModuleAllowed', () {
    test('core app sections are always allowed', () {
      const enabled = <String>{};
      for (final m in const [
        'dashboard',
        'items',
        'locations',
        'tags',
        'settings',
        'more',
        'profile',
        'appearance',
        'billing',
        'notifications',
        'apiKeys',
        'admin',
        'standalone',
        'footer',
      ]) {
        expect(
          isManifestModuleAllowed(m, enabled),
          isTrue,
          reason: '$m should always be allowed',
        );
      }
    });

    test('threeDPrinting module string maps to printing id', () {
      expect(isManifestModuleAllowed('threeDPrinting', const {}), isFalse);
      expect(isManifestModuleAllowed('threeDPrinting', {'printing'}), isTrue);
    });

    test(
      'pantry is allowed if any of food/supplies/shopping/recipes enabled',
      () {
        expect(isManifestModuleAllowed('pantry', const {}), isFalse);
        expect(isManifestModuleAllowed('pantry', {'food'}), isTrue);
        expect(isManifestModuleAllowed('pantry', {'supplies'}), isTrue);
        expect(isManifestModuleAllowed('pantry', {'shopping'}), isTrue);
        expect(isManifestModuleAllowed('pantry', {'recipes'}), isTrue);
      },
    );

    test('pantry submodules check their own id', () {
      expect(isManifestModuleAllowed('food', {'food'}), isTrue);
      expect(isManifestModuleAllowed('food', {'recipes'}), isFalse);
      expect(isManifestModuleAllowed('supplies', {'supplies'}), isTrue);
      expect(isManifestModuleAllowed('supplies', {'food'}), isFalse);
    });

    test('unknown module id must be in enabled set', () {
      expect(isManifestModuleAllowed('expenses', const {}), isFalse);
      expect(isManifestModuleAllowed('expenses', {'expenses'}), isTrue);
    });

    test('wardrobe module id must be in enabled set (never core-allowed)', () {
      expect(isManifestModuleAllowed('wardrobe', const {}), isFalse);
      expect(isManifestModuleAllowed('wardrobe', {'wardrobe'}), isTrue);
      expect(
        isManifestModuleAllowed('wardrobe', {'food', 'recipes'}),
        isFalse,
        reason: 'enabling unrelated modules must not leak wardrobe access',
      );
    });
  });

  group('moduleRedirectForPath', () {
    test(
      'redirects /utilities to /dashboard when utilities module is disabled',
      () {
        final result = moduleRedirectForPath('/utilities', const <String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
        });
        expect(result, '${Routes.dashboard_}?moduleOff=utilities');
      },
    );

    test('allows /utilities when utilities module is enabled', () {
      final result = moduleRedirectForPath('/utilities', <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'utilities',
      });
      expect(result, isNull);
    });

    test(
      'redirects /subscription-tracker when subscriptionTracker disabled',
      () {
        final result = moduleRedirectForPath(
          '/subscription-tracker',
          const <String>{'inventory', 'locations', 'tags', 'scanner'},
        );
        expect(result, '${Routes.dashboard_}?moduleOff=subscriptionTracker');
      },
    );

    test('always-allowed core paths are not gated', () {
      for (final path in const [
        '/dashboard',
        '/items',
        '/locations',
        '/tags',
        '/settings',
        '/more',
      ]) {
        final result = moduleRedirectForPath(path, const <String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
        });
        expect(result, isNull, reason: '$path should be allowed');
      }
    });

    test('/3d-printing routes map manifest "threeDPrinting" → "printing"', () {
      final disabledResult = moduleRedirectForPath(
        '/3d-printing',
        const <String>{'inventory', 'locations', 'tags', 'scanner'},
      );
      expect(disabledResult, startsWith(Routes.dashboard_));

      final enabledResult = moduleRedirectForPath('/3d-printing', <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'printing',
      });
      expect(enabledResult, isNull);
    });

    test(
      '/pantry routes pass when any of food/supplies/shopping/recipes enabled',
      () {
        final enabledResult = moduleRedirectForPath('/pantry', <String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
          'food',
        });
        expect(enabledResult, isNull);

        final disabledResult = moduleRedirectForPath(
          '/pantry/food',
          const <String>{'inventory', 'locations', 'tags', 'scanner'},
        );
        expect(disabledResult, startsWith(Routes.dashboard_));
      },
    );

    test('/pantry/food is gated by food module specifically '
        '(recipes-enabled user is still blocked)', () {
      // Important 3: pantry leak fix — subroutes resolve to their specific
      // submodule, not the umbrella 'pantry' id.
      final r = moduleRedirectForPath('/pantry/food', <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'recipes',
        'shopping',
        'supplies',
      });
      expect(r, startsWith(Routes.dashboard_));
    });

    test('/pantry/food passes when food module is enabled', () {
      final r = moduleRedirectForPath('/pantry/food/abc-123', <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'food',
      });
      expect(r, isNull);
    });

    test('/pantry/supplies is gated by supplies module', () {
      final blocked = moduleRedirectForPath('/pantry/supplies', const <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'food',
      });
      expect(blocked, startsWith(Routes.dashboard_));

      final ok = moduleRedirectForPath('/pantry/supplies', <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'supplies',
      });
      expect(ok, isNull);
    });

    test('subroute /pantry/food resolves to pantry module', () {
      final r = moduleRedirectForPath('/pantry/food/abc-123', const <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
      });
      expect(r, startsWith(Routes.dashboard_));
    });

    test(
      'redirects /wardrobe to /dashboard when wardrobe module is disabled',
      () {
        final result = moduleRedirectForPath('/wardrobe', const <String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
        });
        expect(result, startsWith(Routes.dashboard_));
      },
    );

    test('allows /wardrobe when wardrobe module is enabled', () {
      final result = moduleRedirectForPath('/wardrobe', <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'wardrobe',
      });
      expect(result, isNull);
    });

    test('wardrobe sub-routes (item detail, looks, lending) resolve to the '
        'wardrobe module and are gated the same as the root', () {
      const disabled = <String>{'inventory', 'locations', 'tags', 'scanner'};
      final enabled = <String>{...disabled, 'wardrobe'};

      for (final path in const [
        '/wardrobe/items/new',
        '/wardrobe/items/abc-123',
        '/wardrobe/items/abc-123/edit',
        '/wardrobe/today',
        '/wardrobe/looks',
        '/wardrobe/looks/def-456',
        '/wardrobe/looks/def-456/edit',
        '/wardrobe/calendar',
        '/wardrobe/lending',
        '/wardrobe/reports',
      ]) {
        expect(
          moduleRedirectForPath(path, disabled),
          startsWith(Routes.dashboard_),
          reason: '$path should be blocked when wardrobe is disabled',
        );
        expect(
          moduleRedirectForPath(path, enabled),
          isNull,
          reason: '$path should be allowed when wardrobe is enabled',
        );
      }
    });
  });
}
