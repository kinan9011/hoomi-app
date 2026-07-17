import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../models/food_models.dart';

class FoodItemGridCard extends StatelessWidget {
  const FoodItemGridCard({
    super.key,
    required this.item,
    required this.onTap,
    required this.onMarkConsumed,
    required this.onDelete,
  });

  final FoodItemOut item;
  final VoidCallback onTap;
  final VoidCallback onMarkConsumed;
  final VoidCallback onDelete;

  bool get _isExpired {
    if (item.expiryDate == null) return false;
    return item.expiryDate!.isBefore(
      DateTime.now().copyWith(hour: 0, minute: 0, second: 0, millisecond: 0),
    );
  }

  bool get _isExpiringSoon {
    if (item.expiryDate == null) return false;
    final diff = item.expiryDate!.difference(DateTime.now()).inDays;
    return diff >= 0 && diff <= 3;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final colorScheme = theme.colorScheme;
    final hasIcon = item.icon.isNotEmpty;

    // Determine expiry styling
    Color? expiryColor = colors.inkMuted;
    FontWeight expiryWeight = FontWeight.normal;
    if (_isExpired) {
      expiryColor = colorScheme.error;
      expiryWeight = FontWeight.bold;
    } else if (_isExpiringSoon) {
      // Using a warm orange for warning
      expiryColor = Colors.orange.shade700;
      expiryWeight = FontWeight.w600;
    }

    return Card(
      elevation: 2,
      shadowColor: colorScheme.shadow.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
        side: BorderSide(
          color: _isExpired
              ? colorScheme.error.withOpacity(0.5)
              : colors.surfaceAlt.withOpacity(0.5),
          width: 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _isExpired
                          ? colorScheme.error.withOpacity(0.1)
                          : colors.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusXs,
                      ),
                    ),
                    child: Text(
                      hasIcon ? item.icon : '\u{1F37D}',
                      style: const TextStyle(fontSize: 24),
                    ),
                  ),
                  const Spacer(),
                  Material(
                    color: Colors.transparent,
                    child: PopupMenuButton<String>(
                      icon: Icon(
                        Icons.more_horiz,
                        size: 24,
                        color: colors.inkMuted,
                      ),
                      splashRadius: 20,
                      padding: EdgeInsets.zero,
                      tooltip: 'Item options',
                      onSelected: (v) {
                        if (v == 'consume') onMarkConsumed();
                        if (v == 'delete') onDelete();
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          value: 'consume',
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle_outline,
                                color: colorScheme.primary,
                                size: 20,
                              ),
                              const SizedBox(width: HoomiSpacing.sm),
                              const Text('Mark Consumed'),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(
                                Icons.delete_outline,
                                color: colorScheme.error,
                                size: 20,
                              ),
                              const SizedBox(width: HoomiSpacing.sm),
                              Text(
                                'Delete',
                                style: TextStyle(color: colorScheme.error),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                item.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              if (item.category != null) ...[
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surfaceAlt.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    item.category!.name,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colors.inkMuted,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
              const Spacer(),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.location!.name,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '${item.quantity} ${item.unit.name}',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (item.expiryDate != null) ...[
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(
                                _isExpired
                                    ? Icons.error_outline
                                    : (_isExpiringSoon
                                          ? Icons.warning_amber_rounded
                                          : Icons.event_available),
                                size: 14,
                                color: expiryColor,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  _isExpired
                                      ? 'Expired'
                                      : (_isExpiringSoon
                                            ? 'Exp soon'
                                            : 'Exp ${item.expiryDate!.toIso8601String().substring(0, 10)}'),
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: expiryColor,
                                    fontWeight: expiryWeight,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
