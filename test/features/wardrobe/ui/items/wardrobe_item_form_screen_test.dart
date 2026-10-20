// Widget coverage for the wardrobe item create/edit form: validation, the
// edit round-trip (PUT /wardrobe/items/{id} replaces attributes and the
// purchase's string fields, so the form must send back everything it
// doesn't edit), backend field-error mapping, the load-failure guard, and
// layout at 320 px / text scale 2 / RTL.

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_item_detail_controller.dart';
import 'package:hoomi_app/features/wardrobe/controllers/wardrobe_items_controller.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_items_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_core_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/items/wardrobe_item_format.dart';
import 'package:hoomi_app/features/wardrobe/ui/widgets/wardrobe_form_top_bar.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';

class _MockRepository extends Mock implements WardrobeItemsRepository {}

const _itemId = 'item-1';

final _kimono = WardrobeItem(
  id: _itemId,
  groupId: 'g',
  name: 'Silk kimono',
  description: 'Vintage',
  attributes: const WardrobeItemAttributes(
    wardrobeType: 'clothing',
    category: 'other',
    categoryOther: 'Kimono',
    primaryColor: 'red',
    secondaryColors: ['gold'],
    pattern: 'floral',
    sizeSystem: 'eu',
    fit: 'relaxed',
    usageFrequency: 'other',
    usageFrequencyOther: 'Festivals only',
    seasons: ['summer'],
  ),
  purchase: WardrobeItemPurchase(
    purchaseDate: DateTime(2025, 11, 2),
    priceMinor: 42000,
    currency: 'USD',
    discountMinor: 5000,
    taxMinor: 3200,
    shippingMinor: 0,
    store: 'Nordstrom',
    paymentMethod: 'credit_card',
    orderNumber: 'NS-1',
    returnStatus: 'returned',
    refundMinor: 1000,
  ),
);

