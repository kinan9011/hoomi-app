import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../controllers/notification_preferences_controller.dart';

/// Per-topic notification preferences with the webhook trigger matrix.
/// Requirement: NOTIF-02. Changes save on their own (debounced) and roll
/// back with a message when the server refuses them.
class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

  static const _maxContentWidth = 720.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final state = ref.watch(notificationPreferencesControllerProvider);
    final controller = ref.read(
      notificationPreferencesControllerProvider.notifier,
    );

    ref.listen<NotificationPreferencesState>(
      notificationPreferencesControllerProvider,
      (prev, next) {
        if (next.saveError != null && next.saveError != prev?.saveError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.notificationsPrefSaveError)),
          );
        }
      },
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.notifPreferencesTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        bottom: state.isSubmitting
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(minHeight: 2),
              )
            : null,
      ),
      body: SafeArea(
        child: switch (state.preferences) {
          AsyncData() => _buildBody(context, state, controller),
          AsyncError() => ErrorView(
            message: l10n.notifLoadError,
            onRetry: controller.load,
          ),
          _ => const LoadingView(),
        },
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NotificationPreferencesState state,
    NotificationPreferencesController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final topics = state.topics;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxContentWidth),
        child: ListView(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          children: [
            Card(
              margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
              child: ListTile(
                leading: const Icon(Icons.tune),
                title: Text(l10n.notificationChannelsTitle),
                subtitle: Text(l10n.notificationsPrefChannelsHint),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => context.push(Routes.settingsNotificationChannels_),
              ),
            ),
            for (final topic in topics)
              _TopicCard(
                label: notificationTopicLabel(topic, l10n),
                enabled: state.preferenceFor(topic).enabled,
                externalEnabled: state.preferenceFor(topic).externalEnabled,
                inAppEnabled: state.preferenceFor(topic).inAppEnabled,
                onEnabled: (v) => controller.setPreference(topic, enabled: v),
                onExternal: (v) =>
                    controller.setPreference(topic, externalEnabled: v),
                onInApp: (v) =>
                    controller.setPreference(topic, inAppEnabled: v),
              ),
            if (state.notifiers.isNotEmpty) ...[
              const SizedBox(height: HoomiSpacing.sm),
              Semantics(
                header: true,
                child: Text(
                  l10n.notificationsPrefTriggersTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: HoomiSpacing.xs),
              Text(
                l10n.notificationsPrefTriggersHint,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkSoft,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              for (final notifier in state.notifiers)
                Card(
                  margin: const EdgeInsets.only(bottom: HoomiSpacing.sm + 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListTile(
                        leading: const Icon(Icons.webhook),
                        title: Text(
                          notifier.name,
                          style: theme.textTheme.titleSmall,
                        ),
                      ),
                      for (final topic in topics)
                        CheckboxListTile(
                          title: Text(notificationTopicLabel(topic, l10n)),
                          value: state.triggers[topic]?[notifier.id] ?? false,
                          onChanged: (v) => controller.setTrigger(
                            topic,
                            notifier.id,
                            v ?? false,
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.label,
    required this.enabled,
    required this.externalEnabled,
    required this.inAppEnabled,
    required this.onEnabled,
    required this.onExternal,
    required this.onInApp,
  });

  final String label;
  final bool enabled;
  final bool externalEnabled;
  final bool inAppEnabled;
  final ValueChanged<bool> onEnabled;
  final ValueChanged<bool> onExternal;
  final ValueChanged<bool> onInApp;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Card(
      margin: const EdgeInsets.only(bottom: HoomiSpacing.sm + 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The topic switch doubles as the card title.
          SwitchListTile.adaptive(
            title: Text(label, style: Theme.of(context).textTheme.titleSmall),
            value: enabled,
            onChanged: onEnabled,
          ),
          const Divider(height: 1),
          SwitchListTile.adaptive(
            title: Text(l10n.notifPrefInAppLabel),
            value: enabled && inAppEnabled,
            onChanged: enabled ? onInApp : null,
          ),
          SwitchListTile.adaptive(
            title: Text(l10n.notificationsPrefExternalLabel),
            subtitle: Text(l10n.notificationsPrefExternalHint),
            value: enabled && externalEnabled,
            onChanged: enabled ? onExternal : null,
          ),
        ],
      ),
    );
  }
}

/// Human label for a backend event topic. Unknown topics fall back to the
/// topic itself with separators turned into spaces.
String notificationTopicLabel(String topic, AppLocalizations l10n) {
  return switch (topic) {
    'low_stock' => l10n.notificationsTopicLowStock,
    'warranty_expiration' => l10n.notificationsTopicWarrantyExpiration,
    'maintenance_due' => l10n.notificationsTopicMaintenanceDue,
    _ => topic.replaceAll(RegExp('[._]'), ' '),
  };
}
