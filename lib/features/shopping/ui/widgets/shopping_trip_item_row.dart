import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class ShoppingTripItemRow extends StatelessWidget {
  const ShoppingTripItemRow({
    super.key,
    required this.name,
    required this.quantity,
    required this.unit,
    required this.checked,
    required this.onToggle,
    this.enabled = true,
    this.isUpdating = false,
  });

  final String name;
  final int quantity;
  final String unit;
  final bool checked;
  final VoidCallback onToggle;
  final bool enabled;
  final bool isUpdating;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final localizedQuantity = NumberFormat.decimalPattern(locale).format(
      quantity,
    );
    final quantityLabel = l10n.shoppingTripItemQuantity(
      localizedQuantity,
      l10n.foodUnitName(unit),
    );
    final semanticLabel = quantity > 0
        ? l10n.shoppingTripItemSemantic(name, quantityLabel)
        : name;
    final isEnabled = enabled && !isUpdating;
    final animationDuration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 120);

    return Semantics(
      enabled: isEnabled,
      checked: checked,
      label: semanticLabel,
      value: isUpdating ? l10n.shoppingTripItemUpdating : null,
      onTap: isEnabled ? onToggle : null,
      child: ExcludeSemantics(
        child: AnimatedOpacity(
          duration: animationDuration,
          opacity: isEnabled || isUpdating ? 1 : 0.55,
          child: Material(
            color: checked
                ? theme.colorScheme.surfaceContainerLow
                : Colors.transparent,
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: isEnabled ? onToggle : null,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 64),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(
                    HoomiSpacing.sm,
                    HoomiSpacing.xs,
                    HoomiSpacing.md,
                    HoomiSpacing.xs,
                  ),
                  child: Row(
                    children: [
                      SizedBox.square(
                        dimension: 48,
                        child: Center(
                          child: isUpdating
                              ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                              : Checkbox(
                            value: checked,
                            onChanged: isEnabled
                                ? (_) => onToggle()
                                : null,
                          ),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              name,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                decoration: checked
                                    ? TextDecoration.lineThrough
                                    : null,
                                color: checked
                                    ? colors.inkMuted
                                    : colors.ink,
                              ),
                            ),
                            if (quantity > 0) ...[
                              const SizedBox(height: 2),
                              Text(
                                quantityLabel,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color:
                                  theme.colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}