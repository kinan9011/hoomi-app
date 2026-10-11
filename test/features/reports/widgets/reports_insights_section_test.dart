import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_controller.dart';
import 'package:hoomi_app/features/dashboard/data/analytics_repository.dart';
import 'package:hoomi_app/features/dashboard/data/dashboard_controller.dart'
    show DashboardSection;
import 'package:hoomi_app/features/dashboard/models/analytics_models.dart';
import 'package:hoomi_app/features/reports/ui/widgets/reports_insights_section.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _LoadedAnalyticsController extends AnalyticsController {
  _LoadedAnalyticsController()
    : super(
        repository: AnalyticsRepository(Dio()),
        cancelToken: CancelToken(),
      ) {
    state = AnalyticsState(
      tagStats: DashboardSection.empty(data: []),
      locationStats: DashboardSection.empty(data: []),
      mostExpensive: DashboardSection.empty(data: []),
      warrantyExpiring: DashboardSection.empty(data: []),
      activeLending: DashboardSection.loaded(
        const ActiveLendingResponse(
          count: 1,
          items: [
            LendingSummary(
              id: 'lend-1',
              itemId: 'item-1',
              borrowerName: 'Alex',
              lentDate: null,
            ),
          ],
        ),
      ),
      maintenanceCosts: DashboardSection.empty(data: []),
      valueOverTime: DashboardSection.empty(
        data: const ValueOverTime(
          priceAtStart: 0,
          priceAtEnd: 0,
          start: null,
          end: null,
        ),
      ),
    );
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> setPeriod(AnalyticsPeriod period) async {
    state = state.copyWith(period: period);
  }
}

void main() {
  testWidgets('renders the lent-items card and opens the no-query sheet', (
    tester,
  ) async {
    final router = GoRouter(
      initialLocation: Routes.reports_,
      routes: [
        GoRoute(
          path: Routes.reports_,
          builder: (context, state) => const Scaffold(
            body: SingleChildScrollView(child: ReportsInsightsSection()),
          ),
        ),
        GoRoute(
          path: '/items/:id/lending',
          builder: (context, state) =>
              Text('LENDING/${state.pathParameters['id']}'),
        ),
      ],
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          analyticsControllerProvider.overrideWith(
            (ref) => _LoadedAnalyticsController(),
          ),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Lent Items'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.text('View all'));
    await tester.pumpAndSettle();
    expect(find.text('Alex'), findsOneWidget);

    await tester.tap(find.text('Alex'));
    await tester.pumpAndSettle();

    // The old broken link was `/items?lendingStatus=lent`; this must be gone.
    expect(find.text('LENDING/item-1'), findsOneWidget);
  });
}
