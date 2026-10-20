// Widget tests for WardrobeWishlistFormScreen: validation (product, URL,
// price, outfit count), prices typed with a comma or dot sent as cents, the
// collection currency as default, a full-replace edit, and layout at 320 px
// in Arabic with 2x text.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/theme/hoomi_colors.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_controller.dart';
import 'package:hoomi_app/features/_shared/currencies/currencies_models.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/wardrobe/data/wardrobe_wishlist_repository.dart';
import 'package:hoomi_app/features/wardrobe/models/wardrobe_secondary_models.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_form_screen.dart';
import 'package:hoomi_app/features/wardrobe/ui/wishlist/wardrobe_wishlist_format.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockWishlistRepository extends Mock
    implements WardrobeWishlistRepository {}

class _MockSettingsRepository extends Mock implements SettingsRepository {}

class _StubCurrencies extends CurrenciesController {
  _StubCurrencies({required super.prefs})
    : super(repository: _MockSettingsRepository()) {
    state = const [
      CurrencyDto(code: 'EUR', name: 'Euro', symbol: '€'),
      CurrencyDto(code: 'GBP', name: 'British Pound', symbol: '£'),
    ];
  }
}

class _GroupWithCurrency extends ActiveGroupNotifier {
  _GroupWithCurrency() {
    state = const GroupInfo(id: 'g-1', name: 'Home', currency: 'GBP');
  }
}

WardrobeWishlistItem _item() => WardrobeWishlistItem(
  id: 'w-1',
  groupId: 'g-1',
  product: 'Trench coat',
  url: 'https://shop.example/trench',
  desiredSize: 'M',
  desiredColour: 'Beige',
  targetPriceMinor: 19990,
  currency: 'EUR',
  priority: WardrobeWishlistPriority.high,
  reason: 'Rain',
  expectedOutfitCount: 6,
  availability: WardrobeWishlistAvailability.backorder,
  purchaseDeadline: DateTime.utc(2026, 12, 1),
  createdAt: DateTime.utc(2026, 5, 1),
  updatedAt: DateTime.utc(2026, 5, 1),
);

