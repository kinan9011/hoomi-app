import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/offline/hoomi_offline_database.dart';
import 'package:hoomi_app/features/expenses/data/cached_expenses_repository.dart';
import 'package:hoomi_app/features/expenses/data/expenses_repository.dart';
import 'package:hoomi_app/features/expenses/models/expenses_models.dart';
import 'package:mocktail/mocktail.dart';

class _MockExpensesRepository extends Mock implements ExpensesRepository {}

void main() {
  group('cachedExpensesRepository.fetchCategories cache hit robustness', () {
    late _MockExpensesRepository inner;
    late AppDatabase db;
    late CachedExpensesRepository cache;

    setUp(() {
      inner = _MockExpensesRepository();
      db = AppDatabase.forTesting(NativeDatabase.memory());
      cache = CachedExpensesRepository(
        inner: inner,
        db: db,
        activeGroupId: () => 1,
        clock: () => DateTime(2026, 7, 25, 12, 0, 0),
      );
    });

    tearDown(() async {
      await db.close();
    });

    test('cache hit that fails to parse falls back to network', () async {
      // ponytail: a corrupt row should not pin the error state — re-fetch
      // from the network and overwrite. Regression: previously a parse
      // error bubbled up and the screen showed "cannot load categories".
      await db
          .into(db.cachedEntities)
          .insert(
            CachedEntitiesCompanion.insert(
              id: '1:expenses_categories:all',
              groupId: 1,
              entityType: 'expenses_categories',
              entityId: 'all',
              payloadJson: '{"items":[{"id":"c1"}]}', // missing required `name`
              updatedAt: 1700000000000,
            ),
          );
      when(
        () => inner.fetchCategories(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer(
        (_) async => [
          const CategoryOut(id: 'c1', name: 'Food'),
          const CategoryOut(id: 'c2', name: 'Travel'),
        ],
      );

      final result = await cache.fetchCategories();
      expect(result, hasLength(2));
      expect(result.first.name, 'Food');

      final rows = await db.select(db.cachedEntities).get();
      final row = rows.firstWhere((r) => r.entityType == 'expenses_categories');
      expect(row.payloadJson.contains('"Food"'), isTrue);
    });
  });
}
