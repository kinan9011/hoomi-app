import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/hoomi_card.dart';
import '../../../../core/widgets/loading_view.dart';

/// Card frame shared by the module widgets on the dashboard (pantry,
/// shopping, recipes, utilities): an accent icon, a title that wraps instead
/// of collapsing, an optional header action, then [child].
class DashboardModuleCard extends StatelessWidget {
  const DashboardModuleCard({
    super.key,
    required this.icon,
    required this.title,
    required this.child,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final Widget child;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final action = actionLabel;

    return HoomiCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(icon, color: colors.accent, size: 20),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              if (action != null && onAction != null) ...[
                const SizedBox(width: HoomiSpacing.xs),
                Flexible(
                  child: TextButton(
                    onPressed: onAction,
                    style: TextButton.styleFrom(
                      foregroundColor: colors.accent,
                      minimumSize: const Size(48, 48),
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: HoomiSpacing.sm,
                      ),
                    ),
                    child: Text(
                      action,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          child,
        ],
      ),
    );
  }
}

/// Compact empty/info state for a dashboard card: icon + message, with an
/// optional call to action underneath.
class DashboardCardMessage extends StatelessWidget {
  const DashboardCardMessage({
    super.key,
    required this.icon,
    required this.message,
    this.actionLabel,
    this.actionIcon = Icons.add,
    this.onAction,
    this.iconColor,
  });

  final IconData icon;
  final String message;
  final String? actionLabel;
  final IconData actionIcon;
  final VoidCallback? onAction;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final action = actionLabel;

    return Container(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      decoration: BoxDecoration(
        color: colors.surfaceAlt,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: Icon(icon, color: iconColor ?? colors.inkMuted),
              ),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(
                child: Text(
                  message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.inkSoft,
                  ),
                ),
              ),
            ],
          ),
          if (action != null && onAction != null) ...[
            const SizedBox(height: HoomiSpacing.sm),
            TextButton.icon(
              onPressed: onAction,
              style: TextButton.styleFrom(
                foregroundColor: colors.accent,
                minimumSize: const Size(48, 48),
              ),
              icon: Icon(actionIcon, size: 18),
              label: Text(action),
            ),
          ],
        ],
      ),
    );
  }
}

/// Fixed-height spinner so a loading card does not jump in height.
class DashboardCardLoading extends StatelessWidget {
  const DashboardCardLoading({super.key, this.height = 96});

  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height, child: const LoadingView());
  }
}
