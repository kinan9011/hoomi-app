import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../l10n/app_localizations.dart';

class TorchButton extends StatelessWidget {
  const TorchButton({super.key, required this.controller});

  final MobileScannerController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return ValueListenableBuilder<MobileScannerState>(
      valueListenable: controller,
      builder: (context, state, child) {
        if (state.torchState == TorchState.unavailable) {
          return const SizedBox.shrink();
        }

        final torchOn = state.torchState == TorchState.on;
        return Semantics(
          button: true,
          label: torchOn
              ? l10n.torchToggleSemanticOff
              : l10n.torchToggleSemanticOn,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              color: Color(0x66000000),
              shape: BoxShape.circle,
            ),
            child: IconButton(
              onPressed: controller.toggleTorch,
              icon: Icon(
                torchOn ? Icons.flash_on : Icons.flash_off,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
}
