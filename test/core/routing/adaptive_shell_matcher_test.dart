import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';

void main() {
  group('routeChrome — NAV-01/02/03/04 most-specific match', () {
    test('detail route /tags/<uuid> resolves the tagDetail spec (back, no drawer)', () {
      final chrome = routeChrome('/tags/3fa1-dead-beef-0000');
      expect(chrome.showBackButton, isTrue);
      expect(chrome.showDrawer, isFalse);
    });

    test('list route /tags resolves the tags spec (drawer, no back)', () {
      final chrome = routeChrome('/tags');
      expect(chrome.showDrawer, isTrue);
      expect(chrome.showBackButton, isFalse);
    });

    test('primary fullscreen+drawer /items still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/items');
      expect(chrome.showDrawer, isTrue,
          reason: 'fullscreen routes with showDrawer:true must keep drawer');
    });

    test('primary fullscreen+drawer /locations still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/locations');
      expect(chrome.showDrawer, isTrue);
    });

    test('primary fullscreen+drawer /settings still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/settings');
      expect(chrome.showDrawer, isTrue);
    });

    test('primary fullscreen+drawer /more still shows drawer (NAV-03)', () {
      final chrome = routeChrome('/more');
      expect(chrome.showDrawer, isTrue);
    });

    test('barcode-scan resolves its own spec, not absorbed by pantry food :id', () {
      final chrome = routeChrome('/pantry/food/barcode-scan');
      expect(chrome.showDrawer, isFalse);
      expect(chrome.showBackButton, isFalse);
      expect(isFullscreen('/pantry/food/barcode-scan'), isTrue);
    });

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
  });

  group('isFullscreen — most-specific match', () {
    test('detail routes are not fullscreen (chrome on)', () {
      expect(isFullscreen('/tags/abc-123'), isFalse);
      expect(isFullscreen('/items/abc-123'), isFalse);
    });

    test('barcode-scan is fullscreen', () {
      expect(isFullscreen('/pantry/food/barcode-scan'), isTrue);
    });

    test('primary landing routes (items/locations/etc) are fullscreen', () {
      expect(isFullscreen('/items'), isTrue);
      expect(isFullscreen('/locations'), isTrue);
      expect(isFullscreen('/settings'), isTrue);
      expect(isFullscreen('/more'), isTrue);
    });

    test('unknown route is not fullscreen', () {
      expect(isFullscreen('/xyz'), isFalse);
    });
  });
}
