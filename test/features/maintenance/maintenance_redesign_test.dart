import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/api_date.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/websocket/websocket_event.dart';
import 'package:hoomi_app/core/websocket/websocket_provider.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/ui/maintenance_screen.dart';
import 'package:hoomi_app/features/maintenance/ui/maintenance_task_detail_screen.dart';
import 'package:hoomi_app/features/maintenance/ui/widgets/maintenance_entry_card.dart';
import 'package:hoomi_app/features/shell/widgets/glass_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

/// In-memory backend: status / q / dueBefore filters, paging, and the
/// server's "complete a recurring entry → schedule the next one".
class _FakeRepo implements MaintenanceRepository {
  _FakeRepo(this.entries);

  List<MaintenanceEntrySummary> entries;
  final patches = <(String, Map<String, Object?>)>[];
  final deleted = <String>[];
  final statuses = <String>[];
  final updates = <(String, MaintenanceEntryUpdate)>[];

  /// Acts like the offline decorator: applies the edit, then reports it queued.
  bool queueUpdates = false;

  @override
  Future<MaintenancePage> fetchMaintenance({
    required String status,
    int page = 1,
    int pageSize = 25,
    Map<String, String> filters = const {},
    CancelToken? cancelToken,
  }) async {
    statuses.add(status);
    final q = filters['q']?.toLowerCase();
    final dueBefore = filters['dueBefore'] == null
        ? null
        : DateTime.parse(filters['dueBefore']!);
    final list = entries.where((e) {
      final done = e.completedDate != null;
      if (status == 'scheduled' && done) return false;
      if (status == 'completed' && !done) return false;
      if (q != null && !e.name.toLowerCase().contains(q)) return false;
      if (dueBefore != null &&
          !(e.scheduledDate?.isBefore(dueBefore) ?? false)) {
        return false;
      }
      return true;
    }).toList();
    return MaintenancePage(
      items: list.skip((page - 1) * pageSize).take(pageSize).toList(),
      total: list.length,
      page: page,
      pageSize: pageSize,
    );
  }

  @override
  Future<void> patchEntry(
    String entryId,
    Map<String, Object?> fields, {
    CancelToken? cancelToken,
  }) async {
    patches.add((entryId, fields));
    final i = entries.indexWhere((e) => e.id == entryId);
    final e = entries[i];
    if (fields['completedDate'] case final String done) {
      entries[i] = e.copyWith(
        completedDate: done.isEmpty ? null : DateTime.parse(done),
      );
      if (done.isNotEmpty && e.recurringIntervalDays > 0) {
        entries.add(
          e.copyWith(
            id: '${e.id}-next',
            scheduledDate: _days(e.recurringIntervalDays),
          ),
        );
      }
    }
    if (fields['scheduledDate'] case final String date) {
      entries[i] = e.copyWith(scheduledDate: DateTime.parse(date));
    }
  }

  @override
  Future<void> deleteEntry(String entryId, {CancelToken? cancelToken}) async {
    deleted.add(entryId);
    entries.removeWhere((e) => e.id == entryId);
  }

  @override
  Future<MaintenanceEntrySummary> updateEntry(
    String entryId,
    MaintenanceEntryUpdate request, {
    CancelToken? cancelToken,
  }) async {
    updates.add((entryId, request));
    final i = entries.indexWhere((e) => e.id == entryId);
    entries[i] = entries[i].copyWith(
      name: request.name,
      scheduledDate: request.scheduledDate,
      completedDate: request.completedDate,
    );
    if (queueUpdates) throw const QueuedOfflineException();
    return entries[i];
  }
}

class _MockItemsRepository extends Mock implements ItemsRepository {}

DateTime _days(int n) {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day + n);
}

