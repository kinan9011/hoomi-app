import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:hoomi_app/features/admin/controllers/unblock_requests_controller.dart';
import 'package:hoomi_app/features/admin/data/admin_repository.dart';
import 'package:hoomi_app/features/admin/models/admin_models.dart';

class MockAdminRepository extends Mock implements AdminRepository {}

void main() {
  late MockAdminRepository repo;
  late ProviderContainer container;
  late int decided;

  final pending = UnblockRequest(
    id: 'r1',
    userName: 'Alice',
    userEmail: 'a@test.com',
    message: 'Please unblock me',
    createdAt: DateTime(2026, 1, 1),
  );

  UnblockRequestsController notifier() =>
      container.read(unblockRequestsControllerProvider.notifier);
  UnblockRequestsState state() =>
      container.read(unblockRequestsControllerProvider);

  setUp(() {
    decided = 0;
    repo = MockAdminRepository();
    when(
      () => repo.fetchUnblockRequests(
        status: any(named: 'status'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [pending]);
    container = ProviderContainer(
      overrides: [
        unblockRequestsControllerProvider.overrideWith(
          (ref) => UnblockRequestsController(
            repository: repo,
            cancelToken: CancelToken(),
            onDecided: () => decided++,
          ),
        ),
      ],
    );
    container.listen(unblockRequestsControllerProvider, (_, _) {});
  });

  tearDown(() => container.dispose());

  test('load() asks for pending requests by default', () async {
    await notifier().load();
    expect(state().requests.value, [pending]);
    verify(
      () => repo.fetchUnblockRequests(
        status: 'pending',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('the "all" filter sends no status', () async {
    await notifier().setFilter(UnblockRequestFilter.all);
    verify(
      () => repo.fetchUnblockRequests(
        status: null,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
  });

  test('approve reloads and refreshes the pending badge', () async {
    when(
      () => repo.approveUnblockRequest(
        'r1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    expect(await notifier().approveRequest('r1'), isTrue);
    expect(decided, 1);
    expect(state().actionRequestId, isNull);
  });

  test('deny trims the reason', () async {
    when(
      () => repo.denyUnblockRequest(
        'r1',
        'spam',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {});

    expect(await notifier().denyRequest('r1', '  spam '), isTrue);
  });

  test('a failure returns false and leaves the badge alone', () async {
    when(
      () => repo.approveUnblockRequest(
        'r1',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('404'));

    expect(await notifier().approveRequest('r1'), isFalse);
    expect(decided, 0);
    expect(state().actionRequestId, isNull);
  });

  test('a second decision while one runs is ignored', () async {
    when(
      () => repo.approveUnblockRequest(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => Future.delayed(const Duration(milliseconds: 10)));

    final first = notifier().approveRequest('r1');
    expect(await notifier().approveRequest('r1'), isFalse);
    expect(await first, isTrue);
  });
}
