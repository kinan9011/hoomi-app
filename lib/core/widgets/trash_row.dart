import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'glass/glass.dart';

/// One trashed entry (items trash and settings trash): thumb, [name],
/// [details], a countdown pill (warn at two days or less), then a tonal
/// Restore and Delete forever 8 px apart — beside the text from 600 px,
/// under it on phones and at large text.
///
/// With [onRestore] and [onDelete] both null the row has no actions (the
/// user can't manage the trash). [busy] swaps the actions for a spinner.
class TrashRow extends StatelessWidget {
  const TrashRow({
    super.key,
    required this.name,
    required this.hue,
    this.details = '',
    this.daysLeft,
    this.daysLeftSemantics,
    this.busy = false,
    this.onRestore,
    this.onDelete,
  });

  final String name;

  /// Thumb hue (the owning module's).
  final double hue;

  /// Second line (location, deletion date…); hidden when empty.
  final String details;

  /// Whole days until the purge, or null without an expiry.
  final int? daysLeft;

  /// What screen readers hear for the countdown pill; defaults to its text.
  final String? daysLeftSemantics;

  final bool busy;
  final VoidCallback? onRestore;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final days = daysLeft;
    final stacked =
        MediaQuery.sizeOf(context).width < 600 ||
        MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final restore = onRestore;
    final delete = onDelete;

    final Widget? actions = restore == null && delete == null
        ? null
        : busy
        ? const SizedBox.square(
            dimension: 44,
            child: Center(
              child: SizedBox.square(
                dimension: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (restore != null)
                Flexible(
                  child: HButton.tonal(
                    label: l10n.trashRestore,
                    onPressed: restore,
                  ),
                ),
              if (restore != null && delete != null) const SizedBox(width: 8),
              if (delete != null)
                HIconButton(
                  icon: Icons.delete_forever_rounded,
                  label: l10n.trashDeleteForever,
                  onPressed: delete,
                ),
            ],
          );

    return HRow(
      leading: HThumb(icon: Icons.inventory_2_rounded, hue: hue, size: 44),
      title: Text(name),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (details.isNotEmpty)
            Text(details, maxLines: 2, overflow: TextOverflow.ellipsis),
          if (days != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Semantics(
                label: daysLeftSemantics ?? l10n.trashDaysLeft(days),
                excludeSemantics: true,
                child: HPill(
                  icon: Icons.schedule_rounded,
                  label: l10n.trashDaysLeft(days),
                  tone: days <= 2 ? HTone.warn : HTone.info,
                ),
              ),
            ),
          if (stacked && actions != null)
            Padding(padding: const EdgeInsets.only(top: 10), child: actions),
        ],
      ),
      trailing: stacked ? null : actions,
    );
  }
}
