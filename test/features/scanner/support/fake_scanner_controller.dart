import 'dart:ui';

import 'package:mobile_scanner/mobile_scanner.dart';

/// Camera controller double: records start/stop calls and never touches the
/// platform channel.
class FakeScannerController extends MobileScannerController {
  FakeScannerController({
    this.denyPermission = false,
    this.torch = TorchState.unavailable,
    this.cameras = 1,
  }) : super(autoStart: false);

  /// When true, every [start] ends in the plugin's permission-denied state.
  bool denyPermission;

  /// Torch state reported once running (`unavailable` hides the Light
  /// button).
  TorchState torch;

  /// Number of cameras reported once running (2+ shows "Switch camera").
  int cameras;

  int starts = 0;
  int stops = 0;
  int torchToggles = 0;
  int cameraSwitches = 0;

  MobileScannerState get _running => MobileScannerState(
    availableCameras: cameras,
    cameraDirection: CameraFacing.back,
    // isInitialized stays false so MobileScanner renders its placeholder
    // instead of a platform texture.
    isInitialized: false,
    isRunning: true,
    size: Size.zero,
    torchState: torch,
    zoomScale: 1,
  );

  static const _denied = MobileScannerState(
    availableCameras: null,
    cameraDirection: CameraFacing.back,
    isInitialized: true,
    isRunning: false,
    size: Size.zero,
    torchState: TorchState.unavailable,
    zoomScale: 1,
    error: MobileScannerException(
      errorCode: MobileScannerErrorCode.permissionDenied,
    ),
  );

  @override
  Future<void> start({CameraFacing? cameraDirection}) async {
    starts++;
    value = denyPermission ? _denied : _running;
  }

  @override
  Future<void> stop() async {
    if (!value.isRunning) return;
    stops++;
    value = value.copyWith(isRunning: false);
  }

  @override
  Future<void> toggleTorch() async {
    torchToggles++;
    torch = torch == TorchState.on ? TorchState.off : TorchState.on;
    value = value.copyWith(torchState: torch);
  }

  @override
  Future<void> switchCamera() async {
    cameraSwitches++;
  }

  // The real dispose talks to the platform channel; the scanner disposes its
  // controller, so this double just stays inert.
  @override
  // ignore: must_call_super
  Future<void> dispose() async {}
}
