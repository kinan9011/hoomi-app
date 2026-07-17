// ignore_for_file: avoid_print
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_controller.dart';
import 'package:hoomi_app/features/maintenance/data/maintenance_repository.dart';
import 'package:hoomi_app/features/maintenance/ui/maintenance_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockMaintenanceRepository extends Mock
    implements MaintenanceRepository {}

final CancelToken _cancelToken = CancelToken();

/// Helper: wraps [child] with ProviderScope, MaterialApp, and localization.
/// Pass [overrides] to inject mock providers.
Widget _buildTestApp(Widget child, {List<Override> overrides = const []}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: child,
    ),
  );
}

/// Creates a [ProviderContainer] with a mock repository that returns the
/// given [page] from [fetchMaintenance] and no-ops on mutations.
List<Override> _loadedOverrides({
  required _MockMaintenanceRepository repo,
  required MaintenancePage page,
}) {
  when(
    () => repo.fetchMaintenance(
      status: any(named: 'status'),
      page: any(named: 'page'),
      pageSize: any(named: 'pageSize'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => page);
  when(
    () => repo.markComplete(
      any(),
      name: any(named: 'name'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer(
    (_) async => const MaintenanceEntrySummary(
      id: 'maint-1',
      itemId: 'item-1',
      name: 'Done',
    ),
  );
  when(
    () => repo.deleteEntry(any(), cancelToken: any(named: 'cancelToken')),
  ).thenAnswer((_) async {});

  return [
    maintenanceControllerProvider.overrideWith(
      (ref) =>
          MaintenanceController(repository: repo, cancelToken: _cancelToken),
    ),
  ];
}

void main() {
  setUpAll(() {
    registerFallbackValue(CancelToken());
  });

  // ---------------------------------------------------------------------------
  // Test 1: MaintenanceScreen renders AppBar with 'Maintenance' title
  // ---------------------------------------------------------------------------
  testWidgets('MaintenanceScreen renders AppBar with Maintenance title', (
    tester,
  ) async {
    // Mock: returns empty page so the screen renders without network calls
    final repo = _MockMaintenanceRepository();
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const MaintenancePage(items: [], total: 0, page: 1),
    );

    await tester.pumpWidget(
      _buildTestApp(
        const MaintenanceScreen(),
        overrides: [
          maintenanceControllerProvider.overrideWith(
            (ref) => MaintenanceController(
              repository: repo,
              cancelToken: _cancelToken,
            ),
          ),
        ],
      ),
    );
    await tester.pump();

    expect(find.text('Maintenance'), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // Test 2: Two tabs rendered — Scheduled and Completed
  // ---------------------------------------------------------------------------
  testWidgets('MaintenanceScreen renders Scheduled and Completed tabs', (
    tester,
  ) async {
    final repo = _MockMaintenanceRepository();
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const MaintenancePage(items: [], total: 0, page: 1),
    );

    await tester.pumpWidget(
      _buildTestApp(
        const MaintenanceScreen(),
        overrides: [
          maintenanceControllerProvider.overrideWith(
            (ref) => MaintenanceController(
              repository: repo,
              cancelToken: _cancelToken,
            ),
          ),
        ],
      ),
    );
    await tester.pump();

    expect(find.text('Scheduled'), findsOneWidget);
    expect(find.text('Completed'), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // Test 3: Loading state shows loading indicator
  // ---------------------------------------------------------------------------
  testWidgets('Loading state shows CircularProgressIndicator', (tester) async {
    // Use a completer that resolves immediately after the test checks
    final repo = _MockMaintenanceRepository();
    var callCount = 0;
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async {
      callCount++;
      if (callCount == 1) {
        // Never complete the first call — keeps state in loading
        return Future<MaintenancePage>.delayed(
          const Duration(milliseconds: 100),
          () => const MaintenancePage(items: [], total: 0, page: 1),
        );
      }
      return const MaintenancePage(items: [], total: 0, page: 1);
    });

    await tester.pumpWidget(
      _buildTestApp(
        const MaintenanceScreen(),
        overrides: [
          maintenanceControllerProvider.overrideWith(
            (ref) => MaintenanceController(
              repository: repo,
              cancelToken: _cancelToken,
            ),
          ),
        ],
      ),
    );
    // Pump once to process addPostFrameCallback — state transitions to loading
    await tester.pump();
    // Check loading indicator is present before async completes
    expect(find.byType(CircularProgressIndicator), findsAtLeastNWidgets(1));
    // Let async complete to avoid pending timers
    await tester.pump(const Duration(milliseconds: 200));
  });

  // ---------------------------------------------------------------------------
  // Test 4: Empty state (scheduled tab) shows correct heading
  // ---------------------------------------------------------------------------
  testWidgets('Empty scheduled tab shows No scheduled maintenance heading', (
    tester,
  ) async {
    final repo = _MockMaintenanceRepository();
    when(
      () => repo.fetchMaintenance(
        status: any(named: 'status'),
        page: any(named: 'page'),
        pageSize: any(named: 'pageSize'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer(
      (_) async => const MaintenancePage(items: [], total: 0, page: 1),
    );

    await tester.pumpWidget(
      _buildTestApp(
        const MaintenanceScreen(),
        overrides: [
          maintenanceControllerProvider.overrideWith(
            (ref) => MaintenanceController(
              repository: repo,
              cancelToken: _cancelToken,
            ),
          ),
        ],
      ),
    );
    await tester.pump(); // trigger addPostFrameCallback
    await tester.pump(); // settle async load

    expect(find.text('No scheduled maintenance'), findsOneWidget);
  });

  // ---------------------------------------------------------------------------
  // Test 5: Tapping parent item chip navigates with correct route
  //   NOTE: Full navigation test requires GoRouter context. This test verifies
  //   the chip renders with the correct label; routing is integration-tested.
  // ---------------------------------------------------------------------------
  testWidgets('Entry card renders ActionChip with item name', (tester) async {
    final repo = _MockMaintenanceRepository();
    const entry = MaintenanceEntrySummary(
      id: 'maint-1',
      itemId: 'item-abc',
      name: 'Engine Check',
      itemName: 'My Car',
    );
    final loadedOverrides = _loadedOverrides(
      repo: repo,
      page: const MaintenancePage(items: [entry], total: 1, page: 1),
    );

    await tester.pumpWidget(
      _buildTestApp(const MaintenanceScreen(), overrides: loadedOverrides),
    );
    await tester.pump(); // addPostFrameCallback
    await tester.pump(); // settle

    // The ActionChip label should display itemName
    expect(find.text('My Car'), findsOneWidget);
  });
}
