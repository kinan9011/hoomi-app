import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../features/printing/data/printing_qr_parser.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/camera_permission_view.dart';
import 'widgets/desktop_scanner_fallback.dart';
import 'widgets/scan_overlay.dart';
import 'widgets/torch_button.dart';

String? resolvePrintingSpoolDeepLink(Uri uri) =>
    extractSpoolUuid(uri.toString());

class PrintingQRScanScreen extends ConsumerStatefulWidget {
  const PrintingQRScanScreen({super.key, this.controllerFactory});

  final MobileScannerController Function()? controllerFactory;

  @override
  ConsumerState<PrintingQRScanScreen> createState() =>
      _PrintingQRScanScreenState();
}

class _PrintingQRScanScreenState extends ConsumerState<PrintingQRScanScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _mobileController;
  StreamSubscription<BarcodeCapture>? _subscription;
  final _manualController = TextEditingController();
  final _manualFormKey = GlobalKey<FormState>();
  bool _processing = false;

  bool get _isDesktop =>
      Platform.isLinux || Platform.isMacOS || Platform.isWindows;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _mobileController =
        widget.controllerFactory?.call() ??
        MobileScannerController(
          autoStart: false,
          formats: const [
            BarcodeFormat.qrCode,
            BarcodeFormat.dataMatrix,
            BarcodeFormat.aztec,
            BarcodeFormat.pdf417,
          ],
        );
    if (!_isDesktop) {
      _subscription = _mobileController.barcodes.listen(_handleBarcode);
      unawaited(_mobileController.start());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_isDesktop || !_mobileController.value.hasCameraPermission) return;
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
    _manualController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (_isDesktop) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.printingScanSpoolTitle)),
        body: DesktopScannerFallback(onLookup: _handleManualLookup),
      );
    }

    return Scaffold(
      body: ValueListenableBuilder<MobileScannerState>(
        valueListenable: _mobileController,
        builder: (context, state, _) {
          if (state.isInitialized && !state.hasCameraPermission) {
            return CameraPermissionView(
              onRequestPermission: _mobileController.start,
            );
          }
          return Stack(
            fit: StackFit.expand,
            children: [
              ScanOverlay(
                controller: _mobileController,
                onDetect: _handleBarcode,
              ),
              Positioned.directional(
                textDirection: Directionality.of(context),
                top: HoomiSpacing.lg,
                start: HoomiSpacing.md,
                child: SafeArea(
                  child: Semantics(
                    button: true,
                    label: l10n.printingScanSpoolCloseSemantic,
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        color: Color(0x66000000),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () => context.pop(),
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.directional(
                textDirection: Directionality.of(context),
                top: HoomiSpacing.lg,
                end: HoomiSpacing.md,
                child: SafeArea(
                  child: TorchButton(controller: _mobileController),
                ),
              ),
              Positioned(
                left: HoomiSpacing.lg,
                right: HoomiSpacing.lg,
                bottom: 88,
                child: Text(
                  l10n.printingScanSpoolInstruction,
                  textAlign: TextAlign.center,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                ),
              ),
              Positioned(
                left: HoomiSpacing.lg,
                right: HoomiSpacing.lg,
                bottom: HoomiSpacing.lg,
                child: SafeArea(
                  child: Form(
                    key: _manualFormKey,
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _manualController,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: l10n.printingScanSpoolManualHint,
                              hintStyle: const TextStyle(color: Colors.white54),
                              filled: true,
                              fillColor: const Color(0x88000000),
                            ),
                            validator: (value) =>
                                value == null || value.trim().isEmpty
                                ? ''
                                : null,
                            onFieldSubmitted: (_) => _submitManual(),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        FilledButton(
                          onPressed: _submitManual,
                          child: Text(l10n.printingScanSpoolManualSubmit),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleBarcode(BarcodeCapture capture) async {
    if (_processing) return;
    final raw = capture.barcodes
        .map((barcode) => barcode.rawValue?.trim())
        .whereType<String>()
        .firstWhere((value) => value.isNotEmpty, orElse: () => '');
    if (raw.isEmpty) return;
    await _processValue(raw);
  }

  Future<void> _handleManualLookup(String value) => _processValue(value.trim());

  void _submitManual() {
    if (_manualFormKey.currentState?.validate() ?? false) {
      unawaited(_handleManualLookup(_manualController.text));
      _manualController.clear();
    }
  }

  Future<void> _processValue(String raw) async {
    if (_processing) return;
    _processing = true;
    if (!_isDesktop) await _mobileController.stop();
    try {
      final id = extractSpoolUuid(raw);
      if (!mounted) return;
      if (id != null) {
        context.push(Routes.printingSpoolDetail_(id: id));
        return;
      }
      final l10n = AppLocalizations.of(context)!;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.printingScanSpoolInvalidCode),
          action: SnackBarAction(
            label: l10n.printingScanSpoolInvalidCta,
            onPressed: () {
              if (!mounted || _isDesktop) return;
              _processing = false;
              unawaited(_mobileController.start());
            },
          ),
        ),
      );
    } finally {
      if (mounted && _isDesktop) _processing = false;
    }
  }
}
