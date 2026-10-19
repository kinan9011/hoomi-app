import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// Scans a food barcode and returns its raw value to the caller.
///
/// The screen deliberately does not perform item lookup or navigation. It pops
/// with the scanned or manually entered [String], preserving a small and
/// reusable route contract.
///
/// Every layout draws its own close control (camera top bar, unsupported
/// panel, wide side panel), so no AppBar by default: the old default stacked
/// a bare back-button AppBar on top of the camera's own top bar.
class FoodBarcodeScanScreen extends ConsumerStatefulWidget {
  const FoodBarcodeScanScreen({super.key, this.showAppBar = false});

  final bool showAppBar;
  @override
  ConsumerState<FoodBarcodeScanScreen> createState() =>
      _FoodBarcodeScanScreenState();
}

class _FoodBarcodeScanScreenState extends ConsumerState<FoodBarcodeScanScreen>
    with WidgetsBindingObserver {
  late final MobileScannerController _scannerController;
  StreamSubscription<BarcodeCapture>? _barcodeSubscription;

  bool _processing = false;
  bool _startingCamera = true;
  Object? _cameraError;

  bool get _cameraScanningSupported {
    if (kIsWeb) return true;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android ||
      TargetPlatform.iOS ||
      TargetPlatform.macOS => true,
      TargetPlatform.linux || TargetPlatform.windows => false,
      TargetPlatform.fuchsia => false,
    };
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _scannerController = MobileScannerController(
      autoStart: false,
      detectionSpeed: DetectionSpeed.noDuplicates,
    );

    if (_cameraScanningSupported) {
      _subscribeToBarcodes();
      unawaited(_startCamera());
    } else {
      _startingCamera = false;
    }
  }

  void _subscribeToBarcodes() {
    _barcodeSubscription ??= _scannerController.barcodes.listen(
      _handleBarcode,
      onError: (Object error, StackTrace stackTrace) {
        if (!mounted || _processing) return;
        setState(() => _cameraError = error);
      },
    );
  }

  Future<void> _startCamera() async {
    if (!_cameraScanningSupported || _processing) return;
    // Only `isRunning`: stop() keeps `isInitialized` true, and bailing on it
    // left the camera dead after manual entry or app backgrounding.
    if (_scannerController.value.isRunning) {
      if (mounted && _startingCamera) {
        setState(() => _startingCamera = false);
      }
      return;
    }

    if (mounted) {
      setState(() {
        _startingCamera = true;
        _cameraError = null;
      });
    }

    _subscribeToBarcodes();

    try {
      await _scannerController.start();
    } catch (error) {
      if (mounted) setState(() => _cameraError = error);
    } finally {
      if (mounted) setState(() => _startingCamera = false);
    }
  }

  Future<void> _stopCamera() async {
    try {
      await _scannerController.stop();
    } catch (_) {
      // The native camera may already have been released by the platform.
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_cameraScanningSupported || _processing) return;

    switch (state) {
      case AppLifecycleState.resumed:
        _subscribeToBarcodes();
        unawaited(_startCamera());
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        unawaited(_barcodeSubscription?.cancel());
        _barcodeSubscription = null;
        unawaited(_stopCamera());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    unawaited(_barcodeSubscription?.cancel());
    unawaited(_scannerController.dispose());
    super.dispose();
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (_processing) return;

    String? rawValue;
    for (final barcode in capture.barcodes) {
      final candidate = barcode.rawValue?.trim();
      if (candidate != null && candidate.isNotEmpty) {
        rawValue = candidate;
        break;
      }
    }

    if (rawValue == null) return;
    unawaited(_complete(rawValue));
  }

  Future<void> _complete(String rawValue) async {
    final value = rawValue.trim();
    if (_processing || value.isEmpty) return;

    setState(() => _processing = true);
    await HapticFeedback.mediumImpact();
    await _stopCamera();

    if (mounted) context.pop<String>(value);
  }

  Future<void> _openManualEntry() async {
    await _stopCamera();
    if (!mounted) return;

    final value = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (context) => const _ManualBarcodeSheet(),
    );

    if (!mounted) return;
    if (value != null) {
      await _complete(value);
    } else if (_cameraScanningSupported && !_processing) {
      await _startCamera();
    }
  }

  Future<void> _toggleTorch() async {
    try {
      await _scannerController.toggleTorch();
    } catch (error) {
      if (mounted) setState(() => _cameraError = error);
    }
  }

  Future<void> _switchCamera() async {
    try {
      await _scannerController.switchCamera();
    } catch (error) {
      if (mounted) setState(() => _cameraError = error);
    }
  }

  void _close() {
    if (!_processing) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final isWide = mediaQuery.size.width >= 840;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: widget.showAppBar ? _buildAppBar(context) : null,
      backgroundColor: isWide
          ? theme.colorScheme.surface
          : const Color(0xFF050505),
      body: SafeArea(
        child: isWide
            ? _buildWideLayout(context)
            : _buildCompactLayout(context),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(leading: const BackButton());
  }

  Widget _buildCompactLayout(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        if (_cameraScanningSupported)
          _CameraViewport(
            controller: _scannerController,
            starting: _startingCamera,
            processing: _processing,
            error: _cameraError,
            onRetry: _startCamera,
          )
        else
          _UnsupportedCameraPanel(onManualEntry: _openManualEntry),
        if (!_cameraScanningSupported)
          _UnsupportedTopBar(processing: _processing, onClose: _close),
        if (_cameraScanningSupported) ...[
          _TopBar(
            controller: _scannerController,
            processing: _processing,
            onClose: _close,
            onToggleTorch: _toggleTorch,
            onSwitchCamera: _switchCamera,
          ),
          _BottomScannerPanel(
            processing: _processing,
            onManualEntry: _openManualEntry,
          ),
        ],
      ],
    );
  }

  Widget _buildWideLayout(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.lg),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1240, maxHeight: 820),
          child: SizedBox.expand(
            child: Material(
              color: colorScheme.surfaceContainerLow,
              clipBehavior: Clip.antiAlias,
              borderRadius: BorderRadius.circular(28),
              child: Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: _cameraScanningSupported
                        ? Stack(
                            fit: StackFit.expand,
                            children: [
                              _CameraViewport(
                                controller: _scannerController,
                                starting: _startingCamera,
                                processing: _processing,
                                error: _cameraError,
                                onRetry: _startCamera,
                              ),
                              _TopBar(
                                controller: _scannerController,
                                processing: _processing,
                                onClose: _close,
                                onToggleTorch: _toggleTorch,
                                onSwitchCamera: _switchCamera,
                              ),
                            ],
                          )
                        : _UnsupportedCameraPanel(
                            onManualEntry: _openManualEntry,
                            showAction: false,
                          ),
                  ),
                  SizedBox(
                    width: (360 * MediaQuery.textScalerOf(context).scale(1))
                        .clamp(360.0, 480.0),
                    child: _WideScannerSidePanel(
                      processing: _processing,
                      cameraSupported: _cameraScanningSupported,
                      onClose: _close,
                      onManualEntry: _openManualEntry,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CameraViewport extends StatelessWidget {
  const _CameraViewport({
    required this.controller,
    required this.starting,
    required this.processing,
    required this.error,
    required this.onRetry,
  });

  final MobileScannerController controller;
  final bool starting;
  final bool processing;
  final Object? error;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final shortestSide = constraints.biggest.shortestSide;
        final scanWidth = (constraints.maxWidth * 0.72).clamp(240.0, 480.0);
        final scanHeight = math
            .min(scanWidth * 0.58, constraints.maxHeight * 0.38)
            .clamp(130.0, 280.0);
        final scanWindow = Rect.fromCenter(
          center: Offset(
            constraints.maxWidth / 2,
            constraints.maxHeight * 0.46,
          ),
          width: scanWidth,
          height: scanHeight,
        );

        return Stack(
          fit: StackFit.expand,
          children: [
            // ponytail: no `scanWindow` — mobile_scanner 6.x on Android
            // filters by an unrotated bounding box and drops every barcode.
            // The overlay frame below is a visual guide only.
            MobileScanner(controller: controller, fit: BoxFit.cover),
            IgnorePointer(
              child: _AnimatedScannerOverlay(
                scanWindow: scanWindow,
                accentColor: Theme.of(context).colorScheme.primary,
                processing: processing,
                compact: shortestSide < 500,
              ),
            ),
            if (starting && error == null)
              const Center(
                child: CircularProgressIndicator(color: Colors.white),
              ),
            if (error != null)
              _CameraErrorPanel(
                permissionDenied: !controller.value.hasCameraPermission,
                onRetry: onRetry,
              ),
          ],
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.controller,
    required this.processing,
    required this.onClose,
    required this.onToggleTorch,
    required this.onSwitchCamera,
  });

  final MobileScannerController controller;
  final bool processing;
  final VoidCallback onClose;
  final Future<void> Function() onToggleTorch;
  final Future<void> Function() onSwitchCamera;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PositionedDirectional(
      top: HoomiSpacing.sm,
      start: HoomiSpacing.sm,
      end: HoomiSpacing.sm,
      child: Row(
        children: [
          _ScannerIconButton(
            icon: Icons.close_rounded,
            tooltip: l10n.closeScannerSemantic,
            onPressed: processing ? null : onClose,
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: Text(
              l10n.scanTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          ValueListenableBuilder<MobileScannerState>(
            valueListenable: controller,
            builder: (context, state, child) {
              final torchAvailable = state.torchState != TorchState.unavailable;
              final torchOn = state.torchState == TorchState.on;
              final canSwitch = (state.availableCameras ?? 0) > 1;

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (torchAvailable)
                    _ScannerIconButton(
                      icon: torchOn
                          ? Icons.flash_on_rounded
                          : Icons.flash_off_rounded,
                      tooltip: torchOn
                          ? l10n.torchToggleSemanticOff
                          : l10n.torchToggleSemanticOn,
                      selected: torchOn,
                      onPressed: processing ? null : onToggleTorch,
                    ),
                  if (torchAvailable && canSwitch)
                    const SizedBox(width: HoomiSpacing.sm),
                  if (canSwitch)
                    _ScannerIconButton(
                      icon: Icons.cameraswitch_rounded,
                      tooltip: l10n.foodBarcodeScannerSwitchCamera,
                      onPressed: processing ? null : onSwitchCamera,
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BottomScannerPanel extends StatelessWidget {
  const _BottomScannerPanel({
    required this.processing,
    required this.onManualEntry,
  });

  final bool processing;
  final VoidCallback onManualEntry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PositionedDirectional(
      start: HoomiSpacing.md,
      end: HoomiSpacing.md,
      bottom: HoomiSpacing.md,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xE61A1A1A),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white24),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black38,
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Row(
                      key: ValueKey(processing),
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (processing) ...[
                          const SizedBox.square(
                            dimension: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                        ] else ...[
                          const Icon(
                            Icons.qr_code_scanner_rounded,
                            color: Colors.white,
                          ),
                          const SizedBox(width: HoomiSpacing.sm),
                        ],
                        Flexible(
                          child: Text(
                            processing
                                ? l10n.foodBarcodeScannerProcessing
                                : l10n.scanInstruction,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: processing ? null : onManualEntry,
                      icon: const Icon(Icons.keyboard_alt_outlined),
                      label: Text(l10n.foodBarcodeManualEntry),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        disabledForegroundColor: Colors.white54,
                        side: const BorderSide(color: Colors.white38),
                        minimumSize: const Size.fromHeight(48),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WideScannerSidePanel extends StatelessWidget {
  const _WideScannerSidePanel({
    required this.processing,
    required this.cameraSupported,
    required this.onClose,
    required this.onManualEntry,
  });

  final bool processing;
  final bool cameraSupported;
  final VoidCallback onClose;
  final VoidCallback onManualEntry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    // SliverFillRemaining keeps the button pinned to the bottom, yet lets
    // the panel scroll when 2x text makes the copy taller than the window.
    return CustomScrollView(
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.qr_code_scanner_rounded,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: Text(
                        l10n.scanTitle,
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                    IconButton(
                      tooltip: l10n.closeScannerSemantic,
                      onPressed: processing ? null : onClose,
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.lg),
                Text(
                  cameraSupported
                      ? l10n.scanInstruction
                      : l10n.desktopScannerTitle,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  cameraSupported
                      ? l10n.foodBarcodeScannerHelp
                      : l10n.desktopScannerBody,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                if (processing)
                  Padding(
                    padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
                    child: Row(
                      children: [
                        const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                        const SizedBox(width: HoomiSpacing.sm),
                        Expanded(
                          child: Text(l10n.foodBarcodeScannerProcessing),
                        ),
                      ],
                    ),
                  ),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: processing ? null : onManualEntry,
                    icon: const Icon(Icons.keyboard_alt_outlined),
                    label: Text(l10n.foodBarcodeManualEntry),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _UnsupportedCameraPanel extends StatelessWidget {
  const _UnsupportedCameraPanel({
    required this.onManualEntry,
    this.showAction = true,
  });

  final VoidCallback onManualEntry;
  final bool showAction;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colorScheme = Theme.of(context).colorScheme;

    // Scrollable: at 2x text the copy is taller than a phone screen.
    return ColoredBox(
      color: colorScheme.surfaceContainerLowest,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 56),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 36,
                    backgroundColor: colorScheme.primaryContainer,
                    foregroundColor: colorScheme.onPrimaryContainer,
                    child: const Icon(Icons.keyboard_alt_outlined, size: 34),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  Text(
                    l10n.desktopScannerTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    l10n.desktopScannerBody,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  if (showAction) ...[
                    const SizedBox(height: HoomiSpacing.lg),
                    FilledButton.icon(
                      onPressed: onManualEntry,
                      icon: const Icon(Icons.keyboard_alt_outlined),
                      label: Text(l10n.foodBarcodeManualEntry),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UnsupportedTopBar extends StatelessWidget {
  const _UnsupportedTopBar({required this.processing, required this.onClose});

  final bool processing;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PositionedDirectional(
      top: HoomiSpacing.sm,
      start: HoomiSpacing.sm,
      child: IconButton.filledTonal(
        tooltip: l10n.closeScannerSemantic,
        onPressed: processing ? null : onClose,
        icon: const Icon(Icons.close_rounded),
      ),
    );
  }
}

class _CameraErrorPanel extends StatelessWidget {
  const _CameraErrorPanel({
    required this.permissionDenied,
    required this.onRetry,
  });

  final bool permissionDenied;
  final Future<void> Function() onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ColoredBox(
      color: const Color(0xF20B0B0B),
      child: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.no_photography_outlined,
                    size: 52,
                    color: Colors.white,
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Text(
                    permissionDenied
                        ? l10n.cameraPermissionTitle
                        : l10n.foodBarcodeScannerCameraErrorTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Text(
                    permissionDenied
                        ? l10n.foodBarcodeScannerPermissionBody
                        : l10n.foodBarcodeScannerCameraErrorBody,
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: HoomiSpacing.lg),
                  FilledButton.icon(
                    onPressed: onRetry,
                    icon: const Icon(Icons.refresh_rounded),
                    label: Text(l10n.commonRetry),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScannerIconButton extends StatelessWidget {
  const _ScannerIconButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.selected = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: Icon(icon),
      style: IconButton.styleFrom(
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.white38,
        backgroundColor: selected
            ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.9)
            : Colors.black54,
        disabledBackgroundColor: Colors.black26,
        minimumSize: const Size.square(48),
      ),
    );
  }
}

class _ManualBarcodeSheet extends StatefulWidget {
  const _ManualBarcodeSheet();

  @override
  State<_ManualBarcodeSheet> createState() => _ManualBarcodeSheetState();
}

class _ManualBarcodeSheetState extends State<_ManualBarcodeSheet> {
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.of(context).pop(_controller.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final viewInsets = MediaQuery.viewInsetsOf(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.lg,
        HoomiSpacing.sm,
        HoomiSpacing.lg,
        viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.foodBarcodeScannerManualTitle,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.foodBarcodeScannerManualBody,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              TextFormField(
                controller: _controller,
                focusNode: _focusNode,
                keyboardType: TextInputType.text,
                textInputAction: TextInputAction.done,
                autocorrect: false,
                enableSuggestions: false,
                onFieldSubmitted: (_) => _submit(),
                validator: (value) => value == null || value.trim().isEmpty
                    ? l10n.desktopLookupEmptyValidation
                    : null,
                decoration: InputDecoration(
                  labelText: l10n.itemFormBarcodeLabel,
                  hintText: l10n.scannerManualEntryHint,
                  prefixIcon: const Icon(Icons.qr_code_rounded),
                ),
              ),
              const SizedBox(height: HoomiSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(l10n.commonCancel),
                    ),
                  ),
                  const SizedBox(width: HoomiSpacing.md),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.search_rounded),
                      label: Text(l10n.scannerManualEntrySubmit),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedScannerOverlay extends StatefulWidget {
  const _AnimatedScannerOverlay({
    required this.scanWindow,
    required this.accentColor,
    required this.processing,
    required this.compact,
  });

  final Rect scanWindow;
  final Color accentColor;
  final bool processing;
  final bool compact;

  @override
  State<_AnimatedScannerOverlay> createState() =>
      _AnimatedScannerOverlayState();
}

class _AnimatedScannerOverlayState extends State<_AnimatedScannerOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant _AnimatedScannerOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.processing && !oldWidget.processing) {
      _controller.stop();
    } else if (!widget.processing && oldWidget.processing) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) => CustomPaint(
        painter: _ScannerOverlayPainter(
          scanWindow: widget.scanWindow,
          accentColor: widget.accentColor,
          processing: widget.processing,
          compact: widget.compact,
          scanProgress: _controller.value,
        ),
      ),
    );
  }
}

class _ScannerOverlayPainter extends CustomPainter {
  const _ScannerOverlayPainter({
    required this.scanWindow,
    required this.accentColor,
    required this.processing,
    required this.compact,
    required this.scanProgress,
  });

  final Rect scanWindow;
  final Color accentColor;
  final bool processing;
  final bool compact;
  final double scanProgress;

  @override
  void paint(Canvas canvas, Size size) {
    final overlayPath = Path()
      ..fillType = PathFillType.evenOdd
      ..addRect(Offset.zero & size)
      ..addRRect(
        RRect.fromRectAndRadius(scanWindow, const Radius.circular(22)),
      );

    canvas.drawPath(
      overlayPath,
      Paint()..color = Colors.black.withValues(alpha: 0.56),
    );

    final cornerLength = compact ? 26.0 : 34.0;
    final cornerRadius = compact ? 18.0 : 22.0;
    final strokeWidth = processing ? 4.0 : 3.0;
    final paint = Paint()
      ..color = processing ? Colors.white : accentColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final left = scanWindow.left;
    final right = scanWindow.right;
    final top = scanWindow.top;
    final bottom = scanWindow.bottom;

    final corners = <Path>[
      Path()
        ..moveTo(left, top + cornerLength)
        ..lineTo(left, top + cornerRadius)
        ..quadraticBezierTo(left, top, left + cornerRadius, top)
        ..lineTo(left + cornerLength, top),
      Path()
        ..moveTo(right - cornerLength, top)
        ..lineTo(right - cornerRadius, top)
        ..quadraticBezierTo(right, top, right, top + cornerRadius)
        ..lineTo(right, top + cornerLength),
      Path()
        ..moveTo(right, bottom - cornerLength)
        ..lineTo(right, bottom - cornerRadius)
        ..quadraticBezierTo(right, bottom, right - cornerRadius, bottom)
        ..lineTo(right - cornerLength, bottom),
      Path()
        ..moveTo(left + cornerLength, bottom)
        ..lineTo(left + cornerRadius, bottom)
        ..quadraticBezierTo(left, bottom, left, bottom - cornerRadius)
        ..lineTo(left, bottom - cornerLength),
    ];

    for (final path in corners) {
      canvas.drawPath(path, paint);
    }

    if (!processing) {
      final scanY =
          scanWindow.top + 22 + ((scanWindow.height - 44) * scanProgress);
      final scanPaint = Paint()
        ..shader =
            LinearGradient(
              colors: [
                accentColor.withValues(alpha: 0),
                accentColor,
                accentColor.withValues(alpha: 0),
              ],
            ).createShader(
              Rect.fromLTWH(
                scanWindow.left + 18,
                scanY - 1,
                scanWindow.width - 36,
                2,
              ),
            )
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round;
      canvas.drawLine(
        Offset(scanWindow.left + 18, scanY),
        Offset(scanWindow.right - 18, scanY),
        scanPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _ScannerOverlayPainter oldDelegate) {
    return scanWindow != oldDelegate.scanWindow ||
        accentColor != oldDelegate.accentColor ||
        processing != oldDelegate.processing ||
        compact != oldDelegate.compact ||
        scanProgress != oldDelegate.scanProgress;
  }
}
