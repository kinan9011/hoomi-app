import 'package:flutter/material.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/theme/hoomi_glass.dart';
import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/shopping_models.dart';
import 'shopping_sse_indicator.dart';

/// Progress card under the list title (`hoomi-screens2.jsx:93`): "N of M in
/// the cart", "N to go", the bar, the lifecycle status (when not active) and
/// the live-sync pill.
class ShoppingDetailHeader extends StatelessWidget {
  const ShoppingDetailHeader({
    super.key,
    required this.list,
    required this.isSseConnected,
    required this.connectedUsers,
    this.checked,
    this.total,
  });

  final ShoppingListOut? list;
  final bool isSseConnected;
  final int connectedUsers;

  /// Counts from the loaded items, so optimistic checks move the bar at
  /// once; default to the list's server counters.
  final int? checked;
  final int? total;

  @override
  Widget build(BuildContext context) {
    final g = context.glass;
    final l10n = AppLocalizations.of(context)!;
    final list = this.list;
    final total = this.total ?? list?.itemCount ?? 0;
    final done = (checked ?? list?.checkedCount ?? 0).clamp(0, total);
    final status = list?.status;
    final showStatus = status != null && status != ShoppingListStatus.active;

    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 8,
            runSpacing: 2,
            children: [
              Text(
                l10n.shopHomeInCart(done, total),
                style: hText(context, 15, weight: FontWeight.w800),
              ),
              Text(
                l10n.shopListToGo(total - done),
                style: hText(
                  context,
                  15,
                  weight: FontWeight.w800,
                  color: g.inkSoft,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          HBar(value: total == 0 ? 0 : done / total, hue: 25),
          if (showStatus || isSseConnected) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                if (showStatus)
                  HPill(
                    icon: _statusIcon(status),
                    label: _statusLabel(l10n, status),
                    tone: status == ShoppingListStatus.completed
                        ? HTone.ok
                        : HTone.info,
                  ),
                ShoppingSSEIndicator(
                  isSseConnected: isSseConnected,
                  connectedUsers: connectedUsers,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  static IconData _statusIcon(ShoppingListStatus status) => switch (status) {
    ShoppingListStatus.active => Icons.radio_button_checked,
    ShoppingListStatus.completed => Icons.task_alt,
    ShoppingListStatus.archived => Icons.archive_outlined,
  };

  static String _statusLabel(
    AppLocalizations l10n,
    ShoppingListStatus status,
  ) => switch (status) {
    ShoppingListStatus.active => l10n.shoppingListTabActive,
    ShoppingListStatus.completed => l10n.shoppingListTabCompleted,
    ShoppingListStatus.archived => l10n.shoppingListTabArchived,
  };
}
