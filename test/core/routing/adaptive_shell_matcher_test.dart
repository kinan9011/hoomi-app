import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/adaptive_shell.dart';

/// routeChrome / chromeVariantFor describe the chrome the *shell* draws.
/// Screens that build their own AppBar get none, so the two never stack.
void main() {
  group('routeChrome — shell chrome only where the screen has none', () {
    test('home tabs without their own AppBar get the module bar', () {
      expect(chromeVariantFor('/dashboard'), ChromeVariant.moduleBar);
      expect(chromeVariantFor('/items'), ChromeVariant.moduleBar);
      expect(chromeVariantFor('/settings'), ChromeVariant.moduleBar);
      expect(chromeVariantFor('/more'), ChromeVariant.moduleBar);
      expect(chromeVariantFor('/pantry'), ChromeVariant.moduleBar);
    });

    test('screens with their own AppBar get no shell AppBar', () {
      for (final path in [
        '/locations',
        '/tags',
        '/tags/3fa1-dead-beef-0000',
        '/items/abc-123',
        '/utilities/meters/abc-123',
        '/wardrobe',
        '/wardrobe/looks',
        '/templates',
        '/reports',
        '/settings/modules',
      ]) {
        expect(chromeVariantFor(path), ChromeVariant.none, reason: path);
      }
    });

    test('deep screens without their own AppBar get the shell back bar', () {
      expect(
        chromeVariantFor('/expenses/wallets/abc-123'),
        ChromeVariant.backButton,
      );
      expect(
        chromeVariantFor('/shopping/stores/new'),
        ChromeVariant.backButton,
      );
    });

    test('recipe create/edit draw their own AppBar (no shell bar)', () {
      expect(chromeVariantFor('/recipes/new'), ChromeVariant.none);
      expect(chromeVariantFor('/recipes/abc-123/edit'), ChromeVariant.none);
    });

    test('barcode-scan resolves its own spec, not pantry food :id', () {
      expect(chromeVariantFor('/scan/food'), ChromeVariant.none);
    });

    test('unknown route falls back to drawer + no back', () {
      final chrome = routeChrome('/no-such-route-xyz');
      expect(chrome.showDrawer, isTrue);
      expect(chrome.showBackButton, isFalse);
    });
  });

  group('isShellRoute / isBranchRoot', () {
    test('module screens live in the shell', () {
      for (final path in [
        '/expenses',
        '/expenses/budgets',
        '/trash',
        '/templates',
        '/calendar',
        '/reports',
        '/maintenance',
        '/settings/members',
      ]) {
        expect(isShellRoute(path), isTrue, reason: path);
      }
    });

    test('standalone pages are pushed over the shell', () {
      expect(isShellRoute('/notifications'), isFalse);
      expect(isShellRoute('/scan/food'), isFalse);
      expect(isShellRoute('/no-such-route-xyz'), isFalse);
    });

    test('branch roots vs. pages below them', () {
      expect(isBranchRoot('/expenses'), isTrue);
      expect(isBranchRoot('/wardrobe'), isTrue);
      expect(isBranchRoot('/expenses/budgets'), isFalse);
      expect(isBranchRoot('/items/abc-123'), isFalse);
    });
  });
}
