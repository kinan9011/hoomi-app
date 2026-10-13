import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/users_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

AdminUser _user(
  String id,
  String name, {
  bool blocked = false,
  bool superuser = false,
  DateTime? joined,
  String group = 'Home',
}) => AdminUser(
  id: id,
  name: name,
  email: '${name.toLowerCase()}@test.com',
  isBlocked: blocked,
  isSuperuser: superuser,
  joinedAt: joined,
  memberships: [
    AdminUserMembership(
      groupId: 'g-$group',
      groupName: group,
      roleId: 'r1',
      roleName: 'Owner',
    ),
  ],
);

void main() {
  late MockAdminRepository repo;
  late ProviderContainer container;

  final alice = _user('u1', 'Alice', joined: DateTime(2026, 1, 1));
  final bob = _user(
    'u2',
    'Bob',
    blocked: true,
    joined: DateTime(2026, 3, 1),
    group: 'Office',
  );
  final carol = _user('u3', 'Carol', superuser: true);

  UsersController notifier() =>
      container.read(usersControllerProvider.notifier);
  UsersState state() => container.read(usersControllerProvider);

  setUp(() {
    repo = MockAdminRepository();
    when(
      () => repo.fetchUsers(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => [alice, bob, carol]);
    container = ProviderContainer(
      overrides: [
        usersControllerProvider.overrideWith(
          (ref) =>
              UsersController(repository: repo, cancelToken: CancelToken()),
        ),
      ],
    );
    // autoDispose: keep the provider alive for the whole test.
    container.listen(usersControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  test('load() exposes every user', () async {
    await notifier().load();
    expect(state().users.valueOrNull, hasLength(3));
  });

  test('a failed refresh after data surfaces an error', () async {
    await notifier().load();
    when(
      () => repo.fetchUsers(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('boom'));
    await notifier().load();
    expect(state().users.hasError, isTrue);
  });

  test('search matches name, email and collection name client-side', () async {
    await notifier().load();
    notifier().setSearchQuery('office');
    expect(state().visibleUsers.map((u) => u.id), ['u2']);
    notifier().setSearchQuery('ALICE@');
    expect(state().visibleUsers.map((u) => u.id), ['u1']);
  });

  test('filters blocked users and superusers', () async {
    await notifier().load();
    notifier().setFilter(AdminUserFilter.blocked);
    expect(state().visibleUsers.map((u) => u.id), ['u2']);
    notifier().setFilter(AdminUserFilter.superusers);
    expect(state().visibleUsers.map((u) => u.id), ['u3']);
  });

  test('newest sort puts unknown join dates last', () async {
    await notifier().load();
    notifier().setSort(AdminUserSort.newest);
    expect(state().visibleUsers.map((u) => u.id), ['u2', 'u1', 'u3']);
  });

  test('blockUser marks the user blocked locally without a reload', () async {
    when(
      () => repo.blockUser('u1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    await notifier().load();

    expect(await notifier().blockUser('u1'), isTrue);

    expect(
      state().users.value!.firstWhere((u) => u.id == 'u1').isBlocked,
      true,
    );
    expect(state().actionUserId, isNull);
    verify(
      () => repo.fetchUsers(cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  test('deleteUser removes the row', () async {
    when(
      () => repo.deleteUser('u2', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async {});
    await notifier().load();

    expect(await notifier().deleteUser('u2'), isTrue);
    expect(state().users.value!.map((u) => u.id), ['u1', 'u3']);
  });

  test('a failed action returns false and keeps the list', () async {
    when(
      () => repo.unblockUser('u2', cancelToken: any(named: 'cancelToken')),
    ).thenThrow(Exception('400 cannot block your own account'));
    await notifier().load();

    expect(await notifier().unblockUser('u2'), isFalse);
    expect(state().actionUserId, isNull);
    expect(
      state().users.value!.firstWhere((u) => u.id == 'u2').isBlocked,
      true,
    );
  });

  test('a second action while one runs is ignored', () async {
    when(
      () => repo.blockUser(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) => Future.delayed(const Duration(milliseconds: 10)));
    await notifier().load();

    final first = notifier().blockUser('u1');
    expect(await notifier().deleteUser('u3'), isFalse);
    expect(await first, isTrue);
    verifyNever(
      () => repo.deleteUser(any(), cancelToken: any(named: 'cancelToken')),
    );
  });
}
