import 'dart:math' as math;
import 'dart:ui' show DisplayFeature;

import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_network_image.dart';
import '../../../../core/widgets/quill_editor.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';

/// Building blocks shared by the recipe detail screen's sections.

/// Content section: a heading with an optional subtitle and trailing action,
/// then [child].
class RecipeDetailSection extends StatelessWidget {
  const RecipeDetailSection({
    super.key,
    required this.title,
    required this.child,
    this.subtitle,
    this.action,
  });

  final String title;
  final Widget? subtitle;
  final Widget? action;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final trailing = action;
    final sub = subtitle;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: textTheme.titleLarge?.copyWith(
                      color: colors.ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: HoomiSpacing.sm),
                Flexible(
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: trailing,
                  ),
                ),
              ],
            ],
          ),
        ),
        if (sub != null) ...[
          DefaultTextStyle.merge(
            style: textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
            child: sub,
          ),
          const SizedBox(height: HoomiSpacing.xs),
        ],
        const SizedBox(height: HoomiSpacing.sm),
        child,
      ],
    );
  }
}

/// Compact text button used as a section's trailing action.
class RecipeDetailSectionAction extends StatelessWidget {
  const RecipeDetailSectionAction({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onPressed,
      style: TextButton.styleFrom(minimumSize: const Size(48, 48)),
      icon: Icon(icon, size: 20),
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
  }
}

class RecipeDetailSectionGap extends StatelessWidget {
  const RecipeDetailSectionGap({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.lg),
      child: Divider(color: colors.hairlineSoft, height: 1),
    );
  }
}

class RecipeDetailEmptyMessage extends StatelessWidget {
  const RecipeDetailEmptyMessage({super.key, required this.message, this.icon});

  final String message;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final glyph = icon;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Row(
        children: [
          if (glyph != null) ...[
            Icon(glyph, color: colors.inkMuted),
            const SizedBox(width: HoomiSpacing.sm),
          ],
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: colors.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}

/// Pill with an icon; tappable when [onTap] is set.
class RecipeDetailMetaChip extends StatelessWidget {
  const RecipeDetailMetaChip({
    super.key,
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
    this.onTap,
    this.semanticsLabel,
  });

  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;
  final VoidCallback? onTap;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final chip = Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: HoomiSpacing.xs,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: foreground,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
    return Semantics(
      button: onTap != null,
      label: semanticsLabel ?? label,
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 260),
          child: Material(
            color: background,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
            clipBehavior: Clip.antiAlias,
            child: onTap == null ? chip : InkWell(onTap: onTap, child: chip),
          ),
        ),
      ),
    );
  }
}

class RecipeDetailStat {
  const RecipeDetailStat({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}

/// Responsive grid of [RecipeDetailStat] tiles (2 or 3 per row).
class RecipeDetailStatsGrid extends StatelessWidget {
  const RecipeDetailStatsGrid({super.key, required this.stats});

  final List<RecipeDetailStat> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) return const SizedBox.shrink();
    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth >= 520 ? 3 : 2;
        const gap = HoomiSpacing.sm;
        final tileWidth = math
            .max(0.0, (constraints.maxWidth - (gap * (count - 1))) / count)
            .toDouble();
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final stat in stats)
              SizedBox(
                width: tileWidth,
                child: _StatTile(stat: stat),
              ),
          ],
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.stat});

  final RecipeDetailStat stat;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    return Semantics(
      container: true,
      label: '${stat.label}: ${stat.value}',
      child: ExcludeSemantics(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          ),
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.sm),
            child: Row(
              children: [
                Icon(stat.icon, size: 20, color: colors.accentDeep),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stat.label,
                        style: textTheme.labelMedium?.copyWith(
                          color: colors.inkMuted,
                        ),
                      ),
                      Text(
                        stat.value,
                        style: textTheme.titleSmall?.copyWith(
                          color: colors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// [-] 4 servings [+] stepper that scales the ingredient list.
class RecipeDetailServingsScaler extends StatelessWidget {
  const RecipeDetailServingsScaler({
    super.key,
    required this.servings,
    required this.baseServings,
    required this.onChanged,
  });

  final int servings;
  final int baseServings;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final scaled = servings != baseServings;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: HoomiSpacing.xs,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceAlt,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                tooltip: l10n.recipeDetailServingsDecrease,
                onPressed: servings > 1 ? () => onChanged(servings - 1) : null,
                icon: const Icon(Icons.remove_rounded),
              ),
              // Flexible: at large text scales the label wraps instead of
              // pushing the + button off screen.
              Flexible(
                child: Semantics(
                  liveRegion: true,
                  label: l10n.recipeDetailServingsCount(servings),
                  child: ExcludeSemantics(
                    child: Text(
                      l10n.recipeDetailServingsCount(servings),
                      textAlign: TextAlign.center,
                      style: textTheme.labelLarge?.copyWith(
                        color: colors.ink,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: l10n.recipeDetailServingsIncrease,
                onPressed: servings < 99 ? () => onChanged(servings + 1) : null,
                icon: const Icon(Icons.add_rounded),
              ),
            ],
          ),
        ),
        if (scaled)
          TextButton(
            onPressed: () => onChanged(baseServings),
            child: Text(l10n.recipeDetailServingsReset(baseServings)),
          ),
      ],
    );
  }
}

