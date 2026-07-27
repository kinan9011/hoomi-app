import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/utilities_meter_form_controller.dart';
import '../../models/utilities_models.dart';
import 'utilities_meter_card.dart';
import 'meter_icon_utils.dart';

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

  late MeterType _type = widget.meter.type;
  late String _selectedIconKey;
  late Color? _selectedColor;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    final iconData = MeterIconData.parse(widget.meter.icon);
    _selectedIconKey = iconData.iconKey.isNotEmpty ? iconData.iconKey : 'bolt';
    _selectedColor = iconData.getColor();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _unitController.dispose();
    _meterNumberController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  String get _iconValue {
    final hex = _selectedColor != null
        ? '#${_selectedColor!.toARGB32().toRadixString(16).padLeft(8, '0')}'
        : null;
    return MeterIconData(_selectedIconKey, hex).encode();
  }

  Future<void> _pickColor() async {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final initialColor = _selectedColor ?? meterTypeDefaultColor(colors, _type);
    final color = await showColorPickerDialog(
      context,
      initialColor,
      title: Text(
        l10n.utilitiesColorPickerTitle,
        style: TextStyle(color: colors.ink),
      ),
      width: 40,
      height: 40,
      spacing: 0,
      runSpacing: 0,
      borderRadius: 4,
      wheelDiameter: 165,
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
                        padding: const EdgeInsets.all(HoomiSpacing.sm),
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _submit(AppLocalizations l10n) async {
    final name = _nameController.text.trim();
    final unit = _unitController.text.trim();
    if (name.isEmpty || unit.isEmpty) return;
    setState(() => _submitting = true);
    final messenger = ScaffoldMessenger.of(context);
    final meterNumber = _meterNumberController.text.trim();
    final icon = _iconValue;
    try {
      await ref
          .read(utilitiesMeterFormControllerProvider.notifier)
          .updateMeter(
            widget.meter.id,
            MeterUpdate(
              name: name,
              type: _type,
              unit: unit,
              icon: icon,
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
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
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
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesTypeLabel,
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
                  decoration: InputDecoration(
                    labelText: l10n.utilitiesMeterNumberLabel,
                    isDense: true,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),

                // Custom Icon & Color Picker Row
                Card(
                  color: colors.surfaceAlt,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
                    side: BorderSide(color: colors.hairline),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(HoomiSpacing.md),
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
                                        meterTypeDefaultColor(colors, _type))
                                    .withValues(alpha: 0.2),
                          ),
                          child: buildMeterIconWidget(
                            _selectedIconKey,
                            size: 24,
                            color:
                                _selectedColor ??
                                meterTypeDefaultColor(colors, _type),
                          ),
                        ),
                        const SizedBox(width: HoomiSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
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
                                  fontSize: 12,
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
                          tooltip: l10n.utilitiesMeterSelectColor,
                        ),
                        IconButton(
                          icon: Icon(
                            Icons.emoji_emotions_outlined,
                            color: colors.accent,
                          ),
                          onPressed: _showIconPicker,
                          tooltip: l10n.utilitiesMeterSelectIcon,
                        ),
                      ],
                    ),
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
        ),
      ),
    );
  }
}