void main() {
  setUpAll(() {
    registerFallbackValue(
      const WardrobeItemWriteRequest(name: 'x', wardrobeType: 'clothing'),
    );
  });

  late _MockRepository repository;

  setUp(() {
    repository = _MockRepository();
  });

  Future<void> pumpForm(
    WidgetTester tester, {
    String? itemId,
    WardrobeItemDetailController? detailController,
    Size size = const Size(800, 2400),
    double textScale = 1,
    Locale locale = const Locale('en'),
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final router = GoRouter(
      initialLocation: '/form',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const Scaffold(body: Text('home')),
          routes: [
            GoRoute(
              path: 'form',
              builder: (context, state) =>
                  WardrobeItemFormScreen(itemId: itemId),
            ),
          ],
        ),
        GoRoute(
          path: '/wardrobe/items/:id',
          builder: (context, state) =>
              Scaffold(body: Text('detail ${state.pathParameters['id']}')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeItemsControllerProvider.overrideWith(
            (ref) => WardrobeItemsController(
              repository: repository,
              cancelToken: CancelToken(),
            ),
          ),
          if (detailController != null)
            wardrobeItemDetailControllerProvider(
              _itemId,
            ).overrideWith((ref) => detailController),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          theme: ThemeData.light().copyWith(extensions: [HoomiColors.light]),
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(textScale)),
            child: child!,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<WardrobeItemDetailController> loadedDetail(WardrobeItem item) async {
    when(
      () =>
          repository.fetchItem(item.id, cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => item);
    final controller = WardrobeItemDetailController(
      itemId: item.id,
      repository: repository,
      cancelToken: CancelToken(),
    );
    await controller.load();
    return controller;
  }

  group('edit', () {
    testWidgets('saving round-trips every field the form does not edit, so '
        'the full-replace PUT never wipes them', (tester) async {
      final controller = await loadedDetail(_kimono);
      when(
        () => repository.updateItem(
          _itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _kimono.copyWith(name: 'Silk kimono (red)'));

      await pumpForm(tester, itemId: _itemId, detailController: controller);

      // Hydrated: the "other" companions are shown and filled.
      expect(find.text('Kimono'), findsOneWidget);
      expect(find.text('Festivals only'), findsOneWidget);
      expect(find.text('420.00'), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Silk kimono (red)',
      );
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();

      final request =
          verify(
                () => repository.updateItem(
                  _itemId,
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeItemWriteRequest;
      final json = request.toJson();
      expect(json['name'], 'Silk kimono (red)');
      expect(json['description'], 'Vintage');
      expect(json['wardrobe_type'], 'clothing');

      final attributes = json['attributes'] as Map<String, dynamic>;
      expect(attributes['category'], 'other');
      expect(attributes['category_other'], 'Kimono');
      expect(attributes['pattern'], 'floral');
      expect(attributes['size_system'], 'eu');
      expect(attributes['fit'], 'relaxed');
      expect(attributes['usage_frequency'], 'other');
      // Backend wire key is `usage_other`.
      expect(attributes['usage_other'], 'Festivals only');
      expect(attributes.containsKey('usage_frequency_other'), isFalse);
      expect(attributes['secondary_colors'], ['gold']);
      expect(attributes['seasons'], ['summer']);

      final purchase = json['purchase'] as Map<String, dynamic>;
      expect(purchase['price_minor'], 42000);
      expect(purchase['currency'], 'USD');
      expect(purchase['store'], 'Nordstrom');
      expect(purchase['order_number'], 'NS-1');
      expect(purchase['purchase_date'], '2025-11-02');
      // Not on the form, but overwritten by PUT if omitted.
      expect(purchase['payment_method'], 'credit_card');
      expect(purchase['return_status'], 'returned');
      expect(purchase['discount_minor'], 5000);
      expect(purchase['tax_minor'], 3200);
      expect(purchase['refund_minor'], 1000);

      // Saved → popped back.
      expect(find.text('home'), findsOneWidget);
    });

    Future<WardrobeItemWriteRequest> saveAndCapture(WidgetTester tester) async {
      await tester.tap(find.text('Save changes'));
      await tester.pumpAndSettle();
      return verify(
            () => repository.updateItem(
              _itemId,
              captureAny(),
              cancelToken: any(named: 'cancelToken'),
            ),
          ).captured.single
          as WardrobeItemWriteRequest;
    }

    testWidgets('"Remove purchase" sends clear_purchase and no purchase '
        '(WR15)', (tester) async {
      final controller = await loadedDetail(_kimono);
      when(
        () => repository.updateItem(
          _itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _kimono.copyWith(purchase: null));
      await pumpForm(tester, itemId: _itemId, detailController: controller);

      await tester.ensureVisible(
        find.byKey(const ValueKey('wardrobeFormRemovePurchase')),
      );
      await tester.tap(
        find.byKey(const ValueKey('wardrobeFormRemovePurchase')),
      );
      await tester.pumpAndSettle();
      expect(
        find.text('The purchase details will be removed when you save.'),
        findsOneWidget,
      );
      expect(find.text('420.00'), findsNothing);

      final json = (await saveAndCapture(tester)).toJson();
      expect(json['clear_purchase'], isTrue);
      expect(json['purchase'], isNull);
    });

    testWidgets('an emptied price is sent as null, so the PUT clears it '
        '(WR14)', (tester) async {
      final controller = await loadedDetail(_kimono);
      when(
        () => repository.updateItem(
          _itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _kimono);
      await pumpForm(tester, itemId: _itemId, detailController: controller);

      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormPrice')),
        '',
      );
      final json = (await saveAndCapture(tester)).toJson();
      final purchase = json['purchase'] as Map<String, dynamic>;
      expect(purchase.containsKey('price_minor'), isTrue);
      expect(purchase['price_minor'], isNull);
      expect(purchase['store'], 'Nordstrom');
      expect(json.containsKey('clear_purchase'), isFalse);
    });

    testWidgets('leaving with unsaved edits asks first; an untouched form '
        'just closes', (tester) async {
      final controller = await loadedDetail(_kimono);
      await pumpForm(tester, itemId: _itemId, detailController: controller);

      // Untouched → closes straight away.
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets('unsaved edits: "Keep editing" stays, "Discard" leaves', (
      tester,
    ) async {
      final controller = await loadedDetail(_kimono);
      await pumpForm(tester, itemId: _itemId, detailController: controller);

      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Changed',
      );
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.text('Discard changes?'), findsOneWidget);

      await tester.tap(find.text('Keep editing'));
      await tester.pumpAndSettle();
      expect(find.text('home'), findsNothing);
      expect(find.text('Changed'), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Discard'));
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
      verifyNever(
        () => repository.updateItem(
          any(),
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets('a German price keeps its decimal comma through the edit', (
      tester,
    ) async {
      final controller = await loadedDetail(_kimono);
      when(
        () => repository.updateItem(
          _itemId,
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer((_) async => _kimono);

      await pumpForm(
        tester,
        itemId: _itemId,
        detailController: controller,
        locale: const Locale('de'),
      );
      expect(find.text('420,00'), findsOneWidget);

      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormPrice')),
        '399,90',
      );
      await tester.tap(find.text('Änderungen speichern'));
      await tester.pumpAndSettle();

      final request =
          verify(
                () => repository.updateItem(
                  _itemId,
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeItemWriteRequest;
      expect(request.purchase?.priceMinor, 39990);
    });

    testWidgets('a failed item load never shows an empty, saveable form', (
      tester,
    ) async {
      when(
        () => repository.fetchItem(
          _itemId,
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(const ServerException(message: 'boom'));
      final controller = WardrobeItemDetailController(
        itemId: _itemId,
        repository: repository,
        cancelToken: CancelToken(),
      );
      await controller.load();

      await pumpForm(tester, itemId: _itemId, detailController: controller);

      expect(find.text("Couldn't load this item"), findsOneWidget);
      expect(find.text('Save changes'), findsNothing);
      expect(find.byType(WardrobeFormTopBar), findsOneWidget);
    });

    testWidgets('renders at 320 px, text scale 2 and RTL without overflow', (
      tester,
    ) async {
      final controller = await loadedDetail(_kimono);
      await pumpForm(
        tester,
        itemId: _itemId,
        detailController: controller,
        size: const Size(320, 1400),
        textScale: 2,
        locale: const Locale('ar'),
      );
      expect(tester.takeException(), isNull);
      expect(find.byType(WardrobeItemFormScreen), findsOneWidget);
    });
  });

  group('create', () {
    testWidgets('an empty name is rejected client-side', (tester) async {
      await pumpForm(tester);

      await tester.tap(find.text('Add item').last);
      await tester.pumpAndSettle();

      expect(find.text('Name is required'), findsOneWidget);
      verifyNever(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets('choosing "Other" requires the companion text', (tester) async {
      await pumpForm(tester);
      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Robe',
      );
      await tester.tap(find.byKey(const ValueKey('wardrobeFormEnum-category')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Other').last);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add item').last);
      await tester.pumpAndSettle();

      expect(find.text('Describe this option'), findsOneWidget);
      verifyNever(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      );
    });

    testWidgets('an invalid currency is caught before submitting', (
      tester,
    ) async {
      await pumpForm(tester);
      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Coat',
      );
      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormCurrency')),
        'EU',
      );
      await tester.tap(find.text('Add item').last);
      await tester.pumpAndSettle();

      expect(find.text('Use a 3-letter code like EUR'), findsOneWidget);
    });

    testWidgets('backend field errors land on their field, never as raw JSON', (
      tester,
    ) async {
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenThrow(
        const ValidationException(
          message: 'Validation Error',
          fieldErrors: {
            'purchase.currency': ['bad currency'],
          },
        ),
      );

      await pumpForm(tester);
      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Coat',
      );
      await tester.tap(find.text('Add item').last);
      await tester.pumpAndSettle();

      expect(find.text('bad currency'), findsOneWidget);
      expect(find.text('Check the highlighted fields'), findsOneWidget);
      expect(find.textContaining('"field"'), findsNothing);
    });

    testWidgets('a created item opens its detail page', (tester) async {
      when(
        () => repository.createItem(
          any(),
          cancelToken: any(named: 'cancelToken'),
        ),
      ).thenAnswer(
        (_) async => const WardrobeItem(
          id: 'new-1',
          groupId: 'g',
          name: 'Coat',
          attributes: WardrobeItemAttributes(wardrobeType: 'clothing'),
        ),
      );

      await pumpForm(tester);
      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormName')),
        'Coat',
      );
      await tester.enterText(
        find.byKey(const ValueKey('wardrobeFormPrice')),
        '89,95',
      );
      await tester.tap(find.text('Add item').last);
      await tester.pumpAndSettle();

      final request =
          verify(
                () => repository.createItem(
                  captureAny(),
                  cancelToken: any(named: 'cancelToken'),
                ),
              ).captured.single
              as WardrobeItemWriteRequest;
      expect(request.name, 'Coat');
      expect(request.purchase?.priceMinor, 8995);
      expect(find.text('detail new-1'), findsOneWidget);
    });
  });

  group('parseWardrobeMoneyMinor', () {
    test('accepts either decimal mark regardless of locale', () {
      expect(parseWardrobeMoneyMinor('42,50', 'de'), 4250);
      expect(parseWardrobeMoneyMinor('42.50', 'de'), 4250);
      expect(parseWardrobeMoneyMinor('42.5', 'en'), 4250);
      expect(parseWardrobeMoneyMinor('42,5', 'en'), 4250);
      expect(parseWardrobeMoneyMinor('1.234,56', 'de'), 123456);
      expect(parseWardrobeMoneyMinor('1,234.56', 'en'), 123456);
      expect(parseWardrobeMoneyMinor('1 234,56', 'fr'), 123456);
      expect(parseWardrobeMoneyMinor('42', 'en'), 4200);
    });

    test('an ambiguous thousands group follows the locale', () {
      expect(parseWardrobeMoneyMinor('1.234', 'de'), 123400);
      expect(parseWardrobeMoneyMinor('1,234', 'en'), 123400);
      expect(parseWardrobeMoneyMinor('1.234', 'en'), 123);
    });

    test('blank or garbage is null', () {
      expect(parseWardrobeMoneyMinor('', 'en'), isNull);
      expect(parseWardrobeMoneyMinor('  ', 'en'), isNull);
      expect(parseWardrobeMoneyMinor('abc', 'en'), isNull);
    });

    test('formatWardrobeMoneyInput round-trips through the parser', () {
      for (final locale in ['en', 'de', 'ar']) {
        final text = formatWardrobeMoneyInput(123456, locale);
        expect(parseWardrobeMoneyMinor(text, locale), 123456, reason: locale);
      }
    });
  });
}
