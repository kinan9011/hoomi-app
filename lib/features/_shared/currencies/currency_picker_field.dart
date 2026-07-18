import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'currencies_controller.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

class CurrencyPickerField extends ConsumerStatefulWidget {
  const CurrencyPickerField({
    super.key,
    required this.value,
    required this.onChanged,
    this.decoration = const InputDecoration(),
    this.validator,
  });

  final String? value;
  final ValueChanged<String?> onChanged;
  final InputDecoration decoration;
  final FormFieldValidator<String>? validator;

  @override
  ConsumerState<CurrencyPickerField> createState() =>
      _CurrencyPickerFieldState();
}

class _CurrencyPickerFieldState extends ConsumerState<CurrencyPickerField> {
  late TextEditingController _displayController;

  @override
  void initState() {
    super.initState();
    _displayController = TextEditingController(
      text: _getDisplayText(widget.value),
    );
  }

  @override
  void didUpdateWidget(covariant CurrencyPickerField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _displayController.text = _getDisplayText(widget.value);
    }
  }

  @override
  void dispose() {
    _displayController.dispose();
    super.dispose();
  }

  String _getDisplayText(String? code) {
    if (code == null) return '';
    final currencies = ref.read(currenciesControllerProvider);
    final match = currencies
        .where((c) => c.code.toLowerCase() == code.toLowerCase())
        .firstOrNull;
    if (match != null) {
      return '${match.code} - ${match.name}';
    }
    return code.toUpperCase();
  }

  Future<void> _showPicker() async {
    final selectedCode = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return const _CurrencyPickerSheet();
      },
    );

    if (selectedCode != null && selectedCode != widget.value) {
      widget.onChanged(selectedCode);
      _displayController.text = _getDisplayText(selectedCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _displayController,
      readOnly: true,
      onTap: _showPicker,
      decoration: widget.decoration.copyWith(
        suffixIcon: const Icon(Icons.keyboard_arrow_down),
      ),
      validator: widget.validator,
    );
  }
}

class _CurrencyPickerSheet extends ConsumerStatefulWidget {
  const _CurrencyPickerSheet();

  @override
  ConsumerState<_CurrencyPickerSheet> createState() =>
      _CurrencyPickerSheetState();
}

class _CurrencyPickerSheetState extends ConsumerState<_CurrencyPickerSheet> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final allCurrencies = ref.watch(currenciesControllerProvider);

    final filtered = allCurrencies.where((c) {
      final query = _searchQuery.toLowerCase();
      return c.code.toLowerCase().contains(query) ||
          c.name.toLowerCase().contains(query);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.only(top: HoomiSpacing.sm),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurfaceVariant.withValues(
                    alpha: 0.4,
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(HoomiSpacing.md),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.actionSearch,
                    filled: true,
                    fillColor: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 20),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                  ),
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final c = filtered[index];
                    return ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Text(
                          c.symbol,
                          style: TextStyle(
                            color: theme.colorScheme.onPrimaryContainer,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      title: Text(c.code),
                      subtitle: Text(c.name),
                      onTap: () {
                        Navigator.of(context).pop(c.code);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
