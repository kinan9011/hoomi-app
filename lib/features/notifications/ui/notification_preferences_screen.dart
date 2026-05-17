import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../l10n/app_localizations.dart';
import '../controllers/notification_preferences_controller.dart';

/// Preferences screen with SwitchListTile rows for email, push, and in-app
/// notification channels.
class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(notificationPreferencesControllerProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.notifPreferencesTitle)),
      body: state.preferences.when(
        loading: () =>
            const Center(child: CircularProgressIndicator.adaptive()),
        error: (e, _) => Center(child: Text(l10n.notifLoadError)),
        data: (prefs) => ListView(
          children: [
            SwitchListTile.adaptive(
              title: Text(l10n.notifPrefEmailLabel),
              value: prefs.emailEnabled,
              onChanged: (v) => ref
                  .read(notificationPreferencesControllerProvider.notifier)
                  .updatePreferences(prefs.copyWith(emailEnabled: v)),
            ),
            SwitchListTile.adaptive(
              title: Text(l10n.notifPrefPushLabel),
              value: prefs.pushEnabled,
              onChanged: (v) => ref
                  .read(notificationPreferencesControllerProvider.notifier)
                  .updatePreferences(prefs.copyWith(pushEnabled: v)),
            ),
            SwitchListTile.adaptive(
              title: Text(l10n.notifPrefInAppLabel),
              value: prefs.inAppEnabled,
              onChanged: (v) => ref
                  .read(notificationPreferencesControllerProvider.notifier)
                  .updatePreferences(prefs.copyWith(inAppEnabled: v)),
            ),
          ],
        ),
      ),
    );
  }
}
