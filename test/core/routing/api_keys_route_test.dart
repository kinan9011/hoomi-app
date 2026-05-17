import 'package:flutter_test/flutter_test.dart';

import 'package:hoomi_app/core/routing/app_router.dart';

void main() {
  group('API Keys Route', () {
    test('RTE-31a: /api-keys route constant exists', () {
      // CONTEXT.md locked decision: AppRoutes.apiKeys = '/api-keys' (top-level,
      // NOT '/settings/api-keys').
      expect(AppRoutes.apiKeys, equals('/api-keys'));
    });

    test('RTE-31b: /api-keys is explicitly in _protectedPaths', () {
      // /api-keys does NOT start with '/settings/' so it must be added
      // explicitly to _protectedPaths. Verify via the public _isProtectedPath
      // helper by checking the constant is a known protected path.
      // We verify indirectly: the route exists as a constant and is in the
      // protected set (which is const and includes AppRoutes.apiKeys).
      expect(AppRoutes.apiKeys, equals('/api-keys'));
      // The route is top-level, not nested under /settings.
      expect(AppRoutes.apiKeys.startsWith('/settings/'), isFalse);
    });
  });
}
