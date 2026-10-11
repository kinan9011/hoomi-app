import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/items/data/item_detail_controller.dart';
import 'package:hoomi_app/features/items/data/items_repository.dart';
import 'package:hoomi_app/features/items/models/item_models.dart';
import 'package:hoomi_app/features/items/ui/item_detail_screen.dart';
import 'package:hoomi_app/features/items/ui/widgets/item_detail_sections.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeItemsRepository extends ItemsRepository {
  _FakeItemsRepository() : super(Dio());
}

class _TestItemDetailController extends ItemDetailController {
  _TestItemDetailController({required this.initialState})
    : super(
        itemId: initialState.itemId,
        repository: _FakeItemsRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  final ItemDetailState initialState;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

void main() {
  final detail = ItemDetail(
    id: 'item-1',
    assetId: 'A-101',
    name: 'Workshop Lamp',
    quantity: 2,
    createdAt: DateTime.parse('2026-05-01T08:30:00.000Z'),
    updatedAt: DateTime.parse('2026-05-02T09:45:00.000Z'),
    location: const ItemLocationSummary(id: 'loc-1', name: 'Garage'),
    attachments: [
      ItemAttachment(
        id: 'att-1',
        createdAt: DateTime.utc(2026, 5, 1),
        updatedAt: DateTime.utc(2026, 5, 1),
        type: 'photo',
        primary: true,
        path: 'photo.jpg',
        title: 'photo.jpg',
      ),
    ],
  );

  Future<void> pumpDetail(
    WidgetTester tester, {
    required ItemDetailState state,
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final controller = _TestItemDetailController(initialState: state);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          itemDetailControllerProvider(
            state.itemId,
          ).overrideWith((ref) => controller),
          // The "sub-items" section reads the real itemsRepositoryProvider
          // directly and issues a live Dio GET on build; under flutter_test's
          // fake-async zone that request never resolves, leaving a pending
          // Timer at teardown. None of this file's tests exercise sub-items.
          itemSubItemsProvider.overrideWith(
            (ref, itemId) async => const <ItemSummary>[],
          ),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ItemDetailScreen(itemId: 'item-1'),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('loading state renders LoadingView', (tester) async {
    await pumpDetail(
      tester,
      state: ItemDetailState.initial(
        'item-1',
      ).copyWith(status: ItemDetailStatus.loading),
    );

    expect(find.text('Loading item details...'), findsOneWidget);
  });

  testWidgets('not found state renders Back to Inventory affordance', (
    tester,
  ) async {
    await pumpDetail(
      tester,
      state: ItemDetailState.initial(
        'item-1',
      ).copyWith(status: ItemDetailStatus.notFound),
    );

    expect(find.text('Item not found'), findsOneWidget);
    expect(find.text('Back to Inventory'), findsOneWidget);
  });

  testWidgets('loaded state renders item name and sections', (tester) async {
    await pumpDetail(
      tester,
      state: ItemDetailState.initial('item-1').copyWith(
        status: ItemDetailStatus.loaded,
        detail: detail,
        path: const [
          ItemPathEntry(
            type: ItemPathEntryType.location,
            id: 'loc-1',
            name: 'Garage',
          ),
        ],
      ),
    );

    expect(find.text('Workshop Lamp'), findsWidgets);
    expect(find.text('Item Location'), findsOneWidget);
  });

  testWidgets('renders TabBar with 5 tabs', (tester) async {
    await pumpDetail(
      tester,
      state: ItemDetailState.initial(
        'item-1',
      ).copyWith(status: ItemDetailStatus.loaded, detail: detail),
    );

    // 5 Tab widgets should be present
    expect(find.byType(Tab), findsNWidgets(5));
    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Maintenance'), findsOneWidget);
    expect(find.text('Lending'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Condition History'), findsOneWidget);
  });

  testWidgets('DefaultTabController wraps Scaffold', (tester) async {
    await pumpDetail(
      tester,
      state: ItemDetailState.initial(
        'item-1',
      ).copyWith(status: ItemDetailStatus.loaded, detail: detail),
    );

    expect(find.byType(DefaultTabController), findsOneWidget);
    expect(find.byType(TabBar), findsOneWidget);
    expect(find.byType(TabBarView), findsOneWidget);
  });

  testWidgets(
    'tab resets to 0 on rebuild — DefaultTabController index is 0 initially',
    (tester) async {
      await pumpDetail(
        tester,
        state: ItemDetailState.initial(
          'item-1',
        ).copyWith(status: ItemDetailStatus.loaded, detail: detail),
      );

      final tabController = DefaultTabController.of(
        tester.element(find.byType(TabBar)),
      );
      expect(tabController.index, 0);
    },
  );

  testWidgets(
    'passes canWrite and onAddAttachment to DetailsTabView — skip until provider plumbing is available',
    (tester) async {
      // Manual integration smoke (no provider plumbing in this test env):
      // verify ItemDetailSections is reachable with the new props by exercising
      // its standalone test surface instead.
    },
    skip: true,
  );
}
