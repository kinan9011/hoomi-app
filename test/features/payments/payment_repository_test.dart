import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PaymentRepository', () {
    test(
      'fetchSubscriptionStatus calls GET /subscription/status',
      () {},
      skip: 'Wave 0 stub',
    );

    test('surfaces AppException on Dio error', () {}, skip: 'Wave 0 stub');

    test(
      'restorePurchases calls InAppPurchase.instance.restorePurchases on mobile',
      () {},
      skip: 'Wave 0 stub',
    );
  });
}
