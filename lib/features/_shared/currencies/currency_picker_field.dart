import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'currencies_controller.dart';
import 'currencies_models.dart';
import '../../../core/theme/hoomi_spacing.dart';
import '../../../l10n/app_localizations.dart';

/// Read-only form field that opens a searchable currency sheet.
///
/// [validator] receives the selected currency *code* (or null), not the
/// "USD - US Dollar" display text, so `v == null` checks work as written.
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
  late final TextEditingController _displayController;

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
    if (code == null || code.isEmpty) return '';
    final match = _find(ref.read(currenciesControllerProvider), code);
    return match == null ? code.toUpperCase() : '${match.code} - ${match.name}';
  }

  Future<void> _showPicker() async {
    final selectedCode = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CurrencyPickerSheet(selected: widget.value),
    );

    if (selectedCode != null && selectedCode != widget.value) {
      widget.onChanged(selectedCode);
      _displayController.text = _getDisplayText(selectedCode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final validator = widget.validator;
    return TextFormField(
      controller: _displayController,
      readOnly: true,
      onTap: _showPicker,
      decoration: widget.decoration.copyWith(
        suffixIcon: const Icon(Icons.keyboard_arrow_down),
      ),
      validator: validator == null
          ? null
          : (_) {
              final code = widget.value;
              return validator(code == null || code.isEmpty ? null : code);
            },
    );
  }
}

CurrencyDto? _find(List<CurrencyDto> all, String code) {
  final upper = code.toUpperCase();
  return all.where((c) => c.code.toUpperCase() == upper).firstOrNull;
}

class _CurrencyPickerSheet extends ConsumerStatefulWidget {
  const _CurrencyPickerSheet({this.selected});

  final String? selected;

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
    final selected = widget.selected?.toUpperCase();

    final query = _searchQuery.trim().toLowerCase();
    final filtered = allCurrencies.where((c) {
      return c.code.toLowerCase().contains(query) ||
          c.name.toLowerCase().contains(query) ||
          c.symbol.toLowerCase().contains(query);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (context, scrollController) {
        // Material, not a coloured Container: the ListTiles below paint
        // their ink on the nearest Material (Flutter 3.47 asserts otherwise).
        return Material(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(HoomiSpacing.radiusXl),
          ),
          child: Column(
            children: [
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
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: l10n.actionSearch,
                    filled: true,
                    fillColor: theme.colorScheme.surfaceContainerHighest
                        .withValues(alpha: 0.5),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: HoomiSpacing.md,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, size: 20),
                            tooltip: MaterialLocalizations.of(
                              context,
                            ).deleteButtonTooltip,
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                  ),
                  onChanged: (val) => setState(() => _searchQuery = val),
                ),
              ),
              Expanded(
                child: filtered.isEmpty
                    ? ListView(
                        controller: scrollController,
                        padding: const EdgeInsets.all(HoomiSpacing.lg),
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 40,
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                          const SizedBox(height: HoomiSpacing.sm),
                          Text(
                            l10n.globalSearchNoResults,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      )
                    : ListView.builder(
                        controller: scrollController,
                        // Keep the last rows reachable above the keyboard.
                        padding: EdgeInsets.only(
                          bottom: MediaQuery.viewInsetsOf(context).bottom,
                        ),
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final c = filtered[index];
                          final isSelected = c.code.toUpperCase() == selected;
                          return ListTile(
                            selected: isSelected,
                            leading: CircleAvatar(
                              backgroundColor:
                                  theme.colorScheme.primaryContainer,
                              // Symbols like "CHF" or "лв." are wider than
                              // the avatar; scale them instead of wrapping
                              // one letter per line.
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: FittedBox(
                                  child: Text(
                                    c.symbol.isEmpty ? c.code : c.symbol,
                                    maxLines: 1,
                                    style: TextStyle(
                                      color:
                                          theme.colorScheme.onPrimaryContainer,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            title: Text(c.code),
                            subtitle: Text(
                              c.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: isSelected
                                ? Icon(
                                    Icons.check,
                                    color: theme.colorScheme.primary,
                                  )
                                : null,
                            onTap: () => Navigator.of(context).pop(c.code),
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
