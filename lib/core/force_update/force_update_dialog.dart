import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../l10n/app_localizations.dart';
import '../env.dart';

/// Non-dismissable blocking page shown when the installed app version is
/// below the backend's minimum required version.
///
/// Renders inside a bare MaterialApp (before any routing or Riverpod setup),
/// which must supply [AppLocalizations.localizationsDelegates].
class ForceUpdateDialog extends StatelessWidget {
  const ForceUpdateDialog({super.key, required this.minVersion});

  /// The minimum required version reported by the backend (e.g. '1.2.0').
  final String minVersion;

  Future<void> _launchStore(String url) async {
    // ponytail: no canLaunchUrl pre-check — it returns false on Android 11+
    // without a <queries> entry, which silently disabled the button.
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final platform = defaultTargetPlatform;
    final showIos = platform != TargetPlatform.android;
    final showAndroid = platform != TargetPlatform.iOS;

    // The dialog is drawn in place (not via showDialog), so rebuilds such as
    // rotation can't stack copies; PopScope blocks back-dismiss (T-75-03-02).
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: AlertDialog(
              title: Text(l10n.forceUpdateTitle),
              content: Text(l10n.forceUpdateBody(minVersion)),
              actions: [
                if (showIos)
                  TextButton(
                    onPressed: () => _launchStore(Env.appStoreUrlIos),
                    child: Text(l10n.forceUpdateAppStore),
                  ),
                if (showAndroid)
                  TextButton(
                    onPressed: () => _launchStore(Env.appStoreUrlAndroid),
                    child: Text(l10n.forceUpdatePlayStore),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
