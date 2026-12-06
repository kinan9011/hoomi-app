import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import 'shopping_detail_item_tile.dart' show ShoppingCheckBox;

/// Trip-mode `Check` row (`hoomi-screens2.jsx:80`): a 64 px one-handed tap
/// target with the 30 px rounded check, the name (struck through when
/// checked) and the quantity.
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
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final localizedQuantity = NumberFormat.decimalPattern(
      locale,
    ).format(quantity);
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
          child: InkWell(
            onTap: isEnabled ? onToggle : null,
            borderRadius: BorderRadius.circular(14),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 64),
              child: Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 8),
                child: Row(
                  children: [
                    SizedBox.square(
                      dimension: 30,
                      child: isUpdating
                          ? const Center(
                              child: SizedBox.square(
                                dimension: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : ShoppingCheckBox(checked: checked),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        name,
                        style:
                            hText(
                              context,
                              16.5,
                              weight: FontWeight.w700,
                              color: checked ? g.inkMuted : g.ink,
                            ).copyWith(
                              decoration: checked
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                      ),
                    ),
                    if (quantity > 0) ...[
                      const SizedBox(width: 8),
                      Text(
                        quantityLabel,
                        style: hText(
                          context,
                          14,
                          weight: FontWeight.w600,
                          color: g.inkSoft,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
