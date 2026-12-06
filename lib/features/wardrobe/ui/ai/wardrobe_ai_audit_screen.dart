// `/wardrobe/ai/audit` (Wave 7) — read-only, owner-only (WR52).
// There is no dedicated perception audit endpoint; perception batch history
// (`ListBatches`) is shown as the closest equivalent alongside the
// suggestion audit log. Kinds and statuses are localized; times are shown
// in the device's local time zone.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../_shared/module_definitions.dart';
import '../../../shell/widgets/glass_top_bar.dart';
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
    final top = shellTopBar(context);
    final title = BigTitle(
      title: l10n.wardrobeAiAuditTitle,
      module: HoomiModule.wardrobe,
    );
    // WR52: the suggestion audit is owner-only (403 for members).
    if (!ref.watch(wardrobeCapabilitiesProvider).canManageAI) {
      return Scaffold(
        backgroundColor: Colors.transparent,
        body: GlassScreen(
          top: top,
          children: [
            title,
            EmptyStateView(
              icon: Icons.lock_outline,
              title: l10n.wardrobeOwnerOnlyTitle,
            ),
          ],
        ),
      );
    }
    final data = ref.watch(wardrobeAiAuditProvider);

    Future<void> refresh() => ref.refresh(wardrobeAiAuditProvider.future);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GlassScreen(
        top: top,
        onRefresh: refresh,
        children: [
          title,
          ...data.when(
            loading: () => [const SizedBox(height: 320, child: LoadingView())],
            error: (_, _) => [
              ErrorView(
                message: l10n.wardrobeAiAuditLoadError,
                onRetry: () => ref.invalidate(wardrobeAiAuditProvider),
              ),
            ],
            data: (audit) {
              if (audit.audit.isEmpty && audit.batches.isEmpty) {
                return [
                  EmptyStateView(
                    icon: Icons.history,
                    title: l10n.wardrobeAiAuditEmpty,
                  ),
                ];
              }
              return [
                if (audit.audit.isNotEmpty) ...[
                  SecTitle(title: l10n.wardrobeAiAuditSuggestionsHeader),
                  GlassList(
                    children: [
                      for (final entry in audit.audit)
                        _AuditEntryTile(entry: entry),
                    ],
                  ),
                ],
                if (audit.batches.isNotEmpty) ...[
                  SecTitle(title: l10n.wardrobeAiAuditPerceptionHeader),
                  GlassList(
                    children: [
                      for (final batch in audit.batches)
                        _BatchTile(batch: batch),
                    ],
                  ),
                ],
              ];
            },
          ),
        ],
      ),
    );
  }
}

String _formatTimestamp(BuildContext context, DateTime value) {
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).add_jm().format(value.toLocal());
}

/// One audit row: label + status pill (the label takes the remaining width
/// and wraps), a muted detail line and an optional danger error line.
class _AuditRow extends StatelessWidget {
  const _AuditRow({
    required this.title,
    required this.status,
    required this.detail,
    this.error = '',
  });

  final String title;
  final String status;
  final String detail;
  final String error;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    return MergeSemantics(
      child: HRow(
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(title)),
            const SizedBox(width: 8),
            Flexible(child: WardrobeAiStatusChip(status: status)),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(detail),
            if (error.isNotEmpty)
              Text(
                error,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: hText(context, 13, color: g.danger.fg),
              ),
          ],
        ),
      ),
    );
  }
}

class _AuditEntryTile extends StatelessWidget {
  const _AuditEntryTile({required this.entry});

  final WardrobeSuggestionAuditEntry entry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final duration = l10n.wardrobeAiAuditDurationMs(
      NumberFormat.decimalPattern(locale).format(entry.durationMs),
    );
    final provider = [
      entry.provider,
      entry.modelVersion,
    ].where((s) => s.isNotEmpty).join(' / ');
    return _AuditRow(
      title: wardrobeAiSuggestionKindLabel(l10n, entry.kind),
      status: entry.status,
      detail: [
        _formatTimestamp(context, entry.occurredAt),
        duration,
        if (provider.isNotEmpty) provider,
      ].join(' · '),
      error: entry.error?.trim() ?? '',
    );
  }
}

class _BatchTile extends StatelessWidget {
  const _BatchTile({required this.batch});

  final WardrobePerceptionBatch batch;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();
    final number = NumberFormat.decimalPattern(locale);
    return _AuditRow(
      title: wardrobeAiBatchKindLabel(l10n, batch.kind),
      status: batch.status,
      detail: [
        _formatTimestamp(context, batch.startedAt),
        l10n.wardrobeAiAuditBatchSummary(
          number.format(batch.proposalsAccepted),
          number.format(batch.proposalsTotal),
        ),
        if (batch.durationMs != null)
          l10n.wardrobeAiAuditDurationMs(number.format(batch.durationMs)),
      ].join(' · '),
      error: batch.error?.trim() ?? '',
    );
  }
}
