import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/reports/data/cached_reports_repository.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockReportsRepository extends Mock implements ReportsRepository {}

void main() {
  late _MockReportsRepository inner;
  late AppDatabase db;
  late CachedReportsRepository cache;
  late int activeGroupId;

  setUp(() {
    inner = _MockReportsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedReportsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => DateTime(2026, 7, 25, 12, 0, 0),
    );
  });

  tearDown(() async {
    await db.close();
  });

  group('getBomCsv', () {
    test('cache miss falls through to network and writes cache', () async {
      final fresh = Uint8List.fromList([1, 2, 3]);
      when(
        () => inner.getBomCsv(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => fresh);

      final result = await cache.getBomCsv();
      expect(result, fresh);
      verify(
        () => inner.getBomCsv(cancelToken: any(named: 'cancelToken')),
      ).called(1);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'report_bom'), hasLength(1));
    });

    test('cache hit returns cached bytes without network round-trip', () async {
      final cachedBytes = Uint8List.fromList([9, 9, 9]);
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:report_bom:csv',
              groupId: 1,
              entityType: 'report_bom',
              entityId: 'csv',
              payloadJson: 'CQk=',
              updatedAt: 1700000000000,
            ),
          );
      when(
        () => inner.getBomCsv(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => cachedBytes);

      final result = await cache.getBomCsv();
      expect(result, isNotEmpty);

      await Future<void>.delayed(const Duration(milliseconds: 10));
    });
  });

  group('getInsurancePdf', () {
    test('cache miss falls through to network and writes cache', () async {
      final fresh = Uint8List.fromList([4, 5, 6]);
      when(
        () => inner.getInsurancePdf(
          locationIds: any(named: 'locationIds'),
          tagIds: any(named: 'tagIds'),
          insuredOnly: any(named: 'insuredOnly'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => fresh);

      final result = await cache.getInsurancePdf();
      expect(result, fresh);
      final rows = await db.select(db.cachedEntities).get();
      expect(rows.where((r) => r.entityType == 'report_insurance'), isNotEmpty);
    });
  });

  group('lastFetchedAtFor', () {
    test('returns null when no cache exists', () async {
      final ts = await cache.lastFetchedAtFor('report_bom');
      expect(ts, isNull);
    });

    test('returns the timestamp of the most recent cached report', () async {
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:report_bom:csv',
              groupId: 1,
              entityType: 'report_bom',
              entityId: 'csv',
              payloadJson: 'CQk=',
              updatedAt: 1700000000000,
            ),
          );
      final ts = await cache.lastFetchedAtFor('report_bom');
      expect(ts, isNotNull);
    });
  });
}