class RecipeDetailRelatedCard extends StatelessWidget {
  const RecipeDetailRelatedCard({
    super.key,
    required this.summary,
    required this.onTap,
    required this.onUnlink,
    required this.unlinkLabel,
    required this.openLabel,
  });

  final RecipeOutSummary summary;
  final VoidCallback onTap;
  final VoidCallback onUnlink;
  final String unlinkLabel;
  final String openLabel;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final cover = summary.coverUrl;

    return Material(
      color: colors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(color: colors.hairlineSoft),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            child: Semantics(
              button: true,
              label: openLabel,
              child: InkWell(
                onTap: onTap,
                child: ExcludeSemantics(
                  child: Row(
                    children: [
                      SizedBox.square(
                        dimension: 72,
                        child: cover != null
                            ? HoomiNetworkImage(url: cover, thumbWidth: 240)
                            : ColoredBox(
                                color: colors.surfaceAlt,
                                child: Icon(
                                  Icons.menu_book_outlined,
                                  color: colors.inkMuted,
                                ),
                              ),
                      ),
                      const SizedBox(width: HoomiSpacing.md),
                      Expanded(
                        child: Text(
                          summary.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            color: colors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: unlinkLabel,
            onPressed: onUnlink,
            icon: Icon(Icons.link_off_rounded, color: colors.inkSoft),
          ),
        ],
      ),
    );
  }
}

/// Rich-text editor for the recipe notes; keeps its own working copy of the
/// delta so parent rebuilds don't reset the cursor.
class RecipeDetailNotesEditor extends StatefulWidget {
  const RecipeDetailNotesEditor({
    super.key,
    required this.initialDelta,
    required this.onChanged,
  });

  final List<dynamic> initialDelta;
  final ValueChanged<List<dynamic>> onChanged;

  @override
  State<RecipeDetailNotesEditor> createState() =>
      _RecipeDetailNotesEditorState();
}

class _RecipeDetailNotesEditorState extends State<RecipeDetailNotesEditor> {
  late List<dynamic> _delta = List<dynamic>.from(widget.initialDelta);

  @override
  Widget build(BuildContext context) {
    return HoomiQuillEditor(
      initialDelta: _delta,
      minHeight: 160,
      onChanged: (delta) {
        _delta = delta;
        widget.onChanged(delta);
      },
    );
  }
}

/// Tinted banner with a message and a trailing action button.
class RecipeDetailBanner extends StatelessWidget {
  const RecipeDetailBanner({
    super.key,
    required this.icon,
    required this.message,
    required this.color,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String message;
  final Color color;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final label = actionLabel;
    return Semantics(
      container: true,
      liveRegion: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
          border: Border.all(color: color.withValues(alpha: 0.35)),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            HoomiSpacing.md,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
            HoomiSpacing.sm,
          ),
          child: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: Text(message)),
              if (label != null && onAction != null) ...[
                const SizedBox(width: HoomiSpacing.sm),
                TextButton(onPressed: onAction, child: Text(label)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class RecipeDetailInlineMessage extends StatelessWidget {
  const RecipeDetailInlineMessage({
    super.key,
    required this.icon,
    required this.message,
    required this.isError,
  });

  final IconData icon;
  final String message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final foreground = isError ? colors.danger : colors.inkSoft;
    return Semantics(
      liveRegion: true,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: foreground),
          const SizedBox(width: HoomiSpacing.xs),
          Expanded(
            child: Text(
              message,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: foreground),
            ),
          ),
        ],
      ),
    );
  }
}

/// On foldables with a vertical hinge, keeps [child] inside the largest
/// unobstructed pane instead of letting text run under the fold.
class RecipeDetailDisplayFeaturePane extends StatelessWidget {
  const RecipeDetailDisplayFeaturePane({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final features = MediaQuery.displayFeaturesOf(context);
    if (features.isEmpty) return child;
    final pane = largestVerticalPane(
      size,
      features,
      Directionality.of(context),
    );
    return Padding(
      padding: EdgeInsets.fromLTRB(
        pane.left,
        0,
        math.max(0.0, size.width - pane.right).toDouble(),
        0,
      ),
      child: child,
    );
  }

  /// Largest pane between full-height obstructions; ties go to the pane at
  /// the reading-order start.
  static Rect largestVerticalPane(
    Size size,
    List<DisplayFeature> features,
    TextDirection direction,
  ) {
    final obstructions =
        features
            .map((feature) => feature.bounds)
            .where(
              (bounds) =>
                  bounds.height >= size.height * 0.5 && bounds.width > 0,
            )
            .toList()
          ..sort((a, b) => a.left.compareTo(b.left));
    if (obstructions.isEmpty) return Offset.zero & size;

    final panes = <Rect>[];
    var start = 0.0;
    for (final obstruction in obstructions) {
      if (obstruction.left > start) {
        panes.add(Rect.fromLTRB(start, 0, obstruction.left, size.height));
      }
      start = math.max(start, obstruction.right).toDouble();
    }
    if (start < size.width) {
      panes.add(Rect.fromLTRB(start, 0, size.width, size.height));
    }
    if (panes.isEmpty) return Offset.zero & size;

    panes.sort((a, b) {
      final widthCompare = b.width.compareTo(a.width);
      if (widthCompare != 0) return widthCompare;
      return direction == TextDirection.ltr
          ? a.left.compareTo(b.left)
          : b.right.compareTo(a.right);
    });
    return panes.first;
  }
}
