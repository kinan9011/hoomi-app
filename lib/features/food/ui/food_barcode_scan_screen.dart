import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// Lightweight barcode scan screen.
/// Pops with the raw barcode [String] when a barcode is detected.
/// Does NOT navigate to item detail — caller handles the scanned value.
class FoodBarcodeScanScreen extends ConsumerStatefulWidget {
  const FoodBarcodeScanScreen({super.key});

  @override
  ConsumerState<FoodBarcodeScanScreen> createState() =>
      _FoodBarcodeScanScreenState();
}

class _FoodBarcodeScanScreenState extends ConsumerState<FoodBarcodeScanScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _mobileController;
  StreamSubscription<BarcodeCapture>? _subscription;
  bool _processing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _mobileController = MobileScannerController(autoStart: false);
    _subscription = _mobileController.barcodes.listen(_handleBarcode);
    unawaited(_mobileController.start());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_mobileController.value.hasCameraPermission) {
      return;
    }

    switch (state) {
      case AppLifecycleState.resumed:
        _subscription ??= _mobileController.barcodes.listen(_handleBarcode);
        unawaited(_mobileController.start());
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(_mobileController.stop());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_subscription?.cancel());
    unawaited(_mobileController.dispose());
    super.dispose();
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (_processing) return;
    final rawValue = capture.barcodes.firstOrNull?.rawValue;
    if (rawValue == null || rawValue.isEmpty) return;
    setState(() => _processing = true);
    // KEY DIFFERENCE from ScannerScreen: pop with the raw barcode string.
    if (context.mounted) context.pop<String>(rawValue);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(l10n.scanTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            MobileScanner(controller: _mobileController),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(HoomiSpacing.lg),
                child: Text(
                  l10n.foodBarcodeScanning,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
