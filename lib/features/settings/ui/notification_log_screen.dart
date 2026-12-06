import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/logging/logs.dart';
import '../../../core/permissions/auth_user_permissions.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/confirm_delete_sheet.dart';
import '../../../core/widgets/empty_state_view.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../core/widgets/loading_view.dart';
import '../../../l10n/app_localizations.dart';
import '../../auth/auth_controller.dart';
import '../../auth/ui/auth_fields.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../shell/widgets/glass_top_bar.dart';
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
    final g = context.glass;
    final state = ref.watch(notificationLogControllerProvider);
    final notifier = ref.read(notificationLogControllerProvider.notifier);
    final l10n = AppLocalizations.of(context)!;
    final canManage =
        ref.watch(authControllerProvider).user?.can('notifications:manage') ??
        false;

    final menu = PopupMenuButton<_LogAction>(
      tooltip: l10n.commonMore,
      icon: Icon(Icons.more_horiz_rounded, color: g.ink),
      enabled: !state.isClearing,
      onSelected: (action) => switch (action) {
        _LogAction.export => _exportCsv(context, ref, state),
        _LogAction.retry => _retryFailed(context, ref),
        _LogAction.clear => _confirmClear(context, ref),
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          value: _LogAction.export,
          child: Row(
            children: [
              const Icon(Icons.download_outlined, size: 20),
              const SizedBox(width: 12),
              Flexible(child: Text(l10n.notificationLogExportCsv)),
            ],
          ),
        ),
        if (canManage) ...[
          PopupMenuItem(
            value: _LogAction.retry,
            child: Row(
              children: [
                const Icon(Icons.refresh_rounded, size: 20),
                const SizedBox(width: 12),
                Flexible(child: Text(l10n.notificationLogRetryFailed)),
              ],
            ),
          ),
          PopupMenuItem(
            value: _LogAction.clear,
            child: Row(
              children: [
                Icon(Icons.delete_sweep_outlined, size: 20, color: g.danger.fg),
                const SizedBox(width: 12),
                Flexible(
                  child: Text(
                    l10n.notificationLogClearHistory,
                    style: TextStyle(color: g.danger.fg),
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(context, actions: [menu]),
        onRefresh: notifier.load,
        children: [
          BigTitle(title: l10n.settingsMenuNotificationLog),
          _FilterBar(state: state),
          if (state.isClearing)
            const Padding(
              padding: EdgeInsets.only(top: 14),
              child: LinearProgressIndicator(),
            ),
          const SizedBox(height: 14),
          ..._content(context, ref, state),
        ],
      ),
    );
  }

  static Future<void> _confirmClear(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDeleteSheet.show(
      context,
      icon: Icons.delete_sweep_outlined,
      title: l10n.notificationLogClearTitle,
      description: l10n.notificationLogClearBody,
      destructiveLabel: l10n.notificationLogClearAll,
      keepLabel: l10n.cancel,
    );
    if (!confirmed || !context.mounted) return;
    final ok = await ref
        .read(notificationLogControllerProvider.notifier)
        .clearLog();
    if (ok || !context.mounted) return;
    showHToast(
      context,
      settingsErrorText(
        l10n,
        ref.read(notificationLogControllerProvider).actionError,
      ),
      icon: Icons.error_rounded,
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
      await SharePlus.instance.share(
        ShareParams(files: [XFile(tempFile.path)]),
      );
    } catch (e) {
      printLog('[NotificationLogScreen] exportCsv: $e');
      if (!context.mounted) return;
      showHToast(
        context,
        AppLocalizations.of(context)!.exportFailed,
        icon: Icons.error_rounded,
      );
    } finally {
      await tempFile?.delete().catchError((_) => File(''));
    }
  }

  static Future<void> _retryFailed(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context)!;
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
    if (!context.mounted) return;
    showHToast(
      context,
      message,
      icon: result == null ? Icons.error_rounded : Icons.check_circle_rounded,
    );
  }

  List<Widget> _content(
    BuildContext context,
    WidgetRef ref,
    NotificationLogState state,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(notificationLogControllerProvider.notifier);
    return state.entries.when(
      loading: () => [const SizedBox(height: 320, child: LoadingView())],
      error: (e, _) => [
        ErrorView(
          message: settingsErrorText(
            l10n,
            e,
            fallback: l10n.notificationLogLoadError,
          ),
          onRetry: notifier.load,
        ),
      ],
      data: (entries) {
        if (entries.isEmpty) {
          final hasFilter =
              state.topicFilter != null || state.statusFilter != null;
          return [
            EmptyStateView(
              icon: hasFilter
                  ? Icons.filter_list_off
                  : Icons.notifications_none_outlined,
              title: hasFilter
                  ? l10n.notificationLogNoMatches
                  : l10n.notificationLogEmpty,
              subtitle: hasFilter
                  ? l10n.notificationLogNoMatchesBody
                  : l10n.notificationLogEmptyBody,
            ),
          ];
        }
        return [
          GlassList(
            children: [
              for (final entry in entries)
                _NotificationLogTile(
                  entry: entry,
                  // Without the notifier list (no access, or it failed) a
                  // missing name doesn't mean the notifier was deleted.
                  notifierName:
                      state.notifierNames[entry.notifierId] ??
                      (state.notifierNames.isEmpty
                          ? l10n.notificationLogNotifier
                          : l10n.notificationLogUnknownNotifier),
                ),
            ],
          ),
          if (state.hasMore) ...[
            const SizedBox(height: 14),
            HButton.tonal(
              full: true,
              loading: state.isLoadingMore,
              label: l10n.settingsLogLoadMore,
              onPressed: state.isLoadingMore ? null : notifier.loadMore,
            ),
          ],
        ];
      },
    );
  }
}

/// Event and Status filters as labelled chip rows (scroll sideways).
class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.state});

  final NotificationLogState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(notificationLogControllerProvider.notifier);
    final topics = <String?>[
      null,
      ...state.topics,
      if (state.topicFilter != null &&
          !state.topics.contains(state.topicFilter))
        state.topicFilter,
    ];

    Widget row(String label, List<Widget> chips) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AuthFieldLabel(label),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final chip in chips)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 8),
                  child: chip,
                ),
            ],
          ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        row(l10n.notificationLogTopicLabel, [
          for (final topic in topics)
            HChip(
              label: topic ?? l10n.notificationLogAllTopics,
              selected: topic == state.topicFilter,
              onTap: () => notifier.setTopicFilter(topic),
            ),
        ]),
        const SizedBox(height: 12),
        row(l10n.notificationLogStatusLabel, [
          for (final status in NotificationLogScreen._statuses)
            HChip(
              label: switch (status) {
                'sent' => l10n.notificationLogSent,
                'failed' => l10n.notificationLogFailed,
                _ => l10n.notificationLogAllStatuses,
              },
              selected: status == state.statusFilter,
              onTap: () => notifier.setStatusFilter(status),
            ),
        ]),
      ],
    );
  }
}

