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
  _FakeItemsRepository({this.todayCount = 0, this.cpwRows = const []})
    : super(Dio());

  final int todayCount;
  final List<WardrobeCostPerWearRow> cpwRows;

  @override
  Future<WardrobeTodayResponse> fetchToday({CancelToken? cancelToken}) async {
    return WardrobeTodayResponse(
      items: List.generate(
        todayCount,
        (i) => WardrobeTodayItem(
          profileId: 'p$i',
          itemId: 'item-$i',
          name: 'Item $i',
        ),
      ),
    );
  }

  @override
  Future<WardrobeCostPerWearDashboard> fetchCostPerWearDashboard({
    String? sort,
    String? order,
    CancelToken? cancelToken,
  }) async {
    return WardrobeCostPerWearDashboard(
      headline: const WardrobeCostPerWearHeadline(),
      rows: cpwRows,
      coverage: const WardrobeCoverage(),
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
          _FakeItemsRepository(todayCount: 3),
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
}
