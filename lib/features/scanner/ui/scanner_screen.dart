import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/scanner_controller.dart';
import '../models/scan_result.dart';
import 'widgets/camera_permission_view.dart';
import 'widgets/desktop_scanner_fallback.dart';
import 'widgets/scan_not_found_sheet.dart';
import 'widgets/scan_overlay.dart';
import 'widgets/torch_button.dart';

class ScannerScreen extends ConsumerStatefulWidget {
  const ScannerScreen({super.key});

  @override
  ConsumerState<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends ConsumerState<ScannerScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _mobileController;
  StreamSubscription<BarcodeCapture>? _subscription;
  bool _processing = false;
  final _manualController = TextEditingController();
  final _manualFormKey = GlobalKey<FormState>();

  bool get _isDesktop =>
      Platform.isLinux || Platform.isMacOS || Platform.isWindows;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _mobileController = MobileScannerController(autoStart: false);
    if (!_isDesktop) {
      _subscription = _mobileController.barcodes.listen(_handleBarcode);
      unawaited(_mobileController.start());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_isDesktop || !_mobileController.value.hasCameraPermission) {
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
    _manualController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (_isDesktop) {
      return Scaffold(
        appBar: AppBar(
          title: Text(l10n.scanTitle),
          leading: BackButton(onPressed: () => context.pop()),
        ),
        body: SafeArea(
          child: DesktopScannerFallback(onLookup: _handleManualLookup),
        ),
      );
    }

    return Scaffold(
      body: ValueListenableBuilder<MobileScannerState>(
        valueListenable: _mobileController,
        builder: (context, state, child) {
          final permissionDenied =
              state.isInitialized && !state.hasCameraPermission;
          if (permissionDenied) {
            return CameraPermissionView(
              onRequestPermission: () => _mobileController.start(),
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
                    label: l10n.closeScannerSemantic,
                    child: DecoratedBox(
                      decoration: const BoxDecoration(
                        color: Color(0x66000000),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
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
                  l10n.scanInstruction,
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
                            textInputAction: TextInputAction.search,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              hintText: l10n.scannerManualEntryHint,
                              hintStyle: const TextStyle(color: Colors.white54),
                              filled: true,
                              fillColor: const Color(0x88000000),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().isEmpty) ? '' : null,
                            onFieldSubmitted: (_) => _submitManual(),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        FilledButton(
                          onPressed: _submitManual,
                          child: Text(l10n.scannerManualEntrySubmit),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        OutlinedButton.icon(
                          onPressed: () =>
                              context.push(Routes.printingScanPrinting_),
                          icon: const Icon(Icons.qr_code_scanner),
                          label: Text(l10n.printingScanSpoolFallbackAction),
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
    if (_processing) {
      return;
    }

    final rawValue = capture.barcodes
        .map((barcode) => barcode.rawValue?.trim())
        .whereType<String>()
        .firstWhere((value) => value.isNotEmpty, orElse: () => '');
    if (rawValue.isEmpty) {
      return;
    }

    await _processValue(rawValue);
  }

  Future<void> _handleManualLookup(String value) async {
    await _processValue(value);
  }

  void _submitManual() {
    if (_manualFormKey.currentState?.validate() ?? false) {
      unawaited(_handleManualLookup(_manualController.text.trim()));
      _manualController.clear();
    }
  }

  Future<void> _processValue(String rawValue) async {
    _processing = true;
    if (!_isDesktop) {
      await _mobileController.stop();
    }

    AnalyticsService.instance.logEvent('scan');

    try {
      final result = await ref
          .read(scannerControllerProvider)
          .processRawValue(rawValue);
      if (!mounted) {
        return;
      }
      final context = this.context;
      final l10n = AppLocalizations.of(context)!;

      switch (result.type) {
        case ScanResultType.hoomiMatch:
        case ScanResultType.barcodeMatch:
          context.push(Routes.itemsDetail_(id: result.itemId!));
        case ScanResultType.notFound:
          final code = result.rawValue ?? rawValue;
          if (_isDesktop) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(l10n.desktopLookupNoMatch)));
          }
          await showModalBottomSheet<void>(
            context: context,
            isScrollControlled: true,
            builder: (context) => ScanNotFoundSheet(
              rawValue: code,
              onAddItem: () {
                Navigator.of(context).pop();
                context.push(
                  '${Routes.itemsNew_}?barcode=${Uri.encodeComponent(code)}',
                );
              },
            ),
          );
        case ScanResultType.unknown:
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(l10n.scanUnknownCode)));
      }
    } finally {
      _processing = false;
      if (mounted && !_isDesktop) {
        await _mobileController.start();
      }
    }
  }
}
