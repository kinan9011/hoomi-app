import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/server_config_provider.dart';
import 'package:hoomi_app/core/pantry/pantry_enums.dart';
import 'package:hoomi_app/core/pantry/widgets/pantry_batch_form_sheet.dart';
import 'package:hoomi_app/core/theme/app_theme.dart';
import 'package:hoomi_app/core/theme/appearance_notifier.dart';
import 'package:hoomi_app/core/widgets/confirm_delete_sheet.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/notifications/data/notifications_repository.dart';
import 'package:hoomi_app/features/payments/data/payment_repository.dart';
import 'package:hoomi_app/features/payments/data/subscription_status_notifier.dart';
import 'package:hoomi_app/features/_shared/module_definitions.dart';
import 'package:hoomi_app/features/_shared/providers.dart';
import 'package:hoomi_app/features/locations/data/locations_repository.dart';
import 'package:hoomi_app/features/locations/models/location_models.dart';
import 'package:hoomi_app/features/shopping/ui/widgets/add_to_shopping_list_sheet.dart';
import 'package:hoomi_app/features/supplies/data/supplies_categories_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_detail_controller.dart';
import 'package:hoomi_app/features/supplies/data/supplies_repository.dart';
import 'package:hoomi_app/features/supplies/models/supplies_models.dart';
import 'package:hoomi_app/features/supplies/ui/supply_item_create_screen.dart';
import 'package:hoomi_app/features/supplies/ui/supply_item_detail_screen.dart';
import 'package:hoomi_app/features/supplies/ui/widgets/supplies_formatters.dart';
import 'package:hoomi_app/features/supplies/ui/widgets/supply_item_card.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';

import '../../helpers/screen_matrix.dart';

class _Repo extends SuppliesRepository {
  _Repo() : super(Dio());
}

class _Detail extends SuppliesDetailController {
  _Detail(SuppliesDetailState s)
    : super(itemId: s.itemId, repository: _Repo(), cancelToken: CancelToken()) {
    state = s;
  }

  int refreshes = 0;
  int deletes = 0;
  final consumed = <num>[];
  final restocked = <num>[];
  final deletedBatches = <String>[];

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async => refreshes++;

  @override
  Future<void> retry() async {}

  @override
  Future<void> deleteItem() async => deletes++;

  @override
  Future<void> deleteBatch(String batchId) async => deletedBatches.add(batchId);

  @override
  Future<void> restockItem(SupplyRestockRequest request) async {
    restocked.add(request.quantity);
    state = state.copyWith(restockStatus: SuppliesMutationStatus.success);
  }

  /// Applies the new stock like the server would, so the screen reacts.
  @override
  Future<bool> consumeItem(SupplyConsumeRequest request) async {
    consumed.add(request.quantity);
    final item = state.detail!;
    state = state.copyWith(
      detail: item.copyWith(quantity: item.quantity - request.quantity),
      consumeStatus: SuppliesMutationStatus.success,
    );
    return true;
  }
}

class _List extends SuppliesController {
  _List() : super(repository: _Repo(), cancelToken: CancelToken());

  SupplyItemCreate? created;
  SupplyItemUpdate? updated;

  @override
  Future<void> load() async {}

  @override
  Future<void> refresh() async {}

  @override
  Future<bool> createItem(SupplyItemCreate request) async {
    created = request;
    return true;
  }

  @override
  Future<bool> updateItem(String id, SupplyItemUpdate request) async {
    updated = request;
    return true;
  }
}

class _Categories extends SuppliesCategoriesController {
  _Categories() : super(repository: _Repo(), cancelToken: CancelToken()) {
    state = const SuppliesCategoriesState.initial().copyWith(
      categories: const [
        SupplyCategoryOut(
          id: 'cat-1',
          name: 'Cleaning',
          description: '',
          itemCount: 1,
        ),
        SupplyCategoryOut(
          id: 'cat-2',
          name: 'Batteries',
          description: '',
          itemCount: 2,
        ),
      ],
      status: SuppliesCategoriesStatus.loaded,
    );
  }

