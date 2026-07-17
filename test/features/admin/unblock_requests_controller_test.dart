import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/unblock_requests_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository mockRepo;
  late ProviderContainer container;

  final tRequest = UnblockRequest(
    id: 'r1',
    userName: 'Bob',
    userEmail: 'b@test.com',
    reason: 'Please unblock',
    createdAt: DateTime(2026, 1, 1),
  );

  setUp(() {
    mockRepo = MockAdminRepository();
    container = ProviderContainer(
      overrides: [
        unblockRequestsControllerProvider.overrideWith(
          (ref) => UnblockRequestsController(
            repository: mockRepo,
            cancelToken: CancelToken(),
          ),
        ),
      ],
    );
  });

  tearDown(() => container.dispose());

  group('UnblockRequestsController', () {
    test(
      'UBR-01: load() sets state.requests to AsyncData<List<UnblockRequest>>',
      () async {
        when(
          () => mockRepo.fetchUnblockRequests(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [tRequest]);

        final notifier = container.read(
          unblockRequestsControllerProvider.notifier,
        );
        await notifier.load();

        final state = container.read(unblockRequestsControllerProvider);
        expect(state.requests, isA<AsyncData<List<UnblockRequest>>>());
        expect(
          (state.requests as AsyncData<List<UnblockRequest>>).value.length,
          1,
        );
      },
    );

    test(
      'UBR-02: approveRequest(id) calls repo.approveUnblockRequest then load()',
      () async {
        when(
          () => mockRepo.approveUnblockRequest(
            'r1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchUnblockRequests(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [tRequest]);

        final notifier = container.read(
          unblockRequestsControllerProvider.notifier,
        );
        await notifier.approveRequest('r1');

        verify(
          () => mockRepo.approveUnblockRequest(
            'r1',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );

    test(
      'UBR-03: denyRequest(id, reason) calls repo.denyUnblockRequest then load()',
      () async {
        when(
          () => mockRepo.denyUnblockRequest(
            'r1',
            'spam',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async {});
        when(
          () => mockRepo.fetchUnblockRequests(
            cancelToken: any(named: 'cancelToken'),
          ),
        ).thenAnswer((_) async => [tRequest]);

        final notifier = container.read(
          unblockRequestsControllerProvider.notifier,
        );
        await notifier.denyRequest('r1', 'spam');

        verify(
          () => mockRepo.denyUnblockRequest(
            'r1',
            'spam',
            cancelToken: any(named: 'cancelToken'),
          ),
        ).called(1);
      },
    );
  });
}
