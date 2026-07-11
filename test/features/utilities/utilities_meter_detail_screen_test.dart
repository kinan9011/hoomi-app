import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/utilities/data/utilities_repository.dart';
import 'package:hoomi_app/features/utilities/models/utilities_models.dart';
import 'package:hoomi_app/features/utilities/ui/utilities_meter_detail_screen.dart';
import 'package:hoomi_app/features/utilities/ui/widgets/utilities_reading_form_sheet.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeUtilitiesRepository extends UtilitiesRepository {
  _FakeUtilitiesRepository() : super(Dio());

  @override
  Future<MeterOut> fetchMeter(String id, {CancelToken? cancelToken}) async {
    return MeterOut(
      id: id,
      groupId: 'group-1',
      name: 'Kitchen Power',
      type: MeterType.electricity,
      unit: 'kWh',
      meterNumber: 'E-1',
      notes: 'Main meter',
    );
  }

  @override
  Future<MeterStatsOut> fetchMeterStats(
    String meterId, {
    StatsQuery? query,
    CancelToken? cancelToken,
  }) async {
    return MeterStatsOut(
      meterId: meterId,
      periodStart: DateTime.utc(2026, 1, 1),
      periodEnd: DateTime.utc(2026, 2, 1),
      consumed: 10,
    );
  }

  @override
  Future<List<MeterContractOut>> fetchContracts(
    String meterId, {
    CancelToken? cancelToken,
  }) async => const [];

  @override
  Future<ReadingsPage> fetchReadings(
    String meterId, {
    int page = 1,
    int limit = 25,
    CancelToken? cancelToken,
  }) async {
    return const ReadingsPage(page: 1, pageSize: 25, total: 0, items: []);
  }

  @override
  Future<List<MeterDeviceOut>> fetchDevices(
    String meterId, {
    CancelToken? cancelToken,
  }) async => const [];
}

Widget _host(_FakeUtilitiesRepository repo, String initialLocation) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/utilities/meters/:id',
        builder: (context, state) =>
            UtilitiesMeterDetailScreen(meterId: state.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'contracts/create',
            builder: (context, state) => const Text('contract-form-opened'),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  return ProviderScope(
    overrides: [utilitiesRepositoryProvider.overrideWithValue(repo)],
    child: MaterialApp.router(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
}

void main() {
  testWidgets('85-10 detail exposes add-reading FAB and edit AppBar action', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(_FakeUtilitiesRepository(), '/utilities/meters/meter-1'),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ExpansionTile), findsNothing);
    expect(find.byType(FloatingActionButton), findsOneWidget);
    expect(
      find.widgetWithText(FloatingActionButton, 'Add reading'),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.edit_outlined).first);
    await tester.pumpAndSettle();
    expect(find.text('Meter number'), findsOneWidget);
  });

  testWidgets('85-10 openReading query opens reading sheet', (tester) async {
    await tester.pumpWidget(
      _host(
        _FakeUtilitiesRepository(),
        '/utilities/meters/meter-1?openReading=1',
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.widgetWithText(FloatingActionButton, 'Add reading'),
      findsOneWidget,
    );
    expect(find.byType(UtilitiesReadingFormSheet), findsOneWidget);
  });

  testWidgets('85-10 openContract query opens contract form route', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(
        _FakeUtilitiesRepository(),
        '/utilities/meters/meter-1?openContract=1',
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('contract-form-opened'), findsOneWidget);
  });
}
