import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/printing_extra_field_defs_controller.dart';
import '../../models/printing_models.dart';

/// Localized label for an extra-field `fieldType` (raw value as fallback).
String localizedExtraFieldType(String type, AppLocalizations l10n) =>
    switch (type) {
      'text' => l10n.printingExtraFieldTypeText,
      'number' => l10n.printingExtraFieldTypeNumber,
      'select' => l10n.printingExtraFieldTypeSelect,
      'multiselect' => l10n.printingExtraFieldTypeMultiselect,
      'date' => l10n.printingExtraFieldTypeDate,
      'boolean' => l10n.printingExtraFieldTypeBoolean,
      _ => type,
    };

/// Localized label for an extra-field `entityType`.
String localizedExtraFieldEntity(String entityType, AppLocalizations l10n) =>
    switch (entityType) {
      'manufacturer' => l10n.printingExtraFieldsEntityManufacturer,
      'filament' => l10n.printingExtraFieldsEntityFilament,
      _ => l10n.printingExtraFieldsEntitySpool,
    };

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
  bool _showChoicesError = false;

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
      _showChoicesError = false;
    });
  }

  void _removeChoice(String value) {
    setState(() => _choices = _choices.where((c) => c != value).toList());
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context)!;
    // A choice typed but not yet added would otherwise be silently lost.
    if (_hasChoices) _addChoice();
    final formValid = _formKey.currentState!.validate();
    if (!formValid || (_hasChoices && _choices.isEmpty)) {
      setState(() => _showChoicesError = _hasChoices && _choices.isEmpty);
      return;
    }
    setState(() => _submitting = true);

    final name = _nameCtrl.text.trim();
    final unit = _isNumeric && _unitCtrl.text.trim().isNotEmpty
        ? _unitCtrl.text.trim()
        : null;
    final defaultValue = _normalizedDefault();
    final sortOrder = int.tryParse(_sortCtrl.text.trim()) ?? 0;
    final choices = _hasChoices ? List.of(_choices) : const <String>[];
    final messenger = ScaffoldMessenger.of(context);

    try {
      final notifier = ref.read(
        printingExtraFieldDefsControllerProvider.notifier,
      );
      // Both calls rethrow on failure.
      if (_isEditing) {
        await notifier.updateExtraFieldDef(
          widget.existing!.id,
          ExtraFieldDefUpdate(
            name: name,
            fieldType: _fieldType,
            unit: unit,
            defaultValue: defaultValue,
            choices: choices,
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
            choices: choices,
            multiChoice: _fieldType == 'multiselect',
            sortOrder: sortOrder,
          ),
        );
      }
      if (!mounted) return;
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.printingExtraFieldSaved(name))),
      );
    } catch (_) {
      if (!mounted) return;
      setState(() => _submitting = false);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.printingExtraFieldSaveFailed)),
      );
    }
  }

  /// Trimmed default value in the canonical form the backend stores
  /// ("1.75" not "1,75"), or null when empty.
  String? _normalizedDefault() {
    final raw = _defaultCtrl.text.trim();
    if (raw.isEmpty) return null;
    return switch (_fieldType) {
      'number' => raw.replaceAll(',', '.'),
      'boolean' => raw.toLowerCase(),
      _ => raw,
    };
  }

  String? _validateDefault(String? v, AppLocalizations l10n) {
    final raw = v?.trim() ?? '';
    if (raw.isEmpty) return null;
    final ok = switch (_fieldType) {
      'number' => double.tryParse(raw.replaceAll(',', '.')) != null,
      'date' =>
        RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(raw) &&
            DateTime.tryParse(raw) != null,
      'boolean' => const {'true', 'false'}.contains(raw.toLowerCase()),
      'select' => _choices.contains(raw),
      _ => true,
    };
    return ok ? null : l10n.printingExtraFieldDefaultInvalid;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return AlertDialog(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(HoomiSpacing.radiusXl)),
      ),
      title: Text(
        _isEditing
            ? l10n.printingExtraFieldEditTitle
            : l10n.printingExtraFieldCreateTitle,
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
                _entityBadge(l10n),
                const SizedBox(height: HoomiSpacing.md),
                TextFormField(
                  key: const ValueKey('extraFieldName'),
                  controller: _nameCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.printingExtraFieldNameLabel,
                  ),
                  maxLength: 100,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? l10n.printingExtraFieldNameRequired
                      : null,
                ),
                const SizedBox(height: HoomiSpacing.sm),
                DropdownButtonFormField<String>(
                  key: const ValueKey('extraFieldType'),
                  initialValue: _fieldType,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.printingExtraFieldTypeLabel,
                  ),
                  items: [
                    for (final t in _fieldTypes)
                      DropdownMenuItem<String>(
                        value: t,
                        child: Text(
                          localizedExtraFieldType(t, l10n),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    // Keep an unknown server value selectable instead of
                    // crashing the dropdown assertion.
                    if (!_fieldTypes.contains(_fieldType))
                      DropdownMenuItem<String>(
                        value: _fieldType,
                        child: Text(_fieldType),
                      ),
                  ],
                  onChanged: _submitting
                      ? null
                      : (v) {
                          if (v == null || v == _fieldType) return;
                          setState(() {
                            _fieldType = v;
                            if (!_hasChoices) {
                              _choices = const <String>[];
                              _showChoicesError = false;
                            }
                          });
                        },
                ),
                if (_isNumeric) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  TextFormField(
                    controller: _unitCtrl,
                    decoration: InputDecoration(
                      labelText: l10n.printingExtraFieldUnitLabel,
                      hintText: l10n.printingExtraFieldUnitHint,
                    ),
                  ),
                ],
                if (_hasChoices) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          key: const ValueKey('extraFieldChoiceInput'),
                          controller: _choiceCtrl,
                          decoration: InputDecoration(
                            labelText: l10n.printingExtraFieldChoiceLabel,
                          ),
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _addChoice(),
                        ),
                      ),
                      const SizedBox(width: HoomiSpacing.xs),
                      IconButton(
                        key: const ValueKey('extraFieldAddChoiceBtn'),
                        onPressed: _addChoice,
                        icon: const Icon(Icons.add),
                        tooltip: l10n.printingExtraFieldAddChoice,
                      ),
                    ],
                  ),
                  const SizedBox(height: HoomiSpacing.xs),
                  if (_choices.isEmpty)
                    Text(
                      l10n.printingExtraFieldChoicesRequired,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: _showChoicesError
                            ? theme.colorScheme.error
                            : null,
                      ),
                    )
                  else
                    Wrap(
                      spacing: HoomiSpacing.xs,
                      runSpacing: HoomiSpacing.xs,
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
                  key: const ValueKey('extraFieldDefault'),
                  controller: _defaultCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.printingExtraFieldDefaultLabel,
                    hintText: switch (_fieldType) {
                      'number' => l10n.printingExtraFieldDefaultHintNumber,
                      'date' => l10n.printingExtraFieldDefaultHintDate,
                      'boolean' => l10n.printingExtraFieldDefaultHintBoolean,
                      _ => null,
                    },
                  ),
                  keyboardType: _isNumeric
                      ? const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        )
                      : null,
                  validator: (v) => _validateDefault(v, l10n),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                TextFormField(
                  key: const ValueKey('extraFieldSortOrder'),
                  controller: _sortCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                    signed: true,
                  ),
                  decoration: InputDecoration(
                    labelText: l10n.printingExtraFieldSortOrderLabel,
                  ),
                  validator: (v) =>
                      (v == null ||
                          v.trim().isEmpty ||
                          int.tryParse(v.trim()) != null)
                      ? null
                      : l10n.printingExtraFieldWholeNumber,
                ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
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
              : Text(
                  _isEditing ? l10n.save : l10n.printingExtraFieldCreateAction,
                ),
        ),
      ],
    );
  }

  Widget _entityBadge(AppLocalizations l10n) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HoomiSpacing.sm,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusXs),
      ),
      child: Text(
        l10n.printingExtraFieldAppliesTo(
          localizedExtraFieldEntity(widget.entityType, l10n),
        ),
        style: theme.textTheme.labelSmall,
      ),
    );
  }
}
