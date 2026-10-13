import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/logging/logs.dart';
import '../../../../core/routing/app_router.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'camera_permission_view.dart';
import 'desktop_scanner_fallback.dart';
import 'scan_overlay.dart';
import 'torch_button.dart';

/// Whether this platform scans with the camera. Desktop and web fall back to
/// manual entry. Uses [defaultTargetPlatform] (not `dart:io`'s `Platform`,
/// which throws on web) so tests can override it.
bool scannerCameraSupported() =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);

/// Shared full-screen scanner used by the item scanner and the printing spool
/// scanner.
///
/// Owns everything that is not screen specific:
/// * camera lifecycle — the camera runs only while the app is resumed, the
///   route is the current (visible) route and no code is being processed, so
///   it stops under pushed routes and bottom sheets and when backgrounded;
/// * camera start/stop serialisation (overlapping calls make the plugin
///   report `controllerAlreadyInitialized`);
/// * single-flight processing plus a cooldown for the same camera code, so a
///   label that stays in frame is not handled again right after returning;
/// * permission-denied / camera-error states with a top bar, retry, settings
///   shortcut and manual entry — the user is never stuck;
/// * desktop / web manual-entry fallback.
///
/// [onCode] resolves the value and navigates; it should complete when the
/// user is back on the scanner (await pushes / sheets). The camera is paused
/// for its whole duration.
class ScannerCameraView extends StatefulWidget {
  const ScannerCameraView({
    super.key,
    required this.title,
    required this.instruction,
    required this.onCode,
    this.manualHint,
    this.manualSubmitLabel,
    this.closeSemanticLabel,
    this.formats = const <BarcodeFormat>[],
    this.controllerFactory,
  });

  final String title;
  final String instruction;
  final Future<void> Function(String code) onCode;
  final String? manualHint;
  final String? manualSubmitLabel;
  final String? closeSemanticLabel;
  final List<BarcodeFormat> formats;

  /// Test seam: supplies the camera controller.
  final MobileScannerController Function()? controllerFactory;

  /// Ignore the same camera code for this long after it was handled.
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

  bool get _shouldRun => _appActive && _routeVisible && !_busy && !_blocked;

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

  void _close() {
    final navigator = Navigator.of(context);
    if (navigator.canPop()) {
      navigator.pop();
    } else {
      // Deep-linked straight into the scanner: there is nothing to pop.
      GoRouter.maybeOf(context)?.go(Routes.dashboard_);
    }
  }

