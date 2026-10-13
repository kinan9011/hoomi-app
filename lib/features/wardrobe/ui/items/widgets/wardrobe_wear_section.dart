// Log-wear + today count + cost-per-wear (task 8). Rebuild/admin
// (`POST /wear/rebuild`) is deliberately not exposed here — it stays
// owner-gated and out of normal quick actions per the plan.

import 'package:flutter/material.dart';

import '../../../../../core/theme/hoomi_colors.dart';
import '../../../../../core/theme/hoomi_spacing.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../models/wardrobe_core_models.dart';
import '../wardrobe_item_format.dart';

class WardrobeWearSection extends StatelessWidget {
  const WardrobeWearSection({
    super.key,
    required this.todayWornCount,
    required this.costPerWearRow,
    required this.canManage,
    required this.onLogWear,
  });

  final int? todayWornCount;
  final WardrobeCostPerWearRow? costPerWearRow;
  final bool canManage;
  final Future<bool> Function(WardrobeWearRequest request) onLogWear;

  Future<void> _openLogWearDialog(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final request = await showDialog<WardrobeWearRequest>(
      context: context,
      builder: (dialogContext) => _LogWearDialog(l10n: l10n),
    );
    if (request == null || !context.mounted) return;

    final ok = await onLogWear(request);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text(
            ok
                ? l10n.wardrobeDetailWearLogSuccess
                : l10n.wardrobeDetailWearLogError,
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colors = theme.extension<HoomiColors>()!;
    final locale = Localizations.localeOf(context).toString();
    final row = costPerWearRow;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wrap (not Row + Expanded) so the count text never gets squeezed
        // into a sliver next to the button on narrow screens / large text.
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: HoomiSpacing.sm,
          runSpacing: HoomiSpacing.sm,
          children: [
            Text(
              l10n.wardrobeDetailWearTodayCount(todayWornCount ?? 0),
              style: theme.textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            // Logging a wear is owner-only server-side (wear.md).
            if (canManage)
              FilledButton.icon(
                onPressed: () => _openLogWearDialog(context),
                icon: const Icon(Icons.checkroom_outlined),
                label: Text(l10n.wardrobeDetailLogWearAction),
              ),
          ],
        ),
        const SizedBox(height: HoomiSpacing.md),
        Text(
          l10n.wardrobeDetailCostPerWearSection,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: HoomiSpacing.xs),
        if (row == null || row.costPerWearMinor == null)
          Text(
            l10n.wardrobeDetailCostPerWearUnavailable,
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.inkSoft),
          )
        else
          Text(
            formatWardrobeMoney(row.costPerWearMinor, row.currency, locale) ??
                l10n.wardrobeDetailCostPerWearUnavailable,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );
  }
}

class _LogWearDialog extends StatefulWidget {
  const _LogWearDialog({required this.l10n});

  final AppLocalizations l10n;

  @override
  State<_LogWearDialog> createState() => _LogWearDialogState();
}

class _LogWearDialogState extends State<_LogWearDialog> {
  final _occasionController = TextEditingController();
  final _notesController = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _occasionController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = widget.l10n;
    return AlertDialog(
      title: Text(l10n.wardrobeDetailLogWearAction),
      scrollable: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _occasionController,
            decoration: InputDecoration(
              labelText: l10n.wardrobeDetailWearOccasionLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextField(
            controller: _notesController,
            minLines: 1,
            maxLines: 3,
            decoration: InputDecoration(
              labelText: l10n.wardrobeDetailWearNotesLabel,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Text(l10n.wardrobeDetailWearRatingLabel),
          Wrap(
            children: [
              for (var star = 1; star <= 5; star++)
                IconButton(
                  tooltip: l10n.wardrobeDetailWearRateSemantics(star),
                  isSelected: star <= _rating,
                  onPressed: () =>
                      setState(() => _rating = _rating == star ? 0 : star),
                  icon: Icon(star <= _rating ? Icons.star : Icons.star_border),
                ),
            ],
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(
            WardrobeWearRequest(
              occasion: _occasionController.text.trim().isEmpty
                  ? null
                  : _occasionController.text.trim(),
              notes: _notesController.text.trim().isEmpty
                  ? null
                  : _notesController.text.trim(),
              rating: _rating == 0 ? null : _rating,
            ),
          ),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
