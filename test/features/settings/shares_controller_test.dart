import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/settings/controllers/shares_controller.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';

class MockSettingsRepository extends Mock implements SettingsRepository {}

void main() {
  late MockSettingsRepository mockRepo;
  late ProviderContainer container;

  final share1 = GroupShare(
    id: 's1',
    shareToken: 'abc123-token',
    createdAt: DateTime(2025, 1, 1),
    groupId: 'g1',
  );
  final share2 = GroupShare(
    id: 's2',
    shareToken: 'def456-token',
    createdAt: DateTime(2025, 2, 1),
    groupId: 'g1',
    expiresAt: DateTime(2025, 12, 31),
  );

  setUp(() {
    mockRepo = MockSettingsRepository();
    container = ProviderContainer(
      overrides: [
        sharesControllerProvider.overrideWith(
          (ref) => SharesController(repository: mockRepo),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('SharesController', () {
    test(
      'SHR-01: load() populates shares with AsyncData<List<GroupShare>>',
      () async {
        fail('SHR-01: not implemented');
        // ignore: dead_code
        when(() => mockRepo.fetchShares())
            .thenAnswer((_) async => [share1, share2]);

        await container.read(sharesControllerProvider.notifier).load();

        final state = container.read(sharesControllerProvider);
        expect(state.shares, isA<AsyncData<List<GroupShare>>>());
        expect(
          (state.shares as AsyncData<List<GroupShare>>).value.length,
          2,
        );
      },
    );

    test(
      'SHR-02: revokeShare() removes share optimistically and re-adds on backend error',
      () async {
        fail('SHR-02: not implemented');
        // ignore: dead_code
        when(() => mockRepo.fetchShares())
            .thenAnswer((_) async => [share1, share2]);
        when(() => mockRepo.deleteShare(any()))
            .thenThrow(Exception('Network error'));

        final notifier = container.read(sharesControllerProvider.notifier);
        await notifier.load();
        await notifier.revokeShare(share1.id);

        final state = container.read(sharesControllerProvider);
        final list = (state.shares as AsyncData<List<GroupShare>>).value;
        expect(list.any((s) => s.id == share1.id), isTrue); // re-added
        expect(state.sectionError, isNotNull);
      },
    );
  });
}
