import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/locations/data/location_detail_controller.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/locations/ui/location_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

LocationSummary _buildLocation({String id = 'loc-1', String name = 'Bedroom'}) {
  return LocationSummary(
    id: id,
    name: name,
    createdAt: DateTime.parse('2026-05-01T00:00:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T00:00:00.000Z'),
    children: const [],
    itemCount: 0,
  );
}

LocationDetailState _buildLoadedState(LocationSummary location) {
  return LocationDetailState(
    locationId: location.id,
    status: LocationDetailStatus.loaded,
    location: location,
    items: const [],
    total: 0,
    page: 1,
    isLoadingMore: false,
  );
}

void main() {
  Future<void> pumpScreen(
    WidgetTester tester, {
    required LocationDetailState state,
    String initialLocation = '${AppRoutes.locations}/loc-1',
  }) async {
    final router = GoRouter(
      initialLocation: initialLocation,
      routes: [
        GoRoute(
          path: AppRoutes.locations,
          builder: (context, state) =>
              const Scaffold(body: Text('locations-root')),
          routes: [
            GoRoute(
              path: ':id',
              builder: (context, state) => LocationDetailScreen(
                locationId: state.pathParameters['id']!,
              ),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          locationDetailControllerProvider.overrideWith(
            (ref, id) => _StubController(state),
          ),
        ],
        child: MaterialApp.router(
          theme: ThemeData.light().copyWith(
            extensions: [HoomiColors.light],
          ),
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('renders its own AppBar with back button + title + actions', (
    tester,
  ) async {
    final location = _buildLocation(name: 'Bedroom');
    await pumpScreen(tester, state: _buildLoadedState(location));

    expect(find.widgetWithText(AppBar, 'Bedroom'), findsOneWidget);
    expect(find.byTooltip('Back'), findsOneWidget);
    expect(find.byIcon(Icons.more_vert), findsOneWidget);
  });

  testWidgets('back button pops the branch Navigator', (tester) async {
    final location = _buildLocation();
    await pumpScreen(tester, state: _buildLoadedState(location));

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    expect(find.text('locations-root'), findsOneWidget);
  });

  testWidgets('does not write to pageHeaderProvider', (tester) async {
    // After removal of pageHeaderProvider, this test only asserts the screen
    // renders without crashing when no provider exists. Acts as a smoke test
    // that the deletion of pageHeaderProvider is safe.
    final location = _buildLocation();
    await pumpScreen(tester, state: _buildLoadedState(location));

    expect(find.widgetWithText(AppBar, 'Bedroom'), findsOneWidget);
  });
}

class _StubController extends LocationDetailController {
  _StubController(LocationDetailState initial)
    : super(
        locationId: initial.locationId,
        repository: _FakeLocationsRepository(),
        itemsRepository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initial;
  }

  @override
  Future<void> load() async {}
}

class _FakeLocationsRepository extends LocationsRepository {
  _FakeLocationsRepository() : super(Dio());
}

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}