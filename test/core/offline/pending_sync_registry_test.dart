import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';

void main() {
  group('PendingSyncRegistry', () {
    late PendingSyncRegistry registry;

    setUp(() {
      registry = PendingSyncRegistry();
    });

    tearDown(() async {
      await registry.dispose();
    });

    test('markPending + isPending returns true', () async {
      registry.markPending('client-abc');
      expect(registry.isPending('client-abc'), isTrue);
    });

    test('clear + isPending returns false', () async {
      registry.markPending('client-abc');
      registry.clear('client-abc');
      expect(registry.isPending('client-abc'), isFalse);
    });

    test('markPending is idempotent (set semantics)', () async {
      final emissions = <void>[];
      final sub = registry.stream.listen(emissions.add);

      registry.markPending('client-abc');
      registry.markPending('client-abc');
      registry.markPending('client-abc');

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sub.cancel();

      expect(emissions, hasLength(1));
    });

    test('clear is idempotent — no emission when id not present', () async {
      final emissions = <void>[];
      final sub = registry.stream.listen(emissions.add);

      registry.clear('client-abc');

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sub.cancel();

      expect(emissions, isEmpty);
    });

    test('hydrate adds multiple ids', () async {
      registry.hydrate({'client-a', 'client-b'});
      expect(registry.isPending('client-a'), isTrue);
      expect(registry.isPending('client-b'), isTrue);
      expect(registry.pendingIds.length, 2);
    });

    test('hydrate emits at most one event for the batch', () async {
      final emissions = <void>[];
      final sub = registry.stream.listen(emissions.add);

      registry.hydrate({'a', 'b', 'c'});

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await sub.cancel();

      expect(emissions, hasLength(1));
    });

    test('stream is broadcast — multiple listeners supported', () async {
      final a = <void>[];
      final b = <void>[];
      final subA = registry.stream.listen(a.add);
      final subB = registry.stream.listen(b.add);

      registry.markPending('client-x');

      await Future<void>.delayed(const Duration(milliseconds: 5));
      await subA.cancel();
      await subB.cancel();

      expect(a, hasLength(1));
      expect(b, hasLength(1));
    });
  });
}