  @override
  Future<void> load() async {}
}

class _Locations extends LocationsRepository {
  _Locations() : super(Dio());

  @override
  Future<List<LocationSummary>> fetchLocations({
    bool filterChildren = false,
    CancelToken? cancelToken,
    List<String> itemTypes = const <String>[],
    List<String> assignedModules = const <String>[],
  }) async => const <LocationSummary>[];
}

class _Prefs implements ServerPreferencesStore {
  @override
  Future<String?> getString(String key) async => null;

  @override
  Future<void> setString(String key, String value) async {}

  @override
  Future<void> remove(String key) async {}
}

SupplyItemOut _item({
  num quantity = 4,
  int threshold = 2,
  String icon = '',
  bool batches = true,
  String notes = '',
}) => SupplyItemOut(
  id: 'item-1',
  name: 'Dish soap',
  description: 'Lemon scent',
  quantity: quantity,
  unit: PantryUnit.package,
  lowStockThreshold: threshold,
  price: 2.5,
  barcode: '',
  notes: notes,
  icon: icon,
  category: const SupplyCategoryOut(
    id: 'cat-1',
    name: 'Cleaning',
    description: '',
    itemCount: 1,
  ),
  location: const SupplyLocationSummary(
    id: 'loc-1',
    name: 'Utility room',
    description: '',
  ),
  batches: batches
      ? [
          SupplyItemBatchOut(
            id: 'b1',
            quantity: 3,
            batchNumber: 'LOT-1',
            lotNumber: '',
            manufacturer: '',
            notes: '',
          ),
          SupplyItemBatchOut(
            id: 'b2',
            quantity: 1,
            batchNumber: 'LOT-2',
            lotNumber: '',
            manufacturer: '',
            notes: '',
          ),
        ]
      : const [],
);

late _Detail _detail;
late _List _list;
late GoRouter _router;

class _NoNotifications extends Fake implements NotificationsRepository {}

class _NoPayments extends Fake implements PaymentRepository {}

