import 'dart:ui';

import 'package:mobile_scanner/mobile_scanner.dart';

/// Camera controller double: records start/stop calls and never touches the
/// platform channel.
class FakeScannerController extends MobileScannerController {
  FakeScannerController({this.denyPermission = false})
    : super(autoStart: false);

  /// When true, every [start] ends in the plugin's permission-denied state.
  bool denyPermission;
  int starts = 0;
  int stops = 0;

  static const _running = MobileScannerState(
    availableCameras: 1,
    cameraDirection: CameraFacing.back,
    // isInitialized stays false so MobileScanner renders its placeholder
    // instead of a platform texture.
    isInitialized: false,
    isRunning: true,
    size: Size.zero,
    torchState: TorchState.unavailable,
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

  // The real dispose talks to the platform channel; the scanner disposes its
  // controller, so this double just stays inert.
  @override
  // ignore: must_call_super
  Future<void> dispose() async {}
}
