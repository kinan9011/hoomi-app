import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/item_form_controller.dart';
import '../../models/item_models.dart';

/// Custom number fields are integers on the backend (`numberValue int`).
final _wholeNumberFormatter = FilteringTextInputFormatter.allow(
  RegExp('[-0-9\u0660-\u0669\u06F0-\u06F9]'),
);

int? _parseWhole(String text) => parseItemFormWholeNumber(text, 'en');

class ItemCustomFieldsEditor extends StatefulWidget {
  const ItemCustomFieldsEditor({
    super.key,
    required this.fields,
    required this.onChanged,
  });

  final List<ItemCustomField> fields;
  final void Function(List<ItemCustomField> fields) onChanged;

  @override
  State<ItemCustomFieldsEditor> createState() => _ItemCustomFieldsEditorState();
}

class _ItemCustomFieldsEditorState extends State<ItemCustomFieldsEditor> {
  late List<ItemCustomField> _fields;
  int? _editingIndex;
  final Map<String, TextEditingController> _keyControllers = {};
  final Map<String, TextEditingController> _valueControllers = {};
  String? _newFieldType = 'text';
  bool _addingNew = false;
  bool _showNameError = false;
  final TextEditingController _newKeyController = TextEditingController();
  final TextEditingController _newValueController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fields = List.from(widget.fields);
  }

  @override
  void didUpdateWidget(ItemCustomFieldsEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.fields != oldWidget.fields) {
      _fields = List.from(widget.fields);
    }
  }

  void _notify() {
    // Hand out a copy: the form state must not alias this mutable list.
    widget.onChanged(List.unmodifiable(_fields));
  }

  String _fieldKey(ItemCustomField f) => f.id ?? f.name;

  void _dismissField(int index) {
    final removedField = _fields[index];
    final key = _fieldKey(removedField);
    _keyControllers.remove(key)?.dispose();
    _valueControllers.remove(key)?.dispose();
    setState(() {
      _fields.removeAt(index);
      if (_editingIndex == index) {
        _editingIndex = null;
      } else if (_editingIndex != null && _editingIndex! > index) {
        _editingIndex = _editingIndex! - 1;
      }
    });
    _notify();

    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.itemFormCustomFieldRemoved),
        action: SnackBarAction(
          label: l10n.itemFormCustomFieldUndo,
          onPressed: () {
            setState(() {
              _fields.insert(index, removedField);
            });
            _notify();
          },
        ),
      ),
    );
  }

  void _ensureController(ItemCustomField field) {
    final key = _fieldKey(field);
    if (!_keyControllers.containsKey(key)) {
      _keyControllers[key] = TextEditingController(text: field.name);
    }
    if (!_valueControllers.containsKey(key)) {
      _valueControllers[key] = TextEditingController(
        text: field.type == 'number'
            ? field.numberValue.toString()
            : field.textValue,
      );
    }
  }

  void _commitAdd() {
    if (_newKeyController.text.trim().isEmpty) {
      setState(() => _showNameError = true);
      return;
    }
    final newField = ItemCustomField(
      type: _newFieldType ?? 'text',
      name: _newKeyController.text.trim(),
      textValue: _newFieldType == 'text' ? _newValueController.text.trim() : '',
      numberValue: _newFieldType == 'number'
          ? _parseWhole(_newValueController.text) ?? 0
          : 0,
    );
    setState(() {
      _fields.add(newField);
      _addingNew = false;
      _showNameError = false;
      _editingIndex = null;
    });
    _newKeyController.clear();
    _newValueController.clear();
    _notify();
  }

  Widget _buildIdleRow(int index, ItemCustomField field) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final isBoolean = field.type == 'boolean';
    return ListTile(
      leading: Icon(switch (field.type) {
        'number' => Icons.numbers,
        'boolean' => Icons.toggle_on_outlined,
        _ => Icons.text_fields,
      }, color: theme.colorScheme.onSurfaceVariant),
      title: Text(field.name, style: theme.textTheme.labelLarge),
      subtitle: isBoolean
          ? null
          : Text(
              field.type == 'number'
                  ? field.numberValue.toString()
                  : field.textValue,
              style: theme.textTheme.bodyMedium,
            ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isBoolean)
            Switch(
              value: field.booleanValue,
              onChanged: (value) {
                setState(
                  () => _fields[index] = field.copyWith(booleanValue: value),
                );
                _notify();
              },
            )
          else
            IconButton(
              tooltip: l10n.itemFormEditField,
              icon: const Icon(Icons.edit_outlined),
              onPressed: () {
                _ensureController(field);
                setState(() => _editingIndex = index);
              },
            ),
          IconButton(
            tooltip: l10n.itemFormRemoveField,
            icon: const Icon(Icons.delete_outline),
            onPressed: () => _dismissField(index),
          ),
        ],
      ),
      contentPadding: EdgeInsets.zero,
      // Tight leading: the row sits inside a padded glass section.
      minLeadingWidth: 24,
      horizontalTitleGap: 10,
      dense: true,
    );
  }

  Widget _buildEditRow(int index, ItemCustomField field) {
    final l10n = AppLocalizations.of(context)!;
    final key = _fieldKey(field);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Column(
        children: [
          TextFormField(
            controller: _keyControllers[key],
            decoration: InputDecoration(
              labelText: l10n.itemFormFieldNameLabel,
              hintText: l10n.itemFormFieldNameHint,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: _valueControllers[key],
            keyboardType: field.type == 'number'
                ? const TextInputType.numberWithOptions(signed: true)
                : TextInputType.text,
            inputFormatters: field.type == 'number'
                ? [_wholeNumberFormatter]
                : null,
            decoration: InputDecoration(
              labelText: l10n.itemFormFieldValueLabel,
              hintText: field.type == 'number'
                  ? l10n.itemFormFieldValueHintNumber
                  : l10n.itemFormFieldValueHintText,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(
              onPressed: () {
                final newName = _keyControllers[key]!.text.trim();
                final updatedField = field.copyWith(
                  name: newName.isEmpty ? field.name : newName,
                  textValue: field.type == 'text'
                      ? _valueControllers[key]!.text.trim()
                      : field.textValue,
                  numberValue: field.type == 'number'
                      ? _parseWhole(_valueControllers[key]!.text) ??
                            field.numberValue
                      : field.numberValue,
                );
                setState(() {
                  _fields[index] = updatedField;
                  _editingIndex = null;
                });
                _notify();
              },
              child: Text(l10n.itemFormFieldDone),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddNewRow() {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final type = _newFieldType ?? 'text';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: HoomiSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.itemFormFieldTypeLabel, style: theme.textTheme.bodySmall),
          const SizedBox(height: HoomiSpacing.xs),
          // Chips wrap instead of a fixed segmented row, so long labels
          // (de) and large text never squeeze into one letter per line.
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.xs,
            children: [
              for (final (value, label) in [
                ('text', l10n.itemFormFieldTypeText),
                ('number', l10n.itemFormFieldTypeNumber),
                ('boolean', l10n.itemFormFieldTypeBoolean),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: type == value,
                  onSelected: (_) => setState(() => _newFieldType = value),
                ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: _newKeyController,
            textInputAction: TextInputAction.next,
            decoration: InputDecoration(
              labelText: l10n.itemFormFieldNameLabel,
              hintText: l10n.itemFormFieldNameHint,
              errorText: _showNameError ? l10n.itemFormFieldNameRequired : null,
            ),
            onChanged: (_) {
              if (_showNameError) setState(() => _showNameError = false);
            },
          ),
          if (type != 'boolean') ...[
            const SizedBox(height: HoomiSpacing.sm),
            TextFormField(
              controller: _newValueController,
              keyboardType: type == 'number'
                  ? const TextInputType.numberWithOptions(signed: true)
                  : TextInputType.text,
              inputFormatters: type == 'number'
                  ? [_wholeNumberFormatter]
                  : null,
              decoration: InputDecoration(
                labelText: l10n.itemFormFieldValueLabel,
                hintText: type == 'number'
                    ? l10n.itemFormFieldValueHintNumber
                    : l10n.itemFormFieldValueHintText,
              ),
              onFieldSubmitted: (_) => _commitAdd(),
            ),
          ],
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            alignment: WrapAlignment.end,
            spacing: HoomiSpacing.sm,
            children: [
              TextButton(
                onPressed: () => setState(() {
                  _addingNew = false;
                  _showNameError = false;
                }),
                child: Text(l10n.cancel),
              ),
              FilledButton.tonal(
                onPressed: _commitAdd,
                child: Text(l10n.itemFormFieldDone),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _keyControllers.values) {
      c.dispose();
    }
    for (final c in _valueControllers.values) {
      c.dispose();
    }
    _newKeyController.dispose();
    _newValueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return Column(
      children: [
        // Empty state
        if (_fields.isEmpty && !_addingNew) ...[
          const SizedBox(height: HoomiSpacing.md),
          Center(
            child: Text(
              l10n.itemFormCustomFieldsEmpty,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
          ),
          const SizedBox(height: HoomiSpacing.md),
        ],

        // Field rows
        ..._fields.asMap().entries.map((entry) {
          final index = entry.key;
          final field = entry.value;
          final isEditing = _editingIndex == index;

          return Dismissible(
            key: ValueKey('cf_${field.id ?? field.name}_$index'),
            direction: Directionality.of(context) == TextDirection.rtl
                ? DismissDirection.startToEnd
                : DismissDirection.endToStart,
            background: Container(
              alignment: Directionality.of(context) == TextDirection.rtl
                  ? Alignment.centerLeft
                  : Alignment.centerRight,
              padding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
              color: theme.colorScheme.error,
              child: Icon(
                Icons.delete_outline,
                color: theme.colorScheme.onError,
              ),
            ),
            onDismissed: (_) => _dismissField(index),
            child: isEditing
                ? _buildEditRow(index, field)
                : _buildIdleRow(index, field),
          );
        }),

        // Add new row (inline when _addingNew)
        if (_addingNew) _buildAddNewRow(),

        // Add field button
        if (!_addingNew)
          TextButton.icon(
            onPressed: () => setState(() {
              _addingNew = true;
              _newKeyController.clear();
              _newValueController.clear();
              _newFieldType = 'text';
            }),
            icon: const Icon(Icons.add),
            label: Text(l10n.itemFormAddField),
          ),
      ],
    );
  }
}
