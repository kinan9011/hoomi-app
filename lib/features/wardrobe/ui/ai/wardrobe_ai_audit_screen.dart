// `/wardrobe/ai/audit` (Wave 7) — read-only, owner-only (WR52).
// There is no dedicated perception audit endpoint; perception batch history
// (`ListBatches`) is shown as the closest equivalent alongside the
// suggestion audit log. Kinds and statuses are localized; times are shown
// in the device's local time zone.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_ai_audit_provider.dart';
import '../../data/wardrobe_capabilities_provider.dart';
import '../../models/wardrobe_ai_models.dart';
import 'wardrobe_ai_labels.dart';
import 'wardrobe_ai_status_chip.dart';

class WardrobeAiAuditScreen extends ConsumerWidget {
  const WardrobeAiAuditScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    // WR52: the suggestion audit is owner-only (403 for members).
    if (!ref.watch(wardrobeCapabilitiesProvider).canManageAI) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.wardrobeAiAuditTitle)),
        body: EmptyStateView(
          icon: Icons.lock_outline,
          title: l10n.wardrobeOwnerOnlyTitle,
        ),
      );
    }
    final data = ref.watch(wardrobeAiAuditProvider);

    Future<void> refresh() => ref.refresh(wardrobeAiAuditProvider.future);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.wardrobeAiAuditTitle)),
      body: SafeArea(
        child: data.when(
          loading: () => const LoadingView(),
          error: (_, _) => ErrorView(
            message: l10n.wardrobeAiAuditLoadError,
            onRetry: () => ref.invalidate(wardrobeAiAuditProvider),
          ),
          data: (audit) {
            return RefreshIndicator(
              onRefresh: refresh,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (audit.audit.isEmpty && audit.batches.isEmpty) {
                    return ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: constraints.maxHeight,
                          child: EmptyStateView(
                            icon: Icons.history,
                            title: l10n.wardrobeAiAuditEmpty,
                          ),
                        ),
                      ],
                    );
                  }
                  return ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: wardrobeAiListPadding(constraints.maxWidth),
                    children: [
                      if (audit.audit.isNotEmpty) ...[
                        _SectionHeader(l10n.wardrobeAiAuditSuggestionsHeader),
                        for (final entry in audit.audit)
                          _AuditEntryTile(entry: entry),
                        const SizedBox(height: HoomiSpacing.md),
                      ],
                      if (audit.batches.isNotEmpty) ...[
                        _SectionHeader(l10n.wardrobeAiAuditPerceptionHeader),
                        for (final batch in audit.batches)
                          _BatchTile(batch: batch),
                      ],
                    ],
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

String _formatTimestamp(BuildContext context, DateTime value) {
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).add_jm().format(value.toLocal());
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.xs),
      child: Semantics(
        header: true,
        child: Text(title, style: Theme.of(context).textTheme.titleSmall),
      ),
    );
  }
}

/// Title row shared by both tile kinds: the label takes the remaining
/// width and wraps; the status pill never squeezes it to one letter a line.
class _TitleRow extends StatelessWidget {
  const _TitleRow({required this.title, required this.status});

  final String title;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.bodyLarge),
        ),
        const SizedBox(width: HoomiSpacing.sm),
        Flexible(child: WardrobeAiStatusChip(status: status)),
      ],
    );
  }
}

class _AuditEntryTile extends StatelessWidget {
  const _AuditEntryTile({required this.entry});

  final WardrobeSuggestionAuditEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final duration = l10n.wardrobeAiAuditDurationMs(
      NumberFormat.decimalPattern(locale).format(entry.durationMs),
    );
    final provider = [
      entry.provider,
      entry.modelVersion,
    ].where((s) => s.isNotEmpty).join(' / ');
    final error = entry.error?.trim() ?? '';
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _TitleRow(
              title: wardrobeAiSuggestionKindLabel(l10n, entry.kind),
              status: entry.status,
            ),
            const SizedBox(height: 2),
            Text(
              [
                _formatTimestamp(context, entry.occurredAt),
                duration,
                if (provider.isNotEmpty) provider,
              ].join(' · '),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (error.isNotEmpty)
              Text(
                error,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _BatchTile extends StatelessWidget {
  const _BatchTile({required this.batch});

  final WardrobePerceptionBatch batch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.decimalPattern(locale);
    final error = batch.error?.trim() ?? '';
    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _TitleRow(
              title: wardrobeAiBatchKindLabel(l10n, batch.kind),
              status: batch.status,
            ),
            const SizedBox(height: 2),
            Text(
              [
                _formatTimestamp(context, batch.startedAt),
                l10n.wardrobeAiAuditBatchSummary(
                  number.format(batch.proposalsAccepted),
                  number.format(batch.proposalsTotal),
                ),
                if (batch.durationMs != null)
                  l10n.wardrobeAiAuditDurationMs(
                    number.format(batch.durationMs),
                  ),
              ].join(' · '),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            if (error.isNotEmpty)
              Text(
                error,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