void main() {
  late _MockWishlistRepository repo;
  late SharedPreferences prefs;

  setUpAll(() {
    registerFallbackValue(const WardrobeWishlistWriteRequest(product: 'x'));
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    repo = _MockWishlistRepository();
    when(
      () => repo.fetchWishlist(
        includeFulfilled: any(named: 'includeFulfilled'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => const WardrobeWishlistListResponse());
  });

  Future<void> pump(
    WidgetTester tester, {
    WardrobeWishlistItem? initialItem,
    Locale locale = const Locale('en'),
    Size size = const Size(800, 1600),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wardrobeWishlistRepositoryProvider.overrideWithValue(repo),
          currenciesControllerProvider.overrideWith(
            (ref) => _StubCurrencies(prefs: prefs),
          ),
          activeGroupNotifierProvider.overrideWith(
            (ref) => _GroupWithCurrency(),
          ),
        ],
        child: MaterialApp(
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
          home: Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: TextButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<bool>(
                      builder: (_) =>
                          WardrobeWishlistFormScreen(initialItem: initialItem),
                    ),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label).first;

  Future<void> save(WidgetTester tester) async {
    await tester.ensureVisible(find.byType(HButton));
    await tester.tap(find.byType(HButton));
    await tester.pumpAndSettle();
  }

  testWidgets('invalid URL, price and outfit count are rejected', (
    tester,
  ) async {
    await pump(tester);

    await save(tester);
    expect(find.text('This field is required.'), findsOneWidget);

    await tester.enterText(field('Product name'), 'Scarf');
    await tester.enterText(field('Product URL'), 'shop.example/scarf');
    await tester.enterText(field('Target price'), '12.5.0x');
    await tester.enterText(field('Expected outfits'), '-2');
    await save(tester);

    expect(
      find.text('Enter a link starting with http:// or https://'),
      findsOneWidget,
    );
    expect(find.text('Enter a valid price, e.g. 49.90'), findsOneWidget);
    expect(find.text('Enter a whole number of 0 or more.'), findsOneWidget);
    verifyNever(
      () => repo.createWishlistItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    );
  });

  testWidgets('create sends cents and defaults to the collection currency', (
    tester,
  ) async {
    when(
      () => repo.createWishlistItem(
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => _item());
    await pump(tester, locale: const Locale('de'));

    await tester.enterText(field('Produktname'), 'Schal');
    await tester.enterText(field('Zielpreis'), '49,90');
    await tester.tap(find.text('Hoch'));
    await save(tester);

    final request =
        verify(
              () => repo.createWishlistItem(
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeWishlistWriteRequest;
    expect(request.product, 'Schal');
    expect(request.targetPriceMinor, 4990);
    expect(request.currency, 'GBP');
    expect(request.priority, WardrobeWishlistPriority.high);
    expect(request.url, isNull);
    expect(find.byType(WardrobeWishlistFormScreen), findsNothing);
  });

  testWidgets('edit prefills and sends the whole item back', (tester) async {
    final item = _item();
    when(
      () =>
          repo.fetchWishlistItem('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => WardrobeWishlistDetailResponse(item: item));
    when(
      () => repo.fetchAdvice('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeWishlistAdviceResponse());
    when(
      () => repo.updateWishlistItem(
        'w-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => item);
    await pump(tester, initialItem: item);

    expect(find.text('Edit Wishlist Item'), findsOneWidget);
    expect(find.text('199.90'), findsOneWidget);
    expect(find.text('Dec 1, 2026'), findsOneWidget);
    expect(find.byTooltip('Clear deadline'), findsOneWidget);

    await tester.enterText(field('Target price'), '150');
    await save(tester);

    final request =
        verify(
              () => repo.updateWishlistItem(
                'w-1',
                captureAny(),
                cancelToken: any(named: 'cancelToken'),
              ),
            ).captured.single
            as WardrobeWishlistWriteRequest;
    final json = request.toJson();
    expect(json['product'], 'Trench coat');
    expect(json['url'], 'https://shop.example/trench');
    expect(json['desired_size'], 'M');
    expect(json['desired_colour'], 'Beige');
    expect(json['target_price_minor'], 15000);
    expect(json['currency'], 'EUR');
    expect(json['priority'], 'high');
    expect(json['availability'], 'backorder');
    expect(json['expected_outfit_count'], 6);
    expect(json['reason'], 'Rain');
    expect(json['purchase_deadline'], '2026-12-01T00:00:00.000Z');
  });

  testWidgets('clearing a saved deadline sends purchase_deadline: null '
      '(WR40)', (tester) async {
    final item = _item();
    when(
      () =>
          repo.fetchWishlistItem('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => WardrobeWishlistDetailResponse(item: item));
    when(
      () => repo.fetchAdvice('w-1', cancelToken: any(named: 'cancelToken')),
    ).thenAnswer((_) async => const WardrobeWishlistAdviceResponse());
    when(
      () => repo.updateWishlistItem(
        'w-1',
        any(),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((_) async => item);
    await pump(tester, initialItem: item);

    await tester.tap(find.byTooltip('Clear deadline'));
    await tester.pump();
    await save(tester);

    final json =
        (verify(
                  () => repo.updateWishlistItem(
                    'w-1',
                    captureAny(),
                    cancelToken: any(named: 'cancelToken'),
                  ),
                ).captured.single
                as WardrobeWishlistWriteRequest)
            .toJson();
    expect(json.containsKey('purchase_deadline'), isTrue);
    expect(json['purchase_deadline'], isNull);
  });

  test('prices parse with either decimal separator', () {
    expect(parseWardrobeWishlistMoney('49,90'), 4990);
    expect(parseWardrobeWishlistMoney('49.9'), 4990);
    expect(parseWardrobeWishlistMoney('1.234,56'), 123456);
    expect(parseWardrobeWishlistMoney('1,234.56'), 123456);
    expect(parseWardrobeWishlistMoney('1.234'), 123400);
    expect(parseWardrobeWishlistMoney('١٢٫٥'), 1250);
    expect(parseWardrobeWishlistMoney(' 120 '), 12000);
    expect(parseWardrobeWishlistMoney(''), isNull);
    expect(parseWardrobeWishlistMoney('abc'), isNull);
    expect(parseWardrobeWishlistMoney('-5'), isNull);
  });

  testWidgets('fits 320 px in Arabic with 2x text', (tester) async {
    await pump(
      tester,
      initialItem: _item(),
      locale: const Locale('ar'),
      size: const Size(320, 900),
      textScale: 2,
    );

    expect(tester.takeException(), isNull);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -3000));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
