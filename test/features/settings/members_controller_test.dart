import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/members_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  final member1 = GroupMember(
    id: 'm1',
    name: 'Alice',
    email: 'alice@test.com',
    role: 'editor',
    joinedAt: DateTime(2025, 1, 1),
  );
  final member2 = GroupMember(
    id: 'm2',
    name: 'Bob',
    email: 'bob@test.com',
    role: 'viewer',
    joinedAt: DateTime(2025, 1, 2),
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        membersControllerProvider.overrideWith(
          (ref) => MembersController(
            repository: mockRepo,
            currentUserId: 'user-self',
            cancelToken: cancelToken,
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('MembersController', () {
    test(
      'MEM-01: load() populates members with AsyncData<List<GroupMember>>',
      () async {
        when(
          () => mockRepo.fetchMembers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [member1, member2]);

        await container.read(membersControllerProvider.notifier).load();

        final state = container.read(membersControllerProvider);
        expect(state.members, isA<AsyncData<List<GroupMember>>>());
        expect((state.members as AsyncData<List<GroupMember>>).value.length, 2);
      },
    );

    test(
      'MEM-02: removeMember() removes member optimistically from state list',
      () async {
        when(
          () => mockRepo.fetchMembers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [member1, member2]);
        when(
          () => mockRepo.removeMember(
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});

        final notifier = container.read(membersControllerProvider.notifier);
        await notifier.load();
        await notifier.removeMember(member1.id);

        expect(notifier.filteredMembers.length, 1);
        expect(notifier.filteredMembers.first.id, member2.id);
      },
    );

    test(
      'MEM-03: updateMemberRole() calls repo.updateMemberRole once',
      () async {
        when(
          () => mockRepo.fetchMembers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [member1, member2]);
        when(
          () => mockRepo.updateMemberRole(
            any(),
            any(),
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});

        final notifier = container.read(membersControllerProvider.notifier);
        await notifier.load();
        await notifier.updateMemberRole(member1.id, 'viewer');

        verify(
          () => mockRepo.updateMemberRole(
            member1.id,
            'viewer',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'MEM-04: filteredMembers returns subset matching searchQuery',
      () async {
        when(
          () => mockRepo.fetchMembers(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [member1, member2]);

        final notifier = container.read(membersControllerProvider.notifier);
        await notifier.load();
        notifier.setSearchQuery('alice');

        expect(notifier.filteredMembers.length, 1);
        expect(notifier.filteredMembers.first.email, 'alice@test.com');
      },
    );
  });
}
