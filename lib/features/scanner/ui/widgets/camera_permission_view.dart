import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/app_localizations.dart';

/// Header shown when the camera cannot be used: either permission was denied
/// ([CameraPermissionView.new]) or the camera failed to start
/// ([CameraPermissionView.error]).
///
/// The scanner places it above a manual-entry form, so the user can always
/// continue without the camera.
class CameraPermissionView extends StatelessWidget {
  const CameraPermissionView({
    super.key,
    required this.onRetry,
    this.onOpenSettings,
  }) : _isError = false;

  const CameraPermissionView.error({super.key, required this.onRetry})
    : onOpenSettings = null,
      _isError = true;

  final VoidCallback onRetry;

  /// Opens the OS app settings. `null` hides the button (platforms where the
  /// app cannot deep-link into its own settings page).
  final VoidCallback? onOpenSettings;
  final bool _isError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final openSettings = onOpenSettings;

    return EmptyStateView(
      icon: _isError
          ? Icons.videocam_off_outlined
          : Icons.no_photography_outlined,
      title: _isError
          ? l10n.scannerCameraErrorTitle
          : l10n.cameraPermissionTitle,
      subtitle: _isError
          ? l10n.scannerCameraErrorBody
          : l10n.cameraPermissionBody,
      padding: EdgeInsets.zero,
      action: Wrap(
        alignment: WrapAlignment.center,
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        children: [
          if (openSettings != null)
            FilledButton.icon(
              onPressed: openSettings,
              icon: const Icon(Icons.settings_outlined),
              label: Text(l10n.cameraPermissionCta),
            ),
          if (openSettings != null)
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.scannerRetryCamera),
            )
          else
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(l10n.scannerRetryCamera),
            ),
        ],
      ),
    );
  }
}
