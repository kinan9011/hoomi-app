import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/printing_filaments_controller.dart';
import '../../data/printing_manufacturers_controller.dart';
import '../../models/printing_models.dart';

/// AlertDialog for creating or editing a filament/material entry.
/// Includes a [SegmentedButton] to toggle between filament and resin types.
/// Sectioned: Basics / Color / Filament temps (if filament) / Resin (if resin)
/// / Costs / Notes.
class PrintingFilamentFormDialog extends ConsumerStatefulWidget {
  const PrintingFilamentFormDialog({
    super.key,
    this.existing,
  });

  final FilamentOut? existing;

  @override
  ConsumerState<PrintingFilamentFormDialog> createState() =>
      _PrintingFilamentFormDialogState();
}

class _PrintingFilamentFormDialogState
    extends ConsumerState<PrintingFilamentFormDialog> {
  final _formKey = GlobalKey<FormState>();

  // Basics
  late final TextEditingController _nameCtrl;
  late final TextEditingController _materialCtrl;
  late final TextEditingController _densityCtrl;
  String? _manufacturerId;
  String _type = 'filament';

  // Color
  late final TextEditingController _colorNameCtrl;
  late final TextEditingController _colorInputCtrl;
  List<String> _colors = [];

  // Filament temps
  late final TextEditingController _diameterCtrl;
  late final TextEditingController _printTempMinCtrl;
  late final TextEditingController _printTempMaxCtrl;
  late final TextEditingController _bedTempMinCtrl;
  late final TextEditingController _bedTempMaxCtrl;

  // Resin
  late final TextEditingController _wavelengthCtrl;
  late final TextEditingController _exposureTimeCtrl;
  late final TextEditingController _bottomExposureCtrl;
  late final TextEditingController _viscosityCtrl;

  // Costs/misc
  late final TextEditingController _priceCtrl;
  late final TextEditingController _netWeightCtrl;
  late final TextEditingController _spoolWeightCtrl;
  late final TextEditingController _articleNumberCtrl;

  // Notes
  late final TextEditingController _commentCtrl;

  bool _submitting = false;

  bool get _isEditing => widget.existing != null;
  bool get _isResin => _type == 'resin';

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _materialCtrl = TextEditingController(text: e?.material ?? '');
    _densityCtrl = TextEditingController(
      text: e != null ? e.density.toString() : '1.24',
    );
    _manufacturerId = e?.manufacturerId;
    _type = e?.type ?? 'filament';

    _colorNameCtrl = TextEditingController(text: e?.colorName ?? '');
    _colorInputCtrl = TextEditingController();
    _colors = List.of(e?.colors ?? const <String>[]);

    _diameterCtrl = TextEditingController(
      text: e?.diameter?.toString() ?? '1.75',
    );
    _printTempMinCtrl = TextEditingController(
      text: e?.printTempMin?.toString() ?? '',
    );
    _printTempMaxCtrl = TextEditingController(
      text: e?.printTempMax?.toString() ?? '',
    );
    _bedTempMinCtrl = TextEditingController(
      text: e?.bedTempMin?.toString() ?? '',
    );
    _bedTempMaxCtrl = TextEditingController(
      text: e?.bedTempMax?.toString() ?? '',
    );

    _wavelengthCtrl = TextEditingController(
      text: e?.wavelength?.toString() ?? '405',
    );
    _exposureTimeCtrl = TextEditingController(
      text: e?.exposureTime?.toString() ?? '',
    );
    _bottomExposureCtrl = TextEditingController(
      text: e?.bottomExposureTime?.toString() ?? '',
    );
    _viscosityCtrl = TextEditingController(
      text: e?.viscosity?.toString() ?? '',
    );

    _priceCtrl = TextEditingController(text: e?.price?.toString() ?? '');
    _netWeightCtrl = TextEditingController(text: e?.netWeight?.toString() ?? '');
    _spoolWeightCtrl = TextEditingController(
      text: e?.spoolWeight?.toString() ?? '',
    );
    _articleNumberCtrl = TextEditingController(
      text: e?.articleNumber ?? '',
    );
    _commentCtrl = TextEditingController(text: e?.comment ?? '');
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _materialCtrl.dispose();
    _densityCtrl.dispose();
    _colorNameCtrl.dispose();
    _colorInputCtrl.dispose();
    _diameterCtrl.dispose();
    _printTempMinCtrl.dispose();
    _printTempMaxCtrl.dispose();
    _bedTempMinCtrl.dispose();
    _bedTempMaxCtrl.dispose();
    _wavelengthCtrl.dispose();
    _exposureTimeCtrl.dispose();
    _bottomExposureCtrl.dispose();
    _viscosityCtrl.dispose();
    _priceCtrl.dispose();
    _netWeightCtrl.dispose();
    _spoolWeightCtrl.dispose();
    _articleNumberCtrl.dispose();
    _commentCtrl.dispose();
    super.dispose();
  }

  double? _parseOptional(TextEditingController c) {
    final t = c.text.trim();
    if (t.isEmpty) return null;
    return double.tryParse(t);
  }

  int? _parseOptionalInt(TextEditingController c) {
    final t = c.text.trim();
    if (t.isEmpty) return null;
    return int.tryParse(t);
  }

  void _addColor() {
    final hex = _colorInputCtrl.text.trim();
    if (hex.isEmpty) return;
    if (_colors.length >= 5) return;
    setState(() {
      _colors = [..._colors, hex];
      _colorInputCtrl.clear();
    });
  }

  void _removeColor(int index) {
    setState(() => _colors = [..._colors]..removeAt(index));
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);

    final name = _nameCtrl.text.trim();
    final material = _materialCtrl.text.trim().isEmpty
        ? (_isResin ? 'resin' : 'filament')
        : _materialCtrl.text.trim();
    final density = double.tryParse(_densityCtrl.text.trim()) ?? 1.24;
    final colors = _colors.toList(growable: false);
    final colorName = _colorNameCtrl.text.trim();
    final type = _isResin ? 'resin' : 'filament';
    final comment = _commentCtrl.text;

    try {
      final notifier = ref.read(printingFilamentsControllerProvider.notifier);

      if (_isEditing) {
        await notifier.updateFilament(
          widget.existing!.id,
          FilamentUpdate(
            name: name,
            material: material,
            manufacturerId: _manufacturerId,
            colorName: colorName,
            colors: colors,
            diameter: _parseOptional(_diameterCtrl),
            printTempMin: _parseOptionalInt(_printTempMinCtrl),
            printTempMax: _parseOptionalInt(_printTempMaxCtrl),
            bedTempMin: _parseOptionalInt(_bedTempMinCtrl),
            bedTempMax: _parseOptionalInt(_bedTempMaxCtrl),
            density: density,
            type: type,
            wavelength: _parseOptionalInt(_wavelengthCtrl),
            exposureTime: _parseOptional(_exposureTimeCtrl),
            bottomExposureTime: _parseOptional(_bottomExposureCtrl),
            viscosity: _parseOptional(_viscosityCtrl),
            price: _parseOptional(_priceCtrl),
            netWeight: _parseOptional(_netWeightCtrl),
            spoolWeight: _parseOptional(_spoolWeightCtrl),
            articleNumber: _articleNumberCtrl.text.trim().isEmpty
                ? null
                : _articleNumberCtrl.text.trim(),
            comment: comment,
          ),
        );
      } else {
        await notifier.createFilament(
          FilamentCreate(
            name: name,
            material: material,
            manufacturerId: _manufacturerId,
            colorName: colorName,
            colors: colors,
            diameter: _parseOptional(_diameterCtrl),
            printTempMin: _parseOptionalInt(_printTempMinCtrl),
            printTempMax: _parseOptionalInt(_printTempMaxCtrl),
            bedTempMin: _parseOptionalInt(_bedTempMinCtrl),
            bedTempMax: _parseOptionalInt(_bedTempMaxCtrl),
            density: density,
            type: type,
            wavelength: _parseOptionalInt(_wavelengthCtrl),
            exposureTime: _parseOptional(_exposureTimeCtrl),
            bottomExposureTime: _parseOptional(_bottomExposureCtrl),
            viscosity: _parseOptional(_viscosityCtrl),
            price: _parseOptional(_priceCtrl),
            netWeight: _parseOptional(_netWeightCtrl),
            spoolWeight: _parseOptional(_spoolWeightCtrl),
            articleNumber: _articleNumberCtrl.text.trim().isEmpty
                ? null
                : _articleNumberCtrl.text.trim(),
            comment: comment,
          ),
        );
      }

      if (!mounted) return;
      setState(() => _submitting = false);

      final state = ref.read(printingFilamentsControllerProvider);
      if (state.mutationStatus == PrintingFilamentMutationStatus.failure) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditing
                  ? 'Failed to update material. Try again.'
                  : 'Failed to create material. Try again.',
            ),
          ),
        );
      } else {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isEditing ? 'Material updated.' : 'Material created.',
            ),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isEditing
                ? 'Failed to update material. Try again.'
                : 'Failed to create material. Try again.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final manufacturers =
        ref.watch(printingManufacturersControllerProvider).manufacturers;
    final mfrItems = <DropdownMenuItem<String?>>[
      const DropdownMenuItem<String?>(
        value: null,
        child: Text('None'),
      ),
      ...manufacturers.map(
        (m) => DropdownMenuItem<String?>(
          value: m.id,
          child: Text(m.name),
        ),
      ),
    ];

    return AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(
          Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      title: Text(
        _isEditing ? 'Edit Material' : 'Create Material',
        style: textTheme.titleLarge?.copyWith(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: HoomiSpacing.sm),
                Center(
                  child: SegmentedButton<String>(
                    segments: const [
                      ButtonSegment<String>(
                        value: 'filament',
                        label: Text('Filament'),
                      ),
                      ButtonSegment<String>(
                        value: 'resin',
                        label: Text('Resin'),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (selection) {
                      setState(() => _type = selection.first);
                    },
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _section('Basics'),
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Material name',
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _materialCtrl,
                  decoration: InputDecoration(
                    labelText: _isResin
                        ? 'Resin type (optional)'
                        : 'Material type',
                    hintText: _isResin
                        ? 'e.g. Standard, ABS-like'
                        : 'e.g. PLA, PETG',
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Material is required' : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                DropdownButtonFormField<String?>(
                  key: const ValueKey('manufacturerPicker'),
                  initialValue: _manufacturerId,
                  decoration: const InputDecoration(
                    labelText: 'Manufacturer',
                  ),
                  items: mfrItems,
                  onChanged: (v) => setState(() => _manufacturerId = v),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _densityCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Density'),
                  validator: (v) {
                    final n = double.tryParse((v ?? '').trim());
                    if (n == null || n <= 0) {
                      return 'Density must be > 0';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.md),
                _section('Color'),
                TextFormField(
                  controller: _colorNameCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Color name (optional)',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _colorInputCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Color hex',
                          hintText: '#FF0000',
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    IconButton(
                      key: const ValueKey('addColorBtn'),
                      onPressed: _colors.length >= 5 ? null : _addColor,
                      icon: const Icon(Icons.add),
                      tooltip: 'Add color',
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.xs),
                Wrap(
                  spacing: HoomiSpacing.xs,
                  children: [
                    for (var i = 0; i < _colors.length; i++)
                      InputChip(
                        label: Text(_colors[i]),
                        onDeleted: () => _removeColor(i),
                      ),
                  ],
                ),
                if (_colors.length >= 5)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      'Maximum 5 colors',
                      style: textTheme.bodySmall,
                    ),
                  ),
                const SizedBox(height: HoomiSpacing.md),
                if (!_isResin) ...[
                  _section('Filament temperatures'),
                  TextFormField(
                    controller: _diameterCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Diameter (mm)',
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _printTempMinCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Print temp min (°C)',
                          ),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: TextFormField(
                          controller: _printTempMaxCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Print temp max (°C)',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _bedTempMinCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Bed temp min (°C)',
                          ),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      Expanded(
                        child: TextFormField(
                          controller: _bedTempMaxCtrl,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Bed temp max (°C)',
                          ),
                        ),
                      ),
                    ],
                  ),
                ] else ...[
                  _section('Resin fields'),
                  TextFormField(
                    controller: _wavelengthCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Wavelength',
                      hintText: '405 / 395 nm',
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _exposureTimeCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Exposure time (s)',
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _bottomExposureCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Bottom exposure time (s)',
                    ),
                  ),
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _viscosityCtrl,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Viscosity (cP)',
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                _section('Costs / Misc'),
                TextFormField(
                  controller: _priceCtrl,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(
                    labelText: 'Price (optional)',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _netWeightCtrl,
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Net weight (g)',
                        ),
                      ),
                    ),
                    const SizedBox(width: HoomiSpacing.sm),
                    Expanded(
                      child: TextFormField(
                        controller: _spoolWeightCtrl,
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(
                          labelText: 'Spool weight (g)',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _articleNumberCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Article number (optional)',
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                _section('Notes'),
                TextFormField(
                  controller: _commentCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Comment (optional)',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Dismiss'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _doSubmit,
          child: _submitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(_isEditing ? 'Save Material' : 'Create Material'),
        ),
      ],
    );
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Text(
          title,
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(fontWeight: FontWeight.w600),
        ),
      );
}