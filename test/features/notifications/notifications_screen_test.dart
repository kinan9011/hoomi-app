import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/notifications/ui/notifications_screen.dart';
import 'package:hoomi_app/features/notifications/ui/widgets/notification_tile.dart';
import 'package:mocktail/mocktail.dart';

import '../../helpers/screen_matrix.dart';

class _MockRepo extends Mock implements NotificationsRepository {}

final _now = DateTime.now();

List<AppNotification> _seed() => [
  AppNotification(
    id: 'n1',
    title: 'Milk expires tomorrow — move it to the front of the fridge',
    message: 'Your oat milk in the kitchen fridge expires tomorrow.',
    createdAt: _now.subtract(const Duration(minutes: 5)),
    type: 'food.expiring',
    payload: const {'food_id': 'f1'},
  ),
  AppNotification(
    id: 'n2',
    title: 'Filter replaced',
    message: 'Water heater filter was replaced.',
    isRead: true,
    createdAt: _now.subtract(const Duration(days: 3)),
    type: 'maintenance.completed',
  ),
];

late _MockRepo _repo;

List<Override> _overrides(List<AppNotification> items) {
  _repo = _MockRepo();
  when(
    () => _repo.fetchNotifications(
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
      read: any(named: 'read'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async => PaginatedNotifications(items: items, total: items.length),
  );
  when(
    () => _repo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async => items.where((n) => !n.isRead).length);
  when(
    () =>
        _repo.deleteNotification(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});
  when(
    () => _repo.markAllRead(cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});
  when(
    () => _repo.markRead(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});
  return [
    notificationsControllerProvider.overrideWith(
      (ref) => NotificationsController(
        repository: _repo,
        cancelToken: CancelToken(),
      ),
    ),
  ];
}

Future<void> _pump(
  WidgetTester tester, {
  List<AppNotification>? items,
  double width = 390,
  MatrixLocale locale = kMatrixLocaleEn,
}) => pumpScreenAt(
  tester,
  screenBuilder: () => const NotificationsScreen(),
  overrides: _overrides(items ?? _seed()),
  width: width,
  locale: locale,
);

void main() {
  testWidgets('renders at 320px in German and Arabic at 2x text', (
    tester,
  ) async {
    for (final locale in const [
      MatrixLocale(Locale('de'), 2.0),
      MatrixLocale(Locale('ar'), 2.0),
    ]) {
      await _pump(tester, width: 320, locale: locale);
      expect(tester.takeException(), isNull, reason: '$locale');

      // The title column must keep a usable width (no one-letter lines).
      final title = tester.getSize(find.textContaining('Milk').first);
      expect(title.width, greaterThan(120), reason: '$locale');
    }
  });

  testWidgets('wide screens constrain the list width', (tester) async {
    await _pump(tester, width: 1400);
    final tile = tester.getSize(find.byType(NotificationTile).first);
    expect(tile.width, lessThanOrEqualTo(NotificationsScreen.maxContentWidth));
  });

  testWidgets('unread rows are announced and marked beyond colour', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester);

    SemanticsData rowSemantics(String title) => tester
        .getSemantics(
          find.ancestor(
            of: find.textContaining(title),
            matching: find.byType(NotificationTile),
          ),
        )
        .getSemanticsData();
    final unread = rowSemantics('Milk');
    expect(unread.label, startsWith('Unread'));
    expect(unread.label, contains('5 minutes ago'));
    expect(unread.hasAction(SemanticsAction.tap), isTrue);
    expect(unread.customSemanticsActionIds, isNotEmpty);
    expect(rowSemantics('Filter replaced').label, isNot(startsWith('Unread')));
    expect(
      find.byKey(const ValueKey('notification-unread-dot')),
      findsOneWidget,
    );
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Earlier'), findsOneWidget);
    expect(find.text('5 minutes ago'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('swipe hides the row; Undo brings it back without deleting', (
    tester,
  ) async {
    await _pump(tester);

    await tester.drag(find.text('Filter replaced'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Filter replaced'), findsNothing);
    expect(find.text('Notification deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Filter replaced'), findsOneWidget);
    verifyNever(
      () => _repo.deleteNotification(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('swipe deletes on the server once the snackbar closes', (
    tester,
  ) async {
    await _pump(tester);

    await tester.drag(find.text('Filter replaced'), const Offset(-600, 0));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    verify(
      () => _repo.deleteNotification(
        'n2',
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.text('Filter replaced'), findsNothing);
  });

  testWidgets('RTL swipes toward the start edge (right to left reversed)', (
    tester,
  ) async {
    await _pump(tester, locale: const MatrixLocale(Locale('ar'), 1.0));

    // In RTL, endToStart is a left-to-right drag.
    await tester.drag(find.text('Filter replaced'), const Offset(600, 0));
    await tester.pumpAndSettle();
    expect(find.text('Filter replaced'), findsNothing);
  });

  testWidgets('Unread filter hides read rows and has its own empty state', (
    tester,
  ) async {
    await _pump(tester);

    await tester.tap(find.text('Unread (1)'));
    await tester.pumpAndSettle();
    expect(find.text('Filter replaced'), findsNothing);
    expect(find.textContaining('Milk'), findsWidgets);

    await tester.tap(find.byTooltip('Mark all read'));
    await tester.pumpAndSettle();
    expect(find.text('No unread notifications'), findsOneWidget);
  });

  testWidgets('tapping an unread row marks it read on the server (SN12)', (
    tester,
  ) async {
    await _pump(tester);
    await tester.tap(find.textContaining('Milk').first);
    await tester.pumpAndSettle();

    verify(
      () => _repo.markRead('n1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
  });

  testWidgets('error state keeps the AppBar and offers Retry', (tester) async {
    final overrides = _overrides(const []);
    when(
      () => _repo.fetchNotifications(
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        read: any(named: 'read'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenThrow(Exception('offline'));
    await pumpScreenAt(
      tester,
      screenBuilder: () => const NotificationsScreen(),
      overrides: overrides,
      width: 320,
      locale: kMatrixLocaleArScaled,
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(BackButton), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);
  });
}
