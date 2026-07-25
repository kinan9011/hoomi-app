import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/offline/conflict_record_store.dart';
import '../../../core/offline/diagnostics_provider.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/sync_engine.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/responsive_scaffold.dart';

/// "Sync diagnostics" screen reachable from the app-wide banner's pending
/// /error states and from Settings. Renders an operational view of the
/// local sync state — never raw payload JSON, auth data, or secrets
/// (OFFUX-03, D-08, D-09).
class SyncDiagnosticsScreen extends ConsumerStatefulWidget {
  const SyncDiagnosticsScreen({super.key});

  @override
  ConsumerState<SyncDiagnosticsScreen> createState() =>
      _SyncDiagnosticsScreenState();
}

class _SyncDiagnosticsScreenState extends ConsumerState<SyncDiagnosticsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(syncDiagnosticsControllerProvider).refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.watch(syncDiagnosticsControllerProvider);
    final state = controller.state;
    return ResponsiveScaffold(
      appBar: AppBar(
        title: const Text('Sync diagnostics'),
        actions: [
          IconButton(
            key: const ValueKey('sync_diagnostics.refresh'),
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: () => controller.refresh(),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        children: [
          _StatusCard(state: state, controller: controller),
          const SizedBox(height: HoomiSpacing.lg),
          _ChangesSection(state: state, controller: controller),
          const SizedBox(height: HoomiSpacing.lg),
          _AttachmentsSection(state: state),
          const SizedBox(height: HoomiSpacing.lg),
          _ConflictsSection(state: state, controller: controller),
          const SizedBox(height: HoomiSpacing.lg),
          _ModulesSection(state: state),
          const SizedBox(height: HoomiSpacing.xl),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.state, required this.controller});

  final SyncDiagnosticsState state;
  final SyncDiagnosticsController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final connectivity = state.isOnline ? 'Online' : 'Offline';
    final syncLabel = switch (state.engineState) {
      SyncEngineState.idle => 'Idle',
      SyncEngineState.flushing => 'Pushing changes',
      SyncEngineState.pulling => 'Pulling updates',
      SyncEngineState.error => 'Error',
    };
    final tone = _toneFor(colors, state);

    return Card(
      key: const ValueKey('sync_diagnostics.status_card'),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_iconFor(state), color: tone, size: 20),
                const SizedBox(width: HoomiSpacing.sm),
                Text(
                  connectivity,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: tone,
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.sm,
                    vertical: HoomiSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: colors.hairlineSoft,
                    borderRadius:
                        BorderRadius.circular(HoomiSpacing.radiusXs),
                  ),
                  child: Text(
                    syncLabel,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.inkSoft,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.sm),
            _LabeledRow(
              label: 'Last successful sync',
              value: state.lastSuccessfulSync == null
                  ? 'Not synced yet'
                  : 'Last synced ${_formatRelative(state.lastSuccessfulSync!)}',
            ),
            if (state.lastError != null) ...[
              const SizedBox(height: HoomiSpacing.xs),
              _LabeledRow(
                label: 'Last error',
                value: _summarizeError(state.lastError!),
                valueColor: colors.danger,
              ),
            ],
            const SizedBox(height: HoomiSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const ValueKey('sync_diagnostics.sync_now'),
                onPressed: state.isResyncRunning
                    ? null
                    : () => controller.runResync(),
                icon: state.isResyncRunning
                    ? const SizedBox.square(
                        dimension: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.sync),
                label: const Text('Sync now'),
              ),
            ),
            if (state.hasAnyFailures) ...[
              const SizedBox(height: HoomiSpacing.sm),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  key: const ValueKey('sync_diagnostics.retry_failed'),
                  onPressed: state.isResyncRunning
                      ? null
                      : () => controller.retryAll(),
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry failed'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _toneFor(HoomiColors colors, SyncDiagnosticsState state) {
    if (state.hasAnyFailures || state.engineState == SyncEngineState.error) {
      return colors.danger;
    }
    if (state.engineState == SyncEngineState.flushing ||
        state.engineState == SyncEngineState.pulling) {
      return colors.accent;
    }
    if (!state.isOnline) return colors.warning;
    return colors.accent;
  }

  IconData _iconFor(SyncDiagnosticsState state) {
    if (state.engineState == SyncEngineState.error || state.hasAnyFailures) {
      return Icons.sync_problem_outlined;
    }
    if (state.engineState == SyncEngineState.flushing ||
        state.engineState == SyncEngineState.pulling ||
        state.attachmentsActive) {
      return Icons.sync;
    }
    if (!state.isOnline) return Icons.cloud_off_outlined;
    return Icons.cloud_done_outlined;
  }

  String _summarizeError(Object error) {
    final raw = error.toString();
    if (raw.contains('SocketException') ||
        raw.contains('Connection') ||
        raw.contains('Network')) {
      return "Connection lost. We'll retry automatically.";
    }
    if (raw.contains('5') && raw.contains('Server')) {
      return 'Server rejected the change. We\'ll retry automatically.';
    }
    if (raw.contains('RetryNextCycle') || raw.contains('retry')) {
      return 'Sync will retry on the next cycle.';
    }
    return 'We couldn\'t sync just now. Tap "Sync now" to try again.';
  }
}

class _ChangesSection extends StatelessWidget {
  const _ChangesSection({required this.state, required this.controller});

  final SyncDiagnosticsState state;
  final SyncDiagnosticsController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final total = state.pendingMutations.length + state.failedMutations.length;
    final empty = total == 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(
          label: 'Changes',
          count: total,
        ),
        const SizedBox(height: HoomiSpacing.sm),
        if (empty)
          _EmptyHint(
            label: 'No changes waiting to sync.',
            color: colors.inkSoft,
          )
        else ...[
          for (final record in state.failedMutations)
            _MutationRow(
              key: ValueKey('change.failed.${record.id}'),
              record: record,
              status: _MutationStatus.failed,
              onRetry: () => controller.retryOne(record.id),
            ),
          for (final record in state.pendingMutations)
            _MutationRow(
              key: ValueKey('change.pending.${record.id}'),
              record: record,
              status: _MutationStatus.pending,
              onRetry: null,
            ),
        ],
      ],
    );
  }
}

