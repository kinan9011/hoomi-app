import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/supplies/ui/supply_item_detail_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

class _FakeSuppliesRepository extends SuppliesRepository {
  _FakeSuppliesRepository() : super(Dio());
}

class _StubSuppliesDetailController extends SuppliesDetailController {
  _StubSuppliesDetailController(SuppliesDetailState initialState)
    : super(
        itemId: initialState.itemId,
        repository: _FakeSuppliesRepository(),
        cancelToken: CancelToken(),
      ) {
    state = initialState;
  }

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<void> retry() async {}
}

SupplyItemOut _item() => const SupplyItemOut(
  id: 'item-1',
  name: 'Olive oil',
  description: '',
  quantity: 4,
  unit: PantryUnit.liter,
  lowStockThreshold: 1,
  barcode: '',
  notes: '',
  icon: '',
);

void main() {
  Future<void> pumpScreen(
    WidgetTester tester, {
    Set<String> usableModules = const {},
    SupplyItemOut? overrideItem,
  }) async {
    final item = overrideItem ?? _item();
    final controller = _StubSuppliesDetailController(
      SuppliesDetailState.initial(
        item.id,
      ).copyWith(status: SuppliesDetailStatus.loaded, detail: item),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          suppliesDetailControllerProvider(
            item.id,
          ).overrideWith((ref) => controller),
          // Wave 4: also stops the add-to-shopping-list gating watch from
          // falling through to a real network call for subscription status,
          // which would leave a pending Timer at teardown.
          usableModulesProvider.overrideWithValue(usableModules),
        ],
        child: MaterialApp(
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SupplyItemDetailScreen(itemId: 'item-1'),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('restock action opens the batch form', (tester) async {
    tester.view.physicalSize = const Size(800, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpScreen(tester);

    await tester.tap(find.widgetWithText(FilledButton, 'Restock'));
    await tester.pumpAndSettle();

    final form = find.byType(PantryBatchFormSheet);
    expect(form, findsOneWidget);
  });

  testWidgets('tablet layout keeps the detail content visible', (tester) async {
    tester.view.physicalSize = const Size(1200, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await pumpScreen(tester);

    final scrollView = find.byType(CustomScrollView);
    expect(scrollView, findsOneWidget);
    expect(tester.getSize(scrollView).height, greaterThan(100));
    expect(find.text('Olive oil'), findsWidgets);
  });

  group('Wave 4: pantry → shopping link', () {
    // Size(800, 1000) matches the file's other tests — the compact/mobile
    // width collapses this screen's CustomScrollView to zero height (a
    // pre-existing layout quirk, not exercised by any test in this file).
    testWidgets(
      'shows "Add to list" for a low-stock item when shopping is usable',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await pumpScreen(
          tester,
          usableModules: const {'shopping'},
          overrideItem: _item().copyWith(quantity: 1), // <= lowStockThreshold 1
        );

        expect(find.text('Add to list'), findsOneWidget);
      },
    );

    testWidgets(
      'hides "Add to list" when shopping is not usable, even if low stock',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await pumpScreen(tester, overrideItem: _item().copyWith(quantity: 1));

        expect(find.text('Add to list'), findsNothing);
      },
    );

    testWidgets(
      'hides "Add to list" when shopping is usable but stock is healthy',
      (tester) async {
        tester.view.physicalSize = const Size(800, 1000);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await pumpScreen(tester, usableModules: const {'shopping'});

        expect(find.text('Add to list'), findsNothing);
      },
    );
  });
}
