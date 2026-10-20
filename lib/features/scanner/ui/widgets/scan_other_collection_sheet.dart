import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../items/models/item_collection_match.dart';

/// Shows [ScanOtherCollectionSheet] in a glass sheet and resolves with the
/// collection the user chose to switch to (`null` when dismissed). The
/// caller switches and navigates, so no context is used after the sheet is
/// gone.
Future<ItemCollectionMatch?> showScanOtherCollectionSheet(
  BuildContext context, {
  required List<ItemCollectionMatch> matches,
}) {
  return showGlassSheet<ItemCollectionMatch>(
    context,
    title: AppLocalizations.of(context)!.scannerOtherCollectionTitle,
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
    final g = context.glass;
    final navigator = Navigator.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.scannerOtherCollectionBody,
          style: hText(context, 14.5, color: g.inkSoft),
        ),
        for (final match in matches) ...[
          const SizedBox(height: 12),
          GlassCard(
            flat: true,
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  match.itemName,
                  style: hText(context, 17, weight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.folder_rounded, size: 18, color: g.inkMuted),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        match.groupName,
                        style: hText(context, 14, color: g.inkSoft),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                HButton(
                  icon: Icons.open_in_new_rounded,
                  label: l10n.scannerOtherCollectionOpen,
                  full: true,
                  onPressed: () => navigator.pop(match),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
