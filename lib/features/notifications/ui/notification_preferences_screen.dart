import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../settings/models/settings_models.dart';
import '../controllers/notification_preferences_controller.dart';
import '../models/notification_models.dart';

/// Per-topic notification preferences screen with notifier trigger matrix.
/// Requirement: NOTIF-02.
class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  /// Canonical topic labels (D-19).
  static const Map<String, String> _topicLabels = {
    'low_stock': 'Low Stock Alert',
    'warranty_expiration': 'Warranty Expiration Warning',
    'maintenance_due': 'Maintenance Due Reminder',
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(notificationPreferencesControllerProvider);
    final controller = ref.read(
      notificationPreferencesControllerProvider.notifier,
    );

    // Show a snackbar whenever a save error is stored in state.
    ref.listen<NotificationPreferencesState>(
      notificationPreferencesControllerProvider,
      (prev, next) {
        if (next.saveError != null && next.saveError != prev?.saveError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(next.saveError!)));
        }
      },
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.notifPreferencesTitle)),
      body: SafeArea(
        child: state.preferences.when(
          loading: () => const LoadingView(),
          error: (e, _) => ErrorView(message: l10n.notifLoadError),
          data: (prefs) => _buildBody(
            context,
            prefs,
            state.notifiers,
            state.triggers,
            state.isSubmitting,
            controller,
          ),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    List<NotificationPreference> prefs,
    List<GroupNotifier> notifiers,
    Map<String, Map<String, bool>> triggers,
    bool isSubmitting,
    NotificationPreferencesController controller,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Topic preference cards ──────────────────────────────────────
          for (final entry in _topicLabels.entries)
            _buildTopicCard(context, entry.key, entry.value, prefs, controller),

          const SizedBox(height: 16),

          // ── Notifier trigger section (conditional) ──────────────────────
          if (notifiers.isNotEmpty) ...[
            Text(
              'Notifier Triggers',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final notifier in notifiers)
              for (final topicEntry in _topicLabels.entries)
                CheckboxListTile(
                  title: Text('${notifier.name} — ${topicEntry.value}'),
                  value: triggers[topicEntry.key]?[notifier.id] ?? false,
                  onChanged: (v) => controller.setTrigger(
                    topicEntry.key,
                    notifier.id,
                    v ?? false,
                  ),
                ),
            const SizedBox(height: 16),
          ],

          // ── Save button ─────────────────────────────────────────────────
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: isSubmitting ? null : controller.save,
              child: isSubmitting
                  ? SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colorScheme.onPrimary,
                      ),
                    )
                  : const Text('Save'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicCard(
    BuildContext context,
    String topic,
    String label,
    List<NotificationPreference> prefs,
    NotificationPreferencesController controller,
  ) {
    final pref = prefs.firstWhere(
      (p) => p.eventTopic == topic,
      orElse: () => NotificationPreference(eventTopic: topic),
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            title: Text(label, style: Theme.of(context).textTheme.titleSmall),
          ),
          SwitchListTile.adaptive(
            title: const Text('Enabled'),
            value: pref.enabled,
            onChanged: (v) => controller.setPreference(topic, enabled: v),
          ),
          SwitchListTile.adaptive(
            title: const Text('External Notifications'),
            value: pref.externalEnabled,
            onChanged: (v) =>
                controller.setPreference(topic, externalEnabled: v),
          ),
          SwitchListTile.adaptive(
            title: const Text('In-App Notifications'),
            value: pref.inAppEnabled,
            onChanged: (v) => controller.setPreference(topic, inAppEnabled: v),
          ),
        ],
      ),
    );
  }
}
