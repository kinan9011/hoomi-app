import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../env.dart';

/// A non-dismissable dialog shown when the installed app version is below the
/// backend's minimum required version.
///
/// - Wraps a WillPopScope to prevent back-button dismiss on Android.
/// - Shown via showDialog() with barrierDismissible: false.
/// - Renders inside a bare MaterialApp (before any routing or Riverpod setup).
class ForceUpdateDialog extends StatelessWidget {
  const ForceUpdateDialog({super.key, required this.minVersion});

  /// The minimum required version reported by the backend (e.g. '1.2.0').
  final String minVersion;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      // Prevent back-button dismiss on Android (T-75-03-02)
      onWillPop: () async => false,
      child: Scaffold(
        body: Builder(
          builder: (context) {
            // Show the dialog once the scaffold is in the tree
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) {
                showDialog<void>(
                  context: context,
                  barrierDismissible: false,
                  builder: (_) =>
                      _ForceUpdateAlertDialog(minVersion: minVersion),
                );
              }
            });
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _ForceUpdateAlertDialog extends StatelessWidget {
  const _ForceUpdateAlertDialog({required this.minVersion});

  final String minVersion;

  Future<void> _launchStore(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final platform = defaultTargetPlatform;

    final List<Widget> actions = [];

    if (platform == TargetPlatform.iOS) {
      actions.add(
        TextButton(
          onPressed: () => _launchStore(Env.appStoreUrlIos),
          child: const Text('Update on App Store'),
        ),
      );
    } else if (platform == TargetPlatform.android) {
      actions.add(
        TextButton(
          onPressed: () => _launchStore(Env.appStoreUrlAndroid),
          child: const Text('Update on Play Store'),
        ),
      );
    } else {
      // Desktop/web — show both for testability
      actions.addAll([
        TextButton(
          onPressed: () => _launchStore(Env.appStoreUrlIos),
          child: const Text('Update on App Store'),
        ),
        TextButton(
          onPressed: () => _launchStore(Env.appStoreUrlAndroid),
          child: const Text('Update on Play Store'),
        ),
      ]);
    }

    return WillPopScope(
      onWillPop: () async => false,
      child: AlertDialog(
        title: const Text('Update Required'),
        content: Text(
          'Version $minVersion or higher is required. Please update the app.',
        ),
        actions: actions,
      ),
    );
  }
}