class _AttachmentsSection extends StatelessWidget {
  const _AttachmentsSection({required this.state});

  final SyncDiagnosticsState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final total = state.pendingAttachments + state.failedAttachments;
    final empty = total == 0 && !state.attachmentsActive;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(label: 'Attachments', count: total),
        const SizedBox(height: HoomiSpacing.sm),
        if (empty)
          _EmptyHint(
            label: 'No attachments waiting to upload.',
            color: colors.inkSoft,
          )
        else ...[
          if (state.attachmentsActive)
            _AttachmentRow(
              state: state,
              status: _AttachmentStatus.active,
              onRetry: null,
            ),
          if (state.failedAttachments > 0)
            _AttachmentRow(
              state: state,
              status: _AttachmentStatus.failed,
              onRetry: null,
            ),
          if (state.pendingAttachments > 0 &&
              !state.attachmentsActive &&
              state.failedAttachments == 0)
            _AttachmentRow(
              state: state,
              status: _AttachmentStatus.queued,
              onRetry: null,
            ),
        ],
      ],
    );
  }
}

class _ConflictsSection extends StatelessWidget {
  const _ConflictsSection({required this.state, required this.controller});

  final SyncDiagnosticsState state;
  final SyncDiagnosticsController controller;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final count = state.unreviewedConflicts.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(label: 'Conflicts', count: count),
        const SizedBox(height: HoomiSpacing.sm),
        if (count == 0)
          _EmptyHint(
            label: 'No conflicts to review.',
            color: colors.inkSoft,
          )
        else
          for (final record in state.unreviewedConflicts)
            _ConflictRow(
              key: ValueKey('conflict.${record.id}'),
              record: record,
              onMarkReviewed: () =>
                  controller.markConflictReviewed(record.id),
            ),
      ],
    );
  }
}

