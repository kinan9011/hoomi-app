import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_collection_match.dart';

/// Shows [ScanOtherCollectionSheet] and resolves with the collection the
/// user chose to switch to (`null` when dismissed). The caller switches and
/// navigates, so no context is used after the sheet is gone.
Future<ItemCollectionMatch?> showScanOtherCollectionSheet(
  BuildContext context, {
  required List<ItemCollectionMatch> matches,
}) {
  return showModalBottomSheet<ItemCollectionMatch>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    builder: (_) => ScanOtherCollectionSheet(matches: matches),
  );
}

/// A scanned item label that lives in other collections of this user (asset
/// ids are per collection, so there can be several).
class ScanOtherCollectionSheet extends StatelessWidget {
  const ScanOtherCollectionSheet({super.key, required this.matches});

  final List<ItemCollectionMatch> matches;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final navigator = Navigator.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.lg,
        0,
        HoomiSpacing.lg,
        HoomiSpacing.lg,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Icon(
                Icons.swap_horiz,
                size: 48,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.scannerOtherCollectionTitle,
                style: theme.textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.scannerOtherCollectionBody,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: HoomiSpacing.md),
              for (final match in matches)
                Card(
                  margin: const EdgeInsets.only(bottom: HoomiSpacing.sm),
                  child: Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          match.itemName,
                          style: theme.textTheme.titleMedium,
                        ),
                        const SizedBox(height: HoomiSpacing.xs),
                        Row(
                          children: [
                            Icon(
                              Icons.folder_outlined,
                              size: 18,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            const SizedBox(width: HoomiSpacing.xs),
                            Expanded(
                              child: Text(
                                match.groupName,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: HoomiSpacing.sm),
                        FilledButton.icon(
                          onPressed: () => navigator.pop(match),
                          icon: const Icon(Icons.open_in_new),
                          label: Text(l10n.scannerOtherCollectionOpen),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
