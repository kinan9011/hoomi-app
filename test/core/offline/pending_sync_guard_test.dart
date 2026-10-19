import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/pending_sync_exception.dart';
import 'package:hoomi_app/core/offline/pending_sync_guard.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';

void main() {
  group('PendingSyncGuard', () {
    late PendingSyncRegistry registry;
    late PendingSyncGuard guard;

    setUp(() {
      registry = PendingSyncRegistry();
      guard = PendingSyncGuard(registry);
    });

    tearDown(() async {
      await registry.dispose();
    });

    test('allows server-shaped ids', () {
      expect(() => guard.assertReady('item-123'), returnsNormally);
      expect(guard.isPending('item-123'), isFalse);
    });

    test('blocks client- prefixed ids', () {
      expect(
        () => guard.assertReady('client-abc123'),
        throwsA(isA<PendingSyncException>()),
      );
      expect(guard.isPending('client-abc123'), isTrue);
    });

    test('blocks server ids that are in the pending registry', () async {
      registry.markPending('item-pending');
      expect(
        () => guard.assertReady('item-pending'),
        throwsA(isA<PendingSyncException>()),
      );
      expect(guard.isPending('item-pending'), isTrue);
    });

    test('isPending is correct for both client- and registry-paths', () {
      expect(guard.isPending('client-abc'), isTrue);
      expect(guard.isPending('server-id'), isFalse);
      registry.markPending('server-id-2');
      expect(guard.isPending('server-id-2'), isTrue);
    });

    test('PendingSyncException carries the entity id', () {
      final ex = PendingSyncException('client-xyz');
      expect(ex.entityId, 'client-xyz');
      expect(ex.toString(), contains('client-xyz'));
      expect(ex.toString(), contains('pending sync'));
    });
  });
}
