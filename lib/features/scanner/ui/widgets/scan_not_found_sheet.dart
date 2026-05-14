import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class ScanNotFoundSheet extends StatelessWidget {
  const ScanNotFoundSheet({
    super.key,
    required this.rawValue,
    required this.onAddItem,
  });

  final String rawValue;
  final VoidCallback onAddItem;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.lg),
          const Icon(Icons.search_off_outlined, size: 48),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.scanNotFoundTitle,
            style: theme.textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            l10n.scanNotFoundBody,
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.md),
          Text(
            l10n.scanNotFoundScannedCodeLabel,
            style: theme.textTheme.labelLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          Text(
            rawValue,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontFamily: 'monospace',
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: HoomiSpacing.lg),
          FilledButton(
            onPressed: onAddItem,
            child: Text(l10n.scanAddItemButton),
          ),
          const SizedBox(height: HoomiSpacing.lg),
        ],
      ),
    );
  }
}
