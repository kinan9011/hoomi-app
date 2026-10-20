import 'package:flutter/material.dart';

import '../../../core/theme/hoomi_glass.dart';
import '../../../core/widgets/glass/glass.dart';

/// One row in the global search results, used by every result group so
/// items, pantry, recipes, apps, screens and the rest share one visual
/// language: a glass-list [HRow] with a 42 px tinted thumbnail, the title
/// (first case-insensitive match of [query] highlighted), an optional
/// subtitle and a chevron that mirrors in RTL.
///
/// Pass [titleWidget] to replace the text title (e.g. a hidden amount) and
/// [leading] to replace the thumbnail (e.g. an app's `ModIcon`).
class SearchResultTile extends StatelessWidget {
  const SearchResultTile({
    super.key,
    required this.icon,
    required this.title,
    required this.query,
    required this.onTap,
    this.subtitle,
    this.titleWidget,
    this.leading,
    this.hue,
  });

  final IconData icon;
  final String title;
  final String query;
  final VoidCallback onTap;
  final String? subtitle;
  final Widget? titleWidget;

  /// Replaces the default [HThumb] built from [icon] and [hue].
  final Widget? leading;

  /// Thumbnail hue; the theme's hue when null.
  final double? hue;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final sub = subtitle?.trim();

    return HRow(
      leading: leading ?? HThumb(icon: icon, hue: hue ?? g.hue, size: 42),
      title: titleWidget ?? _highlightedTitle(g),
      subtitle: sub == null || sub.isEmpty
          ? null
          : Text(sub, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: Icon(Icons.chevron_right, size: 22, color: g.inkMuted),
      onTap: onTap,
    );
  }

  /// [HRow] gives the title 16/700, two lines, ellipsis; the match only
  /// recolours and thickens its span.
  Widget _highlightedTitle(HoomiGlass g) {
    final lowerTitle = title.toLowerCase();
    final needle = query.trim().toLowerCase();
    final matchIndex = needle.isEmpty ? -1 : lowerTitle.indexOf(needle);

    // Case-folding can change length (e.g. 'İ'), which would misalign the
    // match offsets below — fall back to the plain title then.
    if (matchIndex < 0 || lowerTitle.length != title.length) {
      return Text(title);
    }

    final end = matchIndex + needle.length;
    // Text.rich (not RichText) so the title follows the system text scale.
    return Text.rich(
      TextSpan(
        children: [
          if (matchIndex > 0) TextSpan(text: title.substring(0, matchIndex)),
          TextSpan(
            text: title.substring(matchIndex, end),
            style: TextStyle(fontWeight: FontWeight.w800, color: g.accentText),
          ),
          if (end < title.length) TextSpan(text: title.substring(end)),
        ],
      ),
    );
  }
}
