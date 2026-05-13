import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import 'items_inline_error.dart';

class ItemsPaginationFooter extends StatelessWidget {
  const ItemsPaginationFooter({
    super.key,
    required this.hasMore,
    required this.isLoadingMore,
    required this.appendError,
    required this.onLoadMore,
    required this.onRetryLoadMore,
  });

  final bool hasMore;
  final bool isLoadingMore;
  final Object? appendError;
  final VoidCallback onLoadMore;
  final VoidCallback onRetryLoadMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (appendError != null) {
      return ItemsInlineError(
        message: l10n.itemsAppendError,
        retryLabel: l10n.itemsRetryLoadMore,
        onRetry: onRetryLoadMore,
      );
    }

    if (isLoadingMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
        child: Center(child: Text(l10n.itemsLoadingMore)),
      );
    }

    if (hasMore) {
      return Center(
        child: FilledButton(
          onPressed: onLoadMore,
          child: Text(l10n.itemsLoadMore),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.md),
      child: Center(
        child: Text(
          l10n.itemsAllShown,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
