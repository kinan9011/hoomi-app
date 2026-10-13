import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/features/settings/controllers/notification_log_controller.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/mock_settings_repository.dart';

NotificationLogEntry _entry(
  String id,
  String topic, {
  String sentAt = '2026-10-13T10:00:00Z',
}) => NotificationLogEntry(
  id: id,
  eventTopic: topic,
  moduleId: 'm',
  notifierId: 'n1',
  status: 'sent',
  sentAt: sentAt,
);

void main() {
  late MockSettingsRepository repo;
  late NotificationLogController controller;

  setUp(() {
    repo = MockSettingsRepository();
    when(
      () => repo.fetchNotifiers(cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => []);
    when(
      () => repo.fetchNotificationLogTopics(
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => ['food.expiring', 'inventory.item.created']);
    when(
      () => repo.fetchNotificationLog(
        topic: any(named: 'topic'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        before: any(named: 'before'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => [
        _entry('1', 'food.expiring'),
        _entry('2', 'inventory.item.created'),
        _entry('3', 'food.expiring'),
      ],
    );
    controller = NotificationLogController(
      repository: repo,
      cancelToken: CancelToken(),
    );
  });

  tearDown(() => controller.dispose());

  test('topic filter options come from GET /notifications/topics', () async {
    await controller.load();
    await pumpEventQueue();
    expect(controller.state.topics, [
      'food.expiring',
      'inventory.item.created',
    ]);
  });

  test('loadMore asks for entries before the last one', () async {
    final page = List.generate(
      NotificationLogController.pageSize,
      (i) => _entry('$i', 'food.expiring', sentAt: '2026-10-13T10:00:${i}Z'),
    );
    when(
      () => repo.fetchNotificationLog(
        topic: any(named: 'topic'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        before: null,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => page);
    when(
      () => repo.fetchNotificationLog(
        topic: any(named: 'topic'),
        status: any(named: 'status'),
        limit: any(named: 'limit'),
        before: page.last.sentAt,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => [_entry('old', 'food.expiring')]);

    await controller.load();
    expect(controller.state.hasMore, isTrue);
    await controller.loadMore();

    expect(
      controller.state.entries.value,
      hasLength(NotificationLogController.pageSize + 1),
    );
    expect(controller.state.hasMore, isFalse);
  });

  test('choosing "All topics" again clears the filter', () async {
    controller.setTopicFilter('food.expiring');
    await pumpEventQueue();
    expect(controller.state.topicFilter, 'food.expiring');

    controller.setTopicFilter(null);
    await pumpEventQueue();
    expect(controller.state.topicFilter, isNull);
    verify(
      () => repo.fetchNotificationLog(
        topic: null,
        status: null,
        limit: NotificationLogController.pageSize,
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(greaterThanOrEqualTo(1));
  });

  test('a failed clear keeps the entries and reports the error', () async {
    await controller.load();
    when(
      () => repo.clearNotificationLog(cancelToken: any(named: 'cancelToken')),
    ).thenThrow(const ForbiddenException(message: 'no'));

    expect(await controller.clearLog(), isFalse);
    expect(controller.state.entries.value, hasLength(3));
    expect(controller.state.actionError, isA<ForbiddenException>());
    expect(controller.state.isClearing, isFalse);
  });
}
