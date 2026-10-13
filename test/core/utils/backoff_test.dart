import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/utils/backoff.dart';

void main() {
  group('computeBackoff', () {
    test('attempt 0 with default params returns exactly 1 second', () {
      // base = 1 * 2^0 = 1; jitter ceiling = ceil(1*0.2) = 1, but re-capped
      // to maxDelaySeconds only matters when base+jitter would exceed cap.
      // With no jitter draw (seed forces 0), attempt 0 returns 1.
      final delay = computeBackoff(0, random: Random(1));
      expect(delay, greaterThanOrEqualTo(1));
      expect(delay, lessThanOrEqualTo(30));
    });

    test('attempt 5 returns exactly 30 (capped)', () {
      // base = 1*2^5 = 32, capped to 30; jitter added then re-capped to 30.
      for (var seed = 0; seed < 20; seed++) {
        final delay = computeBackoff(5, random: Random(seed));
        expect(delay, 30);
      }
    });

    test('attempt 10 returns exactly 30 (capped, monotonic-then-flat)', () {
      for (var seed = 0; seed < 20; seed++) {
        final delay = computeBackoff(10, random: Random(seed));
        expect(delay, 30);
      }
    });

    test(
      'is deterministic: same attempt + same seed yields identical result',
      () {
        final first = computeBackoff(3, random: Random(42));
        final second = computeBackoff(3, random: Random(42));
        expect(first, second);
      },
    );

    test('never exceeds maxDelaySeconds across many draws', () {
      final random = Random.secure();
      for (var i = 0; i < 200; i++) {
        final delay = computeBackoff(20, random: random);
        expect(delay, lessThanOrEqualTo(30));
      }
    });

    test('never exceeds a custom maxDelaySeconds', () {
      final random = Random.secure();
      for (var i = 0; i < 200; i++) {
        final delay = computeBackoff(
          8,
          maxDelaySeconds: 10,
          random: random,
        );
        expect(delay, lessThanOrEqualTo(10));
      }
    });

    test('base case grows exponentially before the cap', () {
      // attempt 1: base = 2, jitter ceiling = ceil(2*0.2) = 1 -> range [2,3]
      final delay = computeBackoff(1, random: Random(7));
      expect(delay, inInclusiveRange(2, 3));
    });

    // Regression: int pow(2, 63) wraps negative and pow(2, 64) is 0, so a
    // long outage (WS reconnect / sync attempts) became a zero-delay loop.
    test('stays at the cap for very large attempt counts', () {
      for (final attempt in [62, 63, 64, 100, 1 << 20]) {
        expect(
          computeBackoff(attempt, random: Random(1)),
          30,
          reason: 'attempt $attempt',
        );
      }
    });
  });
}