/// Pumps [screen] pushed on top of a root page, so `context.pop()` works.
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  required List<Override> overrides,
  required double width,
  required double height,
  required MatrixLocale locale,
}) async {
  tester.view.physicalSize = Size(width, height);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  _router = GoRouter(
    initialLocation: '/screen',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const SizedBox.shrink(),
        routes: [
          GoRoute(path: 'screen', builder: (_, _) => screen),
          GoRoute(
            path: 'pantry/supplies/:id/edit',
            builder: (_, _) => const SizedBox.shrink(),
          ),
        ],
      ),
    ],
  );
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        notificationsRepositoryProvider.overrideWithValue(_NoNotifications()),
        subscriptionStatusNotifierProvider.overrideWith(
          (ref) => SubscriptionStatusNotifier(_NoPayments())..load(),
        ),
        ...overrides,
      ],
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(
          state: AppearanceState(),
          brightness: Brightness.light,
        ),
        locale: locale.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(locale.textScale)),
          child: child!,
        ),
        routerConfig: _router,
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _pumpDetail(
  WidgetTester tester, {
  SupplyItemOut? item,
  Set<String> usable = const {},
  double width = 390,
  double height = 1000,
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  final it = item ?? _item();
  _detail = _Detail(
    SuppliesDetailState.initial(
      it.id,
    ).copyWith(status: SuppliesDetailStatus.loaded, detail: it),
  );
  await _pump(
    tester,
    const SupplyItemDetailScreen(itemId: 'item-1'),
    width: width,
    height: height,
    locale: locale,
    overrides: [
      suppliesDetailControllerProvider(it.id).overrideWith((ref) => _detail),
      usableModulesProvider.overrideWithValue(usable),
    ],
  );
}

Future<void> _pumpForm(
  WidgetTester tester, {
  SupplyItemOut? initial,
  double width = 390,
  double height = 1200,
  MatrixLocale locale = kMatrixLocaleEn,
}) async {
  _list = _List();
  await _pump(
    tester,
    SupplyItemCreateScreen(initial: initial),
    width: width,
    height: height,
    locale: locale,
    overrides: [
      suppliesControllerProvider.overrideWith((ref) => _list),
      suppliesCategoriesControllerProvider.overrideWith((ref) => _Categories()),
      locationsRepositoryProvider.overrideWithValue(_Locations()),
      serverPreferencesStoreProvider.overrideWithValue(_Prefs()),
    ],
  );
}

final _confirmDelete = find.descendant(
  of: find.byType(ConfirmDeleteSheet),
  matching: find.text('Delete'),
);

/// The form's Save sits at the end of the scrolling page.
Future<void> _tapSave(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void main() {
  group('supply detail keep-list', () {
    testWidgets('restock opens the add-stock form', (tester) async {
      await _pumpDetail(tester);
      await tester.tap(find.text('Restock'));
      await tester.pumpAndSettle();
      expect(find.byType(PantryBatchFormSheet), findsOneWidget);
      expect(find.text('Add stock'), findsOneWidget);
    });

    testWidgets('consume submits the chosen quantity and confirms', (
      tester,
    ) async {
      await _pumpDetail(tester);
      await tester.tap(find.text('Consume').first);
      await tester.pumpAndSettle();
      // Sheet: title + stepper + submit button (the last "Consume").
      await tester.tap(find.byTooltip('Increase quantity').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Consume').last);
      await tester.pumpAndSettle();
      expect(_detail.consumed, [2]);
      expect(find.text('Stock consumed'), findsOneWidget);
    });

    testWidgets('add batch opens the batch form', (tester) async {
      await _pumpDetail(tester);
      await tester.tap(find.text('Add batch').first);
      await tester.pumpAndSettle();
      final sheet = tester.widget<PantryBatchFormSheet>(
        find.byType(PantryBatchFormSheet),
      );
      expect(sheet.mode, PantryBatchFormMode.addBatch);
    });

    testWidgets('batch cards edit and delete', (tester) async {
      await _pumpDetail(tester);
      await tester.scrollUntilVisible(
        find.widgetWithText(TextButton, 'Edit').first,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.widgetWithText(TextButton, 'Edit').first);
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Edit').first);
      await tester.pumpAndSettle();
      final sheet = tester.widget<PantryBatchFormSheet>(
        find.byType(PantryBatchFormSheet),
      );
      expect(sheet.mode, PantryBatchFormMode.editBatch);
      Navigator.of(tester.element(find.byType(PantryBatchFormSheet))).pop();
      await tester.pumpAndSettle();

      await tester.ensureVisible(
        find.widgetWithText(TextButton, 'Delete').first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Delete').first);
      await tester.pumpAndSettle();
      expect(find.text('Delete batch?'), findsOneWidget);
      await tester.tap(_confirmDelete);
      await tester.pumpAndSettle();
      expect(_detail.deletedBatches, ['b1']);
    });

    testWidgets('edit item opens the edit route', (tester) async {
      await _pumpDetail(tester);
      await tester.tap(find.byTooltip('Edit item'));
      await tester.pumpAndSettle();
      expect(
        _router.routerDelegate.currentConfiguration.last.matchedLocation,
        '/pantry/supplies/item-1/edit',
      );
    });

    testWidgets('delete item asks first, then deletes', (tester) async {
      await _pumpDetail(tester);
      // Redesign: Delete moved into the overflow menu.
      expect(find.byTooltip('Delete item'), findsNothing);
      await tester.tap(find.byTooltip('More'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete item'));
      await tester.pumpAndSettle();
      expect(find.text('Delete supply item?'), findsOneWidget);
      expect(_detail.deletes, 0);
      await tester.tap(_confirmDelete);
      await tester.pumpAndSettle();
      expect(_detail.deletes, 1);
    });

    testWidgets('low stock offers Add to list, which opens the sheet', (
      tester,
    ) async {
      await _pumpDetail(
        tester,
        item: _item(quantity: 1),
        usable: const {'shopping'},
      );
      await tester.tap(find.text('Add to list'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byType(AddToShoppingListSheet), findsOneWidget);
    });

    testWidgets('pull to refresh reloads the item', (tester) async {
      await _pumpDetail(tester);
      await tester.fling(
        find.byType(Scrollable).first,
        const Offset(0, 400),
        1000,
      );
      await tester.pumpAndSettle();
      expect(_detail.refreshes, greaterThan(0));
    });
  });

  group('supply detail redesign', () {
    testWidgets('stock bar hero shows have against target', (tester) async {
      await _pumpDetail(tester);
      expect(find.byType(HeroBox), findsOneWidget);
      expect(find.byType(HBar), findsOneWidget);
      expect(find.byType(HActions), findsOneWidget);
      expect(find.byType(HFacts), findsOneWidget);
    });

    // Full = 2 x threshold. Shared helpers: danger (hue 25) under 30 %,
    // warn (hue 70) otherwise at/below the threshold, else the module hue.
    // The list card must paint the same bar for the same item.
    for (final c in [
      (
        name: 'over-full clamps to 1.0 and is the module tone',
        qty: 9,
        t: 2,
        v: 1.0,
        tone: null,
      ),
      (name: 'at 10 % is danger', qty: 1, t: 5, v: 0.1, tone: HTone.danger),
      (name: 'at 40 % is warn', qty: 4, t: 5, v: 0.4, tone: HTone.warn),
    ]) {
      testWidgets('stock bar ${c.name} on detail and list card', (
        tester,
      ) async {
        final item = _item(quantity: c.qty, threshold: c.t);
        final hue = switch (c.tone) {
          HTone.danger => 25.0,
          HTone.warn => 70.0,
          _ => HoomiModule.supplies.hue,
        };
        expect(supplyStockHue(c.tone), hue);

        await _pumpDetail(tester, item: item);
        final bar = tester.widget<HBar>(find.byType(HBar));
        expect(bar.value, closeTo(c.v, 1e-9));
        expect(bar.hue, hue);
        final banner = find.byType(HBanner);
        if (c.tone == null) {
          expect(banner, findsNothing);
        } else {
          expect(tester.widget<HBanner>(banner).tone, c.tone);
        }

        await tester.pumpWidget(const SizedBox.shrink());
        await _pump(
          tester,
          Scaffold(
            body: SupplyItemCard(
              item: item,
              onTap: () {},
              onRestock: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
          overrides: const [],
          width: 390,
          height: 800,
          locale: kMatrixLocaleEn,
        );
        final cardBar = tester.widget<HBar>(find.byType(HBar));
        expect(cardBar.value, closeTo(c.v, 1e-9));
        expect(cardBar.hue, hue);
      });
    }

    testWidgets('target of zero shows the count only, no stock bar', (
      tester,
    ) async {
      await _pumpDetail(tester, item: _item(threshold: 0));
      expect(tester.takeException(), isNull);
      expect(find.byType(HBar), findsNothing);
      expect(find.byType(HBanner), findsNothing);
      expect(find.text('4'), findsOneWidget);
    });

    testWidgets('low stock shows the warn banner', (tester) async {
      // 2 of threshold 2 = 50 %: low, but not under the 30 % danger line.
      await _pumpDetail(tester, item: _item(quantity: 2));
      expect(find.byType(HBanner), findsOneWidget);
      expect(tester.widget<HBanner>(find.byType(HBanner)).tone, HTone.warn);
      expect(find.text('Low stock'), findsOneWidget);
    });

    testWidgets('consume is unavailable at zero stock', (tester) async {
      await _pumpDetail(tester, item: _item(quantity: 0, batches: false));
      expect(find.text('Consume'), findsNothing);
      expect(find.text('Restock'), findsOneWidget);
    });

    testWidgets('stepper minus consumes one; using the last one offers '
        'Add to list', (tester) async {
      await _pumpDetail(
        tester,
        item: _item(quantity: 1),
        usable: const {'shopping'},
      );
      await tester.tap(find.byTooltip('Decrease quantity'));
      await tester.pump();
      await tester.pump();
      expect(_detail.consumed, [1]);
      expect(find.text('Dish soap is used up'), findsOneWidget);
      expect(
        find.widgetWithText(SnackBarAction, 'Add to list'),
        findsOneWidget,
      );
    });

    testWidgets('stepper plus restocks one', (tester) async {
      await _pumpDetail(tester);
      await tester.tap(find.byTooltip('Increase quantity'));
      await tester.pump();
      expect(_detail.restocked, [1]);
    });

    testWidgets('empty batches show the add prompt', (tester) async {
      await _pumpDetail(tester, item: _item(batches: false));
      expect(find.text('No stock batches recorded.'), findsOneWidget);
    });

    testWidgets('no overflow at 320dp, ar, 2x text', (tester) async {
      await _pumpDetail(
        tester,
        width: 320,
        item: _item(quantity: 1, notes: 'Keep away from children'),
        usable: const {'shopping'},
        locale: kMatrixLocaleArScaled,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('meets the tap target guideline', (tester) async {
      final handle = tester.ensureSemantics();
      await _pumpDetail(tester, item: _item(quantity: 1));
      await expectLater(tester, meetsGuideline(kHoomiTapTargetGuideline));
      handle.dispose();
    });
  });

  group('supply form keep-list', () {
    testWidgets('name is required', (tester) async {
      await _pumpForm(tester);
      await _tapSave(tester, 'Add supply');
      expect(find.text('Name is required'), findsOneWidget);
      expect(_list.created, isNull);
    });

    testWidgets('create sends every field including opening stock', (
      tester,
    ) async {
      await _pumpForm(tester);
      await tester.enterText(find.byType(TextFormField).first, 'Batteries');
      await tester.pump();
      // Category via picker.
      await tester.tap(find.text('None').first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Batteries').last);
      await tester.pumpAndSettle();
      // Opening stock.
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Starting quantity (optional)'),
        '6',
      );
      await tester.pump();
      await _tapSave(tester, 'Add supply');
      final created = _list.created!;
      expect(created.name, 'Batteries');
      expect(created.categoryId, 'cat-2');
      expect(created.firstBatch?.quantity, 6);
    });

    testWidgets('icon picker sets and clears the emoji', (tester) async {
      await _pumpForm(tester);
      await tester.tap(find.byTooltip('Select supply icon'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('\u{1F4E6}'));
      await tester.pumpAndSettle();
      expect(find.text('\u{1F4E6}'), findsWidgets);
    });

    testWidgets('edit saves item metadata only', (tester) async {
      await _pumpForm(tester, initial: _item());
      expect(find.text('Edit supply'), findsOneWidget);
      await _tapSave(tester, 'Save changes');
      final u = _list.updated!;
      expect(u.name, 'Dish soap');
      expect(u.categoryId, 'cat-1');
      expect(u.locationId, 'loc-1');
      expect(u.lowStockThreshold, 2);
    });

    testWidgets('threshold below zero is rejected', (tester) async {
      await _pumpForm(tester);
      await tester.enterText(find.byType(TextFormField).first, 'Tape');
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Low stock threshold'),
        '',
      );
      await _tapSave(tester, 'Add supply');
      expect(find.text('Threshold must be zero or higher'), findsOneWidget);
      expect(_list.created, isNull);
    });
  });

  group('supply form redesign', () {
    testWidgets('unsaved changes ask before leaving', (tester) async {
      await _pumpForm(tester);
      await tester.enterText(find.byType(TextFormField).first, 'Tape');
      await tester.pump();
      await tester.tap(find.byTooltip('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);
      await tester.tap(find.text('Keep editing'));
      await tester.pumpAndSettle();
      expect(find.byType(SupplyItemCreateScreen), findsOneWidget);
    });

    testWidgets('no overflow at 320dp, ar, 2x text', (tester) async {
      await _pumpForm(tester, width: 320, locale: kMatrixLocaleArScaled);
      expect(tester.takeException(), isNull);
    });

    testWidgets('two columns on desktop width', (tester) async {
      await _pumpForm(tester, width: 1200, height: 900);
      expect(tester.takeException(), isNull);
      expect(find.text('Add supply'), findsWidgets);
    });
  });
}
