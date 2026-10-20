import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/scanner/ui/printing_qr_scan_screen.dart';
import 'package:hoomi_app/features/scanner/ui/widgets/scan_overlay.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../helpers/still_background.dart';
import '../support/fake_scanner_controller.dart';
import '../support/scanner_test_harness.dart';

void main() {
  setUp(stillGlassBackground);

  const uuid = '12345678-1234-1234-1234-123456789abc';

  group('printing QR dispatcher', () {
    test('resolves web+hoomi payload to spool detail route', () {
      final resolved = resolvePrintingSpoolDeepLink(
        Uri.parse('web+hoomi:S-$uuid'),
      );

      expect(resolved, uuid);
      expect(Routes.printingSpoolDetail_(id: resolved!), contains(uuid));
    });

    test('discards invalid payload', () {
      expect(
        resolvePrintingSpoolDeepLink(Uri.parse('web+hoomi:not-a-uuid')),
        isNull,
      );
    });
  });

  test('spool scanner is limited to 2D label formats', () {
    expect(printingSpoolScanFormats, const [
      BarcodeFormat.qrCode,
      BarcodeFormat.dataMatrix,
      BarcodeFormat.aztec,
      BarcodeFormat.pdf417,
    ]);
  });

  testWidgets('invalid code shows a message and the camera resumes', (
    tester,
  ) async {
    final camera = FakeScannerController();
    await tester.pumpWidget(
      ProviderScope(
        child: localizedApp(
          child: PrintingQRScanScreen(controllerFactory: () => camera),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(camera.value.isRunning, isTrue);

    // Manual entry sits behind "Type the code instead" (glass redesign).
    await tester.tap(find.text('Type the code instead'));
    await tester.pumpAndSettle();
    expect(find.text('Or paste a spool link'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'not a spool');
    await tester.tap(find.text('Look up spool'));
    await tester.pumpAndSettle();

    expect(
      find.text("This code doesn't point to a Hoomi spool"),
      findsOneWidget,
    );
    // Previously the camera stayed stopped until the snackbar action was hit.
    expect(camera.value.isRunning, isTrue);
    await tester.pump(const Duration(seconds: 3));
  });

  testWidgets('spool scan uses spool hint copy', (tester) async {
    final camera = FakeScannerController();
    await tester.pumpWidget(
      ProviderScope(
        child: localizedApp(
          child: PrintingQRScanScreen(controllerFactory: () => camera),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    expect(find.byType(ScanOverlay), findsOneWidget);
    expect(
      find.text('Point your camera at a Hoomi spool label'),
      findsOneWidget,
    );
    expect(find.text('It scans by itself. No button needed.'), findsOneWidget);
    // Spool labels only: no Things/Food pill.
    expect(find.text('Food'), findsNothing);
    expect(find.byTooltip('Close scanner'), findsOneWidget);
  });

  testWidgets(
    'desktop fallback has an app bar and the spool hint',
    (tester) async {
      await tester.pumpWidget(
        const ProviderScope(child: _App(child: PrintingQRScanScreen())),
      );
      await tester.pump();

      expect(find.byTooltip('Close scanner'), findsOneWidget);
      expect(find.text('Scan spool QR'), findsOneWidget);
      expect(find.text('Or paste a spool link'), findsOneWidget);
    },
    variant: TargetPlatformVariant.only(TargetPlatform.macOS),
  );
}

class _App extends StatelessWidget {
  const _App({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => localizedApp(child: child);
}
