import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:hoomi_app/features/items/models/item_collection_match.dart';
import 'package:hoomi_app/features/scanner/data/scanner_controller.dart';
import 'package:hoomi_app/features/settings/controllers/active_group_notifier.dart';
import 'package:hoomi_app/features/settings/data/settings_repository.dart';
import 'package:hoomi_app/features/settings/models/settings_models.dart';
import 'package:hoomi_app/features/scanner/models/scan_result.dart';
import 'package:hoomi_app/features/scanner/ui/scanner_screen.dart';
import 'package:hoomi_app/l10n/app_localizations.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../helpers/mock_settings_repository.dart';

import '../support/fake_scanner_controller.dart';
import '../support/scanner_test_harness.dart';

class _MockScannerController extends Mock implements ScannerController {}

/// The lookup button shows a spinner while a result sheet is open, so
/// pumpAndSettle would never settle; pump through the transitions instead.
Future<void> settleFor(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

void main() {
  late _MockScannerController lookup;
  late MockSettingsRepository settings;

  setUp(() {
    lookup = _MockScannerController();
    settings = MockSettingsRepository();
    SharedPreferences.setMockInitialValues({});
  });

  Widget scanner({FakeScannerController? camera}) => ProviderScope(
    overrides: [
      scannerControllerProvider.overrideWithValue(lookup),
      settingsRepositoryProvider.overrideWithValue(settings),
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
    final router = GoRouter(
      initialLocation: '/scan',
      routes: [
        GoRoute(
          path: '/scan',
          builder: (_, _) => scanner(camera: camera),
        ),
        GoRoute(
          path: '/items/new',
          builder: (_, s) {
            visited?.add(s.uri.toString());
            return const Scaffold(body: Text('new item'));
          },
        ),
        GoRoute(
          path: '/items/:id',
          builder: (_, s) {
            visited?.add(s.uri.toString());
            return const Scaffold(body: Text('item detail'));
          },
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

  group('desktop / web fallback', () {
    testWidgets(
      'renders manual lookup with an app bar',
      (tester) async {
        await tester.pumpWidget(localizedApp(child: scanner()));
        await tester.pump();

        expect(
          find.text('Camera scanning is available on mobile devices'),
          findsOneWidget,
        );
        expect(find.text('Look Up'), findsOneWidget);
        expect(find.byType(AppBar), findsOneWidget);
        expect(find.text('Scan'), findsOneWidget);
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'unknown barcode opens the sheet and Add item prefills it',
      (tester) async {
        when(
          () => lookup.processRawValue('4006381333931'),
        ).thenAnswer((_) async => const ScanResult.notFound('4006381333931'));
        final visited = <String>[];
        await pumpRouted(tester, visited: visited);

        await tester.enterText(find.byType(TextFormField), '4006381333931');
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(find.text('Item Not Found'), findsOneWidget);
        await tester.tap(find.text('Add Item'));
        await settleFor(tester);

        expect(find.text('new item'), findsOneWidget);
        expect(visited.single, '/items/new?barcode=4006381333931');
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );

    testWidgets(
      'label from another collection offers no "Add item"',
      (tester) async {
        when(
          () => lookup.processRawValue(any()),
        ).thenAnswer((_) async => const ScanResult.unavailable('000-001'));
        await pumpRouted(tester);

        await tester.enterText(find.byType(TextFormField), '000-001');
        await tester.tap(find.text('Look Up'));
        await settleFor(tester);

        expect(find.text('Item not available'), findsOneWidget);
        expect(find.text('Add Item'), findsNothing);
        expect(find.text('Scan again'), findsOneWidget);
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

        await tester.enterText(find.byType(TextFormField), '000-001');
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

        await tester.enterText(find.byType(TextFormField), '12345678');
        await tester.tap(find.text('Look Up'));
        await tester.pump();
        await tester.pump();

        expect(
          find.text(
            "Couldn't look up this code. Check your connection and try again.",
          ),
          findsOneWidget,
        );
      },
      variant: TargetPlatformVariant.only(TargetPlatform.linux),
    );
  });

  group('camera permission', () {
    testWidgets('denied: app bar, retry and manual entry — never stuck', (
      tester,
    ) async {
      final camera = FakeScannerController(denyPermission: true);
      await tester.pumpWidget(localizedApp(child: scanner(camera: camera)));
      await tester.pump();
      await tester.pump();

      expect(camera.starts, 1);
      expect(find.text('Camera Access Required'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      // Android cannot deep-link to app settings without a plugin.
      expect(find.text('Open Settings'), findsNothing);
      expect(find.byType(TextFormField), findsOneWidget);

      // No automatic restart loop.
      await tester.pump(const Duration(seconds: 1));
      expect(camera.starts, 1);

      camera.denyPermission = false;
      await tester.tap(find.text('Try again'));
      await tester.pump();
      await tester.pump();

      expect(camera.starts, 2);
      expect(find.text('Camera Access Required'), findsNothing);
      expect(find.text('Point camera at a QR code or barcode'), findsOneWidget);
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

  group('camera view', () {
    for (final (locale, scale) in [
      (const Locale('de'), 2.0),
      (const Locale('ar'), 1.0),
    ]) {
      testWidgets(
        'bottom panel fits a 320px phone (${locale.languageCode}, x$scale)',
        (tester) async {
          await setSurface(tester, const Size(320, 640));
          final camera = FakeScannerController();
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
          expect(find.byType(TextField), findsOneWidget);
          expectNoCollapsedText(tester);
        },
      );
    }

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

    testWidgets(
      'a detection pauses the camera, opens the item, and the same code is '
      'not re-handled right after returning',
      (tester) async {
        const id = '12345678-1234-1234-1234-123456789abc';
        when(
          () => lookup.processRawValue(id),
        ).thenAnswer((_) async => const ScanResult.hoomiMatch(id));
        final visited = <String>[];
        final camera = FakeScannerController();
        final router = await pumpRouted(
          tester,
          camera: camera,
          visited: visited,
        );

        void detect(String value) {
          tester.widget<MobileScanner>(find.byType(MobileScanner)).onDetect!(
            BarcodeCapture(barcodes: [Barcode(rawValue: value)]),
          );
        }

        detect(id);
        detect(id); // duplicate frame while processing
        await tester.pumpAndSettle();

        expect(find.text('item detail'), findsOneWidget);
        expect(visited, ['/items/$id']);
        expect(camera.value.isRunning, isFalse);

        router.pop();
        await tester.pumpAndSettle();
        expect(camera.value.isRunning, isTrue);

        detect(id); // label still in frame
        await tester.pumpAndSettle();

        verify(() => lookup.processRawValue(id)).called(1);
        expect(visited, hasLength(1));
      },
    );
  });
}
