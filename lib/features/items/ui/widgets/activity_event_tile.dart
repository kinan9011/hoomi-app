import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/meta_chip.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';
import 'condition_entry_tile.dart';

/// Renders one `GET /items/{id}/activity` row. The backend `event_type` enum
/// is lowercase snake_case: created, deleted, field_change, move,
/// condition_change, lend, return.
class ActivityEventTile extends StatelessWidget {
  const ActivityEventTile({super.key, required this.entry});

  final ActivityLogEntry entry;

  static String fieldLabel(AppLocalizations l10n, String? field) {
    return switch (field) {
      'name' => l10n.name,
      'description' => l10n.itemFormDescriptionLabel,
      'quantity' => l10n.itemFormQuantityLabel,
      'insured' => l10n.itemFormInsuredLabel,
      'archived' => l10n.itemFormArchivedLabel,
      'serial_number' => l10n.itemFormSerialNumberLabel,
      'model_number' => l10n.itemFormModelNumberLabel,
      'manufacturer' => l10n.itemFormManufacturerLabel,
      'notes' => l10n.itemFormNotesLabel,
      'purchase_from' => l10n.itemFormPurchaseFromLabel,
      'purchase_price' => l10n.itemFormPurchasePriceLabel,
      null || '' => l10n.itemDetailActivityUnknownField,
      _ => field,
    };
  }

  static String _value(AppLocalizations l10n, String? value) =>
      (value == null || value.isEmpty)
      ? l10n.itemDetailActivityEmptyValue
      : value;

  static String _condition(AppLocalizations l10n, String? value) =>
      (value == null || value.isEmpty)
      ? l10n.itemDetailActivityEmptyValue
      : ConditionEntryTile.conditionLabel(l10n, value);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final dateFormat = DateFormat.yMMMd(
      Localizations.localeOf(context).toLanguageTag(),
    ).add_jm();

    final (
      IconData icon,
      String label,
      Color color,
    ) = switch (entry.eventType) {
      'created' => (
        Icons.add_circle_outline,
        l10n.itemDetailActivityCreated,
        colors.success,
      ),
      'deleted' => (
        Icons.delete_outline,
        l10n.itemDetailActivityDeleted,
        colors.danger,
      ),
      'field_change' => (
        Icons.edit_outlined,
        l10n.itemDetailActivityEdited,
        colors.inkMuted,
      ),
      'move' => (Icons.swap_horiz, l10n.itemDetailActivityMoved, colors.accent),
      'condition_change' => (
        Icons.fact_check_outlined,
        l10n.itemDetailActivityCondition,
        colors.warning,
      ),
      'lend' => (Icons.call_made, l10n.itemDetailActivityLent, colors.accent),
      'return' => (
        Icons.call_received,
        l10n.lendingStatusReturned,
        colors.success,
      ),
      _ => (Icons.history, entry.eventType, colors.inkMuted),
    };

    final description = switch (entry.eventType) {
      'created' => l10n.itemDetailActivityCreatedBody,
      'deleted' => l10n.itemDetailActivityDeletedBody,
      'field_change' => l10n.itemDetailActivityFieldChangedBody(
        fieldLabel(l10n, entry.fieldName),
        _value(l10n, entry.oldValue),
        _value(l10n, entry.newValue),
      ),
      'move' => l10n.itemDetailActivityMovedBody(
        _value(l10n, entry.oldValue),
        _value(l10n, entry.newValue),
      ),
      'condition_change' => l10n.itemDetailActivityConditionBody(
        _condition(l10n, entry.oldValue),
        _condition(l10n, entry.newValue),
      ),
      'lend' => l10n.itemDetailActivityLentBody,
      'return' => l10n.itemDetailActivityReturnedBody,
      _ => entry.newValue ?? '',
    };

    // Pill + timestamp sit under the description (not in `leading`) so the
    // text keeps the full row width on narrow screens.
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color),
      title: Text(description),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: HoomiSpacing.xs),
        child: Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            HoomiStatusPill(label: label, color: color),
            if (entry.createdAt != null)
              Text(dateFormat.format(entry.createdAt!.toLocal())),
          ],
        ),
      ),
    );
  }
}