final _late = MaintenanceEntrySummary(
  id: 'late',
  itemId: 'item-alarm',
  name: 'Smoke alarm battery',
  itemName: 'Hallway alarm',
  scheduledDate: _days(-3),
);
final _week = MaintenanceEntrySummary(
  id: 'week',
  itemId: 'item-abc',
  name: 'Engine Check',
  itemName: 'My Car',
  scheduledDate: _days(3),
  cost: 49.99,
  description: '1. Drain the oil\n2. Replace the filter',
  recurringIntervalDays: 90,
);
final _later = MaintenanceEntrySummary(
  id: 'later',
  itemId: 'item-house',
  name: 'Gutter cleaning',
  itemName: 'House',
  scheduledDate: _days(30),
);
final _completed = MaintenanceEntrySummary(
  id: 'done',
  itemId: 'item-abc',
  name: 'Tyre rotation',
  itemName: 'My Car',
  completedDate: _days(-2),
);

void main() {
  setUpAll(() => registerFallbackValue(const ItemsQuery()));

  late _FakeRepo repo;
  setUp(() => repo = _FakeRepo([_late, _week, _later, _completed]));

  Future<GoRouter> pump(
    WidgetTester tester, {
    String location = '/maintenance',
    Size size = const Size(390, 900),
    Locale locale = const Locale('en'),
    double textScale = 1,
    List<Override> extra = const [],
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: '/maintenance',
          builder: (_, s) => MaintenanceScreen(
            openCreate: s.uri.queryParameters['create'] == '1',
          ),
          routes: [
            GoRoute(
              path: ':id',
              builder: (_, s) =>
                  MaintenanceTaskDetailScreen(entryId: s.pathParameters['id']!),
            ),
          ],
        ),
        GoRoute(
          path: '/detail-only/:id',
          builder: (_, s) =>
              MaintenanceTaskDetailScreen(entryId: s.pathParameters['id']!),
        ),
        GoRoute(
          path: '/items/:id',
          builder: (_, s) =>
              Scaffold(body: Text('item page ${s.pathParameters['id']}')),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          maintenanceRepositoryProvider.overrideWithValue(repo),
          wsEventStreamProvider.overrideWith(
            (ref) => const Stream<WsEvent>.empty(),
          ),
          ...extra,
        ],
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(
            state: AppearanceState(),
            brightness: Brightness.light,
          ),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Finder rowOf(String name) => find.ancestor(
    of: find.text(name),
    matching: find.byType(MaintenanceEntryCard),
  );

  Finder doneIn(String name) =>
      find.descendant(of: rowOf(name), matching: find.text('Done'));

  double top(Finder f) => f.evaluate().isEmpty
      ? double.nan
      : (f.evaluate().first.renderObject! as RenderBox)
            .localToGlobal(Offset.zero)
            .dy;

  testWidgets('groups tasks into Late, This week, Later', (tester) async {
    await pump(tester, size: const Size(390, 1600));

    expect(find.text('Maintenance'), findsOneWidget);
    expect(find.text('2 things to do this week'), findsOneWidget);
    final late = find.widgetWithText(SecTitle, 'Late');
    final week = find.widgetWithText(SecTitle, 'This week');
    final later = find.widgetWithText(SecTitle, 'Later');
    final order = [
      top(late),
      top(find.text('Smoke alarm battery')),
      top(week),
      top(find.text('Engine Check')),
      top(later),
      top(find.text('Gutter cleaning')),
    ];
    for (var i = 1; i < order.length; i++) {
      expect(order[i], greaterThan(order[i - 1]), reason: 'position $i');
    }
    // Due wording + "{item} · Every N days".
    expect(find.text('3 days late'), findsOneWidget);
    expect(find.text('In 3 days'), findsOneWidget);
    expect(find.text('In 30 days'), findsOneWidget);
    expect(find.text('My Car · Every 90 days'), findsOneWidget);
    expect(find.text('Done'), findsNWidgets(3));
    expect(find.text('Tyre rotation'), findsNothing);
  });

  testWidgets('Done completes and shows undo', (tester) async {
    await pump(tester);

    // One-off: confirm with Undo.
    await tester.tap(doneIn('Smoke alarm battery'));
    await tester.pumpAndSettle();
    expect(repo.patches.single.$1, 'late');
    expect(repo.patches.single.$2, {'completedDate': apiDateOnly(_days(0))});
    expect(find.text('Marked as complete'), findsOneWidget);
    expect(find.text('Smoke alarm battery'), findsNothing);
    await tester.tap(find.widgetWithText(SnackBarAction, 'Undo'));
    await tester.pumpAndSettle();
    expect(repo.patches.last.$1, 'late');
    expect(repo.patches.last.$2, {'completedDate': ''});
    expect(find.text('Marked as not done'), findsOneWidget);
    expect(find.text('Smoke alarm battery'), findsOneWidget);
  });

  testWidgets(
    'Done on a recurring task shows the next one in its group, no Undo',
    (tester) async {
      await pump(tester);

      await tester.tap(doneIn('Engine Check'));
      await tester.pumpAndSettle();

      expect(find.text('Done. Next one in 90 days'), findsOneWidget);
      expect(find.widgetWithText(SnackBarAction, 'Undo'), findsNothing);
      // The next occurrence (from the reload) sits under Later.
      expect(find.text('In 90 days'), findsOneWidget);
      expect(
        top(find.text('Engine Check')),
        greaterThan(top(find.widgetWithText(SecTitle, 'Later'))),
      );
      expect(find.widgetWithText(SecTitle, 'This week'), findsNothing);
    },
  );

  // S11: the "Next one in N" interval is scoped to the Done that set it.
  testWidgets(
    'a completion made elsewhere never reuses the last Done interval',
    (tester) async {
      await pump(tester);
      await tester.tap(doneIn('Engine Check'));
      await tester.pumpAndSettle();
      expect(find.text('Done. Next one in 90 days'), findsOneWidget);
      final screen = tester.element(find.byType(MaintenanceScreen));
      ScaffoldMessenger.of(screen).clearSnackBars();
      await tester.pumpAndSettle();

      // Another surface completes a 30-day recurring task through the shared
      // controller, without going through this screen's Done.
      await ProviderScope.containerOf(screen)
          .read(maintenanceControllerProvider.notifier)
          .markComplete(_later.copyWith(recurringIntervalDays: 30));
      await tester.pumpAndSettle();

      expect(find.text('Done. Next one in 90 days'), findsNothing);
      expect(find.text('Marked as complete'), findsOneWidget);
    },
  );

  testWidgets('tap opens detail', (tester) async {
    final router = await pump(tester);

    await tester.tap(find.text('Engine Check'));
    await tester.pumpAndSettle();

    expect(router.state.uri.path, '/maintenance/week');
    expect(find.byType(MaintenanceTaskDetailScreen), findsOneWidget);
    expect(find.text('Due in 3 days'), findsOneWidget);
    expect(find.text('Next week'), findsOneWidget);
    expect(find.text('Mark as done'), findsOneWidget);
    // Numbered description → steps.
    expect(find.text('How to do it'), findsOneWidget);
    expect(find.byType(HSteps), findsOneWidget);
    expect(find.text('Drain the oil'), findsOneWidget);
    expect(find.text('Replace the filter'), findsOneWidget);
    expect(find.text('Every 90 days'), findsOneWidget);
    expect(find.text('\$49.99'), findsOneWidget);

    // For item → opens the item.
    await tester.ensureVisible(find.bySemanticsLabel('Open item My Car'));
    await tester.tap(find.bySemanticsLabel('Open item My Car'));
    await tester.pumpAndSettle();
    expect(find.text('item page item-abc'), findsOneWidget);
  });

  testWidgets('Next week snoozes 7 days', (tester) async {
    await pump(tester, location: '/maintenance/week');

    await tester.tap(find.text('Next week'));
    await tester.pumpAndSettle();

    expect(repo.patches.single.$1, 'week');
    expect(repo.patches.single.$2, {'scheduledDate': apiDateOnly(_days(10))});
    // Back on the list, which confirms.
    expect(find.byType(MaintenanceTaskDetailScreen), findsNothing);
    expect(find.textContaining('Snoozed until'), findsOneWidget);
  });

  testWidgets('Mark as done completes and returns to the list', (tester) async {
    await pump(tester, location: '/maintenance/week');

    await tester.tap(find.text('Mark as done'));
    await tester.pumpAndSettle();

    expect(repo.patches.single.$2, {'completedDate': apiDateOnly(_days(0))});
    expect(find.byType(MaintenanceTaskDetailScreen), findsNothing);
    expect(find.text('Done. Next one in 90 days'), findsOneWidget);
  });

  testWidgets('Completed tab lists completed entries', (tester) async {
    await pump(tester);

    await tester.tap(find.text('Completed'));
    await tester.pumpAndSettle();

    expect(repo.statuses.last, 'completed');
    expect(find.text('Tyre rotation'), findsOneWidget);
    expect(find.text('Engine Check'), findsNothing);
    expect(find.textContaining('Completed '), findsOneWidget);
    expect(find.text('Done'), findsNothing);
    expect(find.byType(SecTitle), findsNothing);
    expect(find.widgetWithText(HChip, 'Overdue'), findsNothing);

    // Its detail has no Next week / Mark as done.
    await tester.tap(find.text('Tyre rotation'));
    await tester.pumpAndSettle();
    expect(find.text('Next week'), findsNothing);
    expect(find.text('Mark as done'), findsNothing);
    expect(find.textContaining('Completed '), findsOneWidget);
  });

  // Keep-list (DESIGN_HANDOFF.md:894-910): every action of the old screen.
  group('keep-list', () {
    testWidgets('long-press menu: Snooze sheet (1/2 weeks, 1 month, date)', (
      tester,
    ) async {
      await pump(tester);

      await tester.longPress(find.text('Smoke alarm battery'));
      await tester.pumpAndSettle();
      expect(find.text('Edit Maintenance'), findsOneWidget);
      expect(find.text('Delete Maintenance'), findsOneWidget);
      await tester.tap(find.text('Snooze'));
      await tester.pumpAndSettle();

      expect(find.text('Snooze until'), findsOneWidget);
      expect(find.text('1 week'), findsOneWidget);
      expect(find.text('1 month'), findsOneWidget);
      expect(find.text('Pick a date'), findsOneWidget);
      await tester.tap(find.text('2 weeks'));
      await tester.pumpAndSettle();

      // Overdue: counts from today.
      expect(repo.patches.single.$1, 'late');
      expect(repo.patches.single.$2, {'scheduledDate': apiDateOnly(_days(14))});
      expect(find.textContaining('Snoozed until'), findsOneWidget);
    });

    testWidgets('detail long-press on Next week opens the snooze sheet', (
      tester,
    ) async {
      await pump(tester, location: '/maintenance/week');

      await tester.longPress(find.text('Next week'));
      await tester.pumpAndSettle();
      expect(find.text('Snooze until'), findsOneWidget);
      expect(repo.patches, isEmpty);
    });

    testWidgets('detail overflow: Edit opens the form sheet', (tester) async {
      await pump(tester, location: '/maintenance/week');

      await tester.tap(find.byTooltip('More actions'));
      await tester.pumpAndSettle();
      expect(find.text('Snooze'), findsOneWidget);
      await tester.tap(find.text('Edit Maintenance'));
      await tester.pumpAndSettle();

      expect(find.text('Edit Maintenance Record'), findsOneWidget);
    });

    testWidgets('detail overflow: saving an edit goes through the module', (
      tester,
    ) async {
      await pump(tester, location: '/maintenance/week');

      await tester.tap(find.byTooltip('More actions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit Maintenance'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Engine service');
      await tester.tap(find.text('Save Maintenance'));
      await tester.pumpAndSettle();

      expect(repo.updates.single.$1, 'week');
      expect(repo.updates.single.$2.name, 'Engine service');
      // PUT replaces every field: the recurrence the form doesn't edit stays.
      expect(repo.updates.single.$2.recurringIntervalDays, 90);
      expect(find.text('Edit Maintenance Record'), findsNothing);
      expect(find.text('Engine service'), findsWidgets);
    });

    testWidgets('an edit queued offline closes the form and says so', (
      tester,
    ) async {
      repo.queueUpdates = true;
      await pump(tester, location: '/maintenance/week');

      await tester.tap(find.byTooltip('More actions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Edit Maintenance'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).first, 'Engine service');
      await tester.tap(find.text('Save Maintenance'));
      await tester.pumpAndSettle();

      expect(find.text('Edit Maintenance Record'), findsNothing);
      expect(find.textContaining('Saved offline'), findsOneWidget);
    });

    testWidgets('detail overflow: Delete asks, deletes, returns to the list', (
      tester,
    ) async {
      await pump(tester, location: '/maintenance/week');

      await tester.tap(find.byTooltip('More actions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete Maintenance'));
      await tester.pumpAndSettle();
      expect(find.text('Delete maintenance entry?'), findsOneWidget);
      await tester.tap(find.text('Delete Maintenance').last);
      await tester.pumpAndSettle();

      expect(repo.deleted, ['week']);
      expect(find.byType(MaintenanceTaskDetailScreen), findsNothing);
      expect(find.text('Entry deleted'), findsOneWidget);
      expect(find.text('Engine Check'), findsNothing);
    });

    testWidgets('Add reminder opens the item picker', (tester) async {
      final items = _MockItemsRepository();
      when(
        () => items.fetchItems(any(), cancelToken: any(named: 'cancelToken')),
      ).thenAnswer((_) async => const ItemsPage());
      await pump(
        tester,
        extra: [itemsRepositoryProvider.overrideWithValue(items)],
      );

      await tester.tap(find.text('Add reminder'));
      await tester.pumpAndSettle();
      expect(find.text('Choose an item'), findsOneWidget);
      expect(find.text('No items found'), findsOneWidget);
    });

    testWidgets('search and the Overdue filter narrow on the server', (
      tester,
    ) async {
      await pump(tester);

      await tester.enterText(find.byType(TextField), 'gutter');
      await tester.pump(const Duration(seconds: 1));
      await tester.pumpAndSettle();
      expect(find.text('Gutter cleaning'), findsOneWidget);
      expect(find.text('Engine Check'), findsNothing);

      await tester.tap(find.byTooltip('Clear'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(HChip, 'Overdue'));
      await tester.pumpAndSettle();
      expect(find.text('Smoke alarm battery'), findsOneWidget);
      expect(find.text('Engine Check'), findsNothing);
    });

    testWidgets('deep link loads an entry the list has not loaded', (
      tester,
    ) async {
      await pump(tester, location: '/detail-only/done');

      expect(repo.statuses, ['both']);
      expect(find.text('Tyre rotation'), findsOneWidget);
    });

    testWidgets('deep link to a missing entry says so, with a bar', (
      tester,
    ) async {
      await pump(tester, location: '/detail-only/nope');

      expect(find.text('This entry no longer exists.'), findsOneWidget);
      // Nothing beneath this deep link: the bar stays (its menu button needs
      // the shell's drawer, absent in this test).
      expect(find.byType(GlassTopBar), findsOneWidget);

      // Under the list route (the manifest's /maintenance/:id): Back
      // returns to the list.
      await pump(tester, location: '/maintenance/nope');
      expect(find.text('This entry no longer exists.'), findsOneWidget);
      expect(find.byType(GlassTopBar), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      expect(find.byType(MaintenanceTaskDetailScreen), findsNothing);
      expect(find.byType(MaintenanceScreen), findsOneWidget);
    });
  });

  for (final locale in const [Locale('de'), Locale('ar')]) {
    testWidgets('list and detail fit 320 px at 2x text ($locale)', (
      tester,
    ) async {
      repo.entries[1] = _week.copyWith(
        name: 'Replace the dishwasher water filter cartridge',
        itemName: 'Kitchen dishwasher with a very long name',
      );
      await pump(
        tester,
        size: const Size(320, 640),
        locale: locale,
        textScale: 2,
      );
      expect(tester.takeException(), isNull);
      await tester.dragUntilVisible(
        find.text('Replace the dishwasher water filter cartridge'),
        find.byType(ListView).first,
        const Offset(0, -200),
      );
      final title = tester.getSize(
        find.text('Replace the dishwasher water filter cartridge'),
      );
      expect(title.width, greaterThan(150));

      await tester.tap(
        find.text('Replace the dishwasher water filter cartridge'),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.byType(MaintenanceTaskDetailScreen), findsOneWidget);
    });
  }
}