class _NotificationLogTile extends StatelessWidget {
  const _NotificationLogTile({required this.entry, required this.notifierName});

  final NotificationLogEntry entry;
  final String notifierName;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final isSent = entry.status == 'sent';
    final tone = isSent ? g.ok : g.danger;
    final sentAt = DateTime.tryParse(entry.sentAt)?.toLocal();
    final formattedDate = sentAt != null
        ? DateFormat.MMMd(l10n.localeName).add_Hm().format(sentAt)
        : entry.sentAt;
    final statusLabel = isSent
        ? l10n.notificationLogSent
        : l10n.notificationLogFailed;
    // The pill drops under the text on phones and at large text.
    final stacked =
        MediaQuery.sizeOf(context).width < 360 ||
        MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final pill = HPill(
      label: statusLabel,
      tone: isSent ? HTone.ok : HTone.danger,
    );

    return MergeSemantics(
      child: HRow(
        leading: ExcludeSemantics(
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: tone.bg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isSent ? Icons.check_circle_rounded : Icons.error_rounded,
              size: 22,
              color: tone.fg,
            ),
          ),
        ),
        title: Text(entry.eventTopic),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('$notifierName · $formattedDate'),
            if (!isSent)
              Text(
                l10n.notificationLogDeliveryFailed,
                style: TextStyle(color: g.danger.fg),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
            if (stacked)
              Padding(padding: const EdgeInsets.only(top: 6), child: pill),
          ],
        ),
        trailing: stacked ? null : pill,
      ),
    );
  }
}
