import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/shared/models/shared_item.dart';

void main() {
  group('SharedItem model', () {
    test('fromJson parses id and name', () {
      final item = SharedItem.fromJson(const {
        'id': 'item-1',
        'name': 'Test Item',
      });
      expect(item.id, 'item-1');
      expect(item.name, 'Test Item');
    });

    test('fromJson handles optional fields as null', () {
      final item = SharedItem.fromJson(const {
        'id': 'item-2',
        'name': 'Another Item',
      });
      expect(item.assetId, isNull);
      expect(item.locationName, isNull);
      expect(item.primaryPhotoUrl, isNull);
    });

    test('equality holds for same data', () {
      const a = SharedItem(id: 'x', name: 'X');
      const b = SharedItem(id: 'x', name: 'X');
      expect(a, equals(b));
    });
  });

  group('AsyncValue types', () {
    test('AsyncLoading is recognised', () {
      const loading = AsyncLoading<List<SharedItem>>();
      expect(loading, isA<AsyncLoading<List<SharedItem>>>());
    });

    test('AsyncData wraps list', () {
      const data = AsyncData<List<SharedItem>>([]);
      expect(data.value, isEmpty);
    });
  });
}
