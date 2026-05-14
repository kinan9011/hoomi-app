import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/widgets/empty_state_view.dart';
import '../../../../l10n/app_localizations.dart';

class CameraPermissionView extends StatelessWidget {
  const CameraPermissionView({super.key, this.onRequestPermission});

  final Future<void> Function()? onRequestPermission;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: EmptyStateView(
        icon: Icons.no_photography_outlined,
        title: l10n.cameraPermissionTitle,
        subtitle: l10n.cameraPermissionBody,
        action: FilledButton(
          onPressed: () async {
            if (onRequestPermission != null) {
              await onRequestPermission!();
              return;
            }

            final uri = Uri.parse('app-settings:');
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri);
            }
          },
          child: Text(l10n.cameraPermissionCta),
        ),
      ),
    );
  }
}
