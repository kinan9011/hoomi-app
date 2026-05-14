import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SubscriptionGuard', () {
    test('renders child when tier is sufficient', () {}, skip: 'Wave 0 stub');

    test(
      'renders upgrade prompt when tier insufficient',
      () {},
      skip: 'Wave 0 stub',
    );

    test('renders SizedBox on AsyncLoading', () {}, skip: 'Wave 0 stub');

    test('renders child on AsyncError (fail open)', () {}, skip: 'Wave 0 stub');

    test(
      'drawer entries wrapped with SubscriptionGuard premium gate',
      () {},
      skip: 'Wave 0 stub',
    );
  });
}