  void _onDetect(BarcodeCapture capture) {
    if (_busy || !_routeVisible) return;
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

  Future<void> _handle(String code, {required bool fromCamera}) async {
    if (_busy) return;
    setState(() => _busy = true);
    unawaited(_syncCamera()); // pause the camera while resolving
    try {
      await widget.onCode(code);
    } catch (e, st) {
      printError(e, st, '[Scanner] handling scanned code failed');
    } finally {
      if (fromCamera) {
        // Measured from when the user is back on the scanner.
        _lastCameraCode = code;
        _lastCameraCodeAt = DateTime.now();
      }
      if (mounted) {
        setState(() => _busy = false);
        unawaited(_syncCamera());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final controller = _controller;

    if (controller == null) {
      return Scaffold(
        appBar: _plainAppBar(context),
        body: SafeArea(
          child: DesktopScannerFallback(
            onLookup: _handleManual,
            hintText: widget.manualHint,
            submitLabel: widget.manualSubmitLabel,
            busy: _busy,
          ),
        ),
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
          return Scaffold(
            appBar: _plainAppBar(context),
            body: SafeArea(
              child: DesktopScannerFallback(
                onLookup: _handleManual,
                hintText: widget.manualHint,
                submitLabel: widget.manualSubmitLabel,
                busy: _busy,
                header: permissionDenied
                    ? CameraPermissionView(
                        onRetry: _retryCamera,
                        onOpenSettings: canOpenSettings ? _openSettings : null,
                      )
                    : CameraPermissionView.error(onRetry: _retryCamera),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            fit: StackFit.expand,
            children: [
              ScanOverlay(controller: controller, onDetect: _onDetect),
              if (_busy && _routeVisible) _BusyIndicator(l10n.scannerLookingUp),
              _TopBar(
                title: widget.title,
                closeLabel:
                    widget.closeSemanticLabel ?? l10n.closeScannerSemantic,
                onClose: _close,
                controller: controller,
              ),
              _BottomPanel(
                instruction: widget.instruction,
                hintText: widget.manualHint ?? l10n.scannerManualEntryHint,
                submitLabel:
                    widget.manualSubmitLabel ?? l10n.scannerManualEntrySubmit,
                busy: _busy,
                onSubmit: _handleManual,
              ),
            ],
          ),
        );
      },
    );
  }

  PreferredSizeWidget _plainAppBar(BuildContext context) {
    return AppBar(
      title: Text(widget.title),
      leading: IconButton(
        icon: const BackButtonIcon(),
        tooltip:
            widget.closeSemanticLabel ??
            AppLocalizations.of(context)!.closeScannerSemantic,
        onPressed: _close,
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.closeLabel,
    required this.onClose,
    required this.controller,
  });

  final String title;
  final String closeLabel;
  final VoidCallback onClose;
  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    final textStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      color: Colors.white,
      fontWeight: FontWeight.w600,
      shadows: const [Shadow(blurRadius: 6, color: Colors.black54)],
    );
    return PositionedDirectional(
      top: 0,
      start: 0,
      end: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          child: Row(
            children: [
              ScannerOverlayButton(
                icon: const BackButtonIcon(),
                tooltip: closeLabel,
                onPressed: onClose,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textStyle,
                  ),
                ),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              SwitchCameraButton(controller: controller),
              const SizedBox(width: HoomiSpacing.xs),
              TorchButton(controller: controller),
            ],
          ),
        ),
      ),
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
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusLg),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircularProgressIndicator(color: Colors.white),
                const SizedBox(height: HoomiSpacing.sm),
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

/// Instruction + manual entry, pinned to the
/// bottom of the preview. Single column so nothing is squeezed on narrow
/// phones or with long (German) labels; the submit button is the field's
/// suffix icon.
class _BottomPanel extends StatefulWidget {
  const _BottomPanel({
    required this.instruction,
    required this.hintText,
    required this.submitLabel,
    required this.busy,
    required this.onSubmit,
  });

  final String instruction;
  final String hintText;
  final String submitLabel;
  final bool busy;
  final Future<void> Function(String value) onSubmit;

  @override
  State<_BottomPanel> createState() => _BottomPanelState();
}

class _BottomPanelState extends State<_BottomPanel> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final value = _controller.text.trim();
    if (value.isEmpty || widget.busy) return;
    FocusScope.of(context).unfocus();
    _controller.clear();
    unawaited(widget.onSubmit(value));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(HoomiSpacing.radiusLg)),
      borderSide: BorderSide(color: Colors.white38),
    );

    return PositionedDirectional(
      start: 0,
      end: 0,
      bottom: 0,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            HoomiSpacing.md,
            0,
            HoomiSpacing.md,
            HoomiSpacing.md,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    widget.instruction,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.white,
                      shadows: const [
                        Shadow(blurRadius: 6, color: Colors.black87),
                      ],
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.md),
                  Theme(
                    // Force a dark field: it always sits on the camera image.
                    data: theme.copyWith(
                      colorScheme: theme.colorScheme.copyWith(
                        brightness: Brightness.dark,
                        primary: Colors.white,
                        onSurface: Colors.white,
                        onSurfaceVariant: Colors.white70,
                      ),
                      textSelectionTheme: const TextSelectionThemeData(
                        cursorColor: Colors.white,
                      ),
                    ),
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.search,
                      autocorrect: false,
                      enableSuggestions: false,
                      style: const TextStyle(color: Colors.white),
                      onSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        hintText: widget.hintText,
                        hintStyle: const TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Colors.black54,
                        isDense: true,
                        contentPadding: const EdgeInsetsDirectional.fromSTEB(
                          HoomiSpacing.md,
                          HoomiSpacing.sm,
                          HoomiSpacing.xs,
                          HoomiSpacing.sm,
                        ),
                        border: border,
                        enabledBorder: border,
                        focusedBorder: border.copyWith(
                          borderSide: const BorderSide(
                            color: Colors.white,
                            width: 2,
                          ),
                        ),
                        suffixIcon: IconButton(
                          onPressed: widget.busy ? null : _submit,
                          tooltip: widget.submitLabel,
                          color: Colors.white,
                          icon: const Icon(Icons.search),
                        ),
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
