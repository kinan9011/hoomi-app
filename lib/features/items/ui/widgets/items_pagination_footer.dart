import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/glass/glass.dart';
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
        child: Center(
          child: Text(
            l10n.itemsLoadingMore,
            style: hText(context, 14, color: context.glass.inkSoft),
          ),
        ),
      );
    }

    if (hasMore) {
      return Center(
        child: HButton.tonal(label: l10n.itemsLoadMore, onPressed: onLoadMore),
      );
    }
    return const SizedBox();
  }
}
