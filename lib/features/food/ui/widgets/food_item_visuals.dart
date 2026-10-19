import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_quantity_format.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/utils/calendar_days.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/food_models.dart';

/// Building blocks shared by the food list card, grid card, table rows and
/// the dashboard expiry rows, so expiry wording/colours and the item actions
/// stay identical everywhere.

enum FoodExpiryLevel { none, expired, today, tomorrow, soon, later }

/// How an item's expiry date reads: calendar-day bucket, label and icon.
@immutable
class FoodExpiryInfo {
  const FoodExpiryInfo._(this.level, this.label, this.icon);

  factory FoodExpiryInfo.of(
    BuildContext context,
    DateTime? expiryDate, {
    DateTime? now,
  }) {
    final l10n = AppLocalizations.of(context)!;
    if (expiryDate == null) {
      return FoodExpiryInfo._(
        FoodExpiryLevel.none,
        l10n.foodNoExpiry,
        Icons.event_outlined,
      );
    }
    final days = daysUntilExpiry(expiryDate, now ?? DateTime.now());
    if (days < 0) {
      return FoodExpiryInfo._(
        FoodExpiryLevel.expired,
        l10n.foodBatchExpired,
        Icons.event_busy_outlined,
      );
    }
    if (days == 0) {
      return FoodExpiryInfo._(
        FoodExpiryLevel.today,
        l10n.foodBatchExpiresToday,
        Icons.warning_amber_rounded,
      );
    }
    if (days == 1) {
      return FoodExpiryInfo._(
        FoodExpiryLevel.tomorrow,
        l10n.foodBatchExpiresTomorrow,
        Icons.schedule_outlined,
      );
    }
    if (days <= 7) {
      return FoodExpiryInfo._(
        FoodExpiryLevel.soon,
        l10n.foodBatchExpiresInDays(days),
        Icons.schedule_outlined,
      );
    }
    final locale = Localizations.localeOf(context).toString();
    return FoodExpiryInfo._(
      FoodExpiryLevel.later,
      l10n.foodBatchExpiresOn(DateFormat.yMMMd(locale).format(expiryDate)),
      Icons.event_available_outlined,
    );
  }

  final FoodExpiryLevel level;
  final String label;
  final IconData icon;

  bool get isExpired => level == FoodExpiryLevel.expired;

  /// Foreground/background pair for filled badges (theme-aware).
  ({Color foreground, Color background}) containerColors(ColorScheme scheme) {
    return switch (level) {
      FoodExpiryLevel.expired => (
        foreground: scheme.onErrorContainer,
        background: scheme.errorContainer,
      ),
      FoodExpiryLevel.today ||
      FoodExpiryLevel.tomorrow ||
      FoodExpiryLevel.soon => (
        foreground: scheme.onTertiaryContainer,
        background: scheme.tertiaryContainer,
      ),
      FoodExpiryLevel.later => (
        foreground: scheme.onSecondaryContainer,
        background: scheme.secondaryContainer,
      ),
      FoodExpiryLevel.none => (
        foreground: scheme.onSurfaceVariant,
        background: scheme.surfaceContainerHighest,
      ),
    };
  }

  /// Text colour for inline (unfilled) labels; darkened in light mode so the
  /// semantic hues keep AA contrast on light surfaces.
  Color tone(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final base = switch (level) {
      FoodExpiryLevel.expired => colors.danger,
      FoodExpiryLevel.today ||
      FoodExpiryLevel.tomorrow ||
      FoodExpiryLevel.soon => colors.warning,
      FoodExpiryLevel.later => colors.success,
      FoodExpiryLevel.none => colors.inkMuted,
    };
    if (level == FoodExpiryLevel.none) return base;
    return Theme.of(context).brightness == Brightness.light
        ? Color.lerp(base, colors.ink, 0.58)!
        : base;
  }
}

/// Filled pill with the item's expiry state.
class FoodExpiryBadge extends StatelessWidget {
  const FoodExpiryBadge({super.key, required this.expiryDate});

  final DateTime? expiryDate;

  @override
  Widget build(BuildContext context) {
    final info = FoodExpiryInfo.of(context, expiryDate);
    final palette = info.containerColors(Theme.of(context).colorScheme);
    return HoomiStatusPill(
      icon: info.icon,
      label: info.label,
      foreground: palette.foreground,
      background: palette.background,
    );
  }
}

/// Emoji icon or first-letter monogram in a rounded tile.
class FoodItemAvatar extends StatelessWidget {
  const FoodItemAvatar({super.key, required this.item, this.size = 52});

