import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/admin_collections_api_paths.dart';

void main() {
  group('AdminCollectionsApiPaths', () {
    test('members path matches backend spec', () {
      expect(
        AdminCollectionsApiPaths.members('col1'),
        equals('/api/v1/admin/collections/col1/members'),
      );
    });

    test('member(path) matches backend spec', () {
      expect(
        AdminCollectionsApiPaths.member('col1', 'u1'),
        equals('/api/v1/admin/collections/col1/members/u1'),
      );
    });

    test('memberRole path matches backend spec', () {
      expect(
        AdminCollectionsApiPaths.memberRole('col1', 'u1'),
        equals('/api/v1/admin/collections/col1/members/u1/role'),
      );
    });

    test('roles path matches backend spec', () {
      expect(
        AdminCollectionsApiPaths.roles('col1'),
        equals('/api/v1/admin/collections/col1/roles'),
      );
    });
  });
}
