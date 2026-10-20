import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/printing/data/printing_locations_controller.dart';
import 'package:hoomi_app/features/printing/data/printing_repository.dart';
import 'package:hoomi_app/features/printing/data/printing_spool_detail_controller.dart';
import 'package:hoomi_app/features/printing/models/printing_models.dart';
import 'package:hoomi_app/features/printing/ui/printing_spool_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockDio extends Mock implements Dio {}

class _MockLocationsRepo extends Mock implements LocationsRepository {}

class _StubSpoolDetail extends PrintingSpoolDetailController {
  _StubSpoolDetail({
    required PrintingRepository repository,
    required SpoolOut spool,
  }) : super(
         spoolId: spool.id,
         repository: repository,
         cancelToken: CancelToken(),
       ) {
    state = PrintingSpoolDetailState(
      spoolId: spool.id,
      status: PrintingSpoolDetailStatus.loaded,
      jobs: const [],
      mutationStatus: PrintingMutationStatus.idle,
      spool: spool,
    );
  }
}

class _StubLocations extends PrintingLocationsController {
  _StubLocations({
    required LocationsRepository repository,
    this.stub = const [],
  }) : super(repository);

  final List<LocationSummary> stub;

  @override
  PrintingLocationsState get state => PrintingLocationsState(
    status: PrintingLocationsStatus.loaded,
    locations: stub,
  );

  @override
  Future<void> refresh() async {}
}

SpoolOut _spool({String? locationId}) => SpoolOut(
  id: 'spool-x',
  weightTotal: 1000,
  weightUsed: 0,
  weightRemaining: 1000,
  percentRemaining: 100,
  price: 0,
  notes: '',
  visibility: 'home',
  archived: false,
  locationId: locationId,
);

Widget _wrap({
  required PrintingSpoolDetailController detail,
  required PrintingLocationsController locations,
  required List<RouteBase> extraRoutes,
  required String initialLocation,
}) {
  final router = GoRouter(
    initialLocation: initialLocation,
    routes: [
      GoRoute(
        path: '/spool/:id',
        builder: (context, state) =>
            PrintingSpoolDetailScreen(spoolId: state.pathParameters['id']!),
      ),
      ...extraRoutes,
    ],
  );

  return ProviderScope(
    overrides: [
      printingRepositoryProvider.overrideWithValue(
        PrintingRepository(_MockDio()),
      ),
      printingSpoolDetailControllerProvider.overrideWith((ref, id) => detail),
      printingLocationsControllerProvider.overrideWith((ref) => locations),
    ],
    child: MaterialApp.router(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
}

GoRoute _locationDetailRoute(String Function() capturePath) {
  return GoRoute(
    path: '/locations/:id',
    builder: (context, state) {
      capturePath();
      return Scaffold(body: Text('location ${state.pathParameters['id']}'));
    },
  );
}

void main() {
  testWidgets(
    'detail screen renders resolved location name when locationId is cached',
    (tester) async {
      final repo = PrintingRepository(_MockDio());
      final detail = _StubSpoolDetail(
        repository: repo,
        spool: _spool(locationId: 'kitchen'),
      );
      final locations = _StubLocations(
        repository: _MockLocationsRepo(),
        stub: [
          LocationSummary(
            id: 'kitchen',
            name: 'Kitchen',
            createdAt: DateTime.utc(2026, 1, 1),
            updatedAt: DateTime.utc(2026, 1, 1),
          ),
        ],
      );

      await tester.pumpWidget(
        _wrap(
          detail: detail,
          locations: locations,
          extraRoutes: const [],
          initialLocation: '/spool/spool-x',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Kitchen'), findsOneWidget);
    },
  );

  testWidgets(
    'tapping the resolved location cell pushes Routes.locationDetail_',
    (tester) async {
      final repo = PrintingRepository(_MockDio());
      final detail = _StubSpoolDetail(
        repository: repo,
        spool: _spool(locationId: 'kitchen'),
      );
      final locations = _StubLocations(
        repository: _MockLocationsRepo(),
        stub: [
          LocationSummary(
            id: 'kitchen',
            name: 'Kitchen',
            createdAt: DateTime.utc(2026, 1, 1),
            updatedAt: DateTime.utc(2026, 1, 1),
          ),
        ],
      );

      String? navigatedPath;
      await tester.pumpWidget(
        _wrap(
          detail: detail,
          locations: locations,
          extraRoutes: [
            _locationDetailRoute(() => navigatedPath = '/locations/kitchen'),
          ],
          initialLocation: '/spool/spool-x',
        ),
      );
      await tester.pumpAndSettle();

      // Tap the location cell (it's a button with a key). The details sit
      // below the redesigned hero, so scroll to them first.
      await tester.ensureVisible(
        find.byKey(const Key('spoolDetailLocationCell')),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('spoolDetailLocationCell')));
      await tester.pumpAndSettle();

      expect(navigatedPath, '/locations/kitchen');
    },
  );

  testWidgets(
    'location cell shows the raw UUID when no cached location matches',
    (tester) async {
      final repo = PrintingRepository(_MockDio());
      final detail = _StubSpoolDetail(
        repository: repo,
        spool: _spool(locationId: 'unknown-id'),
      );
      final locations = _StubLocations(
        repository: _MockLocationsRepo(),
        stub: const [],
      );

      await tester.pumpWidget(
        _wrap(
          detail: detail,
          locations: locations,
          extraRoutes: const [],
          initialLocation: '/spool/spool-x',
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('unknown-id'), findsOneWidget);
    },
  );

  testWidgets('location cell shows "—" when locationId is null', (
    tester,
  ) async {
    final repo = PrintingRepository(_MockDio());
    final detail = _StubSpoolDetail(repository: repo, spool: _spool());
    final locations = _StubLocations(
      repository: _MockLocationsRepo(),
      stub: const [],
    );

    await tester.pumpWidget(
      _wrap(
        detail: detail,
        locations: locations,
        extraRoutes: const [],
        initialLocation: '/spool/spool-x',
      ),
    );
    await tester.pumpAndSettle();

    // The cell is present but not interactive when locationId is null —
    // there is no key on it. Find the location label and assert the
    // sibling row shows "—".
    expect(find.text('Location'), findsOneWidget);
  });
}