  final FoodItemOut item;
  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final expired = FoodExpiryInfo.of(context, item.expiryDate).isExpired;
    final icon = item.icon.trim();
    final name = item.name.trim();
    final imageURL = item.imageURL.trim();

    // Fixed-size tile, so keep the glyph from scaling out of it at 2x text.
    final glyph = MediaQuery.withNoTextScaling(
      child: Text(
        icon.isNotEmpty
            ? icon
            : (name.isEmpty ? '?' : name.characters.first.toUpperCase()),
        style: icon.isNotEmpty
            ? TextStyle(fontSize: size * 0.5)
            : theme.textTheme.titleLarge?.copyWith(
                color: expired
                    ? scheme.onErrorContainer
                    : scheme.onPrimaryContainer,
                fontWeight: FontWeight.w800,
              ),
      ),
    );

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: expired ? scheme.errorContainer : scheme.primaryContainer,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      // Decorative: the name is announced by the card.
      child: ExcludeSemantics(
        child: imageURL.isEmpty
            ? glyph
            : Image.network(
                imageURL,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => glyph,
              ),
      ),
    );
  }
}

/// One-line heading that scales down to fit instead of breaking a single
/// long word ("Lebensmittel", "Filter") across lines at 2x text.
class FoodHeading extends StatelessWidget {
  const FoodHeading(this.text, {super.key, this.style});

  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: AlignmentDirectional.centerStart,
        child: Text(text, maxLines: 1, style: style),
      ),
    );
  }
}

/// Icon + single-line ellipsized label.
class FoodMetaLine extends StatelessWidget {
  const FoodMetaLine({
    super.key,
    required this.icon,
    required this.label,
    this.color,
  });

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final effective = color ?? theme.colorScheme.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 16, color: effective),
        const SizedBox(width: HoomiSpacing.xs),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodySmall?.copyWith(color: effective),
          ),
        ),
      ],
    );
  }
}

enum _FoodItemAction { consume, delete }

/// Overflow menu with "Mark consumed" / "Delete"; shows a spinner while busy.
class FoodItemActionsMenu extends StatelessWidget {
  const FoodItemActionsMenu({
    super.key,
    this.onMarkConsumed,
    this.onDelete,
    this.isBusy = false,
    this.icon = Icons.more_vert,
  });

  final VoidCallback? onMarkConsumed;
  final VoidCallback? onDelete;
  final bool isBusy;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    if (isBusy) {
      return const SizedBox.square(
        dimension: 48,
        child: Center(
          child: SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }
    if (onMarkConsumed == null && onDelete == null) {
      return const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context)!;
    final error = Theme.of(context).colorScheme.error;
    return PopupMenuButton<_FoodItemAction>(
      tooltip: l10n.foodItemOptions,
      icon: Icon(icon),
      onSelected: (action) => switch (action) {
        _FoodItemAction.consume => onMarkConsumed?.call(),
        _FoodItemAction.delete => onDelete?.call(),
      },
      itemBuilder: (context) => <PopupMenuEntry<_FoodItemAction>>[
        if (onMarkConsumed != null)
          PopupMenuItem<_FoodItemAction>(
            value: _FoodItemAction.consume,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.check_circle_outline),
              title: Text(l10n.markConsumed),
              dense: true,
            ),
          ),
        if (onDelete != null)
          PopupMenuItem<_FoodItemAction>(
            value: _FoodItemAction.delete,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.delete_outline, color: error),
              title: Text(l10n.delete, style: TextStyle(color: error)),
              dense: true,
            ),
          ),
      ],
    );
  }
}

/// Whether a card title squeezed to [titleWidth] would hold fewer than ~10
/// characters at the current text scale — then cards stack the avatar and
/// actions above a full-width title instead of breaking the name per letter.
bool foodCardShouldStack(BuildContext context, double titleWidth) {
  final textScale = MediaQuery.textScalerOf(context).scale(1);
  return titleWidth < 100 * textScale;
}

/// Localized "2.5 L" style quantity.
String foodQuantityLabel(BuildContext context, FoodItemOut item) =>
    formatPantryAmount(context, item.quantity, item.unit);

/// Screen-reader summary for an item card/row.
String foodItemSemanticsLabel(BuildContext context, FoodItemOut item) {
  final expiry = FoodExpiryInfo.of(context, item.expiryDate);
  return '${item.name}, ${foodQuantityLabel(context, item)}, ${expiry.label}';
}
