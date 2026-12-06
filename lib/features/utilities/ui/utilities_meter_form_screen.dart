import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/hoomi_colors.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../core/widgets/fold_aware_pane.dart';
import '../../../core/widgets/one_ui.dart';
import '../../../core/widgets/glass/glass.dart';
import '../../../l10n/app_localizations.dart';
import '../../shell/widgets/glass_top_bar.dart';
import '../data/utilities_meter_form_controller.dart';
import '../data/utilities_repository.dart';
import '../models/utilities_models.dart';
import 'widgets/utilities_meter_card.dart';
import 'widgets/meter_icon_utils.dart';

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
  const UtilitiesMeterFormScreen({
    super.key,
    this.meterId,
    // this.showAppBar = true,
  });

  final String? meterId;
  // final bool showAppBar;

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
  final _nameFocus = FocusNode();
  final _unitFocus = FocusNode();

  MeterType? _selectedType;
  bool _sumDevices = false;
  String _selectedIconKey = _defaultIconKey;
  Color? _selectedColor;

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
    final hex = _selectedColor != null
        ? '#${_selectedColor!.toARGB32().toRadixString(16).padLeft(8, '0')}'
        : null;
    return MeterIconData(_selectedIconKey, hex).encode();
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
        _sumDevices = meter.sumDevices;

        final iconData = MeterIconData.parse(meter.icon);
        _selectedIconKey = iconData.iconKey.isNotEmpty
            ? iconData.iconKey
            : _iconKeyForType(meter.type);
        _selectedColor = iconData.getColor();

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
        ? l10n.utilitiesMeterNumberErrorLength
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
            sumDevices: _sumDevices,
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
            sumDevices: _sumDevices,
          ),
        );
        if (!mounted) return;
        if (addAnother) {
          _nameController.clear();
          _unitController.clear();
          _meterNumberController.clear();
          _notesController.clear();
          setState(() {
            _sumDevices = false;
            _selectedColor = null;
            _selectedIconKey = _defaultIconKey;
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

  void _showDeleteSheet(String meterName) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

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
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final detailRoute = Routes.meterDetail_(id: meterId);
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(HoomiSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Spacer(),
              Icon(Icons.check_circle_outline, size: 56, color: colors.success),
              const SizedBox(height: HoomiSpacing.md),
              Text(
                l10n.utilitiesMeterCreatedTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: colors.ink,
                ),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              Text(
                l10n.utilitiesMeterCreatedBody,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: colors.inkMuted),
              ),
              const SizedBox(height: HoomiSpacing.xl),
              FilledButton(
                onPressed: () => context.go('$detailRoute?openReading=1'),
                child: Text(l10n.utilitiesAddFirstReading),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              OutlinedButton(
                onPressed: () => context.go('$detailRoute?openContract=1'),
                child: Text(l10n.utilitiesAddFirstContract),
              ),
              const SizedBox(height: HoomiSpacing.sm),
              TextButton(
                onPressed: () => context.go(detailRoute),
                child: Text(l10n.utilitiesOnboardingSkip),
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickColor() async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final defaultColor = _selectedType != null
        ? meterTypeDefaultColor(colors, _selectedType!)
        : colors.warning;
    final initialColor = _selectedColor ?? defaultColor;
    final color = await showColorPickerDialog(
      context,
      initialColor,
      title: Text(
        l10n.utilitiesColorPickerTitle,
        style: TextStyle(color: colors.ink),
      ),
      width: 48,
      height: 48,
      spacing: HoomiSpacing.sm,
      runSpacing: HoomiSpacing.sm,
      borderRadius: HoomiSpacing.radiusMd,
      wheelDiameter: 200,
      enableOpacity: true,
      showColorCode: true,
      colorCodeHasColor: true,
      pickersEnabled: const <ColorPickerType, bool>{
        ColorPickerType.both: false,
        ColorPickerType.primary: true,
        ColorPickerType.accent: true,
        ColorPickerType.bw: false,
        ColorPickerType.custom: true,
        ColorPickerType.wheel: true,
      },
    );
    setState(() => _selectedColor = color);
  }

  void _showIconPicker() {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusLg),
        ),
      ),
      builder: (ctx) {
        return SizedBox(
          height: MediaQuery.of(ctx).size.height * 0.65,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: Text(
                  l10n.utilitiesMeterSelectIcon,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colors.ink,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: HoomiSpacing.md,
                ),
                child: Wrap(
                  spacing: HoomiSpacing.sm,
                  children: meterIconPool.entries.map((e) {
                    final isSelected = _selectedIconKey == e.key;
                    return InkWell(
                      onTap: () {
                        setState(() => _selectedIconKey = e.key);
                        Navigator.pop(ctx);
                      },
                      child: Container(
                        width: 48,
                        height: 48,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? colors.accentSoft
                              : colors.surfaceAlt,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          e.value,
                          color: isSelected ? colors.accent : colors.inkSoft,
                          size: 28,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              Expanded(
                child: EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    setState(() => _selectedIconKey = emoji.emoji);
                    Navigator.pop(ctx);
                  },
                  config: Config(
                    emojiViewConfig: EmojiViewConfig(
                      backgroundColor: colors.surface,
                    ),
                    categoryViewConfig: CategoryViewConfig(
                      backgroundColor: colors.surface,
                      indicatorColor: colors.accent,
                      iconColorSelected: colors.accent,
                      iconColor: colors.inkSoft,
                    ),
                    bottomActionBarConfig: BottomActionBarConfig(
                      backgroundColor: colors.surfaceAlt,
                      buttonIconColor: colors.inkSoft,
                      buttonColor: colors.surfaceAlt,
                    ),
                    searchViewConfig: SearchViewConfig(
                      backgroundColor: colors.surface,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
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
      backgroundColor: Colors.transparent,
      bottomNavigationBar: _showOnboarding
          ? null
          : HoomiOneUiSubmitBar(
              isSubmitting: submitting,
              submitLabel: _isEdit
                  ? l10n.utilitiesSaveChanges
                  : l10n.utilitiesSaveMeter,
              cancelLabel: l10n.commonCancel,
              onCancel: () => Navigator.of(context).pop(),
              onSubmit: submitting ? null : () => _submit(),
            ),
      appBar: shellTopBar(
        context,
        title: _isEdit
            ? l10n.utilitiesEditMeterTitle
            : l10n.utilitiesAddMeterTitle,
        // A form: no shell search, bell or Add on desktop.
        showShellActions: false,
        actions: [
          if (_isEdit)
            HIconButton(
              icon: Icons.delete_outline,
              label: l10n.utilitiesDeleteMeterTooltip,
              onPressed: () => _showDeleteSheet(_nameController.text.trim()),
            ),
        ],
      ),
      body: _showOnboarding && createdMeterId != null
          ? SafeArea(
              child: HoomiFoldAwarePane(
                child: HoomiOneUiResponsiveContent(
                  maxWidth: HoomiOneUi.formMaxContentWidth,
                  child: _buildOnboarding(createdMeterId),
                ),
              ),
            )
          : SafeArea(
              child: HoomiFoldAwarePane(
                child: HoomiOneUiResponsiveContent(
                  maxWidth: HoomiOneUi.formMaxContentWidth,
                  padding: EdgeInsets.zero,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HoomiSpacing.md,
                      ).copyWith(top: HoomiSpacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          HoomiOneUiFormSection(
                            title: l10n.utilitiesMeterFormSectionBasicTitle,
                            description:
                                l10n.utilitiesMeterFormSectionBasicDesc,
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
                                      setState(
                                        () => _unitManuallyEdited = true,
                                      );
                                    }
                                  },
                                  decoration: InputDecoration(
                                    labelText: l10n.utilitiesMeterUnitLabel,
                                    hintText: l10n.utilitiesMeterUnitHint,
                                    errorText: _unitError,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          HoomiOneUiFormSection(
                            title: l10n.utilitiesMeterFormSectionIdTitle,
                            description: l10n.utilitiesMeterFormSectionIdDesc,
                            child: TextField(
                              controller: _meterNumberController,
                              maxLength: 64,
                              enabled: !submitting,
                              decoration: InputDecoration(
                                labelText: l10n.utilitiesMeterNumberLabel,
                                hintText: l10n.utilitiesMeterNumberHint,
                                errorText: _meterNumberError,
                              ),
                            ),
                          ),
                          HoomiOneUiFormSection(
                            title: l10n.utilitiesMeterFormSectionCustomTitle,
                            description:
                                l10n.utilitiesMeterFormSectionCustomDesc,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Card(
                                  color: colors.surfaceAlt,
                                  elevation: 0,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(
                                      HoomiSpacing.radiusMd,
                                    ),
                                    side: BorderSide(color: colors.hairline),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(
                                      HoomiSpacing.md,
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color:
                                                (_selectedColor ??
                                                        (_selectedType != null
                                                            ? meterTypeDefaultColor(
                                                                colors,
                                                                _selectedType!,
                                                              )
                                                            : colors.warning))
                                                    .withValues(alpha: 0.2),
                                          ),
                                          child: buildMeterIconWidget(
                                            _selectedIconKey,
                                            size: 24,
                                            color:
                                                _selectedColor ??
                                                (_selectedType != null
                                                    ? meterTypeDefaultColor(
                                                        colors,
                                                        _selectedType!,
                                                      )
                                                    : colors.warning),
                                          ),
                                        ),
                                        const SizedBox(width: HoomiSpacing.md),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                l10n.utilitiesIconOverrideLabel,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                  color: colors.ink,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Text(
                                                l10n.utilitiesMeterIconHelp,
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: colors.inkSoft,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        IconButton(
                                          icon: Icon(
                                            Icons.palette_outlined,
                                            color: colors.accent,
                                          ),
                                          onPressed: _pickColor,
                                          tooltip:
                                              l10n.utilitiesMeterSelectColor,
                                        ),
                                        IconButton(
                                          icon: Icon(
                                            Icons.emoji_emotions_outlined,
                                            color: colors.accent,
                                          ),
                                          onPressed: _showIconPicker,
                                          tooltip:
                                              l10n.utilitiesMeterSelectIcon,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: HoomiSpacing.md),
                                SwitchListTile(
                                  contentPadding: EdgeInsets.zero,
                                  title: Text(l10n.utilitiesSumDevicesTitle),
                                  subtitle: Text(l10n.utilitiesSumDevicesHelp),
                                  value: _sumDevices,
                                  onChanged: submitting
                                      ? null
                                      : (v) => setState(() => _sumDevices = v),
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
                              ],
                            ),
                          ),
                          if (!_isEdit) ...[
                            const SizedBox(height: HoomiSpacing.xl),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: submitting
                                    ? null
                                    : () => _submit(addAnother: true),
                                child: Text(l10n.utilitiesCreateAddAnother),
                              ),
                            ),
                          ],
                          const SizedBox(height: HoomiSpacing.xl2),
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
        Text(
          l10n.utilitiesTypeLabel,
          style: TextStyle(fontWeight: FontWeight.w600, color: colors.ink),
        ),
        const SizedBox(height: HoomiSpacing.sm),
        Wrap(
          spacing: HoomiSpacing.xs,
          runSpacing: HoomiSpacing.xs,
          children: MeterType.values.map((type) {
            final selected = selectedType == type;
            final label = meterTypeLabel(l10n, type);
            final icon = meterTypeIcon(type);
            return FilterChip(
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
            );
          }).toList(),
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
