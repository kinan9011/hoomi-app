import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/ui/maintenance_screen.dart';
import 'package:hoomi_app/features/maintenance/ui/widgets/maintenance_entry_card.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

class _MockItemsRepository extends Mock implements ItemsRepository {}

DateTime _today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

DateTime _daysFromToday(int days) {
  final t = _today();
  return DateTime(t.year, t.month, t.day + days);
}

Widget _app({
  required List<Override> overrides,
  Locale locale = const Locale('en'),
  double textScale = 1,
  bool openCreate = false,
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      locale: locale,
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: MaintenanceScreen(openCreate: openCreate),
    ),
  );
}

void main() {
  setUpAll(() {
    registerFallbackValue(CancelToken());
    registerFallbackValue(const MaintenanceEntryUpdate(name: ''));
    registerFallbackValue(<String, Object?>{});
    registerFallbackValue(const ItemsQuery());
  });

  late _MockMaintenanceRepository repo;

  setUp(() => repo = _MockMaintenanceRepository());

  void stubPatch(Future<void> Function() answer) => when(
    () => repo.patchEntry(any(), any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) => answer());

  Map<String, Object?> capturedPatch(String id) =>
      verify(
            () => repo.patchEntry(
              id,
              captureAny(),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).captured.single
          as Map<String, Object?>;

  void stubFetch(
    Map<String, List<MaintenanceEntrySummary>> byStatus, {
    int? total,
  }) {
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        filters: any(named: 'filters'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      // Emulates the server's date filters (`*From` inclusive, `*To` and
      // `dueBefore` exclusive) on the scheduled date.
      final filters = inv.namedArguments[#filters] as Map<String, String>;
      DateTime? day(String key) =>
          filters[key] == null ? null : DateTime.parse(filters[key]!);
      final from = day('scheduledFrom');
      final to = day('scheduledTo') ?? day('dueBefore');
      final items = (byStatus[inv.namedArguments[#status]] ?? const []).where((
        e,
      ) {
        final d = e.scheduledDate;
        if (from == null && to == null) return true;
        if (d == null) return false;
        return (from == null || !d.isBefore(from)) &&
            (to == null || d.isBefore(to));
      }).toList();
      return MaintenancePage(items: items, total: total ?? items.length);
    });
  }

  List<Override> overrides() => [
    maintenanceRepositoryProvider.overrideWithValue(repo),
    wsEventStreamProvider.overrideWith((ref) => const Stream<WsEvent>.empty()),
  ];

  final scheduled = MaintenanceEntrySummary(
    id: 'maint-1',
    itemId: 'item-abc',
    name: 'Engine Check',
    itemName: 'My Car',
    scheduledDate: _daysFromToday(3),
    cost: 49.99,
    description: 'Synthetic oil',
    recurringIntervalDays: 90,
  );
  final overdue = MaintenanceEntrySummary(
    id: 'maint-2',
    itemId: 'item-def',
    name: 'Smoke alarm battery',
    itemName: 'Hallway alarm',
    scheduledDate: _daysFromToday(-40),
  );
  final completed = MaintenanceEntrySummary(
    id: 'maint-3',
    itemId: 'item-abc',
    name: 'Tyre rotation',
    itemName: 'My Car',
    completedDate: _daysFromToday(-2),
  );

  testWidgets('shows the title, both tabs and a loading state', (tester) async {
    final gate = Completer<MaintenancePage>();
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        filters: any(named: 'filters'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) => gate.future);

    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pump();

    expect(find.text('Maintenance'), findsOneWidget);
    expect(find.text('Scheduled'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    gate.complete(const MaintenancePage());
    await tester.pumpAndSettle();
  });

  testWidgets('openCreate opens the item picker (quick add reminder)', (
    tester,
  ) async {
    stubFetch({});
    final items = _MockItemsRepository();
    when(
      () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const ItemsPage());
    await tester.pumpWidget(
      _app(
        overrides: [
          ...overrides(),
          itemsRepositoryProvider.overrideWithValue(items),
        ],
        openCreate: true,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Choose an item'), findsOneWidget);
    expect(find.text('No items found'), findsOneWidget);
  });

  testWidgets('empty Scheduled tab points to the add button', (tester) async {
    stubFetch({});
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    expect(find.text('No scheduled maintenance'), findsOneWidget);
    expect(
      find.text('Tap + to schedule maintenance for one of your items.'),
      findsOneWidget,
    );
  });

  testWidgets('load failure shows a retry that reloads', (tester) async {
    var calls = 0;
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        filters: any(named: 'filters'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      if (calls++ == 0) throw const ServerException(message: 'down');
      return MaintenancePage(items: [scheduled], total: 1);
    });
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reload Maintenance'));
    await tester.pumpAndSettle();

    expect(find.text('Engine Check'), findsOneWidget);
  });

  testWidgets('card shows status, due date, cost, interval, notes and item', (
    tester,
  ) async {
    stubFetch({
      'scheduled': [scheduled, overdue],
    });
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    expect(find.text('Engine Check'), findsOneWidget);
    expect(find.text('Scheduled'), findsWidgets);
    // Due wording replaced the "Due {date}" chip (design).
    expect(find.text('In 3 days'), findsOneWidget);
    expect(find.text('40 days late'), findsOneWidget);
    expect(find.text('\$49.99'), findsOneWidget);
    expect(find.textContaining('Every 90 days'), findsOneWidget);
    expect(find.text('Synthetic oil'), findsOneWidget);
    expect(find.textContaining('My Car'), findsOneWidget);
    expect(find.text('Overdue'), findsWidgets);
    expect(find.text('Done'), findsNWidgets(2));
  });

  testWidgets('mark complete PATCHes the completion date and confirms', (
    tester,
  ) async {
    stubFetch({
      'scheduled': [scheduled],
    });
    stubPatch(() async {});
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(capturedPatch('maint-1'), {'completedDate': apiDateOnly(_today())});
    // Recurring: "Done. Next one in …" (design copy).
    expect(find.text('Done. Next one in 90 days'), findsOneWidget);
    // Recurring: the server already scheduled the next one, so no undo.
    expect(find.widgetWithText(SnackBarAction, 'Undo'), findsNothing);
  });

  testWidgets('a one-off completion can be undone from the snackbar', (
    tester,
  ) async {
    final oneOff = scheduled.copyWith(recurringIntervalDays: 0);
    stubFetch({
      'scheduled': [oneOff],
    });
    stubPatch(() async {});
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
    await tester.pumpAndSettle();

    verify(
      () => repo.patchEntry('maint-1', {
        'completedDate': '',
      }, cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('Marked as not done'), findsOneWidget);
  });

  testWidgets('a failure shows one snackbar, not one per card', (tester) async {
    stubFetch({
      'scheduled': [
        scheduled,
        overdue,
        scheduled.copyWith(id: 'maint-9', name: 'Third'),
      ],
    });
    stubPatch(() async => throw const ServerException(message: 'nope'));
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done').first);
    await tester.pump();
    await tester.pump();

    expect(find.text('Could not mark complete. Try again.'), findsOneWidget);
    // Nothing queued behind it.
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pumpAndSettle();
    expect(find.text('Could not mark complete. Try again.'), findsNothing);
  });

  testWidgets('snooze from the menu moves the date a week', (tester) async {
    stubFetch({
      'scheduled': [scheduled],
    });
    stubPatch(() async {});
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Engine Check'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Snooze'));
    await tester.pumpAndSettle();
    expect(find.text('Snooze until'), findsOneWidget);
    await tester.tap(find.text('1 week'));
    await tester.pumpAndSettle();

    expect(capturedPatch('maint-1'), {
      'scheduledDate': apiDateOnly(_daysFromToday(10)),
    });
    expect(find.textContaining('Snoozed until'), findsOneWidget);
  });

  testWidgets('delete asks first, then deletes and confirms', (tester) async {
    var deleted = false;
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        filters: any(named: 'filters'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => deleted
          ? const MaintenancePage()
          : MaintenancePage(items: [scheduled], total: 1),
    );
    when(
      () => repo.deleteEntry(any(), cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => deleted = true);
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('Engine Check'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete Maintenance'));
    await tester.pumpAndSettle();
    expect(find.text('Delete maintenance entry?'), findsOneWidget);
    await tester.tap(find.text('Delete Maintenance').last);
    await tester.pumpAndSettle();

    verify(
      () => repo.deleteEntry('maint-1', cancelToken: any(named: 'cancelToken')),
    ).called(1);
    expect(find.text('Entry deleted'), findsOneWidget);
    expect(find.text('No scheduled maintenance'), findsOneWidget);
  });

  testWidgets('Overdue filter narrows the list; Show all resets it', (
    tester,
  ) async {
    stubFetch({
      'scheduled': [scheduled, overdue],
    });
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(HChip, 'Overdue'));
    await tester.pumpAndSettle();
    // Filtered by the server, not over the loaded page.
    verify(
      () => repo.fetchMaintenance(
        status: 'scheduled',
        page: 1,
        pageSize: any(named: 'pageSize'),
        filters: {'dueBefore': apiDateOnly(_today())},
        cancelToken: any(named: 'cancelToken'),
      ),
    ).called(1);
    expect(find.text('Smoke alarm battery'), findsOneWidget);
    expect(find.text('Engine Check'), findsNothing);

    await tester.tap(find.widgetWithText(HChip, 'This week'));
    await tester.pumpAndSettle();
    // Neither a 40-day-old task nor (maybe) one 3 days out is guaranteed in
    // this calendar week, so only check the overdue one is gone.
    expect(find.text('Smoke alarm battery'), findsNothing);

    await tester.tap(find.widgetWithText(HChip, 'All'));
    await tester.pumpAndSettle();
    expect(find.byType(MaintenanceEntryCard), findsNWidgets(2));
  });

  testWidgets('Completed tab loads completed entries without completing', (
    tester,
  ) async {
    stubFetch({
      'scheduled': [scheduled],
      'completed': [completed],
    });
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Completed'));
    await tester.pumpAndSettle();

    expect(find.text('Tyre rotation'), findsOneWidget);
    expect(find.text('Engine Check'), findsNothing);
    expect(find.text('Done'), findsNothing);
    expect(find.widgetWithText(HChip, 'Overdue'), findsNothing);
    expect(find.textContaining('Completed '), findsWidgets);

    await tester.longPress(find.text('Tyre rotation'));
    await tester.pumpAndSettle();
    expect(find.text('Snooze'), findsNothing);
  });

  testWidgets('Load more button fetches the next page', (tester) async {
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        filters: any(named: 'filters'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((inv) async {
      final page = inv.namedArguments[#page] as int;
      return MaintenancePage(
        items: [scheduled.copyWith(id: 'p$page', name: 'Page $page task')],
        total: 40,
        page: page,
      );
    });
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Load more'));
    await tester.pumpAndSettle();

    expect(find.text('Page 2 task'), findsOneWidget);
  });

  testWidgets('switching collection reloads instead of showing old data', (
    tester,
  ) async {
    stubFetch({
      'scheduled': [scheduled],
    });
    await tester.pumpWidget(_app(overrides: overrides()));
    await tester.pumpAndSettle();
    expect(find.text('Engine Check'), findsOneWidget);

    stubFetch({
      'scheduled': [overdue],
    });
    final container = ProviderScope.containerOf(
      tester.element(find.byType(MaintenanceScreen)),
    );
    container.read(activeGroupIdProvider.notifier).state = 'group-2';
    await tester.pumpAndSettle();

    expect(find.text('Engine Check'), findsNothing);
    expect(find.text('Smoke alarm battery'), findsOneWidget);
  });

  for (final (locale, scale) in [
    (const Locale('ar'), 2.0),
    (const Locale('de'), 2.0),
  ]) {
    testWidgets(
      'card text keeps a readable width at 320dp, $locale @${scale}x',
      (tester) async {
        tester.view.physicalSize = const Size(320, 800);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        stubFetch({
          'scheduled': [
            scheduled.copyWith(
              name: 'Replace the dishwasher water filter cartridge',
              itemName: 'Kitchen dishwasher with a very long name',
            ),
          ],
        });
        await tester.pumpWidget(
          _app(overrides: overrides(), locale: locale, textScale: scale),
        );
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        await tester.dragUntilVisible(
          find.text('Replace the dishwasher water filter cartridge'),
          find.byType(ListView).first,
          const Offset(0, -200),
        );
        final title = tester.getSize(
          find.text('Replace the dishwasher water filter cartridge'),
        );
        // One letter per line would make this a few dp wide.
        expect(title.width, greaterThan(150));
      },
    );
  }

  group('maintenanceDateQuery', () {
    // Wednesday 2026-10-14.
    final now = DateTime(2026, 10, 14, 18);

    test('this week honours the locale first day', () {
      Map<String, String> week(int firstDay) => maintenanceDateQuery(
        MaintenanceDateFilter.thisWeek,
        completedTab: false,
        now: now,
        firstDayOfWeekIndex: firstDay,
      );

      expect(week(1), {
        'scheduledFrom': '2026-10-12',
        'scheduledTo': '2026-10-19',
      });
      expect(week(0), {
        'scheduledFrom': '2026-10-11',
        'scheduledTo': '2026-10-18',
      });
    });

    test('this month, overdue and the completed tab', () {
      expect(
        maintenanceDateQuery(
          MaintenanceDateFilter.thisMonth,
          completedTab: false,
          now: now,
        ),
        {'scheduledFrom': '2026-10-01', 'scheduledTo': '2026-11-01'},
      );
      expect(
        maintenanceDateQuery(
          MaintenanceDateFilter.overdue,
          completedTab: false,
          now: now,
        ),
        {'dueBefore': '2026-10-14'},
      );
      expect(
        maintenanceDateQuery(
          MaintenanceDateFilter.thisMonth,
          completedTab: true,
          now: now,
        ),
        {'completedFrom': '2026-10-01', 'completedTo': '2026-11-01'},
      );
      expect(
        maintenanceDateQuery(
          MaintenanceDateFilter.overdue,
          completedTab: true,
          now: now,
        ),
        isEmpty,
      );
    });
  });
}
