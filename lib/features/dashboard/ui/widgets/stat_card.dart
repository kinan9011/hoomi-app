import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/appearance_notifier.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/one_ui.dart';
import '../../../../l10n/app_localizations.dart';

/// One KPI tile on the dashboard (icon, label, big value, optional hint).
///
/// `value == null` renders a loading skeleton; [isLocked] blurs the content
/// behind an "upgrade to unlock" overlay. Fills the height its parent gives
/// it so tiles in a [StatCardGrid] row line up.
class StatCard extends ConsumerWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.hint,
    this.isLocked = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value; // null = loading skeleton
  final String? hint;
  final bool isLocked;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final cardPad = ref.watch(
      appearanceNotifierProvider.select((s) => s.density.cardPad),
    );
    final l10n = AppLocalizations.of(context)!;
    final radius = BorderRadius.circular(HoomiOneUi.mediumGridRadius);

    final semanticValue = isLocked
        ? l10n.upgradeToUnlock
        : value == null
        ? l10n.dashboardStatLoading
        : [value!, ?hint].join(', ');

    final content = Padding(
      padding: EdgeInsets.all(cardPad),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: colors.inkSoft),
          const SizedBox(height: HoomiSpacing.sm),
          Text(
            label,
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.inkMuted,
              fontWeight: FontWeight.w500,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: HoomiSpacing.xs),
          if (value == null)
            _Skeleton(colors: colors)
          else ...[
            // Numbers shrink to fit instead of being cut to "$13…".
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                value!,
                maxLines: 1,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: colors.ink,
                  letterSpacing: -0.5,
                ),
              ),
            ),
            if (hint != null) ...[
              const SizedBox(height: 2),
              Text(
                hint!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.inkMuted,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ],
      ),
    );

    return Semantics(
      container: true,
      button: onTap != null,
      label: label,
      value: semanticValue,
      hint: onTap != null ? l10n.semanticsOpenStatCard : null,
      onTap: onTap,
      excludeSemantics: true,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: radius,
          border: Border.all(color: colors.hairlineSoft),
          boxShadow: [
            BoxShadow(
              color: colors.ink.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: radius,
          clipBehavior: Clip.antiAlias,
          // passthrough: the grid's tight row height reaches the InkWell,
          // so the ripple and hit area cover the whole stretched tile.
          child: Stack(
            fit: StackFit.passthrough,
            children: [
              InkWell(onTap: onTap, child: content),
              if (isLocked)
                Positioned.fill(
                  child: IgnorePointer(child: _LockedOverlay(colors: colors)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LockedOverlay extends StatelessWidget {
  const _LockedOverlay({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: ColoredBox(
        color: colors.surface.withValues(alpha: 0.6),
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.sm),
          // Scales down rather than overflowing a short tile at large text.
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_outline, size: 24, color: colors.accent),
                const SizedBox(height: HoomiSpacing.xs),
                Text(
                  l10n.upgradeToUnlock,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: colors.accent,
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

class _Skeleton extends StatelessWidget {
  const _Skeleton({required this.colors});

  final HoomiColors colors;

  @override
  Widget build(BuildContext context) {
    final decoration = BoxDecoration(
      color: colors.surfaceAlt,
      borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 64, height: 24, decoration: decoration),
        const SizedBox(height: HoomiSpacing.xs),
        Container(width: 40, height: 12, decoration: decoration),
      ],
    );
  }
}

/// Responsive grid for [StatCard]s.
///
/// Picks the column count from the available width and the user's text
/// scale, so tiles never get narrow enough to wrap labels one letter per
/// line: one column on a 320dp phone at 200% text, two on phones, up to
/// [maxColumns] on tablets and desktop. Tiles in a row share one height.
class StatCardGrid extends ConsumerWidget {
  const StatCardGrid({super.key, required this.children, this.maxColumns = 4});

  final List<Widget> children;
  final int maxColumns;

  /// Narrowest a tile may get at 100% text scale.
  static const double minTileWidth = 132;

  /// Column count for [count] tiles in [maxWidth] at [textScale].
  @visibleForTesting
  static int columnsFor({
    required double maxWidth,
    required double gap,
    required double textScale,
    required int count,
    int maxColumns = 4,
  }) {
    final tile = minTileWidth * textScale.clamp(1.0, 2.0);
    var columns = ((maxWidth + gap) / (tile + gap)).floor().clamp(
      1,
      maxColumns,
    );
    if (columns > count) columns = count;
    // Avoid a lonely orphan (e.g. 4 tiles in 3 columns → 3 + 1).
    while (columns > 2 && count % columns != 0 && count % columns < 2) {
      columns--;
    }
    return columns < 1 ? 1 : columns;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (children.isEmpty) return const SizedBox.shrink();
    final gap = ref.watch(
      appearanceNotifierProvider.select((s) => s.density.gap),
    );
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = columnsFor(
          maxWidth: constraints.maxWidth,
          gap: gap,
          textScale: textScale,
          count: children.length,
          maxColumns: maxColumns,
        );
        final rows = <Widget>[];
        for (var start = 0; start < children.length; start += columns) {
          // A short last row stretches its tiles across the full width
          // rather than leaving an empty slot.
          final end = (start + columns).clamp(0, children.length);
          final rowChildren = <Widget>[
            for (var i = start; i < end; i++) ...[
              if (i > start) SizedBox(width: gap),
              Expanded(child: children[i]),
            ],
          ];
          if (rows.isNotEmpty) rows.add(SizedBox(height: gap));
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: rowChildren,
              ),
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: rows,
        );
      },
    );
  }
}
