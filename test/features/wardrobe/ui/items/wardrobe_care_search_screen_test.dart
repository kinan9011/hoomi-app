// Widget tests for the Wave 5 care search screen: submits filters, resolves
// the bare item-id response against the items controller's snapshot, and
// renders card-ready rows (no per-hit detail fetch).

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_mutation_status.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_lifecycle_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_lifecycle_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_care_search_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockLifecycleRepository extends Mock
    implements WardrobeLifecycleRepository {}

class _FakeItemsRepository extends WardrobeItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _ScreenItemsController extends WardrobeItemsController {
  _ScreenItemsController(List<WardrobeItem> items)
    : super(repository: _FakeItemsRepository(), cancelToken: CancelToken()) {
    state = WardrobeItemsState(
      status: WardrobeItemsStatus.loaded,
      items: items,
      typeFilter: null,
      isRefreshing: false,
      pendingDeleteIds: const {},
      createStatus: WardrobeMutationStatus.idle,
      searchQuery: '',
      searchStatus: WardrobeSearchStatus.idle,
      searchHits: const [],
      isSearchingMore: false,
      savedViews: const [],
      savedViewsLoading: false,
      savedViewMutationStatus: WardrobeMutationStatus.idle,
    );
  }

  @override
  Future<void> load() async {}
}

const _blazer = WardrobeItem(
  id: 'item-1',
  groupId: 'g',
  name: 'Navy blazer',
  attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
);

void main() {
  late _MockLifecycleRepository repository;

  setUp(() {
    repository = _MockLifecycleRepository();
  });

  Future<void> pumpScreen(WidgetTester tester) async {
    // Six dropdowns + button push the results list well past the default
    // 800x600 test surface.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeLifecycleRepositoryProvider.overrideWithValue(repository),
          wardrobeItemsControllerProvider.overrideWith(
            (ref) => _ScreenItemsController([_blazer]),
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const WardrobeCareSearchScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('submitting resolves matching ids into item cards', (
    tester,
  ) async {
    when(
      () => repository.searchCare(
        washTemp: any(named: 'washTemp'),
        washProcess: any(named: 'washProcess'),
        bleach: any(named: 'bleach'),
        dry: any(named: 'dry'),
        iron: any(named: 'iron'),
        professionalCare: any(named: 'professionalCare'),
      ),
    ).thenAnswer(
      (_) async => const WardrobeCareSearchResponse(itemIds: ['item-1']),
    );

    await pumpScreen(tester);
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.text('Navy blazer'), findsOneWidget);
  });

  testWidgets('a non-matching search shows the no-results empty state', (
    tester,
  ) async {
    when(
      () => repository.searchCare(
        washTemp: any(named: 'washTemp'),
        washProcess: any(named: 'washProcess'),
        bleach: any(named: 'bleach'),
        dry: any(named: 'dry'),
        iron: any(named: 'iron'),
        professionalCare: any(named: 'professionalCare'),
      ),
    ).thenAnswer((_) async => const WardrobeCareSearchResponse(itemIds: []));

    await pumpScreen(tester);
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.text('No matches'), findsOneWidget);
  });

  testWidgets('a search-service failure shows the error view with retry', (
    tester,
  ) async {
    when(
      () => repository.searchCare(
        washTemp: any(named: 'washTemp'),
        washProcess: any(named: 'washProcess'),
        bleach: any(named: 'bleach'),
        dry: any(named: 'dry'),
        iron: any(named: 'iron'),
        professionalCare: any(named: 'professionalCare'),
      ),
    ).thenThrow(Exception('boom'));

    await pumpScreen(tester);
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.text('Care search failed'), findsOneWidget);
  });
}
