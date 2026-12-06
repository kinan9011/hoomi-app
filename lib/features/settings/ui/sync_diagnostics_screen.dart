import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/offline/conflict_record_store.dart';
import '../../../core/offline/conflict_review_providers.dart';
import '../../../core/offline/diagnostics_provider.dart';
import '../../../core/offline/outbox_controller.dart';
import '../../../core/offline/outbox_operation.dart';
import '../../../core/offline/sync_engine.dart';
import '../../../core/offline/ui/conflict_resolve_sheet.dart';
import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';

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
    final l10n = AppLocalizations.of(context)!;
    final controller = ref.watch(syncDiagnosticsControllerProvider);
    final state = controller.state;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: shellTopBar(
          context,
          actions: [
            HIconButton(
              key: const ValueKey('sync_diagnostics.refresh'),
              icon: Icons.refresh_rounded,
              label: l10n.syncDiagnosticsRefresh,
              onPressed: () => controller.refresh(),
            ),
          ],
        ),
        children: [
          BigTitle(title: l10n.syncDiagnosticsTitle),
          _StatusCard(state: state, controller: controller),
          _ChangesSection(state: state, controller: controller),
          _AttachmentsSection(state: state),
          _ConflictsSection(state: state, controller: controller),
          _ModulesSection(state: state),
        ],
      ),
    );
  }
}

/// Row icon square: accent-soft by default, or a status [tone].
class _IconSquare extends StatelessWidget {
  const _IconSquare(this.icon, {this.tone});

  final IconData icon;
  final HTone? tone;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final t = tone == null ? null : g.tone(tone!);
    return ExcludeSemantics(
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: t?.bg ?? g.accentSoft,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, size: 22, color: t?.fg ?? g.accentText),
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
    final l10n = AppLocalizations.of(context)!;
    final g = context.glass;
    final connectivity = state.isOnline
        ? l10n.syncDiagnosticsOnline
        : l10n.syncDiagnosticsOffline;
    final syncLabel = switch (state.engineState) {
      SyncEngineState.idle => l10n.syncDiagnosticsIdle,
      SyncEngineState.flushing => l10n.syncDiagnosticsPushing,
      SyncEngineState.pulling => l10n.syncDiagnosticsPulling,
      SyncEngineState.error => l10n.syncDiagnosticsError,
    };
    final tone = _toneFor(state);

    return GlassCard(
      key: const ValueKey('sync_diagnostics.status_card'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _IconSquare(_iconFor(state), tone: tone),
              Text(
                connectivity,
                style: hText(
                  context,
                  20,
                  weight: FontWeight.w800,
                  color: tone == HTone.ok ? g.ink : g.tone(tone).fg,
                ),
              ),
              HPill(label: syncLabel, tone: tone),
            ],
          ),
          const SizedBox(height: 12),
          _LabeledRow(
            label: l10n.syncDiagnosticsLastSuccessful,
            value: state.lastSuccessfulSync == null
                ? l10n.syncDiagnosticsNotSyncedYet
                : l10n.syncDiagnosticsLastSynced(
                    _formatRelative(context, state.lastSuccessfulSync!),
                  ),
          ),
          if (state.lastError != null) ...[
            const SizedBox(height: 4),
            _LabeledRow(
              label: l10n.syncDiagnosticsLastError,
              value: _summarizeError(l10n, state.lastError!),
              valueColor: g.danger.fg,
            ),
          ],
          const SizedBox(height: 16),
          HButton(
            key: const ValueKey('sync_diagnostics.sync_now'),
            full: true,
            icon: Icons.sync_rounded,
            loading: state.isResyncRunning,
            label: l10n.syncDiagnosticsSyncNow,
            onPressed: state.isResyncRunning
                ? null
                : () => controller.runResync(),
          ),
          if (state.hasAnyFailures) ...[
            const SizedBox(height: 8),
            HButton.glass(
              key: const ValueKey('sync_diagnostics.retry_failed'),
              full: true,
              icon: Icons.refresh_rounded,
              label: l10n.syncDiagnosticsRetryFailed,
              onPressed: state.isResyncRunning
                  ? null
                  : () => controller.retryAll(),
            ),
          ],
        ],
      ),
    );
  }

  /// Danger on failures, info while syncing, warn offline, ok otherwise.
  HTone _toneFor(SyncDiagnosticsState state) {
    if (state.hasAnyFailures || state.engineState == SyncEngineState.error) {
      return HTone.danger;
    }
    if (state.engineState == SyncEngineState.flushing ||
        state.engineState == SyncEngineState.pulling) {
      return HTone.info;
    }
    if (!state.isOnline) return HTone.warn;
    return HTone.ok;
  }

  IconData _iconFor(SyncDiagnosticsState state) {
    if (state.engineState == SyncEngineState.error || state.hasAnyFailures) {
      return Icons.sync_problem_outlined;
    }
    if (state.engineState == SyncEngineState.flushing ||
        state.engineState == SyncEngineState.pulling ||
        state.attachmentsActive) {
      return Icons.sync_rounded;
    }
    if (!state.isOnline) return Icons.cloud_off_outlined;
    return Icons.cloud_done_outlined;
  }

  String _summarizeError(AppLocalizations l10n, Object error) {
    final raw = error.toString();
    if (raw.contains('SocketException') ||
        raw.contains('Connection') ||
        raw.contains('Network')) {
      return l10n.syncDiagnosticsConnectionLost;
    }
    if (raw.contains('5') && raw.contains('Server')) {
      return l10n.syncDiagnosticsServerRejected;
    }
    if (raw.contains('RetryNextCycle') || raw.contains('retry')) {
      return l10n.syncDiagnosticsRetryNextCycle;
    }
    return l10n.syncDiagnosticsGenericError;
  }
}

