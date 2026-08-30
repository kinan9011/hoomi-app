import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/generated/manifest.dart';
import 'package:hoomi_app/core/routing/module_drawer.dart';

void main() {
  group('drawerEntries()', () {
    test('returns all showInDrawer entries when enabled is null', () {
      final entries = drawerEntries();
      // Must contain at least the drawer-visible primary destinations.
      expect(entries.any((r) => r.id == 'pantryRoot'), isTrue);
      expect(entries.any((r) => r.id == 'utilitiesRoot'), isTrue);
      expect(entries.any((r) => r.id == 'expensesRoot'), isTrue);
    });

    test('drops entries for disabled modules', () {
      // Core modules only (inventory, locations, tags, scanner) — utilities
      // and expenses are NOT enabled.
      final enabled = <String>{'inventory', 'locations', 'tags', 'scanner'};
      final entries = drawerEntries(enabled: enabled);

      // Disabled modules must not appear.
      expect(entries.any((r) => r.id == 'utilitiesRoot'), isFalse);
      expect(entries.any((r) => r.id == 'expensesRoot'), isFalse);
      expect(entries.any((r) => r.id == 'subscriptionTrackerRoot'), isFalse);
      expect(entries.any((r) => r.id == 'printingRoot'), isFalse);
      expect(entries.any((r) => r.id == 'pantryRoot'), isFalse);
      expect(entries.any((r) => r.id == 'shoppingRoot'), isFalse);
      expect(entries.any((r) => r.id == 'recipesRoot'), isFalse);

      // Core-only has no showInDrawer module roots to render — the drawer
      // surfaces just the bottom-nav shell destinations.
      expect(entries, isEmpty);
    });

    test(
      'pantry drawer entry passes when food/shopping/recipes is enabled',
      () {
        final enabled = <String>{
          'inventory',
          'locations',
          'tags',
          'scanner',
          'food',
        };
        final entries = drawerEntries(enabled: enabled);
        expect(entries.any((r) => r.id == 'pantryRoot'), isTrue);
      },
    );

    test(
      'pantry drawer entry is hidden when no pantry-related module is enabled',
      () {
        final enabled = <String>{'inventory', 'locations', 'tags', 'scanner'};
        final entries = drawerEntries(enabled: enabled);
        expect(entries.any((r) => r.id == 'pantryRoot'), isFalse);
      },
    );

    test('threeDPrinting drawer entry requires printing id', () {
      // Manifest uses 'threeDPrinting' module string but HoomiModule id is
      // 'printing' — the filter maps between them.
      final enabledWithPrinting = <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'printing',
      };
      final enabledWithout = <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
      };
      expect(
        drawerEntries(
          enabled: enabledWithPrinting,
        ).any((r) => r.id == 'printingRoot'),
        isTrue,
      );
      expect(
        drawerEntries(
          enabled: enabledWithout,
        ).any((r) => r.id == 'printingRoot'),
        isFalse,
      );
    });

    test('wardrobe drawer entry requires the wardrobe module id', () {
      final enabledWithWardrobe = <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
        'wardrobe',
      };
      final enabledWithout = <String>{
        'inventory',
        'locations',
        'tags',
        'scanner',
      };
      expect(
        drawerEntries(
          enabled: enabledWithWardrobe,
        ).any((r) => r.id == 'wardrobeRoot'),
        isTrue,
      );
      expect(
        drawerEntries(
          enabled: enabledWithout,
        ).any((r) => r.id == 'wardrobeRoot'),
        isFalse,
        reason: 'wardrobe must never be always-allowed like a core module',
      );
      // Enabling an unrelated module must not leak wardrobe visibility.
      expect(
        drawerEntries(
          enabled: <String>{...enabledWithout, 'food', 'recipes'},
        ).any((r) => r.id == 'wardrobeRoot'),
        isFalse,
      );
    });
  });

  test(
    'manifest drawer consistency: every showInDrawer route exists in manifest',
    () {
      final ids = routeManifest.map((r) => r.id).toSet();
      final drawerIds = drawerEntries().map((r) => r.id).toSet();
      final missing = drawerIds.difference(ids);
      expect(
        missing,
        isEmpty,
        reason: 'drawer entries missing from manifest: $missing',
      );
    },
  );
}
