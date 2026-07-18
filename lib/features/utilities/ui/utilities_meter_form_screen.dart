import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';
import '../data/utilities_meter_form_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';

const _iconPool = <String, IconData>{
  'bolt': Icons.bolt,
  'fire': Icons.local_fire_department,
  'water': Icons.water_drop,
  'thermostat': Icons.thermostat,
  'devices': Icons.devices_other,
  'electric_meter': Icons.electric_meter,
  'gas_meter': Icons.gas_meter,
  'heat_pump': Icons.heat_pump,
  'solar': Icons.solar_power,
  'wind': Icons.wind_power,
  'battery': Icons.battery_charging_full,
  'power': Icons.power,
};

const _defaultIconKey = 'bolt';

String _suggestedUnitForType(MeterType type) => switch (type) {
  MeterType.electricity ||
  MeterType.heating ||
  MeterType.heat ||
  MeterType.solar => 'kWh',
  MeterType.gas || MeterType.water => 'm³',
  MeterType.other => '',
};

String _iconKeyForType(MeterType type) => switch (type) {
  MeterType.electricity => 'bolt',
  MeterType.gas => 'fire',
  MeterType.water => 'water',
  MeterType.heating => 'thermostat',
  MeterType.heat => 'heat_pump',
  MeterType.solar => 'solar',
  MeterType.other => 'devices',
};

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
  final _meterNumberController = TextEditingController();
  final _notesController = TextEditingController();
  final _iconController = TextEditingController();
  final _nameFocus = FocusNode();
  final _unitFocus = FocusNode();

  MeterType? _selectedType;
  String _selectedIconKey = _defaultIconKey;
  String? _nameError;
  String? _unitError;
  String? _meterNumberError;
  String? _typeError;
  bool _hasAttemptedSubmit = false;
  bool _unitManuallyEdited = false;
  bool _showOnboarding = false;
  String? _createdMeterId;

  bool get _isEdit => widget.meterId != null;

  String get _iconValue {
    final override = _iconController.text.trim();
    return override.isEmpty ? _selectedIconKey : override;
  }

  String? get _meterNumberValue {
    final value = _meterNumberController.text.trim();
    return value.isEmpty ? null : value;
  }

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
        _meterNumberController.text = meter.meterNumber ?? '';
        _notesController.text = meter.notes;
        _selectedType = meter.type;
        _selectedIconKey = _iconPool.containsKey(meter.icon)
            ? meter.icon!
            : _iconKeyForType(meter.type);
        _iconController.text =
            meter.icon != null && !_iconPool.containsKey(meter.icon)
            ? meter.icon!
            : '';
        _unitManuallyEdited = true;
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
    _meterNumberController.dispose();
    _notesController.dispose();
    _iconController.dispose();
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

  void _selectType(MeterType type) {
    final suggestedUnit = _suggestedUnitForType(type);
    setState(() {
      _selectedType = type;
      _selectedIconKey = _iconKeyForType(type);
      _typeError = null;
      if (!_unitManuallyEdited && suggestedUnit.isNotEmpty) {
        _unitController.text = suggestedUnit;
        _unitError = null;
      }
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
    final meterNumberErr = _meterNumberController.text.trim().length > 64
        ? 'Meter number must be 64 characters or less'
        : null;
    final typeErr = _selectedType == null
        ? l10n.utilitiesMeterTypeRequired
        : null;
    setState(() {
      _nameError = nameErr;
      _unitError = unitErr;
      _meterNumberError = meterNumberErr;
      _typeError = typeErr;
    });
    return nameErr == null &&
        unitErr == null &&
        meterNumberErr == null &&
        typeErr == null;
  }

  Future<void> _submit({bool addAnother = false}) async {
    _hasAttemptedSubmit = true;
    if (!_validateAll()) return;

    final l10n = AppLocalizations.of(context)!;
    final formController = ref.read(
      utilitiesMeterFormControllerProvider.notifier,
    );

    try {
      if (_isEdit) {
        await formController.updateMeter(
          widget.meterId!,
          MeterUpdate(
            name: _nameController.text.trim(),
            type: _selectedType,
            unit: _unitController.text.trim(),
            icon: _iconValue,
            meterNumber: _meterNumberValue,
            notes: _notesController.text.trim(),
          ),
        );
      } else {
        final meter = await formController.createMeter(
          MeterCreate(
            name: _nameController.text.trim(),
            type: _selectedType!,
            unit: _unitController.text.trim(),
            icon: _iconValue,
            meterNumber: _meterNumberValue,
            notes: _notesController.text.trim(),
            active: true,
          ),
        );
        if (!mounted) return;
        if (addAnother) {
          _nameController.clear();
          _unitController.clear();
          _meterNumberController.clear();
          _notesController.clear();
          _iconController.clear();
          setState(() {
            _nameError = null;
            _unitError = null;
            _meterNumberError = null;
            _typeError = null;
            _hasAttemptedSubmit = false;
            _unitManuallyEdited = false;
            _showOnboarding = false;
            _createdMeterId = null;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.utilitiesMeterSavedSuccess)),
          );
          return;
        }
        setState(() {
          _createdMeterId = meter.id;
          _showOnboarding = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.utilitiesMeterSavedSuccess)),
        );
        return;
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.utilitiesMeterUpdatedSuccess)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesMeterSaveError)));
    }
  }

  Future<void> _doDelete() async {
    final l10n = AppLocalizations.of(context)!;
    final formController = ref.read(
      utilitiesMeterFormControllerProvider.notifier,
    );
    try {
      await formController.deleteMeter(widget.meterId!);
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesDeleteMeterSuccess)));
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.utilitiesDeleteMeterError)));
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
                  style: FilledButton.styleFrom(backgroundColor: colors.danger),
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

  Widget _buildOnboarding(String meterId) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final detailRoute = Routes.meterDetail_(id: meterId);
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Spacer(),
            Icon(Icons.check_circle_outline, size: 56, color: colors.success),
            const SizedBox(height: HoomiSpacing.md),
            Text(
              'Meter created',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: colors.ink,
              ),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Text(
              'Add a first reading or contract to continue setup.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: colors.inkMuted),
            ),
            const SizedBox(height: HoomiSpacing.xl),
            FilledButton(
              onPressed: () => context.go('$detailRoute?openReading=1'),
              child: const Text('Add first reading'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            OutlinedButton(
              onPressed: () => context.go('$detailRoute?openContract=1'),
              child: const Text('Add first contract'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            TextButton(
              onPressed: () => context.go(detailRoute),
              child: const Text('Skip'),
            ),
            const Spacer(),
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
    final submitting = formState.status == UtilitiesMeterFormStatus.submitting;
    final createdMeterId = _createdMeterId;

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
      body: _showOnboarding && createdMeterId != null
          ? SafeArea(child: _buildOnboarding(createdMeterId))
          : SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HoomiSpacing.md,
                  ).copyWith(top: HoomiSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _TypeChipRow(
                        selectedType: _selectedType,
                        typeError: _typeError,
                        onTypeSelected: _selectType,
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      TextField(
                        controller: _nameController,
                        focusNode: _nameFocus,
                        maxLength: 255,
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
                        onChanged: (_) {
                          if (!_unitManuallyEdited) {
                            setState(() => _unitManuallyEdited = true);
                          }
                        },
                        decoration: InputDecoration(
                          labelText: l10n.utilitiesMeterUnitLabel,
                          hintText: l10n.utilitiesMeterUnitHint,
                          errorText: _unitError,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      TextField(
                        controller: _meterNumberController,
                        maxLength: 64,
                        enabled: !submitting,
                        decoration: InputDecoration(
                          labelText: 'Meter number',
                          hintText: 'e.g. E-123456',
                          errorText: _meterNumberError,
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      _IconPickerGrid(
                        selectedIconKey: _selectedIconKey,
                        onIconSelected: (iconKey) => setState(() {
                          _selectedIconKey = iconKey;
                          _iconController.clear();
                        }),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      TextField(
                        controller: _iconController,
                        enabled: !submitting,
                        decoration: const InputDecoration(
                          labelText: 'Icon override',
                          hintText: 'Emoji or icon key',
                        ),
                      ),
                      const SizedBox(height: HoomiSpacing.md),
                      TextField(
                        controller: _notesController,
                        maxLines: 3,
                        maxLength: 500,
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
                          onPressed: submitting ? null : () => _submit(),
                          onLongPress: submitting || _isEdit
                              ? null
                              : () => _submit(addAnother: true),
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
                      if (!_isEdit) ...[
                        const SizedBox(height: HoomiSpacing.sm),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: submitting
                                ? null
                                : () => _submit(addAnother: true),
                            child: const Text('Create and add another'),
                          ),
                        ),
                      ],
                      const SizedBox(height: HoomiSpacing.xl2),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}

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
                padding: const EdgeInsets.only(right: HoomiSpacing.xs),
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

class _IconPickerGrid extends StatelessWidget {
  const _IconPickerGrid({
    required this.selectedIconKey,
    required this.onIconSelected,
  });

  final String selectedIconKey;
  final void Function(String) onIconSelected;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Wrap(
        spacing: HoomiSpacing.sm,
        runSpacing: HoomiSpacing.sm,
        children: _iconPool.entries.map((entry) {
          final selected = selectedIconKey == entry.key;
          return GestureDetector(
            onTap: () => onIconSelected(entry.key),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(HoomiSpacing.radiusXl),
                color: selected ? colors.accentSoft : colors.surfaceAlt,
                border: Border.all(
                  color: selected ? colors.accent : colors.hairlineSoft,
                  width: selected ? 2 : 1,
                ),
              ),
              child: Icon(
                entry.value,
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
