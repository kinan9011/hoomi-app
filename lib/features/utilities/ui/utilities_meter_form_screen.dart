import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_meter_form_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';

/// Predefined icon pool for the icon picker (12 icons).
const _iconPool = [
  Icons.bolt,
  Icons.local_fire_department,
  Icons.water_drop,
  Icons.thermostat,
  Icons.devices_other,
  Icons.electric_meter,
  Icons.gas_meter,
  Icons.heat_pump,
  Icons.solar_power,
  Icons.wind_power,
  Icons.battery_charging_full,
  Icons.power,
];

/// Create and edit form for utility meters.
class UtilitiesMeterFormScreen extends ConsumerStatefulWidget {
  const UtilitiesMeterFormScreen({super.key, this.meterId});

  final String? meterId;

  @override
  ConsumerState<UtilitiesMeterFormScreen> createState() =>
      _UtilitiesMeterFormScreenState();
}

class _UtilitiesMeterFormScreenState
    extends ConsumerState<UtilitiesMeterFormScreen> {
  final _nameController = TextEditingController();
  final _unitController = TextEditingController();
  final _notesController = TextEditingController();
  final _nameFocus = FocusNode();
  final _unitFocus = FocusNode();

  MeterType? _selectedType;
  IconData _selectedIcon = Icons.bolt;
  String? _nameError;
  String? _unitError;
  String? _typeError;
  bool _hasAttemptedSubmit = false;

  bool get _isEdit => widget.meterId != null;

  @override
  void initState() {
    super.initState();

    _nameFocus.addListener(() {
      if (!_nameFocus.hasFocus && _hasAttemptedSubmit) {
        _validateName();
      } else if (!_nameFocus.hasFocus && _nameController.text.isNotEmpty) {
        _validateName();
      } else if (!_nameFocus.hasFocus) {
        final l10n = AppLocalizations.of(context)!;
        if (_nameController.text.trim().isEmpty) {
          setState(() => _nameError = l10n.utilitiesMeterNameRequired);
        }
      }
    });

    _unitFocus.addListener(() {
      if (!_unitFocus.hasFocus) {
        final l10n = AppLocalizations.of(context)!;
        if (_unitController.text.trim().isEmpty) {
          setState(() => _unitError = l10n.utilitiesMeterUnitRequired);
        } else {
          setState(() => _unitError = null);
        }
      }
    });

    if (_isEdit) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadMeter());
    }
  }

  Future<void> _loadMeter() async {
    try {
      final meter = await ref
          .read(utilitiesRepositoryProvider)
          .fetchMeter(widget.meterId!);
      if (!mounted) return;
      setState(() {
        _nameController.text = meter.name;
        _unitController.text = meter.unit;
        _notesController.text = meter.notes;
        _selectedType = meter.type;
        _selectedIcon = meterTypeIcon(meter.type);
      });
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.utilitiesMeterSaveError),
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _unitController.dispose();
    _notesController.dispose();
    _nameFocus.dispose();
    _unitFocus.dispose();
    super.dispose();
  }

  void _validateName() {
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _nameError = _nameController.text.trim().isEmpty
          ? l10n.utilitiesMeterNameRequired
          : null;
    });
  }

  bool _validateAll() {
    final l10n = AppLocalizations.of(context)!;
    final nameErr = _nameController.text.trim().isEmpty
        ? l10n.utilitiesMeterNameRequired
        : null;
    final unitErr = _unitController.text.trim().isEmpty
        ? l10n.utilitiesMeterUnitRequired
        : null;
    final typeErr =
        _selectedType == null ? l10n.utilitiesMeterTypeRequired : null;
    setState(() {
      _nameError = nameErr;
      _unitError = unitErr;
      _typeError = typeErr;
    });
    return nameErr == null && unitErr == null && typeErr == null;
  }

  Future<void> _submit() async {
    _hasAttemptedSubmit = true;
    if (!_validateAll()) return;

    final l10n = AppLocalizations.of(context)!;
    final formController =
        ref.read(utilitiesMeterFormControllerProvider.notifier);

    try {
      if (_isEdit) {
        await formController.updateMeter(
          widget.meterId!,
          MeterUpdate(
            name: _nameController.text.trim(),
            type: _selectedType,
            unit: _unitController.text.trim(),
            notes: _notesController.text.trim(),
          ),
        );
      } else {
        await formController.createMeter(
          MeterCreate(
            name: _nameController.text.trim(),
            type: _selectedType!,
            unit: _unitController.text.trim(),
            notes: _notesController.text.trim(),
          ),
        );
      }
      if (!mounted) return;
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEdit
                ? l10n.utilitiesMeterUpdatedSuccess
                : l10n.utilitiesMeterSavedSuccess,
          ),
        ),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.utilitiesMeterSaveError)),
      );
    }
  }

  Future<void> _doDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final formController =
        ref.read(utilitiesMeterFormControllerProvider.notifier);
    try {
      await formController.deleteMeter(widget.meterId!);
      if (!mounted) return;
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.utilitiesDeleteMeterSuccess)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.utilitiesDeleteMeterError)),
      );
    }
  }

  void _showDeleteSheet(MeterOut? meter) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final meterName = meter?.name ?? _nameController.text.trim();

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, size: 48, color: colors.danger),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Delete $meterName?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: colors.ink,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              l10n.utilitiesDeleteMeterBody,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: colors.inkMuted,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: HoomiSpacing.xl),
            Semantics(
              button: true,
              label: l10n.utilitiesDeleteMeterConfirm,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.danger,
                  ),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    await _doDelete();
                  },
                  child: Text(l10n.utilitiesDeleteMeterConfirm),
                ),
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.utilitiesDeleteMeterCancel),
            ),
            const SizedBox(height: HoomiSpacing.lg),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final formState = ref.watch(utilitiesMeterFormControllerProvider);
    final submitting =
        formState.status == UtilitiesMeterFormStatus.submitting;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isEdit ? l10n.utilitiesEditMeterTitle : l10n.utilitiesAddMeterTitle,
        ),
        actions: [
          if (_isEdit)
            IconButton(
              icon: Icon(Icons.delete_outline, color: colors.danger),
              tooltip: l10n.utilitiesDeleteMeterTooltip,
              onPressed: () => _showDeleteSheet(null),
            ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md)
                .copyWith(top: HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TypeChipRow(
                  selectedType: _selectedType,
                  typeError: _typeError,
                  onTypeSelected: (type) {
                    setState(() {
                      _selectedType = type;
                      _selectedIcon = meterTypeIcon(type);
                      _typeError = null;
                    });
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _nameController,
                  focusNode: _nameFocus,
                  enabled: !submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesMeterNameLabel,
                    hintText: l10n.utilitiesMeterNameHint,
                    errorText: _nameError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _unitController,
                  focusNode: _unitFocus,
                  enabled: !submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesMeterUnitLabel,
                    hintText: l10n.utilitiesMeterUnitHint,
                    errorText: _unitError,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _IconPickerGrid(
                  selectedIcon: _selectedIcon,
                  onIconSelected: (icon) =>
                      setState(() => _selectedIcon = icon),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _notesController,
                  maxLines: 3,
                  enabled: !submitting,
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesMeterNotesLabel,
                    hintText: l10n.utilitiesMeterNotesHint,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: submitting ? null : _submit,
                    child: submitting
                        ? SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.accentInk,
                            ),
                          )
                        : Text(
                            _isEdit
                                ? l10n.utilitiesSaveChanges
                                : l10n.utilitiesSaveMeter,
                          ),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.xl2),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─── Type Chip Row ────────────────────────────────────────────────────────────

class _TypeChipRow extends StatelessWidget {
  const _TypeChipRow({
    required this.selectedType,
    required this.typeError,
    required this.onTypeSelected,
  });

  final MeterType? selectedType;
  final String? typeError;
  final void Function(MeterType) onTypeSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: MeterType.values.map((type) {
              final selected = selectedType == type;
              final label = meterTypeLabel(l10n, type);
              final icon = meterTypeIcon(type);
              return Padding(
                padding:
                    const EdgeInsets.only(right: HoomiSpacing.xs),
                child: FilterChip(
                  label: Text(label),
                  avatar: Icon(icon, size: 16),
                  selected: selected,
                  selectedColor: colors.accentSoft,
                  side: selected
                      ? BorderSide(color: colors.accent, width: 2)
                      : BorderSide(color: colors.hairline),
                  labelStyle: TextStyle(
                    color: selected ? colors.accent : colors.inkSoft,
                  ),
                  onSelected: (_) => onTypeSelected(type),
                ),
              );
            }).toList(),
          ),
        ),
        if (typeError != null)
          Padding(
            padding: const EdgeInsets.only(top: HoomiSpacing.xs),
            child: Text(
              typeError!,
              style: TextStyle(fontSize: 12, color: colors.danger),
            ),
          ),
      ],
    );
  }
}

// ─── Icon Picker Grid ─────────────────────────────────────────────────────────

class _IconPickerGrid extends StatelessWidget {
  const _IconPickerGrid({
    required this.selectedIcon,
    required this.onIconSelected,
  });

  final IconData selectedIcon;
  final void Function(IconData) onIconSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        children: _iconPool.map((icon) {
          final selected = selectedIcon == icon;
          return GestureDetector(
            onTap: () => onIconSelected(icon),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius:
                    BorderRadius.circular(HoomiSpacing.radiusXl),
                color: selected ? colors.accentSoft : colors.surfaceAlt,
                border: Border.all(
                  color: selected ? colors.accent : colors.hairlineSoft,
                  width: selected ? 2 : 1,
                ),
              ),
              child: Icon(
                icon,
                size: 24,
                color: selected ? colors.accent : colors.inkSoft,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Navigator pop extension ──────────────────────────────────────────────────

extension _ContextPop on BuildContext {
  void pop() => Navigator.of(this).pop();
}
