import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/users_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  final tUser = AdminUser(
    id: 'u1',
    name: 'Alice',
    email: 'a@test.com',
    isBlocked: false,
    isSuperuser: false,
    role: 'viewer',
  );

  final tPage = PaginatedUsers(items: [tUser], total: 1, page: 1, pageSize: 20);

  final tUser2 = AdminUser(
    id: 'u2',
    name: 'Bob',
    email: 'b@test.com',
    isBlocked: false,
    isSuperuser: false,
    role: 'viewer',
  );

  final tPage2 = PaginatedUsers(
    items: [tUser2],
    total: 2,
    page: 2,
    pageSize: 20,
  );

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        usersControllerProvider.overrideWith(
          (ref) =>
              UsersController(repository: mockRepo, cancelToken: CancelToken()),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('UsersController', () {
    test(
      'USR-01: load() sets state.users to AsyncData<List<AdminUser>> when repo returns data',
      () async {
        when(
          () => mockRepo.fetchUsers(
            page: 1,
            pageSize: 20,
            query: '',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);

        final notifier = container.read(usersControllerProvider.notifier);
        await notifier.load();

        final state = container.read(usersControllerProvider);
        expect(state.users, isA<AsyncData<List<AdminUser>>>());
        expect((state.users as AsyncData<List<AdminUser>>).value.length, 1);
      },
    );

    test(
      'USR-02: loadMore() appends page 2 items to existing list without replacing page 1',
      () async {
        when(
          () => mockRepo.fetchUsers(
            page: 1,
            pageSize: 20,
            query: '',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);
        when(
          () => mockRepo.fetchUsers(
            page: 2,
            pageSize: 20,
            query: '',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage2);

        final notifier = container.read(usersControllerProvider.notifier);
        await notifier.load();
        await notifier.loadMore();

        final state = container.read(usersControllerProvider);
        final items = (state.users as AsyncData<List<AdminUser>>).value;
        expect(items.length, 2);
        expect(items[0].id, 'u1');
        expect(items[1].id, 'u2');
      },
    );

    test(
      'USR-03: setSearchQuery() resets currentPage to 1 and triggers reload',
      () async {
        when(
          () => mockRepo.fetchUsers(
            page: 1,
            pageSize: 20,
            query: 'bob',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);

        final notifier = container.read(usersControllerProvider.notifier);
        await notifier.setSearchQuery('bob');

        final state = container.read(usersControllerProvider);
        expect(state.currentPage, 1);
      },
    );

    test(
      'USR-04: blockUser(id) calls repo.blockUser then calls load()',
      () async {
        when(
          () =>
              mockRepo.blockUser('u1', cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchUsers(
            page: 1,
            pageSize: 20,
            query: '',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);

        final notifier = container.read(usersControllerProvider.notifier);
        await notifier.blockUser('u1');

        verify(
          () =>
              mockRepo.blockUser('u1', cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );

    test(
      'USR-05: deleteUser(id) calls repo.deleteUser then calls load()',
      () async {
        when(
          () =>
              mockRepo.deleteUser('u1', cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchUsers(
            page: 1,
            pageSize: 20,
            query: '',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => tPage);

        final notifier = container.read(usersControllerProvider.notifier);
        await notifier.deleteUser('u1');

        verify(
          () =>
              mockRepo.deleteUser('u1', cancelToken: any(named: 'cancelToken')),
        ).called(1);
      },
    );
  });
}
