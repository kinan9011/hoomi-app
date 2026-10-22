import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';

void main() {
  final resolver = ConflictResolver();

  // The item LWW / delete-vs-edit verdicts were removed: stale writes are
  // now rejected by the server (If-Match) and resolved by the user — see
  // sync_engine_version_conflict_test.dart and conflict_resolution_service_test.dart.

  group('ConflictResolver.resolvePhysicalCounter', () {
    test('standard spool /use: server consumed more, local also consumed', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 80,
        baselineValue: 95,
      );
      expect(r, isA<AdditiveMerge>());
      final merge = r as AdditiveMerge;
      expect(merge.localDelta, closeTo(-15, 1e-9));
      expect(merge.mergedValue, closeTo(85, 1e-9));
      expect(merge.serverValue, 100);
      expect(merge.localValue, 80);
      expect(merge.baselineValue, 95);
    });

    test('local-only delta: merged == local', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 105,
        baselineValue: 100,
      );
      final merge = r as AdditiveMerge;
      expect(merge.mergedValue, 105);
      expect(merge.localDelta, 5);
    });

    test('zero deltas: merged == currentServerValue (still additiveMerge)', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 100,
        baselineValue: 100,
      );
      final merge = r as AdditiveMerge;
      expect(merge.mergedValue, 100);
      expect(merge.localDelta, 0);
    });

    test('null baselineValue: retryNextCycle (D-12)', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 80,
        baselineValue: null,
      );
      expect(r, isA<RetryNextCycle>());
    });

    test('idempotency key is carried into the result', () {
      final r = resolver.resolvePhysicalCounter(
        currentServerValue: 100,
        localValue: 80,
        baselineValue: 95,
        idempotencyKey: 'idem-abc',
      );
      final merge = r as AdditiveMerge;
      expect(merge.idempotencyKey, 'idem-abc');
    });

    test('negative and positive deltas both honor merged = server + delta', () {
      final cases = [
        (server: 50.0, local: 30.0, baseline: 40.0, expected: 40.0),
        (server: 50.0, local: 60.0, baseline: 50.0, expected: 60.0),
        (server: 0.0, local: -5.0, baseline: 0.0, expected: -5.0),
        (server: 1000.5, local: 800.0, baseline: 950.0, expected: 850.5),
      ];
      for (final c in cases) {
        final r = resolver.resolvePhysicalCounter(
          currentServerValue: c.server,
          localValue: c.local,
          baselineValue: c.baseline,
        );
        final merge = r as AdditiveMerge;
        expect(
          merge.mergedValue,
          closeTo(c.expected, 1e-9),
          reason: 'server=${c.server} local=${c.local} baseline=${c.baseline}',
        );
      }
    });

    test(
      'naive sum != merged (D-12 guard against absolute-cumulative sum)',
      () {
        final naive = 80.0 + 100.0;
        final r = resolver.resolvePhysicalCounter(
          currentServerValue: 100,
          localValue: 80,
          baselineValue: 95,
        );
        final merged = (r as AdditiveMerge).mergedValue;
        expect(merged, isNot(closeTo(naive, 1e-9)));
      },
    );
  });
}
