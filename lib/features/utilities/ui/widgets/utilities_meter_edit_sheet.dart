import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_meter_form_controller.dart';
import '../../models/utilities_models.dart';
import 'utilities_meter_card.dart';

class UtilitiesMeterEditSheet extends ConsumerStatefulWidget {
  const UtilitiesMeterEditSheet({super.key, required this.meter});

  final MeterOut meter;

  @override
  ConsumerState<UtilitiesMeterEditSheet> createState() =>
      _UtilitiesMeterEditSheetState();
}

class _UtilitiesMeterEditSheetState
    extends ConsumerState<UtilitiesMeterEditSheet> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.meter.name,
  );
  late final TextEditingController _unitController = TextEditingController(
    text: widget.meter.unit,
  );
  late final TextEditingController _meterNumberController =
      TextEditingController(text: widget.meter.meterNumber ?? '');
  late final TextEditingController _notesController = TextEditingController(
    text: widget.meter.notes,
  );
  late final TextEditingController _iconController = TextEditingController(
    text: widget.meter.icon ?? '',
  );
  late MeterType _type = widget.meter.type;
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _unitController.dispose();
    _meterNumberController.dispose();
    _notesController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  Future<void> _submit(AppLocalizations l10n) async {
    final name = _nameController.text.trim();
    final unit = _unitController.text.trim();
    if (name.isEmpty || unit.isEmpty) return;
    setState(() => _submitting = true);
    final messenger = ScaffoldMessenger.of(context);
    final meterNumber = _meterNumberController.text.trim();
    final icon = _iconController.text.trim();
    try {
      await ref
          .read(utilitiesMeterFormControllerProvider.notifier)
          .updateMeter(
            widget.meter.id,
            MeterUpdate(
              name: name,
              type: _type,
              unit: unit,
              icon: icon.isEmpty ? null : icon,
              meterNumber: meterNumber.isEmpty ? null : meterNumber,
              notes: _notesController.text.trim(),
              active: widget.meter.active,
            ),
          );
      if (!mounted) return;
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesMeterUpdatedSuccess)),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.utilitiesMeterSaveError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    return Padding(
      padding: EdgeInsets.only(
        left: HoomiSpacing.lg,
        right: HoomiSpacing.lg,
        top: HoomiSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + HoomiSpacing.lg,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.utilitiesEditMeterLabel,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _nameController,
              enabled: !_submitting,
              maxLength: 255,
              decoration: InputDecoration(
                labelText: l10n.utilitiesMeterNameLabel,
                isDense: true,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            DropdownButtonFormField<MeterType>(
              initialValue: _type,
              decoration: const InputDecoration(
                labelText: 'Type',
                isDense: true,
              ),
              items: MeterType.values
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Text(meterTypeLabel(l10n, type)),
                    ),
                  )
                  .toList(),
              onChanged: _submitting
                  ? null
                  : (type) {
                      if (type == null) return;
                      setState(() => _type = type);
                    },
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _unitController,
              enabled: !_submitting,
              decoration: InputDecoration(
                labelText: l10n.utilitiesMeterUnitLabel,
                isDense: true,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _meterNumberController,
              enabled: !_submitting,
              maxLength: 64,
              decoration: const InputDecoration(
                labelText: 'Meter number',
                isDense: true,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _iconController,
              enabled: !_submitting,
              decoration: const InputDecoration(
                labelText: 'Icon override',
                isDense: true,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextField(
              controller: _notesController,
              enabled: !_submitting,
              maxLength: 500,
              maxLines: 2,
              decoration: InputDecoration(
                labelText: l10n.utilitiesMeterNotesLabel,
                isDense: true,
              ),
            ),
            const SizedBox(height: HoomiSpacing.lg),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _submitting
                        ? null
                        : () => Navigator.pop(context),
                    child: Text(l10n.utilitiesInlineCancelAction),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.md),
                Expanded(
                  child: FilledButton(
                    onPressed: _submitting ? null : () => _submit(l10n),
                    child: Text(
                      _submitting
                          ? l10n.utilitiesContractSaving
                          : l10n.utilitiesSaveChanges,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
