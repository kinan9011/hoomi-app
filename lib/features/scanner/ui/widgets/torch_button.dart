import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../l10n/app_localizations.dart';

/// Round, high-contrast icon button for controls drawn over the camera
/// preview. The preview is always dark, so white-on-scrim works in both the
/// light and dark app themes. Keeps the 48dp minimum tap target.
class ScannerOverlayButton extends StatelessWidget {
  const ScannerOverlayButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final Widget icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed,
      tooltip: tooltip,
      icon: icon,
      iconSize: 24,
      constraints: const BoxConstraints.tightFor(width: 48, height: 48),
      style: IconButton.styleFrom(
        backgroundColor: Colors.black54,
        foregroundColor: Colors.white,
        disabledForegroundColor: Colors.white38,
      ),
    );
  }
}

class TorchButton extends StatelessWidget {
  const TorchButton({super.key, required this.controller});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ValueListenableBuilder<MobileScannerState>(
      valueListenable: controller,
      builder: (context, state, child) {
        if (!state.isRunning || state.torchState == TorchState.unavailable) {
          return const SizedBox.shrink();
        }

        final torchOn = state.torchState == TorchState.on;
        return Semantics(
          toggled: torchOn,
          child: ScannerOverlayButton(
            onPressed: controller.toggleTorch,
            tooltip: torchOn
                ? l10n.torchToggleSemanticOff
                : l10n.torchToggleSemanticOn,
            icon: Icon(torchOn ? Icons.flash_on : Icons.flash_off),
          ),
        );
      },
    );
  }
}

/// Front/back camera toggle; hidden when the device has a single camera.
class SwitchCameraButton extends StatelessWidget {
  const SwitchCameraButton({super.key, required this.controller});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ValueListenableBuilder<MobileScannerState>(
      valueListenable: controller,
      builder: (context, state, child) {
        final cameras = state.availableCameras;
        if (!state.isRunning || cameras == null || cameras < 2) {
          return const SizedBox.shrink();
        }
        return ScannerOverlayButton(
          onPressed: controller.switchCamera,
          tooltip: l10n.scannerSwitchCamera,
          icon: const Icon(Icons.cameraswitch_outlined),
        );
      },
    );
  }
}
