import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../items/models/item_models.dart';

/// A [ListTile] that displays a single search result for an [ItemSummary].
///
/// Highlights the matching substring of [query] within the item name using
/// a bold primary-colored span.
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.item,
    required this.query,
    required this.onTap,
  });

  final ItemSummary item;
  final String query;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 64),
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: colors.accentSoft,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.inventory_2_outlined,
            color: colors.accent,
            size: 24,
          ),
        ),
        title: _buildHighlightedName(context, colors),
        subtitle: item.location != null
            ? Text(
                item.location!.name,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.inkSoft,
                ),
              )
            : null,
        trailing: Icon(
          Icons.chevron_right,
          size: 20,
          color: colorScheme.onSurfaceVariant,
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildHighlightedName(BuildContext context, HoomiColors colors) {
    final name = item.name;
    final lowerName = name.toLowerCase();
    final lowerQuery = query.toLowerCase();
    final matchIndex = lowerName.indexOf(lowerQuery);
    final baseStyle =
        Theme.of(
          context,
        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700) ??
        const TextStyle(fontWeight: FontWeight.w700);

    if (matchIndex < 0 || query.isEmpty) {
      return Text(name, style: baseStyle.copyWith(color: colors.ink));
    }

    final before = name.substring(0, matchIndex);
    final match = name.substring(matchIndex, matchIndex + query.length);
    final after = name.substring(matchIndex + query.length);

    return RichText(
      text: TextSpan(
        style: baseStyle.copyWith(color: colors.ink),
        children: [
          if (before.isNotEmpty) TextSpan(text: before),
          TextSpan(
            text: match,
            style: TextStyle(fontWeight: FontWeight.w700, color: colors.accent),
          ),
          if (after.isNotEmpty) TextSpan(text: after),
        ],
      ),
    );
  }
}
