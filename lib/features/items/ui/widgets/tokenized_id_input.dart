import 'package:flutter/material.dart';

import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../l10n/app_localizations.dart';

class TokenizedIdInput extends StatefulWidget {
  const TokenizedIdInput({
    super.key,
    required this.label,
    required this.initialValues,
    required this.onChanged,
    this.allowMultiple = true,
  });

  final String label;
  final List<String> initialValues;
  final ValueChanged<List<String>> onChanged;
  final bool allowMultiple;

  @override
  State<TokenizedIdInput> createState() => _TokenizedIdInputState();
}

class _TokenizedIdInputState extends State<TokenizedIdInput> {
  late final TextEditingController _controller;
  late List<String> _values;
  String? _errorText;

  static final RegExp _uuidPattern = RegExp(
    r'^[0-9a-fA-F]{8}-'
    r'[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{4}-'
    r'[0-9a-fA-F]{12}$',
  );

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    _values = [...widget.initialValues];
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  labelText: widget.label,
                  errorText: _errorText,
                ),
              ),
            ),
            const SizedBox(width: HoomiSpacing.sm),
            FilledButton.tonalIcon(
              onPressed: _addValue,
              icon: const Icon(Icons.add),
              label: Text(l10n.itemsAddFilterValue),
            ),
          ],
        ),
        if (_values.isNotEmpty) ...[
          const SizedBox(height: HoomiSpacing.sm),
          Wrap(
            spacing: HoomiSpacing.sm,
            runSpacing: HoomiSpacing.sm,
            children: [
              for (final value in _values)
                InputChip(
                  label: Text(value),
                  onDeleted: () {
                    setState(() {
                      _values = _values.where((item) => item != value).toList();
                    });
                    widget.onChanged(_values);
                  },
                ),
            ],
          ),
        ],
      ],
    );
  }

  void _addValue() {
    final value = _controller.text.trim();
    if (!_uuidPattern.hasMatch(value)) {
      final l10n = AppLocalizations.of(context)!;
      setState(() {
        _errorText = l10n.itemsInvalidId;
      });
      return;
    }

    setState(() {
      _errorText = null;
      if (!widget.allowMultiple) {
        _values = [value];
      } else if (!_values.contains(value)) {
        _values = [..._values, value];
      }
      _controller.clear();
    });
    widget.onChanged(_values);
  }
}
