import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_glass.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/notifications/controllers/notifications_controller.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/notifications/models/notification_models.dart';
import 'package:hoomi_app/features/notifications/ui/notifications_screen.dart';
import 'package:hoomi_app/features/notifications/ui/widgets/notification_module.dart';
import 'package:hoomi_app/features/notifications/ui/widgets/notification_tile.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:go_router/go_router.dart';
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

/// Every module the app has, i.e. nothing turned off.
final _allModules = {for (final m in HoomiModule.values) m.id};

List<Override> _overrides(List<AppNotification> items, {Set<String>? modules}) {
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
    shellModulesProvider.overrideWithValue(modules ?? _allModules),
    notificationsControllerProvider.overrideWith(
      (ref) => NotificationsController(
        repository: _repo,
        cancelToken: CancelToken(),
      ),
    ),
  ];
}

Future<GoRouter> _pump(
  WidgetTester tester, {
  List<AppNotification>? items,
  Set<String>? modules,
  double width = 390,
  MatrixLocale locale = kMatrixLocaleEn,
}) => pumpScreenAt(
  tester,
  screenBuilder: () => const NotificationsScreen(),
  overrides: _overrides(items ?? _seed(), modules: modules),
  width: width,
  locale: locale,
);

String _path(GoRouter router) =>
    router.routerDelegate.currentConfiguration.last.matchedLocation;

