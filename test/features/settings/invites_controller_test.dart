import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/invites_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  setUpAll(() => registerFallbackValue(Duration.zero));
  late MockSettingsRepository mockRepo;
  late CancelToken cancelToken;
  late ProviderContainer container;

  final invite1 = GroupInvitation(
    id: 'inv1',
    token: 'tok1',
    role: 'viewer',
    createdAt: DateTime(2025, 1, 1),
  );
  final invite2 = GroupInvitation(
    id: 'inv2',
    token: 'tok2',
    role: 'editor',
    createdAt: DateTime(2025, 1, 2),
  );

  setUp(() {
    cancelToken = CancelToken();
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        invitesControllerProvider.overrideWith(
          (ref) =>
              InvitesController(repository: mockRepo, cancelToken: cancelToken),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('InvitesController', () {
    test(
      'INV-01: load() populates invitations with AsyncData<List<GroupInvitation>>',
      () async {
        when(
          () =>
              mockRepo.fetchInvitations(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer((_) async => [invite1, invite2]);

        await container.read(invitesControllerProvider.notifier).load();

        final state = container.read(invitesControllerProvider);
        expect(state.invitations, isA<AsyncData<List<GroupInvitation>>>());
        expect(
          (state.invitations as AsyncData<List<GroupInvitation>>).value.length,
          2,
        );
      },
    );

    test('INV-02: createInvitation() prepends new invite to list', () async {
      when(
        () => mockRepo.fetchInvitations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [invite1]);
      when(
        () => mockRepo.createInvitation(
          uses: any(named: 'uses'),
          validFor: any(named: 'validFor'),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => invite2);

      final notifier = container.read(invitesControllerProvider.notifier);
      await notifier.load();
      final created = await notifier.createInvitation(
        uses: 5,
        validFor: const Duration(days: 30),
      );
      expect(created?.id, invite2.id);
      verify(
        () => mockRepo.createInvitation(
          uses: 5,
          validFor: const Duration(days: 30),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).called(1);

      final state = container.read(invitesControllerProvider);
      final list =
          (state.invitations as AsyncData<List<GroupInvitation>>).value;
      expect(list.first.id, invite2.id);
      expect(list.length, 2);
    });

    test('INV-03: deleteInvitation() removes invite optimistically', () async {
      when(
        () => mockRepo.fetchInvitations(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => [invite1, invite2]);
      when(
        () => mockRepo.deleteInvitation(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async {});

      final notifier = container.read(invitesControllerProvider.notifier);
      await notifier.load();
      await notifier.deleteInvitation(invite1.id);

      final state = container.read(invitesControllerProvider);
      final list =
          (state.invitations as AsyncData<List<GroupInvitation>>).value;
      expect(list.where((i) => i.id == invite1.id).isEmpty, isTrue);
      expect(list.length, 1);
    });
  });
}
