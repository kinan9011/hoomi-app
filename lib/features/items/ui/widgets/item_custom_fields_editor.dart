import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/item_models.dart';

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
    widget.onChanged(_fields);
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
    if (_newKeyController.text.trim().isEmpty) return;
    final newField = ItemCustomField(
      type: _newFieldType ?? 'text',
      name: _newKeyController.text.trim(),
      textValue: _newFieldType == 'text' ? _newValueController.text.trim() : '',
      numberValue: _newFieldType == 'number'
          ? int.tryParse(_newValueController.text.trim()) ?? 0
          : 0,
    );
    setState(() {
      _fields.add(newField);
      _addingNew = false;
      _editingIndex = null;
    });
    _newKeyController.clear();
    _newValueController.clear();
    _notify();
  }

  Widget _buildIdleRow(int index, ItemCustomField field) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    if (field.type == 'boolean') {
      return ListTile(
        leading: Icon(
          Icons.lock_outline,
          size: 16,
          color: theme.colorScheme.outline,
        ),
        title: Text(field.name, style: theme.textTheme.labelLarge),
        subtitle: Text(
          field.booleanValue == true ? 'true' : 'false',
          style: theme.textTheme.bodyMedium,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
        dense: true,
      );
    }
    return ListTile(
      leading: Icon(Icons.drag_handle, color: theme.colorScheme.outline),
      title: Text(field.name, style: theme.textTheme.labelLarge),
      subtitle: Text(
        field.type == 'number' ? field.numberValue.toString() : field.textValue,
        style: theme.textTheme.bodyMedium,
      ),
      trailing: Tooltip(
        message: l10n.itemFormFieldValueLabel,
        child: IconButton(
          icon: const Icon(Icons.edit_outlined),
          onPressed: () {
            _ensureController(field);
            setState(() => _editingIndex = index);
          },
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: HoomiSpacing.md),
      dense: true,
    );
  }

  Widget _buildEditRow(int index, ItemCustomField field) {
    final l10n = AppLocalizations.of(context)!;
    final key = _fieldKey(field);
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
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
                ? TextInputType.number
                : TextInputType.text,
            decoration: InputDecoration(
              labelText: l10n.itemFormFieldValueLabel,
              hintText: field.type == 'number'
                  ? l10n.itemFormFieldValueHintNumber
                  : l10n.itemFormFieldValueHintText,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                final updatedField = field.copyWith(
                  name: _keyControllers[key]!.text.trim(),
                  textValue: field.type == 'text'
                      ? _valueControllers[key]!.text.trim()
                      : field.textValue,
                  numberValue: field.type == 'number'
                      ? int.tryParse(_valueControllers[key]!.text.trim()) ??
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
    return Padding(
      padding: const EdgeInsets.all(HoomiSpacing.md),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                l10n.itemFormFieldTypeLabel,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(width: HoomiSpacing.sm),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(
                    value: 'text',
                    label: Text(l10n.itemFormFieldTypeText),
                  ),
                  ButtonSegment(
                    value: 'number',
                    label: Text(l10n.itemFormFieldTypeNumber),
                  ),
                ],
                selected: {_newFieldType!},
                onSelectionChanged: (s) =>
                    setState(() => _newFieldType = s.first),
                showSelectedIcon: false,
              ),
            ],
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: _newKeyController,
            decoration: InputDecoration(
              labelText: l10n.itemFormFieldNameLabel,
              hintText: l10n.itemFormFieldNameHint,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          TextFormField(
            controller: _newValueController,
            keyboardType: _newFieldType == 'number'
                ? TextInputType.number
                : TextInputType.text,
            decoration: InputDecoration(
              labelText: l10n.itemFormFieldValueLabel,
              hintText: _newFieldType == 'number'
                  ? l10n.itemFormFieldValueHintNumber
                  : l10n.itemFormFieldValueHintText,
            ),
          ),
          const SizedBox(height: HoomiSpacing.sm),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextButton(
                  onPressed: () => setState(() => _addingNew = false),
                  child: Text(l10n.cancel),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                TextButton(
                  onPressed: _commitAdd,
                  child: Text(l10n.itemFormFieldDone),
                ),
              ],
            ),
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