class _ModulesSection extends StatelessWidget {
  const _ModulesSection({required this.state});

  final SyncDiagnosticsState state;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final entries = state.moduleTimestamps.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(label: 'Modules', count: entries.length),
        const SizedBox(height: HoomiSpacing.sm),
        if (entries.isEmpty)
          _EmptyHint(
            label: 'No cached data yet.',
            color: colors.inkSoft,
          )
        else
          Card(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              side: BorderSide(color: colors.hairlineSoft),
            ),
            child: Column(
              children: [
                for (var i = 0; i < entries.length; i++) ...[
                  if (i > 0) const Divider(height: 1),
                  _ModuleRow(
                    entityType: entries[i].key,
                    timestamp: entries[i].value,
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Row(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HoomiSpacing.sm,
            vertical: HoomiSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: colors.hairlineSoft,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
          ),
          child: Text(
            '$count',
            key: ValueKey('sync_diagnostics.section_count.$label'),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.inkSoft,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color),
      ),
    );
  }
}

class _LabeledRow extends StatelessWidget {
  const _LabeledRow({
    required this.label,
    required this.value,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.inkSoft,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(width: HoomiSpacing.sm),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: valueColor ?? colors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _MutationStatus { pending, failed }

class _MutationRow extends StatelessWidget {
  const _MutationRow({
    super.key,
    required this.record,
    required this.status,
    required this.onRetry,
  });

  final OutboxRecord record;
  final _MutationStatus status;
  final Future<void> Function()? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final tone = status == _MutationStatus.failed ? colors.danger : colors.accent;
    final label = _describeMutation(record);
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: ListTile(
        leading: Icon(
          status == _MutationStatus.failed
              ? Icons.error_outline
              : Icons.cloud_upload_outlined,
          color: tone,
        ),
        title: Text(
          label,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          _describeMutationSubtitle(record, status),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.inkSoft,
          ),
        ),
        trailing: status == _MutationStatus.failed
            ? IconButton(
                key: ValueKey('change.retry.${record.id}'),
                tooltip: 'Retry',
                icon: const Icon(Icons.refresh),
                onPressed: onRetry,
              )
            : null,
      ),
    );
  }
}

enum _AttachmentStatus { active, queued, failed }

class _AttachmentRow extends StatelessWidget {
  const _AttachmentRow({
    required this.state,
    required this.status,
    required this.onRetry,
  });

  final SyncDiagnosticsState state;
  final _AttachmentStatus status;
  final Future<void> Function()? onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final tone = switch (status) {
      _AttachmentStatus.active => colors.accent,
      _AttachmentStatus.queued => colors.warning,
      _AttachmentStatus.failed => colors.danger,
    };
    final progress = state.totalAttachments > 0
        ? (state.completedAttachments / state.totalAttachments).clamp(0.0, 1.0)
        : 0.0;
    final title = switch (status) {
      _AttachmentStatus.active =>
        'Uploading ${state.completedAttachments} of ${state.totalAttachments} attachments',
      _AttachmentStatus.queued =>
        '${state.pendingAttachments} attachment${state.pendingAttachments == 1 ? '' : 's'} waiting',
      _AttachmentStatus.failed =>
        '${state.failedAttachments} attachment${state.failedAttachments == 1 ? '' : 's'} failed',
    };
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(_attachmentIcon(status), color: tone),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (status == _AttachmentStatus.failed && onRetry != null)
                  IconButton(
                    tooltip: 'Retry',
                    icon: const Icon(Icons.refresh),
                    onPressed: onRetry,
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            ClipRRect(
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
              child: LinearProgressIndicator(
                value: status == _AttachmentStatus.failed ? 0 : progress,
                color: tone,
                backgroundColor: colors.hairlineSoft,
                minHeight: HoomiSpacing.xs,
              ),
            ),
          ],
        ),
      ),
    );
  }

  IconData _attachmentIcon(_AttachmentStatus status) => switch (status) {
        _AttachmentStatus.active => Icons.cloud_upload_outlined,
        _AttachmentStatus.queued => Icons.schedule_outlined,
        _AttachmentStatus.failed => Icons.error_outline,
      };
}

