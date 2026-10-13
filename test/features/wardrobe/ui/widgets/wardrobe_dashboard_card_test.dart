import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/widgets/wardrobe_dashboard_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeItemsRepository extends WardrobeItemsRepository {
  _FakeItemsRepository({
    this.todayCount = 0,
    this.idleCount = 0,
    this.cpwRows = const [],
    this.failAll = false,
  }) : super(Dio());

  /// Items with `worn_today_count > 0`.
  final int todayCount;

  /// Items listed by `/wear/today` that were NOT worn today (the endpoint
  /// lists every active item).
  final int idleCount;
  final List<WardrobeCostPerWearRow> cpwRows;
  final bool failAll;

  @override
  Future<WardrobeTodayResponse> fetchToday({
    DateTime? now,
    CancelToken? cancelToken,
  }) async {
    if (failAll) throw Exception('today down');
    return WardrobeTodayResponse(
      items: [
        for (var i = 0; i < todayCount; i++)
          WardrobeTodayItem(
            profileId: 'p$i',
            itemId: 'item-$i',
            name: 'Item $i',
            timesWorn: 1,
            wornTodayCount: 1,
            lastWorn: DateTime.now(),
          ),
        for (var i = 0; i < idleCount; i++)
          WardrobeTodayItem(
            profileId: 'idle$i',
            itemId: 'idle-$i',
            name: 'Idle $i',
          ),
      ],
    );
  }

  @override
  Future<WardrobeCostPerWearDashboard> fetchCostPerWearDashboard({
    String? sort,
    String? order,
    CancelToken? cancelToken,
  }) async {
    if (failAll) throw Exception('cpw down');
    return WardrobeCostPerWearDashboard(
      headline: const WardrobeCostPerWearHeadline(),
      rows: cpwRows,
      coverage: const WardrobeCoverage(),
    );
  }
}

class _LendingRepository extends WardrobeLifecycleRepository {
  _LendingRepository() : super(Dio());

  @override
  Future<WardrobeActiveLendingsResponse> fetchActiveLendings({
    CancelToken? cancelToken,
  }) async {
    return WardrobeActiveLendingsResponse(
      lendings: [
        WardrobeLendingDetail(
          id: 'l1',
          createdAt: DateTime(2026),
          updatedAt: DateTime(2026),
          groupId: 'g',
          itemId: 'idle-0',
          hostLendingRecordId: 'h1',
          nextReminderAt: DateTime.now().add(const Duration(days: 2)),
        ),
      ],
    );
  }
}

class _FailingLifecycleRepository extends WardrobeLifecycleRepository {
  _FailingLifecycleRepository() : super(Dio());

  @override
  Future<WardrobeActiveLendingsResponse> fetchActiveLendings({
    CancelToken? cancelToken,
  }) async {
    throw Exception('lending endpoint down');
  }
}

Widget _wrap(Widget child, List<Override> overrides) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  testWidgets('shows the empty copy when nothing is worn, lent, or tracked', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const WardrobeDashboardCard(), [
        wardrobeItemsRepositoryProvider.overrideWithValue(
          _FakeItemsRepository(),
        ),
        wardrobeLifecycleRepositoryProvider.overrideWithValue(
          _FailingLifecycleRepository(),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(
      find.text('Log a wear or lend an item to see it here'),
      findsOneWidget,
    );
  });

  testWidgets('a failing lending fetch does not blank the worn-today count', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const WardrobeDashboardCard(), [
        wardrobeItemsRepositoryProvider.overrideWithValue(
          _FakeItemsRepository(todayCount: 3, idleCount: 5),
        ),
        wardrobeLifecycleRepositoryProvider.overrideWithValue(
          _FailingLifecycleRepository(),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('3 worn today'), findsOneWidget);
    expect(find.text('Lending due'), findsNothing);
  });

  testWidgets('renders cost-per-wear rows', (tester) async {
    await tester.pumpWidget(
      _wrap(const WardrobeDashboardCard(), [
        wardrobeItemsRepositoryProvider.overrideWithValue(
          _FakeItemsRepository(
            cpwRows: const [
              WardrobeCostPerWearRow(
                profileId: 'p1',
                itemId: 'item-1',
                name: 'Denim Jacket',
                costPerWearMinor: 250,
                currency: 'usd',
              ),
            ],
          ),
        ),
        wardrobeLifecycleRepositoryProvider.overrideWithValue(
          _FailingLifecycleRepository(),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Best cost per wear'), findsOneWidget);
    expect(find.text('Denim Jacket'), findsOneWidget);
  });

  testWidgets('a lending row shows the item name, never its id', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const WardrobeDashboardCard(), [
        wardrobeItemsRepositoryProvider.overrideWithValue(
          _FakeItemsRepository(idleCount: 1),
        ),
        wardrobeLifecycleRepositoryProvider.overrideWithValue(
          _LendingRepository(),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text('Lending due'), findsOneWidget);
    expect(find.text('Idle 0'), findsOneWidget);
    expect(find.text('idle-0'), findsNothing);
    expect(find.text('0 worn today'), findsOneWidget);
  });

  testWidgets('shows the error + retry when every source fails', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrap(const WardrobeDashboardCard(), [
        wardrobeItemsRepositoryProvider.overrideWithValue(
          _FakeItemsRepository(failAll: true),
        ),
        wardrobeLifecycleRepositoryProvider.overrideWithValue(
          _FailingLifecycleRepository(),
        ),
      ]),
    );
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load your wardrobe overview"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });
}