class _ChangesSection extends StatelessWidget {
  const _ChangesSection({required this.state, required this.controller});

  final SyncDiagnosticsState state;
  final SyncDiagnosticsController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final total = state.pendingMutations.length + state.failedMutations.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(label: l10n.syncDiagnosticsChanges, count: total),
        if (total == 0)
          _EmptyHint(label: l10n.syncDiagnosticsChangesEmpty)
        else
          GlassList(
            children: [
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
          ),
      ],
    );
  }
}

class _AttachmentsSection extends StatelessWidget {
  const _AttachmentsSection({required this.state});

  final SyncDiagnosticsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final total = state.pendingAttachments + state.failedAttachments;
    final empty = total == 0 && !state.attachmentsActive;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(label: l10n.syncDiagnosticsAttachments, count: total),
        if (empty)
          _EmptyHint(label: l10n.syncDiagnosticsAttachmentsEmpty)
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
    final l10n = AppLocalizations.of(context)!;
    final count =
        state.pendingConflicts.length + state.unreviewedConflicts.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(label: l10n.syncDiagnosticsConflicts, count: count),
        if (count == 0)
          _EmptyHint(label: l10n.syncDiagnosticsConflictsEmpty)
        else
          GlassList(
            children: [
              for (final record in state.pendingConflicts)
                _PendingConflictRow(
                  key: ValueKey('conflict.pending.${record.id}'),
                  record: record,
                  onResolve: () async {
                    await showConflictResolveSheet(
                      context,
                      ConflictRecordSummary.fromConflictRecord(record),
                    );
                    unawaited(controller.refresh());
                  },
                ),
              for (final record in state.unreviewedConflicts)
                _ConflictRow(
                  key: ValueKey('conflict.${record.id}'),
                  record: record,
                  onMarkReviewed: () =>
                      controller.markConflictReviewed(record.id),
                ),
            ],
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
    final l10n = AppLocalizations.of(context)!;
    final entries = state.moduleTimestamps.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionHeading(
          label: l10n.syncDiagnosticsModules,
          count: entries.length,
        ),
        if (entries.isEmpty)
          _EmptyHint(label: l10n.syncDiagnosticsModulesEmpty)
        else
          GlassList(
            children: [
              for (final e in entries)
                _ModuleRow(entityType: e.key, timestamp: e.value),
            ],
          ),
      ],
    );
  }
}

