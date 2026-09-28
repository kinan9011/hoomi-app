import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../notifications/data/notifications_repository.dart';
import '../controllers/notification_log_controller.dart';
import '../models/settings_models.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class NotificationLogScreen extends ConsumerWidget {
  const NotificationLogScreen({
    super.key,
    // this.showAppBar = true,
  });

  // final bool showAppBar;

  static const _topics = <String?>[
    null,
    'item-created',
    'item-updated',
    'maintenance-alert',
    'warranty-alert',
    'lending-reminder',
    'label-reminder',
  ];

  static const _statuses = <String?>[null, 'sent', 'failed'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final state = ref.watch(notificationLogControllerProvider);
    final l10n = AppLocalizations.of(context)!;

    return ResponsiveScaffold(
      // appBar: showAppBar ? _buildAppBar(context) : null,
      // When optional app bar support is enabled, keep this title and its
      // top-level actions single-source.
      appBar: AppBar(
        title: Text(
          l10n.settingsMenuNotificationLog,
          style: theme.textTheme.displayLarge,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_outlined),
            tooltip: l10n.notificationLogExportCsv,
            onPressed: state.isClearing
                ? null
                : () => _exportCsv(context, ref, state),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: l10n.notificationLogRetryFailed,
            onPressed: state.isClearing
                ? null
                : () => _retryFailed(context, ref),
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: l10n.notificationLogClearHistory,
            color: colors.danger,
            onPressed: state.isClearing
                ? null
                : () => _showClearDialog(context, ref),
          ),
        ],
      ),
      body: Column(
        children: [
          _FilterBar(state: state, colors: colors, theme: theme, ref: ref),
          Expanded(
            child: _AsyncContent(
              state: state,
              colors: colors,
              theme: theme,
              ref: ref,
            ),
          ),
        ],
      ),
    );
  }

  static void _showClearDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => ConfirmDeleteSheet(
        icon: Icons.delete_sweep_outlined,
        title: l10n.notificationLogClearTitle,
        description: l10n.notificationLogClearBody,
        destructiveLabel: l10n.notificationLogClearAll,
        keepLabel: l10n.cancel,
        onConfirm: () =>
            ref.read(notificationLogControllerProvider.notifier).clearLog(),
      ),
    );
  }

  static Future<void> _exportCsv(
    BuildContext context,
    WidgetRef ref,
    NotificationLogState state,
  ) async {
    File? tempFile;
    try {
      final bytes = await ref
          .read(notificationsRepositoryProvider)
          .exportLog(topic: state.topicFilter, status: state.statusFilter);
      if (!context.mounted) return;
      final dir = await getTemporaryDirectory();
      tempFile = File('${dir.path}/notification_log.csv');
      await tempFile.writeAsBytes(bytes);
      if (!context.mounted) return;
      await Share.shareXFiles([XFile(tempFile.path)]);
    } catch (e) {
      printLog('[NotificationLogScreen] exportCsv: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.exportFailed)),
      );
    } finally {
      await tempFile?.delete().catchError((_) => File(''));
    }
  }

  static Future<void> _retryFailed(BuildContext context, WidgetRef ref) async {
    try {
      final n = await ref
          .read(notificationsRepositoryProvider)
          .retryFailedNotifications();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.notificationLogRetried(n),
          ),
        ),
      );
      await ref.read(notificationLogControllerProvider.notifier).load();
    } catch (e) {
      printLog('[NotificationLogScreen] retryFailed: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)!.notificationLogRetryError,
          ),
        ),
      );
    }
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({
    required this.state,
    required this.colors,
    required this.theme,
    required this.ref,
  });

  final NotificationLogState state;
  final HoomiColors colors;
  final ThemeData theme;
  final WidgetRef ref;

  String _topicLabel(String? topic, AppLocalizations l10n) =>
      topic ?? l10n.notificationLogAllTopics;

  String _statusLabel(String? status, AppLocalizations l10n) =>
      switch (status) {
        'sent' => l10n.notificationLogSent,
        'failed' => l10n.notificationLogFailed,
        _ => l10n.notificationLogAllStatuses,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final topicFilter = DropdownButton<String?>(
      value: state.topicFilter,
      isExpanded: true,
      underline: const SizedBox.shrink(),
      style: theme.textTheme.bodySmall,
      items: NotificationLogScreen._topics
          .map(
            (topic) => DropdownMenuItem<String?>(
              value: topic,
              child: Text(_topicLabel(topic, l10n)),
            ),
          )
          .toList(),
      onChanged: (value) => ref
          .read(notificationLogControllerProvider.notifier)
          .setTopicFilter(value),
    );
    final statusFilter = DropdownButton<String?>(
      value: state.statusFilter,
      isExpanded: true,
      underline: const SizedBox.shrink(),
      style: theme.textTheme.bodySmall,
      items: NotificationLogScreen._statuses
          .map(
            (status) => DropdownMenuItem<String?>(
              value: status,
              child: Text(_statusLabel(status, l10n)),
            ),
          )
          .toList(),
      onChanged: (value) => ref
          .read(notificationLogControllerProvider.notifier)
          .setStatusFilter(value),
    );
    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border(bottom: BorderSide(color: colors.hairline, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(1);
          if (constraints.maxWidth < 420 || textScale >= 1.5) {
            return Column(
              children: [
                topicFilter,
                const SizedBox(height: HoomiSpacing.xs),
                statusFilter,
              ],
            );
          }
          return Row(
            children: [
              Expanded(child: topicFilter),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: statusFilter),
            ],
          );
        },
      ),
    );
  }
}