FontWeight? _weightOf(WidgetTester tester, String text) =>
    tester.widget<Text>(find.text(text)).style?.fontWeight ??
    DefaultTextStyle.of(tester.element(find.text(text))).style.fontWeight;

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

  testWidgets('inbox survives narrow and wide widths, RTL and 2x text', (
    tester,
  ) async {
    await pumpScreenMatrix(
      tester,
      screenBuilder: () => const NotificationsScreen(),
      overrides: _overrides(_seed()),
      widths: const [320, 600, 900, 1024, 1200],
      locales: const [
        kMatrixLocaleEn,
        kMatrixLocaleArScaled,
        MatrixLocale(Locale('de'), 2.0),
      ],
    );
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

  testWidgets('error state keeps the top bar and offers Retry', (tester) async {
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
    // Back stays reachable in the error state (Arabic: tooltip is localized).
    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);
  });

  group('glass inbox', () {
    testWidgets('groups into Today and Earlier', (tester) async {
      await _pump(
        tester,
        items: [
          AppNotification(
            id: 'a',
            title: 'Just now item',
            createdAt: _now,
            type: 'food.expiring',
          ),
          AppNotification(
            id: 'b',
            title: 'Yesterday item',
            createdAt: DateUtils.dateOnly(
              _now,
            ).subtract(const Duration(hours: 5)),
            type: 'maintenance.due',
          ),
          AppNotification(
            id: 'c',
            title: 'Old item',
            isRead: true,
            createdAt: _now.subtract(const Duration(days: 9)),
            type: 'expense.over',
          ),
        ],
      );
      expect(find.text('Today'), findsOneWidget);
      expect(find.text('Earlier'), findsOneWidget);
      // Yesterday folds into Earlier: no third bucket.
      expect(find.text('Yesterday'), findsNothing);
      final todayY = tester.getTopLeft(find.text('Today')).dy;
      final earlierY = tester.getTopLeft(find.text('Earlier')).dy;
      expect(
        tester.getTopLeft(find.text('Just now item')).dy,
        greaterThan(todayY),
      );
      expect(
        tester.getTopLeft(find.text('Just now item')).dy,
        lessThan(earlierY),
      );
      expect(
        tester.getTopLeft(find.text('Yesterday item')).dy,
        greaterThan(earlierY),
      );
      expect(
        tester.getTopLeft(find.text('Old item')).dy,
        greaterThan(earlierY),
      );
      // Glass chrome: big title with the unread count, module tiles.
      expect(find.byType(BigTitle), findsOneWidget);
      expect(find.text('2 new'), findsOneWidget);
      expect(find.byType(ModIcon), findsNWidgets(3));
    });

    testWidgets('unread dot and bold title', (tester) async {
      await _pump(tester);
      final dot = find.byKey(const ValueKey('notification-unread-dot'));
      expect(dot, findsOneWidget);
      // The ring is the glass fill token, not a hard-coded colour.
      final border =
          (tester.widget<Container>(dot).decoration! as BoxDecoration).border!
              as Border;
      expect(border.top.color, tester.element(dot).glass.glassBase);
      expect(
        _weightOf(
          tester,
          'Milk expires tomorrow — move it to the front of the fridge',
        ),
        FontWeight.w800,
      );
      expect(_weightOf(tester, 'Filter replaced'), FontWeight.w600);
    });

    testWidgets('mark all read clears dots', (tester) async {
      await _pump(tester);
      expect(find.text('1 new'), findsOneWidget);
      when(
        () => _repo.fetchUnreadCount(cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => 0);
      await tester.tap(find.byTooltip('Mark all read'));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('notification-unread-dot')),
        findsNothing,
      );
      expect(find.text('Nothing new'), findsOneWidget);
      verify(
        () => _repo.markAllRead(cancelToken: any(named: 'cancelToken')),
      ).called(1);
    });

    testWidgets('tap marks read and navigates', (tester) async {
      final router = await _pump(tester);
      await tester.tap(find.textContaining('Milk').first);
      await tester.pumpAndSettle();

      verify(
        () => _repo.markRead('n1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(_path(router), '/pantry/food/f1');
      expect(
        find.byKey(const ValueKey('notification-unread-dot')),
        findsNothing,
      );
    });

    testWidgets('module root is the fallback when there is no target id', (
      tester,
    ) async {
      final router = await _pump(
        tester,
        items: [
          AppNotification(
            id: 'm',
            title: 'Alarm batteries late',
            createdAt: _now,
            type: 'maintenance.due',
          ),
        ],
      );
      await tester.tap(find.text('Alarm batteries late'));
      await tester.pumpAndSettle();
      expect(_path(router), '/maintenance');
    });

    testWidgets('a turned-off module toasts and stays', (tester) async {
      final router = await _pump(tester, modules: {HoomiModule.maintenance.id});
      await tester.tap(find.textContaining('Milk').first);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(_path(router), '/root');
      expect(find.text('Pantry is turned off'), findsOneWidget);
      // Still read: the user saw it.
      verify(
        () => _repo.markRead('n1', cancelToken: any(named: 'cancelToken')),
      ).called(1);
      await tester.pump(const Duration(seconds: 6));
    });

    testWidgets('module is derived from the route for every payload key', (
      tester,
    ) async {
      const expected = {
        'item_id': HoomiModule.inventory,
        'food_id': HoomiModule.food,
        'food_item_id': HoomiModule.food,
        'supply_id': HoomiModule.supplies,
        'supply_item_id': HoomiModule.supplies,
        'recipe_id': HoomiModule.recipes,
        'shopping_list_id': HoomiModule.shopping,
        'subscription_id': HoomiModule.subscriptionTracker,
        'spool_id': HoomiModule.printing,
        'meter_id': HoomiModule.utilities,
        'wardrobe_item_id': HoomiModule.wardrobe,
        'location_id': HoomiModule.locations,
      };
      for (final MapEntry(:key, :value) in expected.entries) {
        final n = AppNotification(
          id: key,
          title: key,
          createdAt: _now,
          payload: {key: 'x1'},
        );
        expect(notificationModule(n), value, reason: key);
      }
      // Topic-only roots, including the bare `/pantry` parent.
      AppNotification topic(String t) =>
          AppNotification(id: t, title: t, createdAt: _now, type: t);
      expect(
        notificationModule(topic('maintenance.due')),
        HoomiModule.maintenance,
      );
      expect(notificationModule(topic('pantry.low')), HoomiModule.food);
      expect(notificationModule(topic('supplies.low')), HoomiModule.supplies);
      expect(notificationModule(topic('expense.over')), HoomiModule.expenses);
      expect(notificationModule(topic('something.else')), isNull);
    });

    testWidgets('a route in a turned-off module toasts and stays', (
      tester,
    ) async {
      // Payload id (not topic) decides the route; Items is off.
      final router = await _pump(
        tester,
        items: [
          AppNotification(
            id: 'i',
            title: 'Drill lent out',
            createdAt: _now,
            type: 'maintenance.due',
            payload: const {'item_id': 'it1'},
          ),
        ],
        modules: {HoomiModule.maintenance.id},
      );
      await tester.tap(find.text('Drill lent out'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(_path(router), '/root');
      expect(find.text('Items is turned off'), findsOneWidget);
      await tester.pump(const Duration(seconds: 6));
    });

    testWidgets('a notification with no target toasts and stays', (
      tester,
    ) async {
      final router = await _pump(
        tester,
        items: [
          AppNotification(
            id: 'x',
            title: 'Mystery',
            createdAt: _now,
            type: 'something.else',
          ),
        ],
      );
      await tester.tap(find.text('Mystery'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(_path(router), '/root');
      expect(
        find.text('Nothing to open for this notification'),
        findsOneWidget,
      );
      await tester.pump(const Duration(seconds: 6));
    });

    testWidgets('preferences entry opens the preferences route', (
      tester,
    ) async {
      final router = await _pump(tester);
      await tester.tap(find.byTooltip('Notification Preferences'));
      await tester.pumpAndSettle();
      expect(_path(router), '/notifications/preferences');
    });

    testWidgets('Back on phones and on desktop (standalone, no sidebar)', (
      tester,
    ) async {
      await _pump(tester);
      expect(find.byTooltip('Back'), findsOneWidget);

      // /notifications sits outside the shell, so desktop needs Back too.
      final router = await _pump(tester, width: 1400);
      expect(find.text('Back'), findsOneWidget);
      // Nothing below in this harness, so Back falls through to Home.
      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(_path(router), '/dashboard');
    });

    testWidgets('narrow desktop keeps Mark all read as an icon', (
      tester,
    ) async {
      await _pump(tester, width: 1000);
      expect(find.text('Back'), findsOneWidget);
      expect(find.text('Mark all read'), findsNothing);
      await tester.tap(find.byTooltip('Mark all read'));
      await tester.pumpAndSettle();
      verify(
        () => _repo.markAllRead(cancelToken: any(named: 'cancelToken')),
      ).called(1);
      expect(tester.takeException(), isNull);
    });

    testWidgets('Mark all read is disabled when everything is read', (
      tester,
    ) async {
      await _pump(
        tester,
        items: [
          AppNotification(
            id: 'r',
            title: 'Read one',
            isRead: true,
            createdAt: _now,
            type: 'food.expiring',
          ),
        ],
      );
      final button = tester.widget<HButton>(
        find.ancestor(
          of: find.text('Mark all read'),
          matching: find.byType(HButton),
        ),
      );
      expect(button.onPressed, isNull);
      // ICU plural: zero reads as words, not "0 new".
      expect(find.text('Nothing new'), findsOneWidget);
    });

    testWidgets('new-count subtitle uses plural forms', (tester) async {
      await _pump(
        tester,
        items: [
          AppNotification(
            id: 'u',
            title: 'Only one',
            isRead: false,
            createdAt: _now,
            type: 'food.expiring',
          ),
        ],
      );
      expect(find.text('1 new'), findsOneWidget);
    });

    testWidgets('new-count subtitle uses the Arabic dual', (tester) async {
      await _pump(
        tester,
        locale: const MatrixLocale(Locale('ar'), 1.0),
        items: [
          for (final id in ['a', 'b'])
            AppNotification(
              id: id,
              title: 'Row $id',
              isRead: false,
              createdAt: _now,
              type: 'food.expiring',
            ),
        ],
      );
      expect(find.text('2 جديدان'), findsOneWidget);
    });
  });
}
