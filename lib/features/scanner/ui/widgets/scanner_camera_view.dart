import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../l10n/app_localizations.dart';
import 'camera_permission_view.dart';
import 'desktop_scanner_fallback.dart';
import 'scan_overlay.dart';
import 'scan_result_view.dart';
import 'scan_type_code_sheet.dart';

/// Whether this platform scans with the camera. Desktop and web fall back to
/// manual entry. Uses [defaultTargetPlatform] (not `dart:io`'s `Platform`,
/// which throws on web) so tests can override it.
bool scannerCameraSupported() =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Leaves a scanner route: pops, or goes Home when it was deep-linked with
/// nothing beneath.
void closeScanner(BuildContext context) {
  final navigator = Navigator.of(context);
  if (navigator.canPop()) {
    navigator.pop();
  } else {
    GoRouter.maybeOf(context)?.go(Routes.dashboard_);
  }
}

/// Resolves a scanned or typed [code] (in [mode]). Returns the result card
/// to show, or `null` when it already acted (navigated and the user is back,
/// showed a sheet or a toast).
typedef ScanCodeHandler =
    Future<ScanResultView?> Function(String code, ScanMode mode);

/// Shared full-screen scanner used by the item scanner and the printing spool
/// scanner.
///
/// Owns everything that is not screen specific:
/// * camera lifecycle — the camera runs only while the app is resumed, the
///   route is the current (visible) route, no code is being processed and no
///   result card is up, so it stops under pushed routes and sheets and when
///   backgrounded;
/// * camera start/stop serialisation (overlapping calls make the plugin
///   report `controllerAlreadyInitialized`);
/// * single-flight processing plus a cooldown for the same camera code, so a
///   label that stays in frame is not handled again right after the user is
///   back on the scanner;
/// * the result card and its actions, the Things/Food mode, torch, switch
///   camera and the "Type the code" sheet;
/// * permission-denied / camera-error explainer with retry, settings
///   shortcut and manual entry — the user is never stuck;
/// * desktop / web manual-entry fallback.
class ScannerCameraView extends StatefulWidget {
  const ScannerCameraView({
    super.key,
    required this.title,
    required this.onCode,
    this.instruction,
    this.manualHint,
    this.manualSubmitLabel,
    this.closeSemanticLabel,
    this.formats = const <BarcodeFormat>[],
    this.controllerFactory,
    this.showModes = false,
  });

  final String title;

  /// Replaces the mode hint over the camera.
  final String? instruction;
  final ScanCodeHandler onCode;
  final String? manualHint;
  final String? manualSubmitLabel;
  final String? closeSemanticLabel;
  final List<BarcodeFormat> formats;

  /// Test seam: supplies the camera controller.
  final MobileScannerController Function()? controllerFactory;

  /// Shows the Things/Food pill.
  final bool showModes;

  /// Ignore the same camera code for this long after the user is back on the
  /// scanner.
  static const Duration repeatCooldown = Duration(seconds: 3);

  @override
  State<ScannerCameraView> createState() => _ScannerCameraViewState();
}