class _AsyncContent extends StatelessWidget {
  const _AsyncContent({
    required this.state,
    required this.colors,
    required this.theme,
    required this.ref,
  });

  final NotificationLogState state;
  final HoomiColors colors;
  final ThemeData theme;
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return state.entries.when(
      loading: () => const LoadingView(),
      error: (e, _) => Center(
        child: AuthErrorBanner(message: l10n.notificationLogLoadError),
      ),
      data: (entries) {
        if (entries.isEmpty) {
          final hasFilter =
              state.topicFilter != null || state.statusFilter != null;
          if (hasFilter) {
            return Center(
              child: EmptyStateView(
                icon: Icons.filter_list_off,
                title: l10n.notificationLogNoMatches,
                subtitle: l10n.notificationLogNoMatchesBody,
              ),
            );
          }
          return Center(
            child: EmptyStateView(
              icon: Icons.notifications_none_outlined,
              title: l10n.notificationLogEmpty,
              subtitle: l10n.notificationLogEmptyBody,
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () =>
              ref.read(notificationLogControllerProvider.notifier).load(),
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsetsDirectional.only(bottom: 80),
            itemCount: entries.length,
            separatorBuilder: (context, index) =>
                Divider(height: 1, color: colors.hairlineSoft),
            itemBuilder: (_, i) => _NotificationLogTile(
              entry: entries[i],
              colors: colors,
              theme: theme,
            ),
          ),
        );
      },
    );
  }
}

class _NotificationLogTile extends StatelessWidget {
  const _NotificationLogTile({
    required this.entry,
    required this.colors,
    required this.theme,
  });

  final NotificationLogEntry entry;
  final HoomiColors colors;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final isSent = entry.status == 'sent';
    final statusColor = isSent ? colors.success : colors.danger;
    final sentAt = DateTime.tryParse(entry.sentAt);
    final formattedDate = sentAt != null
        ? DateFormat(
            'MMM d, HH:mm',
            Localizations.localeOf(context).toLanguageTag(),
          ).format(sentAt)
        : entry.sentAt;
    final l10n = AppLocalizations.of(context)!;
    final statusLabel = isSent
        ? l10n.notificationLogSent
        : l10n.notificationLogFailed;

    return Semantics(
      label: statusLabel,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.md,
          vertical: HoomiSpacing.sm,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 4),
              child: Icon(
                isSent ? Icons.check_circle_outline : Icons.error_outline,
                size: 18,
                color: statusColor,
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      FilterChip(
                        label: Text(
                          entry.eventTopic,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.accent,
                          ),
                        ),
                        backgroundColor: colors.accentSoft,
                        padding: const EdgeInsets.symmetric(
                          horizontal: HoomiSpacing.xs,
                          vertical: 0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            HoomiSpacing.radiusXs,
                          ),
                        ),
                        onSelected: null,
                      ),
                      const Spacer(),
                      Text(
                        formattedDate,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    entry.notifierId,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.ink,
                    ),
                  ),
                  if (entry.errorMessage != null)
                    Text(
                      l10n.notificationLogDeliveryFailed,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.danger,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
