import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'scan_top_bar.dart';

/// Shown when the camera cannot be used: permission denied
/// ([CameraPermissionView.new]) or the camera failed to start
/// ([CameraPermissionView.error]).
///
/// A glass explainer card on the app background — never a black screen —
/// with Open Settings (where the platform supports it), Try again and
/// "Type the code instead", so the user can always continue.
class CameraPermissionView extends StatelessWidget {
  const CameraPermissionView({
    super.key,
    required this.onRetry,
    required this.onType,
    required this.onClose,
    required this.closeTooltip,
    this.onOpenSettings,
  }) : _isError = false;

  const CameraPermissionView.error({
    super.key,
    required this.onRetry,
    required this.onType,
    required this.onClose,
    required this.closeTooltip,
  }) : onOpenSettings = null,
       _isError = true;

  final VoidCallback onRetry;

  /// Opens manual code entry.
  final VoidCallback onType;
  final VoidCallback onClose;
  final String closeTooltip;

  /// Opens the OS app settings. `null` hides the button (platforms where the
  /// app cannot deep-link into its own settings page).
  final VoidCallback? onOpenSettings;
  final bool _isError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final openSettings = onOpenSettings;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        bottomBar: false,
        top: ScanTopBar(onClose: onClose, closeTooltip: closeTooltip),
        children: [
          const SizedBox(height: 24),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: GlassCard(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: g.accentSoft,
                          shape: BoxShape.circle,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Icon(
                            _isError
                                ? Icons.videocam_off_rounded
                                : Icons.no_photography_rounded,
                            size: 32,
                            color: g.accentText,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Semantics(
                      header: true,
                      child: Text(
                        _isError
                            ? l10n.scannerCameraErrorTitle
                            : l10n.cameraPermissionTitle,
                        textAlign: TextAlign.center,
                        style: hText(context, 20, weight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _isError
                          ? l10n.scannerCameraErrorBody
                          : l10n.cameraPermissionBody,
                      textAlign: TextAlign.center,
                      style: hText(context, 14.5, color: g.inkSoft),
                    ),
                    const SizedBox(height: 18),
                    if (openSettings != null) ...[
                      HButton(
                        icon: Icons.settings_rounded,
                        label: l10n.cameraPermissionCta,
                        full: true,
                        onPressed: openSettings,
                      ),
                      const SizedBox(height: 10),
                    ],
                    HButton(
                      kind: openSettings == null
                          ? HButtonKind.primary
                          : HButtonKind.glass,
                      icon: Icons.refresh_rounded,
                      label: l10n.scannerRetryCamera,
                      full: true,
                      onPressed: onRetry,
                    ),
                    const SizedBox(height: 10),
                    HButton.glass(
                      icon: Icons.keyboard_rounded,
                      label: l10n.scanTypeInstead,
                      full: true,
                      onPressed: onType,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
