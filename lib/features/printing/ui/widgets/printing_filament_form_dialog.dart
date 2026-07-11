import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/printing_filaments_controller.dart';
import '../../models/printing_models.dart';

/// AlertDialog for creating or editing a filament/material entry.
/// Includes a [SegmentedButton] to toggle between filament and resin types.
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
  late final TextEditingController _nameCtrl;
  late final TextEditingController _manufacturerCtrl;
  late final TextEditingController _materialTypeCtrl;
  late final TextEditingController _colorHexCtrl;
  bool _isResin = false;
  bool _submitting = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _manufacturerCtrl = TextEditingController(
        text: e?.manufacturer?.name ?? '');
    _materialTypeCtrl = TextEditingController(text: e?.material ?? '');
    _colorHexCtrl = TextEditingController(
        text: e != null && e.colors.isNotEmpty ? e.colors.first : '');
    _isResin = e?.type == 'resin';
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _manufacturerCtrl.dispose();
    _materialTypeCtrl.dispose();
    _colorHexCtrl.dispose();
    super.dispose();
  }

  Future<void> _doSubmit() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _nameCtrl.text.trim();
    final manufacturer = _manufacturerCtrl.text.trim();
    final material = _materialTypeCtrl.text.trim();
    final colorHex = _colorHexCtrl.text.trim();
    final type = _isResin ? 'resin' : 'filament';

    setState(() => _submitting = true);

    try {
      final notifier = ref.read(printingFilamentsControllerProvider.notifier);

      if (_isEditing) {
        await notifier.updateFilament(
          widget.existing!.id,
          FilamentUpdate(
            name: name,
            material: material.isEmpty ? type : material,
            manufacturerId: manufacturer.isEmpty ? null : manufacturer,
            colors: [colorHex],
            type: type,
          ),
        );
      } else {
        await notifier.createFilament(
          FilamentCreate(
            name: name,
            material: material.isEmpty ? type : material,
            manufacturerId: manufacturer.isEmpty ? null : manufacturer,
            colors: [colorHex],
            type: type,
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
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: HoomiSpacing.sm),
              Center(
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment<bool>(
                      value: false,
                      label: Text('Filament'),
                    ),
                    ButtonSegment<bool>(
                      value: true,
                      label: Text('Resin'),
                    ),
                  ],
                  selected: {_isResin},
                  onSelectionChanged: (selection) {
                    setState(() => _isResin = selection.first);
                  },
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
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
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _manufacturerCtrl,
                decoration: const InputDecoration(
                  labelText: 'Manufacturer (optional)',
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _materialTypeCtrl,
                decoration: InputDecoration(
                  labelText: _isResin ? 'Resin type (optional)' : 'Material type (optional)',
                  hintText: _isResin ? 'e.g. Standard, ABS-like' : 'e.g. PLA, PETG',
                ),
              ),
              const SizedBox(height: HoomiSpacing.md),
              TextFormField(
                controller: _colorHexCtrl,
                decoration: const InputDecoration(
                  labelText: 'Color hex (optional)',
                  hintText: '#FF0000',
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return null;
                  try {
                    Color(int.parse(v.trim().replaceAll('#', '0xFF')));
                  } catch (_) {
                    return 'Invalid hex color (e.g. #FF0000)';
                  }
                  return null;
                },
              ),
            ],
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
}
