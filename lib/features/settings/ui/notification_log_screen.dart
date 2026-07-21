import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../auth/ui/auth_error_banner.dart';
import '../../notifications/data/notifications_repository.dart';
import '../controllers/notification_log_controller.dart';
import '../models/settings_models.dart';
import '../../../core/widgets/responsive_scaffold.dart';

class NotificationLogScreen extends ConsumerWidget {
  const NotificationLogScreen({super.key});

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

    return ResponsiveScaffold(
      appBar: AppBar(
        title: Text('Notification Log', style: theme.textTheme.displayLarge),
        actions: [
          IconButton(
            icon: const Icon(Icons.download_outlined),
            tooltip: 'Export CSV',
            onPressed: state.isClearing
                ? null
                : () => _exportCsv(context, ref, state),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Retry failed',
            onPressed: state.isClearing
                ? null
                : () => _retryFailed(context, ref),
          ),
          IconButton(
            icon: const Icon(Icons.delete_sweep_outlined),
            tooltip: 'Clear history',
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
    final colors = Theme.of(context).extension<HoomiColors>()!;
    showDialog<void>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: const Text('Clear notification history'),
          content: const Text(
            'This will permanently delete all log entries. This cannot be undone.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            Consumer(
              builder: (ctx2, innerRef, child) {
                final isClearing = innerRef
                    .watch(notificationLogControllerProvider)
                    .isClearing;
                return FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: colors.danger),
                  onPressed: isClearing
                      ? null
                      : () async {
                          await innerRef
                              .read(notificationLogControllerProvider.notifier)
                              .clearLog();
                          if (ctx.mounted) Navigator.pop(ctx);
                        },
                  child: isClearing
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Clear all'),
                );
              },
            ),
          ],
        );
      },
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Export failed.')));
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Retried $n notifications.')));
      await ref.read(notificationLogControllerProvider.notifier).load();
    } catch (e) {
      printLog('[NotificationLogScreen] retryFailed: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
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

  String _topicLabel(String? topic) => topic ?? 'All topics';

  String _statusLabel(String? status) => switch (status) {
    'sent' => 'Sent',
    'failed' => 'Failed',
    _ => 'All',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border(bottom: BorderSide(color: colors.hairline, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        children: [
          Expanded(
            child: DropdownButton<String?>(
              value: state.topicFilter,
              isExpanded: true,
              underline: const SizedBox.shrink(),
              style: theme.textTheme.bodySmall,
              items: NotificationLogScreen._topics
                  .map(
                    (t) => DropdownMenuItem<String?>(
                      value: t,
                      child: Text(_topicLabel(t)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => ref
                  .read(notificationLogControllerProvider.notifier)
                  .setTopicFilter(v),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            child: DropdownButton<String?>(
              value: state.statusFilter,
              isExpanded: true,
              underline: const SizedBox.shrink(),
              style: theme.textTheme.bodySmall,
              items: NotificationLogScreen._statuses
                  .map(
                    (s) => DropdownMenuItem<String?>(
                      value: s,
                      child: Text(_statusLabel(s)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => ref
                  .read(notificationLogControllerProvider.notifier)
                  .setStatusFilter(v),
            ),
          ),
        ],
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
    return state.entries.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: AuthErrorBanner(message: e.toString())),
      data: (entries) {
        if (entries.isEmpty) {
          final hasFilter =
              state.topicFilter != null || state.statusFilter != null;
          if (hasFilter) {
            return const Center(
              child: EmptyStateView(
                icon: Icons.filter_list_off,
                title: 'No matching entries',
                subtitle: 'Try a different topic or status filter',
              ),
            );
          }
          return const Center(
            child: EmptyStateView(
              icon: Icons.notifications_none_outlined,
              title: 'No notification history',
              subtitle: 'Notifications sent to your notifiers will appear here',
            ),
          );
        }
        return RefreshIndicator(
          onRefresh: () =>
              ref.read(notificationLogControllerProvider.notifier).load(),
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.only(bottom: 80),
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
        ? DateFormat('MMM d, HH:mm').format(sentAt)
        : entry.sentAt;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.md,
        vertical: HoomiSpacing.sm,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: statusColor,
                shape: BoxShape.circle,
              ),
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
                    entry.errorMessage!,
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
    );
  }
}
