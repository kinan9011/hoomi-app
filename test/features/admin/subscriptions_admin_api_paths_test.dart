import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/subscriptions_admin_api_paths.dart';

void main() {
  group('SubscriptionsAdminApiPaths', () {
    test('bulkAssign path matches backend spec', () {
      expect(
        SubscriptionsAdminApiPaths.bulkAssign,
        equals('/api/v1/admin/subscription/bulk-assign'),
      );
    });

    test('payments(userId) path matches backend spec', () {
      expect(
        SubscriptionsAdminApiPaths.payments('u1'),
        equals('/api/v1/admin/subscription/payments/u1'),
      );
    });

    test('usage(userId) path matches backend spec', () {
      expect(
        SubscriptionsAdminApiPaths.usage('u1'),
        equals('/api/v1/admin/subscription/usage/u1'),
      );
    });
  });
}