class _ConflictRow extends StatelessWidget {
  const _ConflictRow({
    super.key,
    required this.record,
    required this.onMarkReviewed,
  });

  final ConflictRecordData record;
  final Future<void> Function() onMarkReviewed;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final entityLabel = _describeEntity(record);
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      child: ListTile(
        leading: const Icon(Icons.compare_arrows_outlined, color: Colors.amber),
        title: Text(
          entityLabel,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          _describeConflict(record),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.inkSoft,
          ),
        ),
        trailing: IconButton(
          tooltip: 'Mark reviewed',
          icon: const Icon(Icons.check_circle_outline),
          onPressed: onMarkReviewed,
        ),
      ),
    );
  }
}

class _ModuleRow extends StatelessWidget {
  const _ModuleRow({required this.entityType, required this.timestamp});

  final String entityType;
  final DateTime timestamp;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return ListTile(
      leading: Icon(
        Icons.storage_outlined,
        color: colors.inkSoft,
      ),
      title: Text(
        _describeEntityType(entityType),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Text(
        _formatRelative(timestamp),
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: colors.inkSoft,
        ),
      ),
    );
  }
}

String _describeMutation(OutboxRecord record) {
  final entityLabel = _describeEntityType(record.entityType);
  final opLabel = switch (record.operation) {
    OutboxOperation.create => 'Create',
    OutboxOperation.update => 'Update',
    OutboxOperation.delete => 'Delete',
  };
  return '$opLabel $entityLabel';
}

String _describeMutationSubtitle(OutboxRecord record, _MutationStatus status) {
  final age = _formatRelative(record.createdAt);
  final attempts = record.attempts;
  final base = switch (status) {
    _MutationStatus.pending => 'Queued $age',
    _MutationStatus.failed => 'Failed after $attempts attempt${attempts == 1 ? '' : 's'}',
  };
  return base;
}

String _describeEntity(ConflictRecordData record) {
  final entityLabel = _describeEntityType(record.entityType);
  final kind = _describeConflictKind(record.kind);
  return '$entityLabel conflict resolved ($kind)';
}

String _describeConflict(ConflictRecordData record) {
  return 'Resolved ${_formatRelative(record.resolvedAt)} · ${record.winner} won';
}

String _describeEntityType(String entityType) => switch (entityType) {
      'item' => 'Item',
      'spool_use' => 'Spool use',
      'spool_measure' => 'Spool weight',
      'meter_reading' => 'Meter reading',
      'maintenance_entry' => 'Maintenance',
      'recipe' => 'Recipe',
      'template' => 'Template',
      _ => entityType,
    };

String _describeConflictKind(ConflictKind kind) => switch (kind) {
      ConflictKind.lwwServerNewer => 'server newer',
      ConflictKind.lwwLocalNewer => 'local newer',
      ConflictKind.serverDeletedLocalEdited => 'server removed',
      ConflictKind.localDeletedServerEdited => 'local removed',
      ConflictKind.additiveMerge => 'merged',
    };

String _formatRelative(DateTime timestamp) {
  final now = DateTime.now();
  final diff = now.difference(timestamp);
  if (diff.isNegative) return DateFormat.yMMMd().add_jm().format(timestamp);
  if (diff.inMinutes < 1) return 'just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  if (diff.inDays < 7) return '${diff.inDays}d ago';
  return DateFormat.yMMMd().add_jm().format(timestamp);
}