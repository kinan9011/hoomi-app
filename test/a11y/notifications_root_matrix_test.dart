import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/notifications/ui/notifications_screen.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers/screen_matrix.dart';

class _MockNotificationsRepository extends Mock
    implements NotificationsRepository {}

/// A [NotificationsController] whose state is seeded directly (rather than
/// fetched over the network), matching the pattern used for
/// `_StubCalendarController` in calendar_screen_root_matrix_test.dart.
class _SeededNotificationsController extends NotificationsController {
  _SeededNotificationsController({
    required NotificationsState initialState,
    required super.repository,
  }) : super(cancelToken: CancelToken()) {
    state = initialState;
  }
}

List<AppNotification> _notifications() {
  return [
    AppNotification(
      id: 'n1',
      title: 'Warranty expiring soon',
      message: 'Your fridge warranty expires in 5 days.',
      isRead: false,
      createdAt: DateTime(2026, 9, 20),
      type: 'warning',
    ),
    AppNotification(
      id: 'n2',
      title: 'Maintenance completed',
      message: 'Water heater filter was replaced.',
      isRead: true,
      createdAt: DateTime(2026, 9, 18),
      type: 'success',
    ),
  ];
}

List<Override> _loadedOverrides() {
  final mockRepo = _MockNotificationsRepository();
  when(
    () => mockRepo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => 0);
  when(
    () => mockRepo.fetchNotifications(
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
      read: any(named: 'read'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async => PaginatedNotifications(items: _notifications(), total: 2),
  );
  when(
    () => mockRepo.deleteNotification(
      any(),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async {});
  when(
    () => mockRepo.markAllRead(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});

  final controller = _SeededNotificationsController(
    initialState: const NotificationsState.initial().copyWith(
      notifications: AsyncData(_notifications()),
    ),
    repository: mockRepo,
  );

  return [notificationsControllerProvider.overrideWith((ref) => controller)];
}

void main() {
  testWidgets(
    'NotificationsScreen renders across width/RTL/text-scale matrix without exceptions',
    (tester) async {
      await pumpScreenMatrix(
        tester,
        screenBuilder: () => const NotificationsScreen(),
        overrides: _loadedOverrides(),
      );
    },
  );

  testWidgets(
    'NotificationsScreen meets tap-target and label guidelines at 390/en',
    (tester) async {
      await pumpScreenAt(
        tester,
        screenBuilder: () => const NotificationsScreen(),
        overrides: _loadedOverrides(),
        width: 390,
        locale: kMatrixLocaleEn,
      );

      // 44 px: the design's glass bar buttons (shell `HIconButton`) are 44,
      // and the project rule is >= 44 (Android's 48 is stricter than both).
      await expectLater(
        tester,
        meetsGuideline(
          const MinimumTapTargetGuideline(
            size: Size(44, 44),
            link:
                'https://developer.apple.com/design/human-interface-guidelines/',
          ),
        ),
      );
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    },
  );
}
