import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/roles_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  final role1 = GroupRole(
    id: 'role1',
    name: 'Viewer',
    description: 'View only',
    permissions: const ['items:read'],
    isSystem: false,
    groupId: 'group1',
    userCount: 2,
  );
  final role2 = GroupRole(
    id: 'role2',
    name: 'Editor',
    description: 'Can edit',
    permissions: const ['items:read', 'items:write'],
    isSystem: true,
    groupId: 'group1',
    userCount: 5,
  );
  final cat1 = RolePermissionCategory(
    name: 'Items',
    permissions: const ['items:read', 'items:write'],
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        rolesControllerProvider.overrideWith(
          (ref) =>
              RolesController(repository: mockRepo, cancelToken: cancelToken),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('RolesController', () {
    test(
      'ROL-01: load() populates roles with AsyncData<List<GroupRole>> and populates permissions list',
      () async {
        when(
          () => mockRepo.fetchRoles(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [role1, role2]);
        when(
          () =>
              mockRepo.fetchPermissions(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [cat1]);

        await container.read(rolesControllerProvider.notifier).load();

        final state = container.read(rolesControllerProvider);
        expect(state.roles, isA<AsyncData<List<GroupRole>>>());
        expect((state.roles as AsyncData<List<GroupRole>>).value.length, 2);
        expect(state.permissions.length, 1);
      },
    );

    test('ROL-02: createRole() prepends new role to front of list', () async {
      when(
        () => mockRepo.fetchRoles(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [role1]);
      when(
        () => mockRepo.fetchPermissions(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [cat1]);
      when(
        () => mockRepo.createRole(
          any(),
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => role2);

      final notifier = container.read(rolesControllerProvider.notifier);
      await notifier.load();
      await notifier.createRole(
        role2.name,
        role2.description,
        role2.permissions,
      );

      final state = container.read(rolesControllerProvider);
      final list = (state.roles as AsyncData<List<GroupRole>>).value;
      expect(list.first.id, role2.id);
      expect(list.length, 2);
    });
  });
}
