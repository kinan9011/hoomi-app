import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';

void main() {
  group('routeChrome — NAV-01/02/03/04 most-specific match', () {
    test(
      'detail route /tags/<uuid> resolves the tagDetail spec (back, no drawer)',
      () {
        final chrome = routeChrome('/tags/3fa1-dead-beef-0000');
        expect(chrome.showBackButton, isTrue);
        expect(chrome.showDrawer, isFalse);
      },
    );

    test('list route /tags resolves the tags spec (drawer, no back)', () {
      final chrome = routeChrome('/tags');
      expect(chrome.showDrawer, isTrue);
      expect(chrome.showBackButton, isFalse);
    });

    test('primary fullscreen+drawer /items still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/items');
      expect(
        chrome.showDrawer,
        isTrue,
        reason: 'fullscreen routes with showDrawer:true must keep drawer',
      );
    });

    test(
      'primary fullscreen+drawer /locations still shows drawer (NAV-03)',
      () {
        final chrome = routeChrome('/locations');
        expect(chrome.showDrawer, isTrue);
      },
    );

    test('primary fullscreen+drawer /settings still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/settings');
      expect(chrome.showDrawer, isTrue);
    });

    test('primary fullscreen+drawer /more still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/more');
      expect(chrome.showDrawer, isTrue);
    });

    test(
      'barcode-scan resolves its own spec, not absorbed by pantry food :id',
      () {
        final chrome = routeChrome('/scan/food');
        expect(chrome.showDrawer, isFalse);
        expect(chrome.showBackButton, isFalse);
      },
    );

    test('item detail /items/<uuid> shows back button (NAV-01/02)', () {
      final chrome = routeChrome('/items/abc-123');
      expect(chrome.showBackButton, isTrue);
      expect(chrome.showDrawer, isFalse);
    });

    test('meter detail /utilities/meters/<uuid> shows back button', () {
      final chrome = routeChrome('/utilities/meters/abc-123');
      expect(chrome.showBackButton, isTrue);
      expect(chrome.showDrawer, isFalse);
    });

    test('unknown route falls back to drawer + no back', () {
      final chrome = routeChrome('/no-such-route-xyz');
      expect(chrome.showDrawer, isTrue);
      expect(chrome.showBackButton, isFalse);
    });

    test('chromeVariantFor /items/<uuid> returns backButton', () {
      expect(chromeVariantFor('/items/abc-123'), ChromeVariant.backButton);
    });

    test('chromeVariantFor /items returns moduleBar (primary with drawer)', () {
      expect(chromeVariantFor('/items'), ChromeVariant.moduleBar);
    });

    test('chromeVariantFor /scan/food returns none', () {
      expect(chromeVariantFor('/scan/food'), ChromeVariant.none);
    });

    test('chromeVariantFor unknown route falls back to moduleBar', () {
      expect(chromeVariantFor('/no-such-route-xyz'), ChromeVariant.moduleBar);
    });

    test(
      'chromeVariantFor — route spread covers back, bar, none, fallback',
      () {
        expect(
          chromeVariantFor('/utilities/meters/abc-123'),
          ChromeVariant.backButton,
        );
        expect(chromeVariantFor('/tags'), ChromeVariant.moduleBar);
        expect(chromeVariantFor('/scan/food'), ChromeVariant.none);
        expect(chromeVariantFor('/no-such-route-xyz'), ChromeVariant.moduleBar);
      },
    );
  });
}