/// Section title with its item count (the [SecTitle] look plus a pill).
class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.label, required this.count});

  final String label;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(4, 26, 4, 12),
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                label,
                style: hText(
                  context,
                  18,
                  weight: FontWeight.w800,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          HPill(
            key: ValueKey('sync_diagnostics.section_count.$label'),
            label: '$count',
          ),
        ],
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 4),
      child: Text(
        label,
        style: hText(context, 14.5, color: context.glass.inkSoft),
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
    final g = context.glass;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final labelWidget = Text(
            label,
            style: hText(
              context,
              13.5,
              weight: FontWeight.w700,
              color: g.inkSoft,
            ),
          );
          final valueWidget = Text(
            value,
            style: hText(context, 15, color: valueColor ?? g.ink),
          );
          if (constraints.maxWidth < 360 ||
              MediaQuery.textScalerOf(context).scale(1) >= 1.5) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [labelWidget, const SizedBox(height: 4), valueWidget],
            );
          }
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 2, child: labelWidget),
              const SizedBox(width: 10),
              Expanded(flex: 3, child: valueWidget),
            ],
          );
        },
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
    final l10n = AppLocalizations.of(context)!;
    final failed = status == _MutationStatus.failed;
    return HRow(
      leading: _IconSquare(
        failed ? Icons.error_outline_rounded : Icons.cloud_upload_outlined,
        tone: failed ? HTone.danger : null,
      ),
      title: Text(_describeMutation(l10n, record)),
      subtitle: Text(_describeMutationSubtitle(context, record, status)),
      trailing: failed
          ? HIconButton(
              key: ValueKey('change.retry.${record.id}'),
              icon: Icons.refresh_rounded,
              label: l10n.syncDiagnosticsRetry,
              onPressed: onRetry,
            )
          : null,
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
    final l10n = AppLocalizations.of(context)!;
    final progress = state.totalAttachments > 0
        ? (state.completedAttachments / state.totalAttachments).clamp(0.0, 1.0)
        : 0.0;
    final title = switch (status) {
      _AttachmentStatus.active => l10n.syncDiagnosticsAttachmentsUploading(
        state.completedAttachments,
        state.totalAttachments,
      ),
      _AttachmentStatus.queued => l10n.syncDiagnosticsAttachmentsWaiting(
        state.pendingAttachments,
      ),
      _AttachmentStatus.failed => l10n.syncDiagnosticsAttachmentsFailed(
        state.failedAttachments,
      ),
    };
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: GlassCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                _IconSquare(
                  _attachmentIcon(status),
                  tone: switch (status) {
                    _AttachmentStatus.active => null,
                    _AttachmentStatus.queued => HTone.warn,
                    _AttachmentStatus.failed => HTone.danger,
                  },
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: hText(context, 15, weight: FontWeight.w700),
                  ),
                ),
                if (status == _AttachmentStatus.failed && onRetry != null)
                  HIconButton(
                    icon: Icons.refresh_rounded,
                    label: l10n.syncDiagnosticsRetry,
                    onPressed: onRetry,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            HBar(
              value: status == _AttachmentStatus.failed ? 0 : progress,
              height: 8,
              semanticLabel: title,
            ),
          ],
        ),
      ),
    );
  }

  IconData _attachmentIcon(_AttachmentStatus status) => switch (status) {
    _AttachmentStatus.active => Icons.cloud_upload_outlined,
    _AttachmentStatus.queued => Icons.schedule_outlined,
    _AttachmentStatus.failed => Icons.error_outline_rounded,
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
    final l10n = AppLocalizations.of(context)!;
    return HRow(
      leading: const _IconSquare(
        Icons.compare_arrows_outlined,
        tone: HTone.warn,
      ),
      title: Text(_describeEntity(l10n, record)),
      subtitle: Text(_describeConflict(context, record)),
      trailing: HIconButton(
        icon: Icons.check_circle_outline,
        label: l10n.syncDiagnosticsMarkReviewed,
        onPressed: onMarkReviewed,
      ),
    );
  }
}

/// A conflict that still needs the user: opens the resolve sheet.
class _PendingConflictRow extends StatelessWidget {
  const _PendingConflictRow({
    super.key,
    required this.record,
    required this.onResolve,
  });