class _ScannerCameraViewState extends State<ScannerCameraView>
    with WidgetsBindingObserver {
  late final bool _cameraSupported = scannerCameraSupported();
  MobileScannerController? _controller;

  bool _appActive = true;
  bool _routeVisible = true;
  bool _busy = false;

  /// Set after a failed start (permission/error) — no automatic restarts
  /// until the user retries, which avoids a permission-dialog loop.
  bool _blocked = false;
  bool _startCrashed = false;
  bool _returningFromSettings = false;

  Future<void>? _inflight;
  bool _resync = false;
  int _alreadyInitRetries = 0;

  String? _lastCameraCode;
  DateTime? _lastCameraCodeAt;

  ScanMode _mode = ScanMode.things;
  ScanResultView? _result;
  String? _resultCode;
  bool _resultFromCamera = false;
  bool _acting = false;

  @override
  void initState() {
    super.initState();
    if (!_cameraSupported) return;
    WidgetsBinding.instance.addObserver(this);
    _controller =
        widget.controllerFactory?.call() ??
        MobileScannerController(autoStart: false, formats: widget.formats);
    // Start after the first frame: when this route is pushed over another
    // camera route, that route stops its camera during this frame's build,
    // and the plugin's platform side is a singleton.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_syncCamera());
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Rebuilds whenever a route is pushed on top of / popped back to this one.
    final visible = ModalRoute.isCurrentOf(context) ?? true;
    if (visible != _routeVisible) {
      _routeVisible = visible;
      unawaited(_syncCamera());
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final active = state == AppLifecycleState.resumed;
    if (active == _appActive) return;
    _appActive = active;
    if (active && _returningFromSettings) {
      // The user may have granted camera access in Settings.
      _returningFromSettings = false;
      _blocked = false;
      _startCrashed = false;
    }
    unawaited(_syncCamera());
  }

  @override
  void dispose() {
    if (_cameraSupported) {
      WidgetsBinding.instance.removeObserver(this);
      unawaited(_controller?.dispose());
    }
    super.dispose();
  }

  bool get _shouldRun =>
      _appActive && _routeVisible && !_busy && !_blocked && _result == null;

  Future<void> _syncCamera() {
    final controller = _controller;
    if (controller == null) return Future.value();
    if (_inflight != null) {
      _resync = true;
      return _inflight!;
    }
    final run = _runSync(controller);
    _inflight = run;
    return run.whenComplete(() => _inflight = null);
  }

  Future<void> _runSync(MobileScannerController controller) async {
    do {
      _resync = false;
      if (!mounted) return;
      final running = controller.value.isRunning;
      try {
        if (_shouldRun && !running) {
          await controller.start();
          final error = controller.value.error;
          if (error != null && mounted) {
            printLog('[Scanner] camera start failed: ${error.errorCode}');
            if (error.errorCode ==
                    MobileScannerErrorCode.controllerAlreadyInitialized &&
                _alreadyInitRetries < 2) {
              // Another camera route has not released the camera yet.
              _alreadyInitRetries++;
              await Future<void>.delayed(const Duration(milliseconds: 400));
              _resync = true;
              continue;
            }
            setState(() => _blocked = true);
          } else {
            _alreadyInitRetries = 0;
          }
        } else if (!_shouldRun && running) {
          await controller.stop();
        }
      } catch (e, st) {
        printError(e, st, '[Scanner] camera sync failed');
        if (mounted) {
          setState(() {
            _blocked = true;
            _startCrashed = true;
          });
        }
      }
    } while (_resync && mounted);
  }

  void _retryCamera() {
    setState(() {
      _blocked = false;
      _startCrashed = false;
    });
    unawaited(_syncCamera());
  }

  Future<void> _openSettings() async {
    _returningFromSettings = true;
    final opened = await launchUrl(Uri.parse('app-settings:'));
    if (!opened) _returningFromSettings = false;
  }

  void _close() => closeScanner(context);

  void _onDetect(BarcodeCapture capture) {
    if (_busy || !_routeVisible || _result != null) return;
    String? code;
    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue?.trim();
      if (value != null && value.isNotEmpty) {
        code = value;
        break;
      }
    }
    if (code == null) return;

    final lastAt = _lastCameraCodeAt;
    if (code == _lastCameraCode &&
        lastAt != null &&
        DateTime.now().difference(lastAt) < ScannerCameraView.repeatCooldown) {
      return;
    }
    unawaited(HapticFeedback.mediumImpact());
    unawaited(_handle(code, fromCamera: true));
  }

  Future<void> _handleManual(String value) => _handle(value, fromCamera: false);

  Future<void> _openTypeSheet() async {
    final code = await showScanTypeCodeSheet(
      context,
      hint: widget.manualHint,
      submitLabel: widget.manualSubmitLabel,
    );
    if (code == null || !mounted) return;
    // A result card can still be up (the permission explainer keeps "Type
    // the code instead" reachable under it); a new code replaces it rather
    // than being dropped by [_handle].
    _dismissResult();
    await _handleManual(code);
  }

  Future<void> _handle(String code, {required bool fromCamera}) async {
    if (_busy || _result != null) return;
    setState(() => _busy = true);
    unawaited(_syncCamera()); // pause the camera while resolving
    ScanResultView? result;
    try {
      result = await widget.onCode(code, _mode);
    } catch (e, st) {
      printError(e, st, '[Scanner] handling scanned code failed');
    } finally {
      if (fromCamera && result == null) {
        // Measured from when the user is back on the scanner.
        _rememberCameraCode(code);
      }
      if (mounted) {
        setState(() {
          _busy = false;
          _result = result;
          _resultCode = code;
          _resultFromCamera = fromCamera;
        });
        unawaited(_syncCamera());
      }
    }
  }

  void _rememberCameraCode(String code) {
    _lastCameraCode = code;
    _lastCameraCodeAt = DateTime.now();
  }

  Future<void> _runAction(ScanResultAction action) async {
    if (_acting) return;
    _acting = true;
    try {
      await action.run?.call();
    } catch (e, st) {
      printError(e, st, '[Scanner] result action failed');
    } finally {
      _acting = false;
      if (mounted) _dismissResult();
    }
  }

  void _dismissResult() {
    if (_result == null) return;
    final code = _resultCode;
    if (_resultFromCamera && code != null) _rememberCameraCode(code);
    setState(() => _result = null);
    unawaited(_syncCamera());
  }

  void _setMode(ScanMode mode) {
    if (mode == _mode) return;
    setState(() => _mode = mode);
    _dismissResult();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;
    final closeLabel = widget.closeSemanticLabel ?? l10n.closeScannerSemantic;

    if (controller == null) {
      return DesktopScannerFallback(
        title: widget.title,
        closeTooltip: closeLabel,
        onClose: _close,
        onLookup: _handleManual,
        hintText: widget.manualHint,
        submitLabel: widget.manualSubmitLabel,
        busy: _busy,
      );
    }

    return ValueListenableBuilder<MobileScannerState>(
      valueListenable: controller,
      builder: (context, state, _) {
        final error = state.error;
        if (_blocked && (error != null || _startCrashed)) {
          final permissionDenied =
              error?.errorCode == MobileScannerErrorCode.permissionDenied;
          final canOpenSettings = defaultTargetPlatform == TargetPlatform.iOS;
          // A result typed from here shows on the camera view once retried;
          // until then keep it visible on its own.
          final result = _result;
          return Stack(
            fit: StackFit.expand,
            children: [
              permissionDenied
                  ? CameraPermissionView(
                      onRetry: _retryCamera,
                      onType: _openTypeSheet,
                      onClose: _close,
                      closeTooltip: closeLabel,
                      onOpenSettings: canOpenSettings ? _openSettings : null,
                    )
                  : CameraPermissionView.error(
                      onRetry: _retryCamera,
                      onType: _openTypeSheet,
                      onClose: _close,
                      closeTooltip: closeLabel,
                    ),
              if (result != null)
                PositionedDirectional(
                  start: 10,
                  end: 10,
                  bottom: 26 + MediaQuery.paddingOf(context).bottom,
                  child: result.withHandler(_runAction),
                ),
              if (_busy) _BusyIndicator(l10n.scannerLookingUp),
            ],
          );
        }

        final torchOn = state.torchState == TorchState.on;
        final torchAvailable =
            state.isRunning && state.torchState != TorchState.unavailable;
        final canSwitch = state.isRunning && (state.availableCameras ?? 0) > 1;
        return Scaffold(
          backgroundColor: kScanBackdrop,
          body: Stack(
            fit: StackFit.expand,
            children: [
              // ponytail: no `scanWindow` — mobile_scanner 6.x on Android
              // filters by an unrotated bounding box and drops every barcode
              // (same fix as the food scanner). The frame is a visual guide.
              MobileScanner(
                controller: controller,
                fit: BoxFit.cover,
                onDetect: _onDetect,
              ),
              ScanOverlay(
                mode: _mode,
                onMode: _setMode,
                showModes: widget.showModes,
                hint: widget.instruction,
                torch: torchOn,
                torchAvailable: torchAvailable,
                onTorch: () => unawaited(controller.toggleTorch()),
                onClose: _close,
                closeTooltip: closeLabel,
                onType: _openTypeSheet,
                trailing: canSwitch
                    ? ScanSwitchCameraButton(
                        onPressed: () => unawaited(controller.switchCamera()),
                      )
                    : null,
                result: _result?.withHandler(_runAction),
                busy: _busy,
              ),
              if (_busy && _routeVisible) _BusyIndicator(l10n.scannerLookingUp),
            ],
          ),
        );
      },
    );
  }
}

class _BusyIndicator extends StatelessWidget {
  const _BusyIndicator(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Semantics(
        liveRegion: true,
        label: label,
        child: DecoratedBox(
          decoration: scanDarkDecoration().copyWith(
            borderRadius: BorderRadius.circular(22),
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(color: Colors.white),
                const SizedBox(height: 10),
                ExcludeSemantics(
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
