import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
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
  Future<void> pumpScreen(WidgetTester tester) async {
    final item = _item();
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
}
