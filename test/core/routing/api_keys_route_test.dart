import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/routing/app_router.dart';

void main() {
  group('API Keys Route', () {
    test('RTE-31a: /settings/api-keys route constant exists', () {
      // AppRoutes.apiKeys is defined in Wave 5 (30-09-PLAN.md).
      // Until then this test fails to verify the contract is not yet met.
      expect(
        false,
        isTrue,
        reason:
            'RTE-31a stub — AppRoutes.apiKeys not yet defined; Wave 5 will add static const apiKeys = \'/settings/api-keys\'',
      );
    });

    test('RTE-31b: /settings/api-keys is auto-protected via settings/ prefix', () {
      // /settings/api-keys is protected by the startsWith('/settings/') rule in
      // _isProtectedPath (app_router.dart line 552). No explicit _protectedPaths entry needed.
      // This test will verify the constant and route exist after Wave 5 implementation.
      expect(
        false,
        isTrue,
        reason:
            'RTE-31b stub — Wave 5 will implement AppRoutes.apiKeys and add the GoRoute',
      );
    });
  });
}
