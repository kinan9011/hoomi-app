import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';

void main() {
  final resolver = ConflictResolver();

  group('spool /use additive merge (D-11)', () {
    test(
      'server consumed more, local also consumed: merged = server + delta',
      () {
        final r = resolver.resolvePhysicalCounter(
          currentServerValue: 100,
          localValue: 80,
          baselineValue: 95,
        );
        final merge = r as AdditiveMerge;
        expect(merge.localDelta, closeTo(-15, 1e-9));
        expect(merge.mergedValue, closeTo(85, 1e-9));
      },
    );

    test('server only consumed: merged = currentServerValue', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 100,
        baselineValue: 100,
      );
      final merge = r as AdditiveMerge;
      expect(merge.localDelta, 0);
      expect(merge.mergedValue, 100);
    });

    test('local only consumed: merged = localValue', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 95,
        baselineValue: 100,
      );
      final merge = r as AdditiveMerge;
      expect(merge.localDelta, -5);
      expect(merge.mergedValue, 95);
    });
  });

  group('spool /measure additive merge (D-11)', () {
    test(
      'gross reading captures baseline; delta applied against server total',
      () {
        // Baseline 100g at enqueue. Local measure reports 92g. Server has
        // already moved on to 88g independently. The merged value is
        // 88 + (92 - 100) = 80g — the local 8g consumption is applied to
        // the live server total, not summed absolutely.
        final r = resolver.resolvePhysicalCounter(
          currentServerValue: 88,
          localValue: 92,
          baselineValue: 100,
        );
        final merge = r as AdditiveMerge;
        expect(merge.localDelta, closeTo(-8, 1e-9));
        expect(merge.mergedValue, closeTo(80, 1e-9));
      },
    );
  });

  group('utility meter reading additive merge (D-12)', () {
    test('cumulative reading applied as delta, never absolute sum', () {
      // Meter baseline 100. Local adds 5 (cumulative 105). Server moved
      // to 102. Merged = 102 + 5 = 107 — NOT 105 + 102 = 207.
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 102,
        localValue: 105,
        baselineValue: 100,
      );
      final merge = r as AdditiveMerge;
      expect(merge.mergedValue, closeTo(107, 1e-9));
      expect(merge.localDelta, 5);
      // Guard: the merged value is NOT the sum of two absolutes.
      expect(merge.mergedValue, isNot(closeTo(207, 1e-9)));
    });

    test('null baseline: retryNextCycle (D-12 fallback)', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 105,
        baselineValue: null,
      );
      expect(r, isA<RetryNextCycle>());
    });
  });

  group('idempotency key propagation (D-13)', () {
    test('key is carried into the verdict for engine dedup', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 80,
        baselineValue: 95,
        idempotencyKey: 'idem-spool-123',
      );
      final merge = r as AdditiveMerge;
      expect(merge.idempotencyKey, 'idem-spool-123');
    });

    test('null key is allowed; the engine can still dedup by record id', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 80,
        baselineValue: 95,
      );
      final merge = r as AdditiveMerge;
      expect(merge.idempotencyKey, isNull);
    });
  });

  group('parameterized delta coverage', () {
    final cases = [
      (server: 50.0, local: 30.0, baseline: 40.0, expected: 40.0),
      (server: 50.0, local: 60.0, baseline: 50.0, expected: 60.0),
      (server: 0.0, local: -5.0, baseline: 0.0, expected: -5.0),
      (server: 1000.5, local: 800.0, baseline: 950.0, expected: 850.5),
      (server: 1.0, local: 1.0, baseline: 1.0, expected: 1.0),
    ];
    for (final c in cases) {
      test(
        'merged = ${c.server} + (${c.local} - ${c.baseline}) = ${c.expected}',
        () {
          final r = resolver.resolvePhysicalCounter(
            currentServerValue: c.server,
            localValue: c.local,
            baselineValue: c.baseline,
          );
          expect((r as AdditiveMerge).mergedValue, closeTo(c.expected, 1e-9));
        },
      );
    }
  });
}