  final ConflictRecordData record;
  final VoidCallback onResolve;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return HRow(
      leading: const _IconSquare(Icons.merge_type_rounded, tone: HTone.warn),
      title: Text(_describeEntityType(l10n, record.entityType)),
      subtitle: Text(_describeConflictKind(l10n, record.kind)),
      trailing: HButton.ghost(
        small: true,
        label: l10n.conflictBannerResolve,
        onPressed: onResolve,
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
    final l10n = AppLocalizations.of(context)!;
    return HRow(
      leading: const _IconSquare(Icons.storage_outlined),
      title: Text(_describeEntityType(l10n, entityType)),
      trailing: Text(
        _formatRelative(context, timestamp),
        style: hText(context, 13.5, color: context.glass.inkSoft),
      ),
    );
  }
}

String _describeMutation(AppLocalizations l10n, OutboxRecord record) {
  final entityLabel = _describeEntityType(l10n, record.entityType);
  final opLabel = switch (record.operation) {
    OutboxOperation.create => l10n.syncDiagnosticsCreate,
    OutboxOperation.update => l10n.syncDiagnosticsUpdate,
    OutboxOperation.delete => l10n.syncDiagnosticsDelete,
  };
  return l10n.syncDiagnosticsMutation(opLabel, entityLabel);
}

String _describeMutationSubtitle(
  BuildContext context,
  OutboxRecord record,
  _MutationStatus status,
) {
  final l10n = AppLocalizations.of(context)!;
  final age = _formatRelative(context, record.createdAt);
  final attempts = record.attempts;
  final base = switch (status) {
    _MutationStatus.pending => l10n.syncDiagnosticsQueued(age),
    _MutationStatus.failed => l10n.syncDiagnosticsFailedAttempts(attempts),
  };
  return base;
}

String _describeEntity(AppLocalizations l10n, ConflictRecordData record) {
  final entityLabel = _describeEntityType(l10n, record.entityType);
  final kind = _describeConflictKind(l10n, record.kind);
  return l10n.syncDiagnosticsConflictResolved(entityLabel, kind);
}

String _describeConflict(BuildContext context, ConflictRecordData record) {
  final l10n = AppLocalizations.of(context)!;
  return l10n.syncDiagnosticsConflictWinner(
    _formatRelative(context, record.resolvedAt),
    record.winner,
  );
}

String _describeEntityType(AppLocalizations l10n, String entityType) =>
    switch (entityType) {
      'item' => l10n.syncDiagnosticsEntityItem,
      'spool_use' => l10n.syncDiagnosticsEntitySpoolUse,
      'spool_measure' => l10n.syncDiagnosticsEntitySpoolWeight,
      'meter_reading' => l10n.syncDiagnosticsEntityMeterReading,
      'maintenance_entry' => l10n.syncDiagnosticsEntityMaintenance,
      'recipe' => l10n.syncDiagnosticsEntityRecipe,
      'template' => l10n.syncDiagnosticsEntityTemplate,
      'wardrobe_item' => l10n.syncDiagnosticsEntityWardrobeItem,
      'location_floor_plan_file' => l10n.syncDiagnosticsEntityFloorPlan,
      'location_floor_markers' => l10n.syncDiagnosticsEntityFloorMarkers,
      _ => entityType,
    };

String _describeConflictKind(AppLocalizations l10n, ConflictKind kind) =>
    switch (kind) {
      ConflictKind.lwwServerNewer => l10n.syncDiagnosticsConflictServerNewer,
      ConflictKind.lwwLocalNewer => l10n.syncDiagnosticsConflictLocalNewer,
      ConflictKind.serverDeletedLocalEdited =>
        l10n.syncDiagnosticsConflictServerRemoved,
      ConflictKind.localDeletedServerEdited =>
        l10n.syncDiagnosticsConflictLocalRemoved,
      ConflictKind.additiveMerge => l10n.syncDiagnosticsConflictMerged,
      ConflictKind.idempotencyConflict =>
        l10n.syncDiagnosticsConflictIdempotency,
      ConflictKind.versionConflict => l10n.syncDiagnosticsConflictVersion,
    };

String _formatRelative(BuildContext context, DateTime timestamp) {
  final l10n = AppLocalizations.of(context)!;
  final locale = Localizations.localeOf(context).toLanguageTag();
  final now = DateTime.now();
  final diff = now.difference(timestamp);
  if (diff.isNegative) {
    return DateFormat.yMMMd(locale).add_jm().format(timestamp);
  }
  if (diff.inMinutes < 1) return l10n.syncDiagnosticsJustNow;
  if (diff.inMinutes < 60) {
    return l10n.syncDiagnosticsMinutesAgo(diff.inMinutes);
  }
  if (diff.inHours < 24) {
    return l10n.syncDiagnosticsHoursAgo(diff.inHours);
  }
  if (diff.inDays < 7) return l10n.syncDiagnosticsDaysAgo(diff.inDays);
  return DateFormat.yMMMd(locale).add_jm().format(timestamp);
}
