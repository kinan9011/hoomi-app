// `/wardrobe/ai/audit` (Wave 7) — read-only. Any member can read (ai.md).
// There is no dedicated perception audit endpoint; perception batch history
// (`ListBatches`) is shown as the closest equivalent alongside the
// suggestion audit log.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/wardrobe_ai_audit_provider.dart';

class WardrobeAiAuditScreen extends ConsumerWidget {
  const WardrobeAiAuditScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final data = ref.watch(wardrobeAiAuditProvider);
    final locale = Localizations.localeOf(context).toString();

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
            if (audit.audit.isEmpty && audit.batches.isEmpty) {
              return EmptyStateView(
                icon: Icons.history,
                title: l10n.wardrobeAiAuditEmpty,
              );
            }
            return ListView(
              padding: const EdgeInsets.all(HoomiSpacing.md),
              children: [
                if (audit.audit.isNotEmpty) ...[
                  Text(
                    l10n.wardrobeAiAuditSuggestionsHeader,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  for (final entry in audit.audit)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('${entry.kind} · ${entry.status}'),
                      subtitle: Text(
                        '${entry.provider}/${entry.modelVersion} · '
                        '${entry.durationMs}ms · '
                        '${DateFormat.yMMMd(locale).add_jm().format(entry.occurredAt)}'
                        '${entry.error != null ? ' · ${entry.error}' : ''}',
                      ),
                    ),
                  const SizedBox(height: HoomiSpacing.md),
                ],
                if (audit.batches.isNotEmpty) ...[
                  Text(
                    l10n.wardrobeAiAuditPerceptionHeader,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  for (final batch in audit.batches)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text('${batch.kind} · ${batch.status}'),
                      subtitle: Text(
                        '${batch.proposalsAccepted}/${batch.proposalsTotal} '
                        '${l10n.wardrobeAiAuditAccepted} · '
                        '${DateFormat.yMMMd(locale).add_jm().format(batch.startedAt)}'
                        '${batch.error != null ? ' · ${batch.error}' : ''}',
                      ),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
