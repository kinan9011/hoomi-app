import 'dart:typed_data';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/reports/data/cached_reports_repository.dart';
import 'package:hoomi_app/features/reports/data/reports_repository.dart';
import 'package:mocktail/mocktail.dart';

class _MockReportsRepository extends Mock implements ReportsRepository {}

void main() {
  late _MockReportsRepository inner;
  late AppDatabase db;
  late CachedReportsRepository cache;
  late int? activeGroupId;
  final now = DateTime(2026, 7, 25, 12);

  setUp(() {
    inner = _MockReportsRepository();
    db = AppDatabase.forTesting(NativeDatabase.memory());
    activeGroupId = 1;
    cache = CachedReportsRepository(
      inner: inner,
      db: db,
      activeGroupId: () => activeGroupId,
      clock: () => now,
    );
  });

  tearDown(() async {
    await db.close();
  });

  void stubBom(Future<Uint8List> Function() answer) {
    when(
      () => inner.getBomCsv(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => answer());
  }

  void stubInsurance(Future<Uint8List> Function() answer) {
    when(
      () => inner.getInsurancePdf(
        locationIds: any(named: 'locationIds'),
        tagIds: any(named: 'tagIds'),
        insuredOnly: any(named: 'insuredOnly'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => answer());
  }

  group('getBomCsv', () {
    test('always fetches fresh bytes and stores them', () async {
      stubBom(() async => Uint8List.fromList([1, 2, 3]));
      expect(await cache.getBomCsv(), [1, 2, 3]);

      stubBom(() async => Uint8List.fromList([4]));
      // A stored copy must never be returned instead of a fresh report.
      expect(await cache.getBomCsv(), [4]);

      final rows = await db.select(db.cachedEntities).get();
      expect(rows, hasLength(1));
      expect(rows.single.entityType, 'report_bom');
    });

    test(
      'network failure with a stored copy throws CachedReportFallback',
      () async {
        stubBom(() async => Uint8List.fromList([9, 9]));
        await cache.getBomCsv();

        stubBom(() => Future.error(const NetworkException(message: 'offline')));
        await expectLater(
          cache.getBomCsv(),
          throwsA(
            isA<CachedReportFallback>()
                .having((f) => f.bytes, 'bytes', [9, 9])
                .having((f) => f.savedAt, 'savedAt', now),
          ),
        );
      },
    );

    test('network failure without a stored copy rethrows', () async {
      stubBom(() => Future.error(const NetworkException(message: 'offline')));
      await expectLater(cache.getBomCsv(), throwsA(isA<NetworkException>()));
    });

    test('server errors are not masked by the stored copy', () async {
      stubBom(() async => Uint8List.fromList([1]));
      await cache.getBomCsv();

      stubBom(() => Future.error(const ForbiddenException(message: 'no')));
      await expectLater(cache.getBomCsv(), throwsA(isA<ForbiddenException>()));
    });

    test('stored copies are per group', () async {
      stubBom(() async => Uint8List.fromList([1]));
      await cache.getBomCsv();

      activeGroupId = 2;
      stubBom(() => Future.error(const NetworkException(message: 'offline')));
      await expectLater(cache.getBomCsv(), throwsA(isA<NetworkException>()));
    });

    test('no active group: fetches without storing', () async {
      activeGroupId = null;
      stubBom(() async => Uint8List.fromList([1]));
      expect(await cache.getBomCsv(), [1]);
      expect(await db.select(db.cachedEntities).get(), isEmpty);
    });
  });

  group('getInsurancePdf', () {
    test('stores one copy per filter set, independent of order', () async {
      stubInsurance(() async => Uint8List.fromList([4, 5, 6]));
      await cache.getInsurancePdf(locationIds: ['b', 'a']);
      await cache.getInsurancePdf(locationIds: ['a', 'b']);
      await cache.getInsurancePdf(locationIds: ['a'], insuredOnly: true);

      final rows = await db.select(db.cachedEntities).get();
      expect(
        rows.where((r) => r.entityType == 'report_insurance'),
        hasLength(2),
      );
    });

    test('fallback only uses the copy for the same filters', () async {
      stubInsurance(() async => Uint8List.fromList([1]));
      await cache.getInsurancePdf(tagIds: ['t1']);

      stubInsurance(
        () => Future.error(const NetworkException(message: 'offline')),
      );
      await expectLater(
        cache.getInsurancePdf(tagIds: ['t2']),
        throwsA(isA<NetworkException>()),
      );
      await expectLater(
        cache.getInsurancePdf(tagIds: ['t1']),
        throwsA(isA<CachedReportFallback>()),
      );
    });
  });

  test('insuranceCacheId is stable and order-independent', () {
    expect(
      CachedReportsRepository.insuranceCacheId(
        locationIds: ['b', 'a'],
        tagIds: const [],
        insuredOnly: false,
      ),
      'pdf:l=a,b;t=;i=false',
    );
    // A German PDF must not be served from the English copy.
    expect(
      CachedReportsRepository.insuranceCacheId(
        locationIds: const [],
        tagIds: const [],
        insuredOnly: false,
        lang: 'de',
      ),
      'pdf:l=;t=;i=false;lang=de',
    );
  });
}
