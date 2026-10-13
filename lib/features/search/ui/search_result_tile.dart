import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_colors.dart';

/// One row in the global search results, used by every result section so
/// items, pantry, recipes, screens and the rest share one visual language.
///
/// Highlights the first case-insensitive match of [query] within [title].
/// Pass [titleWidget] to replace the text title (e.g. a hidden amount).
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.icon,
    required this.title,
    required this.query,
    required this.onTap,
    this.subtitle,
    this.titleWidget,
  });

  final IconData icon;
  final String title;
  final String query;
  final VoidCallback onTap;
  final String? subtitle;
  final Widget? titleWidget;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final sub = subtitle?.trim();

    return ListTile(
      minVerticalPadding: 8,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: colors.accentSoft,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: colors.accent, size: 22),
      ),
      title: titleWidget ?? _highlightedTitle(theme, colors),
      subtitle: sub == null || sub.isEmpty
          ? null
          : Text(
              sub,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.inkSoft,
              ),
            ),
      trailing: Icon(
        Icons.chevron_right,
        size: 20,
        color: theme.colorScheme.onSurfaceVariant,
      ),
      onTap: onTap,
    );
  }

  Widget _highlightedTitle(ThemeData theme, HoomiColors colors) {
    final baseStyle = (theme.textTheme.titleMedium ?? const TextStyle())
        .copyWith(color: colors.ink, fontWeight: FontWeight.w500);
    final lowerTitle = title.toLowerCase();
    final needle = query.trim().toLowerCase();
    final matchIndex = needle.isEmpty ? -1 : lowerTitle.indexOf(needle);

    // Case-folding can change length (e.g. 'İ'), which would misalign the
    // match offsets below — fall back to the plain title then.
    if (matchIndex < 0 || lowerTitle.length != title.length) {
      return Text(
        title,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: baseStyle,
      );
    }

    final end = matchIndex + needle.length;
    // Text.rich (not RichText) so the title follows the system text scale.
    return Text.rich(
      TextSpan(
        style: baseStyle,
        children: [
          if (matchIndex > 0) TextSpan(text: title.substring(0, matchIndex)),
          TextSpan(
            text: title.substring(matchIndex, end),
            style: TextStyle(fontWeight: FontWeight.w700, color: colors.accent),
          ),
          if (end < title.length) TextSpan(text: title.substring(end)),
        ],
      ),
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
    );
  }
}
