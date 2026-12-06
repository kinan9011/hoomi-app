import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/generated/manifest.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../_shared/module_definitions.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../controllers/notification_preferences_controller.dart';
import 'widgets/notification_module.dart';
import 'widgets/notification_settings_parts.dart';

/// Per-topic notification preferences with the webhook trigger matrix,
/// laid out as a settings hub: topics grouped per module, one `HToggle` row
/// per switch. Requirement: NOTIF-02. Changes save on their own (debounced)
/// and roll back with a message when the server refuses them.
class NotificationPreferencesScreen extends ConsumerWidget {
  const NotificationPreferencesScreen({super.key});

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
          showHToast(
            context,
            l10n.notificationsPrefSaveError,
            icon: Icons.error_outline_rounded,
          );
        }
      },
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: GlassTopBar(
          leading: TopBarLeading.back,
          onLeading: () => notificationBack(context, Routes.notifications_),
        ),
        children: [
          notificationColumn(BigTitle(title: l10n.notifPreferencesTitle)),
          // Autosave progress: a thin line, no Save button.
          if (state.isSubmitting)
            notificationColumn(
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            ),
          ...switch (state.preferences) {
            AsyncData() => _buildBody(context, state, controller),
            AsyncError() => [
              notificationColumn(
                ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 320),
                  child: ErrorView(
                    message: l10n.notifLoadError,
                    onRetry: controller.load,
                  ),
                ),
              ),
            ],
            _ => [
              notificationColumn(
                const SizedBox(height: 320, child: LoadingView()),
              ),
            ],
          },
        ],
      ),
    );
  }

  List<Widget> _buildBody(
    BuildContext context,
    NotificationPreferencesState state,
    NotificationPreferencesController controller,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;

    // Topics grouped per module, in the order the modules first appear.
    final groups = <HoomiModule?, List<String>>{};
    for (final topic in state.topics) {
      (groups[moduleForTopic(topic)] ??= []).add(topic);
    }

    return [
      notificationColumn(
        GlassList(
          children: [
            HRow(
              leading: const NotificationIconSquare(icon: Icons.tune_rounded),
              title: Text(l10n.notificationChannelsTitle),
              subtitle: Text(l10n.notificationsPrefChannelsHint),
              trailing: const NotificationChevron(),
              onTap: () => context.push(Routes.settingsNotificationChannels_),
            ),
          ],
        ),
      ),
      for (final MapEntry(key: module, value: topics) in groups.entries) ...[
        notificationColumn(
          SecTitle(title: module?.shortLabel(l10n) ?? l10n.notifPrefOtherGroup),
        ),
        notificationColumn(
          GlassList(
            children: [
              for (final topic in topics)
                ..._topicRows(
                  context,
                  state,
                  controller,
                  topic,
                  module?.glyph ?? Icons.notifications_rounded,
                ),
            ],
          ),
        ),
      ],
      if (state.notifiers.isNotEmpty) ...[
        notificationColumn(
          SecTitle(title: l10n.notificationsPrefTriggersTitle),
        ),
        notificationColumn(
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(4, 0, 4, 12),
            child: Text(
              l10n.notificationsPrefTriggersHint,
              style: hText(context, 14, color: g.inkSoft),
            ),
          ),
        ),
        for (final notifier in state.notifiers)
          notificationColumn(
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassList(
                children: [
                  HRow(
                    leading: const NotificationIconSquare(
                      icon: Icons.webhook_rounded,
                    ),
                    title: Text(notifier.name),
                  ),
                  for (final topic in state.topics)
                    _ToggleRow(
                      title: notificationTopicLabel(topic, l10n),
                      value: state.triggers[topic]?[notifier.id] ?? false,
                      onChanged: (v) =>
                          controller.setTrigger(topic, notifier.id, v),
                    ),
                ],
              ),
            ),
          ),
      ],
    ];
  }

  /// The topic switch (doubles as the row title) plus its in-app and
  /// webhook switches, which only apply while the topic is on.
  List<Widget> _topicRows(
    BuildContext context,
    NotificationPreferencesState state,
    NotificationPreferencesController controller,
    String topic,
    IconData glyph,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final pref = state.preferenceFor(topic);
    final enabled = pref.enabled;
    Widget indent(IconData icon) => SizedBox(
      width: 40,
      child: ExcludeSemantics(child: Icon(icon, size: 20, color: g.inkMuted)),
    );
    return [
      _ToggleRow(
        leading: NotificationIconSquare(icon: glyph),
        title: notificationTopicLabel(topic, l10n),
        value: enabled,
        onChanged: (v) => controller.setPreference(topic, enabled: v),
      ),
      _ToggleRow(
        leading: indent(Icons.notifications_active_outlined),
        title: l10n.notifPrefInAppLabel,
        value: enabled && pref.inAppEnabled,
        dimmed: !enabled,
        onChanged: (v) => controller.setPreference(topic, inAppEnabled: v),
      ),
      _ToggleRow(
        leading: indent(Icons.webhook_outlined),
        title: l10n.notificationsPrefExternalLabel,
        subtitle: l10n.notificationsPrefExternalHint,
        value: enabled && pref.externalEnabled,
        dimmed: !enabled,
        onChanged: (v) => controller.setPreference(topic, externalEnabled: v),
      ),
    ];
  }
}

/// `HRow` with an `HToggle` at the end; tapping anywhere on the row flips
/// it. [dimmed] (the parent switch is off) greys the row out and disables
/// it for taps and for screen readers (announced as a disabled switch).
class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    this.leading,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
    this.dimmed = false,
  });

  final Widget? leading;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final bool dimmed;

  @override
  Widget build(BuildContext context) {
    final toggle = HToggle(
      value: value,
      onChanged: onChanged,
      semanticLabel: title,
    );
    final row = HRow(
      leading: leading,
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: dimmed
          ? ExcludeSemantics(child: IgnorePointer(child: toggle))
          : toggle,
      onTap: dimmed ? null : () => onChanged(!value),
    );
    if (!dimmed) return row;
    return Semantics(
      container: true,
      enabled: false,
      toggled: value,
      label: subtitle == null ? title : '$title. $subtitle',
      excludeSemantics: true,
      child: Opacity(opacity: 0.45, child: row),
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
    'printing.usage.review' => l10n.notificationsTopicPrintingUsageReview,
    _ => topic.replaceAll(RegExp('[._]'), ' '),
  };
}
