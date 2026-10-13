import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/conflict_record_store.dart';
import 'package:hoomi_app/core/offline/conflict_resolver.dart';

void main() {
  final resolver = ConflictResolver();

  group('ConflictResolver.resolveItemUpdate', () {
    test('server newer: returns lwwServerNewer with server snapshot', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        localMutationAt: DateTime.utc(2026, 7, 3),
        serverUpdatedAt: DateTime.utc(2026, 7, 5),
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<LwwServerNewer>());
      expect(r.kind, ConflictKind.lwwServerNewer);
      expect(r.winner, ResolutionWinner.server);
      expect(r.resolvedSnapshotJson, '{"name":"Server"}');
      expect(r.replayLocal, isFalse);
    });

    test('local newer: returns lwwLocalNewer with replayLocal=true', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 5),
        localMutationAt: DateTime.utc(2026, 7, 5),
        serverUpdatedAt: DateTime.utc(2026, 7, 3),
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<LwwLocalNewer>());
      expect(r.kind, ConflictKind.lwwLocalNewer);
      expect(r.winner, ResolutionWinner.local);
      expect(r.replayLocal, isTrue);
      expect(r.resolvedSnapshotJson, '{"name":"Server"}');
    });

    test('equal timestamps and identical content: convergedSync', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        localMutationAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        serverUpdatedAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        serverSnapshotJson: '{"name":"Same"}',
        localSnapshotJson: '{"name":"Same"}',
      );
      expect(r, isA<ConvergedSync>());
    });

    // Regression: this used to resolve to LwwServerNewer, silently
    // discarding every offline edit of an item nobody else touched.
    test('server unchanged since baseline, differing content: ordinary sync '
        'replays the local edit without a trace (D-05)', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        localMutationAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        serverUpdatedAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<OrdinarySync>());
      expect(r.replayLocal, isTrue);
      expect(r.kind, isNull);
    });

    test('null baselineUpdatedAt with differing content: server fallback', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: null,
        localMutationAt: DateTime.utc(2026, 7, 3),
        serverUpdatedAt: DateTime.utc(2026, 7, 5),
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<LwwServerNewer>());
    });

    test('null serverUpdatedAt with differing content: server fallback', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        localMutationAt: DateTime.utc(2026, 7, 3),
        serverUpdatedAt: null,
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<LwwServerNewer>());
    });

    test('null serverUpdatedAt with identical content: convergedSync', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        localMutationAt: DateTime.utc(2026, 7, 3),
        serverUpdatedAt: null,
        serverSnapshotJson: '{"name":"Same"}',
        localSnapshotJson: '{"name":"Same"}',
      );
      expect(r, isA<ConvergedSync>());
    });

    test('server 404 with pending local edit: serverDeletedLocalEdited', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        localMutationAt: DateTime.utc(2026, 7, 3),
        serverUpdatedAt: null,
        serverSnapshotJson: null,
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<ServerDeletedLocalEdited>());
      expect(r.kind, ConflictKind.serverDeletedLocalEdited);
      expect(r.applyDelete, isTrue);
    });

    test('transient fetch failure: retryNextCycle (T-161-04)', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        localMutationAt: DateTime.utc(2026, 7, 3),
        serverUpdatedAt: null,
        serverSnapshotJson: null,
        localSnapshotJson: '{"name":"Local"}',
        fetchFailed: true,
      );
      expect(r, isA<RetryNextCycle>());
    });

    test('baseline < server < local: still lwwServerNewer (T-161-03)', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        localMutationAt: DateTime.utc(2026, 7, 5),
        serverUpdatedAt: DateTime.utc(2026, 7, 3),
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{"name":"Local"}',
      );
      expect(r, isA<LwwServerNewer>());
    });

    test('baseline == serverUpdatedAt and content matches: convergedSync even '
        'when local is newer', () {
      final r = resolver.resolveItemUpdate(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        localMutationAt: DateTime.utc(2026, 7, 5),
        serverUpdatedAt: DateTime.utc(2026, 7, 1, 12, 0, 0),
        serverSnapshotJson: '{"name":"Same"}',
        localSnapshotJson: '{"name":"Same"}',
      );
      expect(r, isA<ConvergedSync>());
    });
  });

  group('ConflictResolver.resolveItemDelete', () {
    test('server missing: convergedSync (both deleted, D-09)', () {
      final r = resolver.resolveItemDelete(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        serverSnapshotJson: null,
        localSnapshotJson: '{}',
      );
      expect(r, isA<ConvergedSync>());
    });

    test('server has content: localDeletedServerEdited', () {
      final r = resolver.resolveItemDelete(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        serverSnapshotJson: '{"name":"Server"}',
        localSnapshotJson: '{}',
      );
      expect(r, isA<LocalDeletedServerEdited>());
      expect(r.kind, ConflictKind.localDeletedServerEdited);
      expect(r.applyDelete, isTrue);
      expect(r.winner, ResolutionWinner.local);
    });

    test('transient fetch failure: retryNextCycle (T-161-04)', () {
      final r = resolver.resolveItemDelete(
        baselineUpdatedAt: DateTime.utc(2026, 7, 1),
        serverSnapshotJson: null,
        localSnapshotJson: '{}',
        fetchFailed: true,
      );
      expect(r, isA<RetryNextCycle>());
    });
  });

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
