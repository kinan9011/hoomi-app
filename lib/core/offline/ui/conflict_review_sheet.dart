import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../l10n/app_localizations.dart';
import '../../routing/app_router.dart';
import '../../theme/hoomi_colors.dart';
import '../../theme/hoomi_spacing.dart';
import '../../widgets/error_view.dart';
import '../../widgets/glass/glass.dart';
import '../../widgets/loading_view.dart';
import '../conflict_record_store.dart';
import '../conflict_review_providers.dart';
import 'conflict_resolve_sheet.dart';

/// Opens [ConflictReviewSheet] as a modal bottom sheet.
Future<void> showConflictReviewSheet(BuildContext context) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => const ConflictReviewSheet(),
    );

/// Modal bottom sheet listing every conflict of the active group: first the
/// ones waiting for the user's decision (each opens the resolve sheet), then
/// the auto-resolved ones to mark reviewed. Opened from the global sync
/// banner, the [UnreviewedConflictBanner] on the items list and the sync
/// diagnostics screen. Plan 161-05.
class ConflictReviewSheet extends ConsumerWidget {
  const ConflictReviewSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final rowsAsync = ref.watch(unreviewedConflictsForGroupProvider);
    final pending =
        ref.watch(pendingConflictsProvider).valueOrNull ??
        const <ConflictRecordSummary>[];

    final rows = rowsAsync.valueOrNull ?? const <ConflictRecordSummary>[];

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
            // Wrap: the "mark all" action drops below the title instead of
            // squeezing it at 320dp / 2x text.
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: HoomiSpacing.sm,
              children: [
                Text(
                  l10n.conflictReviewSheetTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                if (rows.length > 1)
                  TextButton(
                    onPressed: () async {
                      await markConflictsReviewed(ref, rows.map((r) => r.id));
                      if (context.mounted) Navigator.of(context).maybePop();
                    },
                    child: Text(l10n.itemsListConflictMarkAll),
                  ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.md),
            Flexible(
              child: rowsAsync.when(
                data: (rows) {
                  if (rows.isEmpty && pending.isEmpty) {
                    return _EmptyView(colors: colors, l10n: l10n);
                  }
                  final all = [...pending, ...rows];
                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: all.length,
                    separatorBuilder: (_, _) =>
                        Divider(height: 1, color: colors.hairlineSoft),
                    itemBuilder: (_, i) =>
                        _ConflictRow(summary: all[i], isLast: all.length == 1),
                  );
                },
                loading: () => const LoadingView(),
                error: (e, _) => ErrorView(
                  message: l10n.conflictReviewSheetError,
                  onRetry: () =>
                      ref.invalidate(unreviewedConflictsForGroupProvider),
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
          Icon(Icons.check_circle_outline, color: colors.success, size: 32),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.conflictReviewSheetEmptyTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            l10n.conflictReviewSheetEmptyBody,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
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
      ConflictKind.idempotencyConflict => l10n.conflictKindIdempotencyConflict,
      ConflictKind.versionConflict => l10n.conflictKindVersionConflict,
    };
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final resolvedAt = DateFormat.yMMMd(
      locale,
    ).add_jm().format(summary.resolvedAt.toLocal());
    final isItem = summary.entityType == 'item';

    // Column + Wrap instead of a ListTile with a trailing button: the
    // trailing "Mark reviewed" took the title's width at 320dp / 2x text.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            summary.entityName ?? l10n.itemsListConflictUnnamed,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(color: colors.ink),
          ),
          const SizedBox(height: 2),
          Text(
            _kindLabel(l10n),
            style: textTheme.bodyMedium?.copyWith(
              color: colors.ink,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (!summary.isPending)
            Text(
              l10n.itemsListConflictResolvedAt(resolvedAt),
              style: textTheme.bodySmall?.copyWith(color: colors.inkSoft),
            ),
          Wrap(
            spacing: HoomiSpacing.sm,
            children: [
              if (isItem)
                TextButton(
                  onPressed: () {
                    final router = GoRouter.of(context);
                    Navigator.of(context).maybePop();
                    router.go(Routes.itemsDetail_(id: summary.entityId));
                  },
                  child: Text(l10n.itemsListConflictViewItem),
                ),
              if (summary.isPending)
                TextButton(
                  onPressed: () => showConflictResolveSheet(context, summary),
                  child: Text(l10n.conflictBannerResolve),
                )
              else
                TextButton(
                  onPressed: () async {
                    await markConflictReviewed(ref, summary.id);
                    if (isLast && context.mounted) {
                      Navigator.of(context).maybePop();
                    }
                  },
                  child: Text(l10n.conflictReviewMarkReviewed),
                ),
            ],
          ),
        ],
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
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.merge_type, size: 16, color: colors.warning),
                    const SizedBox(width: HoomiSpacing.xs),
                    Flexible(
                      child: Text(
                        l10n.conflictResolvedBadge,
                        style: Theme.of(
                          context,
                        ).textTheme.labelLarge?.copyWith(color: colors.warning),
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
    final countAsync = ref.watch(unreviewedConflictCountProvider);
    final count = countAsync.valueOrNull ?? 0;
    if (count == 0) return const SizedBox.shrink();
    return HBanner(
      tone: HTone.warn,
      icon: Icons.merge_type_rounded,
      title: l10n.unreviewedConflictsBanner(count),
      actionLabel: l10n.syncBannerReview,
      onAction: () => _openSheet(context),
      margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
    );
  }

  void _openSheet(BuildContext context) => showConflictReviewSheet(context);
}
