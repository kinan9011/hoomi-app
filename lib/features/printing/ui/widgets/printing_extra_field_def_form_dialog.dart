import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../data/printing_extra_field_defs_controller.dart';
import '../../models/printing_models.dart';

/// AlertDialog for creating or editing an extra-field definition.
///
/// `entityType` is fixed by the parent (manufacturer/filament/spool) — the
/// UI surfaces it as a readonly badge. The `fieldType` dropdown narrows the
/// allowed input types. `choices` are only meaningful for select/multiselect.
class PrintingExtraFieldDefFormDialog extends ConsumerStatefulWidget {
  const PrintingExtraFieldDefFormDialog({
    super.key,
    required this.entityType,
    this.existing,
  });

  final String entityType;
  final ExtraFieldDefOut? existing;

  @override
  ConsumerState<PrintingExtraFieldDefFormDialog> createState() =>
      _PrintingExtraFieldDefFormDialogState();
}

class _PrintingExtraFieldDefFormDialogState
    extends ConsumerState<PrintingExtraFieldDefFormDialog> {
  final _formKey = GlobalKey<FormState>();

  static const _fieldTypes = <String>[
    'text',
    'number',
    'select',
    'multiselect',
    'date',
    'boolean',
  ];

  late final TextEditingController _nameCtrl;
  late final TextEditingController _unitCtrl;
  late final TextEditingController _defaultCtrl;
  late final TextEditingController _sortCtrl;
  late final TextEditingController _choiceCtrl;
  late String _fieldType;
  late List<String> _choices;
  bool _submitting = false;

  bool get _isEditing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _nameCtrl = TextEditingController(text: e?.name ?? '');
    _unitCtrl = TextEditingController(text: e?.unit ?? '');
    _defaultCtrl = TextEditingController(text: e?.defaultValue ?? '');
    _sortCtrl = TextEditingController(text: (e?.sortOrder ?? 0).toString());
    _choiceCtrl = TextEditingController();
    _fieldType = e?.fieldType ?? 'text';
    _choices = List.of(e?.choices ?? const <String>[]);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _unitCtrl.dispose();
    _defaultCtrl.dispose();
    _sortCtrl.dispose();
    _choiceCtrl.dispose();
    super.dispose();
  }

  bool get _hasChoices => _fieldType == 'select' || _fieldType == 'multiselect';

  bool get _isNumeric => _fieldType == 'number';

  void _addChoice() {
    final raw = _choiceCtrl.text.trim();
    if (raw.isEmpty) return;
    if (_choices.contains(raw)) return;
    setState(() {
      _choices = [..._choices, raw]..sort();
      _choiceCtrl.clear();
    });
  }

  void _removeChoice(String value) {
    setState(() => _choices = _choices.where((c) => c != value).toList());
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);

    final name = _nameCtrl.text.trim();
    final unit = _unitCtrl.text.trim().isEmpty ? null : _unitCtrl.text.trim();
    final defaultValue = _defaultCtrl.text.trim().isEmpty
        ? null
        : _defaultCtrl.text.trim();
    final sortOrder = int.tryParse(_sortCtrl.text.trim()) ?? 0;

    try {
      final notifier = ref.read(
        printingExtraFieldDefsControllerProvider.notifier,
      );
      if (_isEditing) {
        await notifier.updateExtraFieldDef(
          widget.existing!.id,
          ExtraFieldDefUpdate(
            name: name,
            fieldType: _fieldType,
            unit: unit,
            defaultValue: defaultValue,
            choices: _hasChoices ? List.of(_choices) : const <String>[],
            multiChoice: _fieldType == 'multiselect',
            sortOrder: sortOrder,
          ),
        );
      } else {
        await notifier.createExtraFieldDef(
          ExtraFieldDefCreate(
            entityType: widget.entityType,
            name: name,
            fieldType: _fieldType,
            unit: unit,
            defaultValue: defaultValue,
            choices: _hasChoices ? List.of(_choices) : const <String>[],
            multiChoice: _fieldType == 'multiselect',
            sortOrder: sortOrder,
          ),
        );
      }
      if (!mounted) return;
      final state = ref.read(printingExtraFieldDefsControllerProvider);
      if (state.mutationStatus ==
          PrintingExtraFieldDefsMutationStatus.failure) {
        setState(() => _submitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to save extra field. Try again.'),
          ),
        );
      } else {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Extra field "$name" saved.')));
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save extra field. Try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(HoomiSpacing.radiusXl)),
      ),
      title: Text(_isEditing ? 'Edit Extra Field' : 'Create Extra Field'),
      content: SizedBox(
        width: 480,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _entityBadge(widget.entityType),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  key: const ValueKey('extraFieldName'),
                  controller: _nameCtrl,
                  decoration: const InputDecoration(labelText: 'Name'),
                  maxLength: 100,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return 'Name is required';
                    }
                    if (v.trim().length > 100) {
                      return 'Max 100 characters';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: HoomiSpacing.sm),
                DropdownButtonFormField<String>(
                  key: const ValueKey('extraFieldType'),
                  initialValue: _fieldType,
                  decoration: const InputDecoration(labelText: 'Field type'),
                  items: _fieldTypes
                      .map(
                        (t) =>
                            DropdownMenuItem<String>(value: t, child: Text(t)),
                      )
                      .toList(),
                  onChanged: (v) {
                    if (v == null || v == _fieldType) return;
                    setState(() {
                      _fieldType = v;
                      if (!_hasChoices) _choices = const <String>[];
                    });
                  },
                ),
                if (_isNumeric) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _unitCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Unit (optional)',
                      hintText: 'mm, g, °C, ...',
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _defaultCtrl,
                  decoration: InputDecoration(
                    labelText: 'Default value (optional)',
                    hintText: _hintForType(),
                  ),
                ),
                if (_hasChoices) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          key: const ValueKey('extraFieldChoiceInput'),
                          controller: _choiceCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Choice',
                          ),
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _addChoice(),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.sm),
                      IconButton(
                        key: const ValueKey('extraFieldAddChoiceBtn'),
                        onPressed: _addChoice,
                        icon: const Icon(Icons.add),
                        tooltip: 'Add choice',
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  if (_choices.isEmpty)
                    Text(
                      'Add at least one choice',
                      style: Theme.of(context).textTheme.bodySmall,
                    )
                  else
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      children: [
                        for (final c in _choices)
                          InputChip(
                            label: Text(c),
                            onDeleted: () => _removeChoice(c),
                          ),
                      ],
                    ),
                ],
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  controller: _sortCtrl,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Sort order'),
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
          key: const ValueKey('extraFieldSubmitBtn'),
          onPressed: _submitting ? null : _submit,
          child: _submitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(_isEditing ? 'Save' : 'Create'),
        ),
      ],
    );
  }

  String _hintForType() {
    switch (_fieldType) {
      case 'number':
        return 'e.g. 1.75';
      case 'date':
        return 'YYYY-MM-DD';
      case 'boolean':
        return 'true / false';
      default:
        return '';
    }
  }

  Widget _entityBadge(String entityType) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HoomiSpacing.sm,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
        ),
        child: Text(
          'Entity: $entityType',
          style: Theme.of(context).textTheme.labelSmall,
        ),
      ),
    );
  }
}
