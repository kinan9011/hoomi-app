import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../notifications/data/notifications_repository.dart';
import '../controllers/notification_log_controller.dart';
import '../models/settings_models.dart';
import 'widgets/settings_error_text.dart';

enum _LogAction { export, retry, clear }

/// Delivery history of the collection's webhook notifiers.
class NotificationLogScreen extends ConsumerWidget {
  const NotificationLogScreen({super.key});

  static const _statuses = <String?>[null, 'sent', 'failed'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final state = ref.watch(notificationLogControllerProvider);
    final l10n = AppLocalizations.of(context)!;
    final canManage =
        ref.watch(authControllerProvider).user?.can('notifications:manage') ??
        false;

    return ResponsiveScaffold(
      appBar: AppBar(
        title: Text(l10n.settingsMenuNotificationLog),
        actions: [
          PopupMenuButton<_LogAction>(
            enabled: !state.isClearing,
            onSelected: (action) => switch (action) {
              _LogAction.export => _exportCsv(context, ref, state),
              _LogAction.retry => _retryFailed(context, ref),
              _LogAction.clear => _showClearDialog(context, ref),
            },
            itemBuilder: (_) => [
              PopupMenuItem(
                value: _LogAction.export,
                child: ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: Text(l10n.notificationLogExportCsv),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              if (canManage) ...[
                PopupMenuItem(
                  value: _LogAction.retry,
                  child: ListTile(
                    leading: const Icon(Icons.refresh),
                    title: Text(l10n.notificationLogRetryFailed),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                PopupMenuItem(
                  value: _LogAction.clear,
                  child: ListTile(
                    leading: Icon(
                      Icons.delete_sweep_outlined,
                      color: colors.danger,
                    ),
                    title: Text(
                      l10n.notificationLogClearHistory,
                      style: TextStyle(color: colors.danger),
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          _FilterBar(state: state),
          if (state.isClearing) const LinearProgressIndicator(),
          Expanded(child: _AsyncContent(state: state)),
        ],
      ),
    );
  }

  static void _showClearDialog(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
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
        onConfirm: () async {
          final ok = await ref
              .read(notificationLogControllerProvider.notifier)
              .clearLog();
          if (ok) return;
          messenger.showSnackBar(
            SnackBar(
              content: Text(
                settingsErrorText(
                  l10n,
                  ref.read(notificationLogControllerProvider).actionError,
                ),
              ),
            ),
          );
        },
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
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final controller = ref.read(notificationLogControllerProvider.notifier);
    final result = await controller.retryFailed();
    final String message;
    if (result == null) {
      message = settingsErrorText(
        l10n,
        ref.read(notificationLogControllerProvider).actionError,
        fallback: l10n.notificationLogRetryError,
      );
    } else if (result.retried == 0) {
      message = l10n.notificationLogRetried(0);
    } else {
      message = l10n.settingsLogRetryResult(result.succeeded, result.retried);
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.state});

  final NotificationLogState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final notifier = ref.read(notificationLogControllerProvider.notifier);
    final topics = <String?>[
      null,
      ...state.topics,
      if (state.topicFilter != null &&
          !state.topics.contains(state.topicFilter))
        state.topicFilter,
    ];

    final topicFilter = DropdownButtonFormField<String?>(
      initialValue: state.topicFilter,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: l10n.notificationLogTopicLabel,
        isDense: true,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final topic in topics)
          DropdownMenuItem<String?>(
            value: topic,
            child: Text(
              topic ?? l10n.notificationLogAllTopics,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      ],
      onChanged: notifier.setTopicFilter,
    );
    final statusFilter = DropdownButtonFormField<String?>(
      initialValue: state.statusFilter,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: l10n.notificationLogStatusLabel,
        isDense: true,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final status in NotificationLogScreen._statuses)
          DropdownMenuItem<String?>(
            value: status,
            child: Text(switch (status) {
              'sent' => l10n.notificationLogSent,
              'failed' => l10n.notificationLogFailed,
              _ => l10n.notificationLogAllStatuses,
            }, overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: notifier.setStatusFilter,
    );
    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        border: Border(bottom: BorderSide(color: colors.hairline, width: 1)),
      ),
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final textScale = MediaQuery.textScalerOf(context).scale(1);
          if (constraints.maxWidth < 420 || textScale >= 1.5) {
            return Column(
              children: [
                topicFilter,
                const SizedBox(height: HoomiSpacing.sm),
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

class _AsyncContent extends ConsumerWidget {
  const _AsyncContent({required this.state});

  final NotificationLogState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final notifier = ref.read(notificationLogControllerProvider.notifier);
    return RefreshIndicator(
      onRefresh: notifier.load,
      child: state.entries.when(
        loading: () => const LoadingView(),
        error: (e, _) => ErrorView(
          message: settingsErrorText(
            l10n,
            e,
            fallback: l10n.notificationLogLoadError,
          ),
          onRetry: notifier.load,
        ),
        data: (entries) {
          if (entries.isEmpty) {
            final hasFilter =
                state.topicFilter != null || state.statusFilter != null;
            return EmptyStateView(
              icon: hasFilter
                  ? Icons.filter_list_off
                  : Icons.notifications_none_outlined,
              title: hasFilter
                  ? l10n.notificationLogNoMatches
                  : l10n.notificationLogEmpty,
              subtitle: hasFilter
                  ? l10n.notificationLogNoMatchesBody
                  : l10n.notificationLogEmptyBody,
            );
          }
          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsetsDirectional.only(bottom: HoomiSpacing.xl),
            itemCount: entries.length + (state.hasMore ? 1 : 0),
            separatorBuilder: (context, index) =>
                Divider(height: 1, color: colors.hairlineSoft),
            itemBuilder: (_, i) => i == entries.length
                ? Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Center(
                      child: state.isLoadingMore
                          ? const CircularProgressIndicator()
                          : TextButton(
                              onPressed: notifier.loadMore,
                              child: Text(l10n.settingsLogLoadMore),
                            ),
                    ),
                  )
                : _NotificationLogTile(
                    entry: entries[i],
                    // Without the notifier list (no access, or it failed) a
                    // missing name doesn't mean the notifier was deleted.
                    notifierName:
                        state.notifierNames[entries[i].notifierId] ??
                        (state.notifierNames.isEmpty
                            ? l10n.notificationLogNotifier
                            : l10n.notificationLogUnknownNotifier),
                  ),
          );
        },
      ),
    );
  }
}

class _NotificationLogTile extends StatelessWidget {
  const _NotificationLogTile({required this.entry, required this.notifierName});

  final NotificationLogEntry entry;
  final String notifierName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final isSent = entry.status == 'sent';
    final statusColor = isSent ? colors.success : colors.danger;
    final sentAt = DateTime.tryParse(entry.sentAt)?.toLocal();
    final formattedDate = sentAt != null
        ? DateFormat.MMMd(l10n.localeName).add_Hm().format(sentAt)
        : entry.sentAt;
    final statusLabel = isSent
        ? l10n.notificationLogSent
        : l10n.notificationLogFailed;

    return MergeSemantics(
      child: ListTile(
        leading: Tooltip(
          message: statusLabel,
          child: Icon(
            isSent ? Icons.check_circle_outline : Icons.error_outline,
            color: statusColor,
            semanticLabel: statusLabel,
          ),
        ),
        title: Text(
          entry.eventTopic,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$notifierName · $formattedDate',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.inkMuted,
              ),
            ),
            if (!isSent)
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
    );
  }
}
