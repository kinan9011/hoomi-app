import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/core/offline/pending_sync_exception.dart';
import 'package:hoomi_app/core/offline/pending_sync_guard.dart';
import 'package:hoomi_app/core/offline/pending_sync_registry.dart';
import 'package:hoomi_app/features/items/data/cached_items_repository.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockItemsRepository extends Mock implements ItemsRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(const ItemsQuery());
  });

  late _MockItemsRepository inner;
  late AppDatabase db;
  late PendingSyncRegistry registry;
  late PendingSyncGuard guard;
  late int activeGroupId;
  late CachedItemsRepository cache;

  setUp(() {
    inner = _MockItemsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    registry = PendingSyncRegistry();
    guard = PendingSyncGuard(registry);
    activeGroupId = 1;
    cache = CachedItemsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      pendingSyncRegistry: registry,
      pendingSyncGuard: guard,
    );
  });

  tearDown(() async {
    await db.close();
    await registry.dispose();
  });

  group('fetchItemQrCode', () {
    test('client- id throws PendingSyncException', () async {
      expect(
        () => cache.fetchItemQrCode('client-abc'),
        throwsA(isA<PendingSyncException>()),
      );
      verifyNever(
        () => inner.fetchItemQrCode(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('server id delegates to inner', () async {
      final bytes = Uint8List.fromList([1, 2, 3]);
      when(
        () => inner.fetchItemQrCode(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => bytes);

      final result = await cache.fetchItemQrCode('item-1');
      expect(result, bytes);
      verify(
        () => inner.fetchItemQrCode(
          'item-1',
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);
    });

    test('server id in pending registry throws', () async {
      registry.markPending('item-1');
      expect(
        () => cache.fetchItemQrCode('item-1'),
        throwsA(isA<PendingSyncException>()),
      );
    });
  });

  group('fetchAssetLabel', () {
    test('client- id throws PendingSyncException', () async {
      expect(
        () => cache.fetchAssetLabel('client-xyz'),
        throwsA(isA<PendingSyncException>()),
      );
      verifyNever(
        () => inner.fetchAssetLabel(
          any(),
          print: any(named: 'print'),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    test('server id delegates to inner', () async {
      final bytes = Uint8List.fromList([0xFF]);
      when(
        () => inner.fetchAssetLabel(
          'asset-1',
          print: any(named: 'print'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => bytes);

      final result = await cache.fetchAssetLabel('asset-1');
      expect(result, bytes);
    });
  });

  group('fetchQrCode', () {
    test('client- id throws PendingSyncException', () async {
      expect(
        () => cache.fetchQrCode('client-payload'),
        throwsA(isA<PendingSyncException>()),
      );
    });

    test('server payload delegates to inner', () async {
      final bytes = Uint8List.fromList([0xAB]);
      when(
        () => inner.fetchQrCode(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => bytes);

      final result = await cache.fetchQrCode('server-payload');
      expect(result, bytes);
    });
  });

  group('isBlocked', () {
    test('returns true for client- ids', () {
      expect(cache.isBlocked('client-abc'), isTrue);
    });

    test('returns false for server ids not in registry', () {
      expect(cache.isBlocked('item-99'), isFalse);
    });

    test('returns true for server ids in registry', () {
      registry.markPending('item-99');
      expect(cache.isBlocked('item-99'), isTrue);
    });
  });

  group('without guard', () {
    test('fetchItemQrCode delegates without guard', () async {
      final bytes = Uint8List.fromList([7]);
      final noGuard = CachedItemsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
      );
      when(
        () => inner.fetchItemQrCode(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => bytes);

      final result = await noGuard.fetchItemQrCode('client-abc');
      expect(result, bytes);
    });

    test('isBlocked falls back to client- prefix check', () {
      final noGuard = CachedItemsRepository(
        inner: inner,
        db: db,
        activeGroupId: () => activeGroupId,
      );
      expect(noGuard.isBlocked('client-x'), isTrue);
      expect(noGuard.isBlocked('item-1'), isFalse);
    });
  });
}
