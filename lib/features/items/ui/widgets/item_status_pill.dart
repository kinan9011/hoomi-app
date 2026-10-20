import 'package:flutter/material.dart';

import '../../../../core/widgets/glass/glass.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

/// Item status pill (`StatusPill` / `HSTATUS`, `hoomi-core.jsx:64-68`).
///
/// Lent wins over service due, which wins over a warranty ending within 30
/// days. Renders nothing when no status applies or the caller lacks the data
/// (the list model only carries the warranty date).
class ItemStatusPill extends StatelessWidget {
  const ItemStatusPill({
    super.key,
    this.lentTo,
    this.serviceDue = false,
    this.warrantyExpires,
    this.now,
  });

  ItemStatusPill.summary(ItemSummary item, {super.key, this.now})
    : lentTo = null,
      serviceDue = false,
      warrantyExpires = item.warrantyExpires;

  /// Borrower name while the item is lent out.
  final String? lentTo;
  final bool serviceDue;
  final DateTime? warrantyExpires;

  /// Clock override for tests.
  final DateTime? now;

  /// Whether [expires] falls within the next 30 days (and has not passed).
  static bool warrantyEndsSoon(DateTime? expires, [DateTime? now]) {
    if (expires == null) return false;
    final today = DateUtils.dateOnly(now ?? DateTime.now());
    final days = DateUtils.dateOnly(expires).difference(today).inDays;
    return days >= 0 && days <= 30;
  }

  /// Whether the pill shows anything; hosts use it to skip the spacing
  /// around an empty pill.
  bool get hasStatus =>
      lentTo != null || serviceDue || warrantyEndsSoon(warrantyExpires, now);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    if (lentTo != null) {
      return HPill(
        label: l10n.itemStatusLentTo(lentTo!),
        tone: HTone.info,
        icon: Icons.handshake_rounded,
      );
    }
    if (serviceDue) {
      return HPill(
        label: l10n.itemStatusServiceDue,
        tone: HTone.warn,
        icon: Icons.build_rounded,
      );
    }
    if (warrantyEndsSoon(warrantyExpires, now)) {
      return HPill(
        label: l10n.itemStatusWarrantySoon,
        tone: HTone.warn,
        icon: Icons.verified_user_rounded,
      );
    }
    return const SizedBox.shrink();
  }
}
