import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/core/api/app_exception.dart';
import 'package:hoomi_app/core/widgets/glass/glass.dart';
import 'package:hoomi_app/features/food/data/food_repository.dart';
import 'package:hoomi_app/features/food/models/food_models.dart';
import 'package:hoomi_app/features/items/models/item_collection_match.dart';
import 'package:hoomi_app/features/scanner/data/scanner_controller.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/desk_scanner.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_overlay.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/scanner/models/scan_result.dart';
import 'package:hoomi_app/features/scanner/ui/scanner_screen.dart';
import 'package:hoomi_app/features/shell/data/module_nav_tree.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mocktail/mocktail.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/mock_settings_repository.dart';
import '../../../helpers/still_background.dart';

import '../support/fake_scanner_controller.dart';
import '../support/scanner_test_harness.dart';

class _MockScannerController extends Mock implements ScannerController {}

class _MockFoodRepository extends Mock implements FoodRepository {}

/// Result sheets/cards keep a spinner or a toast timer alive, so
/// pumpAndSettle may never settle; pump through the transitions instead.
Future<void> settleFor(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

const _itemId = '12345678-1234-1234-1234-123456789abc';
const _ean = '4006381333931';

/// The lookup carries name and location (no second GET /items/{id}).
const _drill = ScanResult.hoomiMatch(
  _itemId,
  itemName: 'Drill',
  locationName: 'Garage',
);
const _drillByBarcode = ScanResult.barcodeMatch(
  _itemId,
  _ean,
  itemName: 'Drill',
  locationName: 'Garage',
);

/// How a code reads inside running text: LTR-isolated (U+2066 … U+2069).
String _iso(String code) => '\u2066$code\u2069';

void main() {
  late _MockScannerController lookup;
  late MockSettingsRepository settings;
  late _MockFoodRepository food;
  late Set<String> modules;

  setUp(() {
    stillGlassBackground();
    lookup = _MockScannerController();
    settings = MockSettingsRepository();
    food = _MockFoodRepository();
    modules = {'inventory', 'locations', 'food'};
    SharedPreferences.setMockInitialValues({});
  });

  Widget scanner({FakeScannerController? camera}) => ProviderScope(
    overrides: [
      scannerControllerProvider.overrideWithValue(lookup),
      settingsRepositoryProvider.overrideWithValue(settings),
      shellModulesProvider.overrideWithValue(modules),
      foodRepositoryProvider.overrideWithValue(food),
    ],
    child: ScannerScreen(
      controllerFactory: camera == null ? null : () => camera,
    ),
  );

  /// GoRouter host so pushes / pops / query params are real.
  Future<GoRouter> pumpRouted(
    WidgetTester tester, {
    FakeScannerController? camera,
    List<String>? visited,
  }) async {
    Widget page(String label, GoRouterState s) {
      visited?.add(s.uri.toString());
      return Scaffold(body: Text(label));
    }

    final router = GoRouter(
      initialLocation: '/scan',
      routes: [
        GoRoute(
          path: '/scan',
          builder: (_, _) => scanner(camera: camera),
        ),
        GoRoute(path: '/items/new', builder: (_, s) => page('new item', s)),
        GoRoute(path: '/items/:id', builder: (_, s) => page('item detail', s)),
        GoRoute(
          path: '/locations/:id',
          builder: (_, s) => page('location detail', s),
        ),
        GoRoute(
          path: '/pantry/food/new',
          builder: (_, s) => page('new food', s),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pump();
    await tester.pump();
    return router;
  }

  void detect(WidgetTester tester, String value) {
    tester.widget<MobileScanner>(find.byType(MobileScanner)).onDetect!(
      BarcodeCapture(barcodes: [Barcode(rawValue: value)]),
    );
  }

  group('desktop / web fallback', () {
    testWidgets(
      'renders the desk scanner with a close control',
      (tester) async {
        await tester.pumpWidget(localizedApp(child: scanner()));
        await tester.pump();

        expect(find.byType(DeskScanner), findsOneWidget);
        expect(find.text('Scan or look up a code'), findsOneWidget);
        expect(find.text('Look Up'), findsOneWidget);
        expect(find.byTooltip('Close scanner'), findsOneWidget);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'unknown barcode offers Add as new and prefills it',
      (tester) async {
        when(
          () => lookup.processRawValue(_ean),
        ).thenAnswer((_) async => const ScanResult.notFound(_ean));
        final visited = <String>[];
        await pumpRouted(tester, visited: visited);

        await tester.enterText(find.byType(TextField), _ean);
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(find.text("This isn't in your home yet"), findsOneWidget);
        await tester.tap(find.text('Add as new'));
        await settleFor(tester);

        expect(find.text('new item'), findsOneWidget);
        expect(visited.single, '/items/new?barcode=$_ean');
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'label from another collection offers no "Add as new"',
      (tester) async {
        when(
          () => lookup.processRawValue(any()),
        ).thenAnswer((_) async => const ScanResult.unavailable('000-001'));
        await pumpRouted(tester);

        await tester.enterText(find.byType(TextField), '000-001');
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(find.text('Item not available'), findsOneWidget);
        expect(find.text('Add as new'), findsNothing);
        expect(find.text('Add Item'), findsNothing);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'label in another of my collections switches and opens it',
      (tester) async {
        when(() => lookup.processRawValue(any())).thenAnswer(
          (_) async => const ScanResult.otherCollection([
            ItemCollectionMatch(
              groupId: 'g2',
              groupName: 'Cabin',
              itemId: 'i9',
              itemName: 'Drill',
            ),
          ], '000-001'),
        );
        when(
          () => settings.fetchAllGroups(cancelToken: any(named: 'cancelToken')),
        ).thenAnswer(
          (_) async => const [
            GroupInfo(id: 'g1', name: 'Home'),
            GroupInfo(id: 'g2', name: 'Cabin'),
          ],
        );
        when(() => settings.setDefaultGroup(any())).thenAnswer((_) async {});
        final visited = <String>[];
        await pumpRouted(tester, visited: visited);

        await tester.enterText(find.byType(TextField), '000-001');
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(find.text('In another collection'), findsOneWidget);
        expect(find.text('Cabin'), findsOneWidget);
        await tester.tap(find.text('Switch and open'));
        await settleFor(tester);
        await settleFor(tester);

        expect(visited, ['/items/i9']);
        final container = ProviderScope.containerOf(
          tester.element(find.byType(ScannerScreen, skipOffstage: false)),
        );
        expect(container.read(activeGroupIdProvider), 'g2');
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'lookup failure shows a retryable message',
      (tester) async {
        when(
          () => lookup.processRawValue(any()),
        ).thenAnswer((_) async => const ScanResult.lookupFailed('x'));
        await pumpRouted(tester);

        await tester.enterText(find.byType(TextField), '12345678');
        await tester.tap(find.text('Look Up'));
        await tester.pump();
        await tester.pump();

        expect(
          find.text(
            "Couldn't look up this code. Check your connection and try again.",
          ),
          findsOneWidget,
        );
        await tester.pump(const Duration(seconds: 3));
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'unknown code shows a message',
      (tester) async {
        when(
          () => lookup.processRawValue(any()),
        ).thenAnswer((_) async => const ScanResult.unknown('?'));
        await pumpRouted(tester);

        await tester.enterText(find.byType(TextField), 'hello');
        await tester.tap(find.text('Look Up'));
        await tester.pump();
        await tester.pump();

        expect(find.text('Unknown code - not a Hoomi item'), findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'location label opens the location',
      (tester) async {
        when(
          () => lookup.processRawValue(any()),
        ).thenAnswer((_) async => const ScanResult.locationMatch('loc1'));
        final visited = <String>[];
        await pumpRouted(tester, visited: visited);

        await tester.enterText(find.byType(TextField), 'hoomi://locations/l');
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(visited, ['/locations/loc1']);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'empty lookup is rejected with a message',
      (tester) async {
        await pumpRouted(tester);

        await tester.tap(find.text('Look Up'));
        await tester.pump();

        expect(
          find.text('Enter a barcode or QR value to continue.'),
          findsOneWidget,
        );
        verifyNever(() => lookup.processRawValue(any()));
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );
  });

  group('desk scanner (6.3)', () {
    testWidgets(
      'desktop shows type-code card and phone-QR card',
      (tester) async {
        await setSurface(tester, const Size(1440, 900));
        await tester.pumpWidget(localizedApp(child: scanner()));
        await tester.pump();

        expect(find.byType(DeskScanner), findsOneWidget);
        expect(find.text('Type the code'), findsOneWidget);
        expect(find.text('Scan with your phone'), findsOneWidget);
        expect(find.byType(QrImageView), findsOneWidget);
        expect(kScannerDeepLink, 'hoomi://scan');
        expect(find.text("Use this computer's camera"), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'look up found shows Found it row with Open',
      (tester) async {
        await setSurface(tester, const Size(1440, 900));
        when(
          () => lookup.processRawValue(_ean),
        ).thenAnswer((_) async => _drillByBarcode);
        final visited = <String>[];
        await pumpRouted(tester, visited: visited);

        await tester.enterText(find.byType(TextField), _ean);
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(find.text('Found it'), findsOneWidget);
        expect(find.text('Drill'), findsOneWidget);
        expect(find.text('Garage'), findsOneWidget);
        await tester.tap(find.text('Open'));
        await settleFor(tester);

        expect(visited, ['/items/$_itemId']);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets('expanded phone with a camera shows the desk layout; "Use this '
        'computer\'s camera" switches to the camera view', (tester) async {
      await setSurface(tester, const Size(1200, 900));
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();

      expect(find.byType(DeskScanner), findsOneWidget);
      expect(camera.starts, 0);

      await tester.tap(find.text("Use this computer's camera"));
      await tester.pump();
      await tester.pump();

      expect(find.byType(DeskScanner), findsNothing);
      expect(find.byType(ScanOverlay), findsOneWidget);
      expect(camera.starts, 1);
    });

    testWidgets(
      'without a camera, "Use this computer\'s camera" explains why',
      (tester) async {
        await tester.pumpWidget(localizedApp(child: scanner()));
        await tester.pump();

        await tester.tap(find.text("Use this computer's camera"));
        await tester.pump();

        expect(
          find.text('Camera scanning is available on mobile devices'),
          findsOneWidget,
        );
        expect(find.byType(DeskScanner), findsOneWidget);
        await tester.pump(const Duration(seconds: 3));
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    for (final (locale, scale, width) in [
      (const Locale('de'), 2.0, 320.0),
      (const Locale('ar'), 2.0, 320.0),
      (const Locale('en'), 1.0, 1440.0),
    ]) {
      testWidgets(
        'desk scanner lays out at ${width}px, ${locale.languageCode}, '
        'text x$scale',
        (tester) async {
          await setSurface(tester, Size(width, 800));
          await tester.pumpWidget(
            localizedApp(locale: locale, textScale: scale, child: scanner()),
          );
          await tester.pump();

          expect(tester.takeException(), isNull);
          expectNoCollapsedText(tester);
        },
        variant: TargetPlatformVariant.only(TargetPlatform.linux),
      );
    }
  });

  group('camera permission', () {
    testWidgets('permission denied shows explainer: retry, type the code, '
        'close — never stuck', (tester) async {
      final camera = FakeScannerController(denyPermission: true);
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      expect(camera.starts, 1);
      expect(find.text('Camera Access Required'), findsOneWidget);
      expect(find.byTooltip('Close scanner'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      // Android cannot deep-link to app settings without a plugin.
      expect(find.text('Open Settings'), findsNothing);
      expect(find.text('Type the code instead'), findsOneWidget);
      expect(find.byType(ScanOverlay), findsNothing);

      // No automatic restart loop.
      await tester.pump(const Duration(seconds: 1));
      expect(camera.starts, 1);

      camera.denyPermission = false;
      await tester.tap(find.text('Try again'));
      await tester.pump();
      await tester.pump();

      expect(camera.starts, 2);
      expect(find.text('Camera Access Required'), findsNothing);
      expect(
        find.text('Point the camera at a Hoomi label or barcode'),
        findsOneWidget,
      );
    });

    testWidgets('permission denied: "Type the code instead" looks it up', (
      tester,
    ) async {
      when(
        () => lookup.processRawValue('000-123'),
      ).thenAnswer((_) async => const ScanResult.notFound('000-123'));
      await pumpRouted(
        tester,
        camera: FakeScannerController(denyPermission: true),
      );

      await tester.tap(find.text('Type the code instead'));
      await settleFor(tester);
      await tester.enterText(find.byType(TextField), '000-123');
      await tester.tap(find.text('Look up'));
      await settleFor(tester);

      verify(() => lookup.processRawValue('000-123')).called(1);
      expect(find.text("This isn't in your home yet"), findsOneWidget);
    });

    testWidgets('permission denied: a second typed code replaces the card', (
      tester,
    ) async {
      when(
        () => lookup.processRawValue('000-123'),
      ).thenAnswer((_) async => const ScanResult.notFound('000-123'));
      when(
        () => lookup.processRawValue('000-456'),
      ).thenAnswer((_) async => _drill);
      await setSurface(tester, const Size(390, 844));
      await pumpRouted(
        tester,
        camera: FakeScannerController(denyPermission: true),
      );

      Future<void> typeCode(String code) async {
        await tester.tap(find.text('Type the code instead'));
        await settleFor(tester);
        await tester.enterText(find.byType(TextField), code);
        await tester.tap(find.text('Look up'));
        await settleFor(tester);
      }

      await typeCode('000-123');
      expect(find.text("This isn't in your home yet"), findsOneWidget);

      // The explainer keeps the action reachable under the card; the new
      // code must be looked up, not silently dropped.
      await typeCode('000-456');
      verify(() => lookup.processRawValue('000-456')).called(1);
      expect(find.text("This isn't in your home yet"), findsNothing);
      expect(find.text('Found it'), findsOneWidget);
    });

    testWidgets(
      'iOS offers Open Settings',
      (tester) async {
        final camera = FakeScannerController(denyPermission: true);
        await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
        await tester.pump();
        await tester.pump();

        expect(find.text('Open Settings'), findsOneWidget);
        expect(find.text('Try again'), findsOneWidget);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.iOS),
    );

    for (final (locale, scale, width) in [
      (const Locale('de'), 2.0, 320.0),
      (const Locale('ar'), 2.0, 320.0),
      (const Locale('en'), 1.0, 1024.0),
    ]) {
      testWidgets(
        'permission view lays out at ${width}px, ${locale.languageCode}, '
        'text x$scale',
        (tester) async {
          await setSurface(tester, Size(width, 700));
          final camera = FakeScannerController(denyPermission: true);
          await tester.pumpWidget(
            localizedApp(
              locale: locale,
              textScale: scale,
              child: scanner(camera: camera),
            ),
          );
          await tester.pump();
          await tester.pump();

          expect(tester.takeException(), isNull);
          expectNoCollapsedText(tester);
        },
      );
    }
  });

  group('phone scanner (6.2)', () {
    testWidgets('Things/Food segments have a 44 px hit area', (tester) async {
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      for (final label in ['Things', 'Food']) {
        final hit = tester.getSize(
          find
              .ancestor(of: find.text(label), matching: find.byType(Pressable))
              .first,
        );
        expect(hit.height, greaterThanOrEqualTo(44), reason: label);
        expect(hit.width, greaterThanOrEqualTo(44), reason: label);
      }
    });

    testWidgets('a match without a name shows the LTR-isolated code', (
      tester,
    ) async {
      when(
        () => lookup.processRawValue(_itemId),
      ).thenAnswer((_) async => const ScanResult.hoomiMatch(_itemId));
      await pumpRouted(tester, camera: FakeScannerController());

      detect(tester, _itemId);
      await tester.pumpAndSettle();

      expect(find.text('Found it'), findsOneWidget);
      expect(find.text('Code ${_iso(_itemId)}'), findsOneWidget);
    });

    testWidgets('mode toggle switches hint text', (tester) async {
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      expect(
        find.text('Point the camera at a Hoomi label or barcode'),
        findsOneWidget,
      );
      expect(
        find.text('It scans by itself. No button needed.'),
        findsOneWidget,
      );

      await tester.tap(find.text('Food'));
      await tester.pump();

      expect(
        find.text('Point the camera at the barcode on the package'),
        findsOneWidget,
      );
      expect(
        find.text('Point the camera at a Hoomi label or barcode'),
        findsNothing,
      );

      await tester.tap(find.text('Things'));
      await tester.pump();
      expect(
        find.text('Point the camera at a Hoomi label or barcode'),
        findsOneWidget,
      );
    });

    testWidgets('Food mode is hidden when Pantry is off', (tester) async {
      modules = {'inventory'};
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      expect(find.text('Food'), findsNothing);
      expect(find.text('Things'), findsNothing);
      expect(
        find.text('Point the camera at a Hoomi label or barcode'),
        findsOneWidget,
      );
    });

    testWidgets('found result shows Open and Scan again', (tester) async {
      when(
        () => lookup.processRawValue(_itemId),
      ).thenAnswer((_) async => _drill);
      final visited = <String>[];
      final camera = FakeScannerController();
      final router = await pumpRouted(tester, camera: camera, visited: visited);

      detect(tester, _itemId);
      detect(tester, _itemId); // duplicate frame while processing
      await tester.pumpAndSettle();

      expect(find.text('Found it'), findsOneWidget);
      expect(find.text('Drill'), findsOneWidget);
      expect(find.text('Garage'), findsOneWidget);
      expect(find.text('Scan again'), findsOneWidget);
      expect(find.text('Open'), findsOneWidget);
      // The card replaces the "Type the code instead" button.
      expect(find.text('Type the code instead'), findsNothing);
      // Paused while the card is up.
      expect(camera.value.isRunning, isFalse);

      await tester.tap(find.text('Scan again'));
      await tester.pumpAndSettle();
      expect(find.text('Found it'), findsNothing);
      expect(camera.value.isRunning, isTrue);
      expect(visited, isEmpty);

      // The label still in frame is not handled again right away.
      detect(tester, _itemId);
      await tester.pumpAndSettle();
      expect(find.text('Found it'), findsNothing);
      verify(() => lookup.processRawValue(_itemId)).called(1);
      expect(router.state.uri.toString(), '/scan');
    });

    testWidgets('Open goes to the item; back on the scanner the camera '
        'resumes and the same code is not re-handled', (tester) async {
      when(
        () => lookup.processRawValue(_itemId),
      ).thenAnswer((_) async => _drill);
      final visited = <String>[];
      final camera = FakeScannerController();
      final router = await pumpRouted(tester, camera: camera, visited: visited);

      detect(tester, _itemId);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.text('item detail'), findsOneWidget);
      expect(visited, ['/items/$_itemId']);
      expect(camera.value.isRunning, isFalse);

      router.pop();
      await tester.pumpAndSettle();
      expect(camera.value.isRunning, isTrue);
      expect(find.text('Found it'), findsNothing);

      detect(tester, _itemId); // label still in frame
      await tester.pumpAndSettle();

      verify(() => lookup.processRawValue(_itemId)).called(1);
      expect(visited, hasLength(1));
    });

    testWidgets('unknown code offers Add as new → item form with barcode '
        'prefilled', (tester) async {
      when(
        () => lookup.processRawValue(_ean),
      ).thenAnswer((_) async => const ScanResult.notFound(_ean));
      final visited = <String>[];
      await pumpRouted(
        tester,
        camera: FakeScannerController(),
        visited: visited,
      );

      detect(tester, _ean);
      await tester.pumpAndSettle();

      expect(find.text('New code'), findsOneWidget);
      expect(find.text("This isn't in your home yet"), findsOneWidget);
      expect(
        find.text(
          'Code ${_iso(_ean)}. Add it now and it will be found next time.',
        ),
        findsOneWidget,
      );
      expect(find.text('Try again'), findsOneWidget);
      await tester.tap(find.text('Add as new'));
      await tester.pumpAndSettle();

      expect(find.text('new item'), findsOneWidget);
      expect(visited.single, '/items/new?barcode=$_ean');
    });

    testWidgets('unavailable label offers only Scan again', (tester) async {
      when(
        () => lookup.processRawValue(any()),
      ).thenAnswer((_) async => const ScanResult.unavailable('000-001'));
      await pumpRouted(tester, camera: FakeScannerController());

      detect(tester, '000-001');
      await tester.pumpAndSettle();

      expect(find.text('Item not available'), findsOneWidget);
      expect(find.text('Scan again'), findsOneWidget);
      expect(find.text('Add as new'), findsNothing);
    });

    testWidgets('location label opens the location right away', (tester) async {
      when(
        () => lookup.processRawValue(any()),
      ).thenAnswer((_) async => const ScanResult.locationMatch('loc1'));
      final visited = <String>[];
      await pumpRouted(
        tester,
        camera: FakeScannerController(),
        visited: visited,
      );

      detect(tester, 'hoomi://locations/loc1');
      await tester.pumpAndSettle();

      expect(visited, ['/locations/loc1']);
    });

    testWidgets('food result offers Add to pantry', (tester) async {
      when(() => food.lookupBarcode(_ean)).thenAnswer(
        (_) async => const FoodBarcodeResult(
          barcode: _ean,
          name: 'Organic whole milk',
          description: '',
          brand: 'Farmhouse',
          quantity: '1 L',
          imageURL: 'https://images.openfoodfacts.org/milk.jpg',
        ),
      );
      final visited = <String>[];
      await pumpRouted(
        tester,
        camera: FakeScannerController(),
        visited: visited,
      );

      await tester.tap(find.text('Food'));
      await tester.pump();
      detect(tester, _ean);
      await tester.pumpAndSettle();

      expect(find.text('Product recognised'), findsOneWidget);
      expect(find.text('Organic whole milk'), findsOneWidget);
      expect(find.text('Farmhouse · 1 L'), findsOneWidget);
      expect(find.text('Scan again'), findsOneWidget);
      verifyNever(() => lookup.processRawValue(any()));

      await tester.tap(find.text('Add to pantry'));
      await tester.pumpAndSettle();

      expect(find.text('new food'), findsOneWidget);
      final opened = Uri.parse(visited.single);
      expect(opened.path, '/pantry/food/new');
      // The food form's scanner prefill parameters.
      expect(opened.queryParameters, {
        'barcode': _ean,
        'name': 'Organic whole milk',
        'imageUrl': 'https://images.openfoodfacts.org/milk.jpg',
      });
    });

    testWidgets('a food product without a name shows the code as title', (
      tester,
    ) async {
      when(() => food.lookupBarcode(_ean)).thenAnswer(
        (_) async => const FoodBarcodeResult(
          barcode: _ean,
          name: '  ',
          description: '',
          brand: 'Farmhouse',
          quantity: '',
          imageURL: '',
        ),
      );
      await pumpRouted(tester, camera: FakeScannerController());

      await tester.tap(find.text('Food'));
      await tester.pump();
      detect(tester, _ean);
      await tester.pumpAndSettle();

      expect(find.text('Product recognised'), findsOneWidget);
      expect(find.text('Code ${_iso(_ean)}'), findsOneWidget);
      expect(find.text('Farmhouse'), findsOneWidget);
    });

    testWidgets('food barcode unknown to the product database still offers '
        'Add to pantry', (tester) async {
      when(
        () => food.lookupBarcode(_ean),
      ).thenThrow(const NotFoundException(message: 'nope'));
      final visited = <String>[];
      await pumpRouted(
        tester,
        camera: FakeScannerController(),
        visited: visited,
      );

      await tester.tap(find.text('Food'));
      await tester.pump();
      detect(tester, _ean);
      await tester.pumpAndSettle();

      expect(find.text('Product not recognised'), findsOneWidget);
      await tester.tap(find.text('Add to pantry'));
      await tester.pumpAndSettle();
      expect(visited.single, '/pantry/food/new?barcode=$_ean');
    });

    testWidgets('a Hoomi label scanned in Food mode still resolves as a '
        'thing', (tester) async {
      when(
        () => lookup.processRawValue(_itemId),
      ).thenAnswer((_) async => _drill);
      await pumpRouted(tester, camera: FakeScannerController());

      await tester.tap(find.text('Food'));
      await tester.pump();
      detect(tester, _itemId);
      await tester.pumpAndSettle();

      expect(find.text('Found it'), findsOneWidget);
      verifyNever(() => food.lookupBarcode(any()));
    });

    testWidgets('type code sheet submits lookup', (tester) async {
      when(
        () => lookup.processRawValue('000-123'),
      ).thenAnswer((_) async => _drill);
      final camera = FakeScannerController();
      await pumpRouted(tester, camera: camera);

      await tester.tap(find.text('Type the code instead'));
      await tester.pumpAndSettle();

      expect(find.text('Type the code'), findsOneWidget);
      expect(
        find.text(
          'The numbers under the barcode, or the code on a Hoomi label.',
        ),
        findsOneWidget,
      );
      expect(find.text('Back to camera'), findsOneWidget);
      // The sheet covers the camera, so it is paused.
      expect(camera.value.isRunning, isFalse);

      await tester.enterText(find.byType(TextField), '000-123');
      await tester.tap(find.text('Look up'));
      await tester.pumpAndSettle();

      verify(() => lookup.processRawValue('000-123')).called(1);
      expect(find.text('Found it'), findsOneWidget);
    });

    testWidgets('type code sheet: Back to camera resumes scanning', (
      tester,
    ) async {
      final camera = FakeScannerController();
      await pumpRouted(tester, camera: camera);

      await tester.tap(find.text('Type the code instead'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Back to camera'));
      await tester.pumpAndSettle();

      expect(find.text('Back to camera'), findsNothing);
      expect(camera.value.isRunning, isTrue);
      verifyNever(() => lookup.processRawValue(any()));
    });

    testWidgets('torch: Light toggles the flashlight', (tester) async {
      final camera = FakeScannerController(torch: TorchState.off);
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      expect(find.text('Light'), findsOneWidget);
      expect(find.byTooltip('Turn flashlight on'), findsOneWidget);
      await tester.tap(find.text('Light'));
      await tester.pump();

      expect(camera.torchToggles, 1);
      expect(find.byTooltip('Turn flashlight off'), findsOneWidget);
    });

    testWidgets('no torch: Light is hidden', (tester) async {
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      expect(find.text('Light'), findsNothing);
    });

    testWidgets('switch camera shows with two cameras', (tester) async {
      final camera = FakeScannerController(cameras: 2);
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      await tester.tap(find.byTooltip('Switch camera'));
      await tester.pump();
      expect(camera.cameraSwitches, 1);
    });

    testWidgets('Close leaves the scanner', (tester) async {
      final router = GoRouter(
        initialLocation: '/home',
        routes: [
          GoRoute(
            path: '/home',
            builder: (_, _) => const Scaffold(body: Text('home')),
          ),
          GoRoute(
            path: '/scan',
            builder: (_, _) => scanner(camera: FakeScannerController()),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      );
      router.push('/scan');
      await tester.pumpAndSettle();

      expect(find.text('Close'), findsOneWidget);
      await tester.tap(find.byTooltip('Close scanner'));
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });
  });

  group('camera view', () {
    for (final (locale, scale) in [
      (const Locale('de'), 2.0),
      (const Locale('ar'), 1.0),
    ]) {
      testWidgets(
        'controls fit a 320px phone (${locale.languageCode}, x$scale)',
        (tester) async {
          await setSurface(tester, const Size(320, 640));
          final camera = FakeScannerController(
            torch: TorchState.off,
            cameras: 2,
          );
          await tester.pumpWidget(
            localizedApp(
              locale: locale,
              textScale: scale,
              child: scanner(camera: camera),
            ),
          );
          await tester.pump();
          await tester.pump();

          expect(tester.takeException(), isNull);
          expect(find.byType(ScanOverlay), findsOneWidget);
          expectNoCollapsedText(tester);
        },
      );
    }

    testWidgets('result card fits a 320px phone (de, x2)', (tester) async {
      await setSurface(tester, const Size(320, 640));
      when(
        () => lookup.processRawValue(_ean),
      ).thenAnswer((_) async => const ScanResult.notFound(_ean));
      final camera = FakeScannerController();
      await tester.pumpWidget(
        localizedApp(
          locale: const Locale('de'),
          textScale: 2.0,
          child: scanner(camera: camera),
        ),
      );
      await tester.pump();
      await tester.pump();
      detect(tester, _ean);
      await tester.pump();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expectNoCollapsedText(tester);
    });

    testWidgets('camera stops under a pushed route and restarts on return', (
      tester,
    ) async {
      final camera = FakeScannerController();
      final router = await pumpRouted(tester, camera: camera);
      expect(camera.starts, 1);
      expect(camera.value.isRunning, isTrue);

      router.push('/items/abc');
      await tester.pumpAndSettle();
      expect(camera.stops, 1);
      expect(camera.value.isRunning, isFalse);

      router.pop();
      await tester.pumpAndSettle();
      expect(camera.starts, 2);
      expect(camera.value.isRunning, isTrue);
    });

    testWidgets('camera follows the app lifecycle', (tester) async {
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();
      expect(camera.starts, 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
      await tester.pump();
      expect(camera.stops, 1);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();
      expect(camera.starts, 2);
    });
  });

  group('ScanOverlay busy state (food scanner processing)', () {
    for (final busy in [true, false]) {
      testWidgets('busy=$busy: Light and "Type the code instead" '
          '${busy ? 'are disabled with a spinner' : 'work'}', (tester) async {
        var typed = 0;
        var torched = 0;
        await tester.pumpWidget(
          localizedApp(
            child: Scaffold(
              backgroundColor: Colors.black,
              body: ScanOverlay(
                mode: ScanMode.food,
                onMode: (_) {},
                showModes: false,
                torch: false,
                onTorch: () => torched++,
                onClose: () {},
                onType: () => typed++,
                busy: busy,
              ),
            ),
          ),
        );

        await tester.tap(find.text('Type the code instead'));
        await tester.tap(find.text('Light'));
        await tester.pump();

        expect(typed, busy ? 0 : 1);
        expect(torched, busy ? 0 : 1);
        expect(
          find.byType(CircularProgressIndicator),
          busy ? findsOneWidget : findsNothing,
        );
      });
    }
  });

  testWidgets('ScanOverlay keeps the viewfinder dim inside its bounds', (
    tester,
  ) async {
    await tester.pumpWidget(
      localizedApp(
        child: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: SizedBox(
              width: 320,
              height: 640,
              child: ScanOverlay(
                mode: ScanMode.things,
                onMode: (_) {},
                torch: false,
                onTorch: () {},
                onClose: () {},
                onType: () {},
              ),
            ),
          ),
        ),
      ),
    );
    // The frame's painter dims 4000 px around it; the nearest clip must be
    // the overlay's own box, so nothing outside it is darkened.
    final clip = find.ancestor(
      of: find.byType(ScanFrame),
      matching: find.byType(ClipRect),
    );
    expect(clip, findsWidgets);
    expect(
      tester.getRect(clip.first),
      tester.getRect(find.byType(ScanOverlay)),
    );
  });

  group('scanline motion', () {
    testWidgets('scanline shows while scanning and hides under reduce '
        'motion', (tester) async {
      // This group runs with motion allowed.
      tester.platformDispatcher.clearAccessibilityFeaturesTestValue();
      final camera = FakeScannerController();
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();
      expect(find.byKey(ScanFrame.scanlineKey), findsOneWidget);

      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      await tester.pump();
      expect(find.byKey(ScanFrame.scanlineKey), findsNothing);
    });
  });
}
