import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/offline/conflict_record_store.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import 'conflict_review_providers.dart';

/// Modal bottom sheet listing every unreviewed conflict for the active
/// group. Opened from the [UnreviewedConflictBanner] on the items list
/// screen. Plan 161-05.
class ConflictReviewSheet extends ConsumerWidget {
  const ConflictReviewSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final rowsAsync = ref.watch(unreviewedConflictsForGroupProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.lg,
          vertical: HoomiSpacing.md,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.conflictReviewSheetTitle,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Flexible(
              child: rowsAsync.when(
                data: (rows) {
                  if (rows.isEmpty) {
                    return _EmptyView(colors: colors, l10n: l10n);
                  }
                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: rows.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1,
                      color: colors.hairlineSoft,
                    ),
                    itemBuilder: (_, i) => _ConflictRow(
                      summary: rows[i],
                      isLast: i == rows.length - 1,
                    ),
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(),
                ),
                error: (e, _) => Text(
                  l10n.conflictReviewSheetError,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: colors.danger,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.colors, required this.l10n});
  final HoomiColors colors;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.check_circle_outline,
            color: colors.success,
            size: 32,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.conflictReviewSheetEmptyTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.conflictReviewSheetEmptyBody,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: colors.inkSoft,
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ConflictRow extends ConsumerWidget {
  const _ConflictRow({required this.summary, required this.isLast});
  final ConflictRecordSummary summary;
  final bool isLast;

  String _kindLabel(AppLocalizations l10n) {
    return switch (summary.kind) {
      ConflictKind.lwwServerNewer => l10n.conflictKindLwwServerNewer,
      ConflictKind.lwwLocalNewer => l10n.conflictKindLwwLocalNewer,
      ConflictKind.serverDeletedLocalEdited =>
        l10n.conflictKindServerDeletedLocalEdited,
      ConflictKind.localDeletedServerEdited =>
        l10n.conflictKindLocalDeletedServerEdited,
      ConflictKind.additiveMerge => l10n.conflictKindAdditiveMerge,
      ConflictKind.idempotencyConflict =>
        l10n.conflictKindIdempotencyConflict,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      title: Text(
        _kindLabel(l10n),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w600,
            ),
      ),
      subtitle: Text(
        '${summary.entityType}:${summary.entityId}',
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: colors.inkSoft,
            ),
      ),
      trailing: TextButton(
        onPressed: () async {
          await markConflictReviewed(ref, summary.id);
          if (isLast && context.mounted) {
            Navigator.of(context).maybePop();
          }
        },
        child: Text(l10n.conflictReviewMarkReviewed),
      ),
    );
  }
}

/// Compact horizontal badge placed at the top of the item detail body.
/// Visible only when the active item has an unreviewed conflict record.
class ConflictResolvedBadge extends ConsumerWidget {
  const ConflictResolvedBadge({
    super.key,
    required this.entityType,
    required this.entityId,
  });

  final String entityType;
  final String entityId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final count = ref.watch(
      unreviewedConflictCountForEntityProvider((
        entityType: entityType,
        entityId: entityId,
      )),
    );
    return count.when(
      data: (n) => n == 0
          ? const SizedBox.shrink()
          : Semantics(
              label: l10n.conflictResolvedBadge,
              container: true,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.sm,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.warning.withValues(alpha: 0.12),
                  borderRadius:
                      BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.merge_type,
                      size: 16,
                      color: colors.warning,
                    ),
                    const SizedBox(width: HoomiSpacing.xs),
                    Text(
                      l10n.conflictResolvedBadge,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: colors.warning,
                          ),
                    ),
                  ],
                ),
              ),
            ),
      loading: () => const SizedBox.shrink(),
      error: (_, _) => const SizedBox.shrink(),
    );
  }
}

/// Tappable banner above the items list, visible when at least one
/// conflict is unreviewed. Tapping opens [ConflictReviewSheet].
class UnreviewedConflictBanner extends ConsumerWidget {
  const UnreviewedConflictBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final countAsync = ref.watch(unreviewedConflictCountProvider);
    final count = countAsync.valueOrNull ?? 0;
    if (count == 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: HoomiSpacing.md),
      child: Semantics(
        button: true,
        label: l10n.unreviewedConflictsBanner(count),
        child: Material(
          color: colors.warning.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          child: InkWell(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            onTap: () => _openSheet(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: HoomiSpacing.md,
                vertical: HoomiSpacing.sm,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.merge_type,
                    size: 18,
                    color: colors.warning,
                  ),
                  const SizedBox(width: HoomiSpacing.sm),
                  Expanded(
                    child: Text(
                      l10n.unreviewedConflictsBanner(count),
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: colors.warning,
                          ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: colors.inkSoft,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => const ConflictReviewSheet(),
    );
  }
}
