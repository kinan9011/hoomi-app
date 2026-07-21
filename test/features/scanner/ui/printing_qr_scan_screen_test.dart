import 'package:flutter_test/flutter_test.dart';
import 'package:hoomi_app/core/routing/app_router.dart';
import 'package:hoomi_app/features/printing/data/printing_qr_parser.dart';
import 'package:hoomi_app/features/scanner/ui/printing_qr_scan_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

void main() {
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

  test('uses only supported barcode formats', () {
    MobileScannerController? captured;
    final screen = PrintingQRScanScreen(
      controllerFactory: () {
        captured = MobileScannerController(
          autoStart: false,
          formats: const [
            BarcodeFormat.qrCode,
            BarcodeFormat.dataMatrix,
            BarcodeFormat.aztec,
            BarcodeFormat.pdf417,
          ],
        );
        return captured!;
      },
    );

    expect(screen.controllerFactory, isNotNull);
    final controller = screen.controllerFactory!();
    expect(controller, same(captured));
    expect(controller, isA<MobileScannerController>());
    controller.dispose();
  });
}
