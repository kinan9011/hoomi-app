import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/pantry/widgets/pantry_unit_dropdown.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../features/food/data/food_repository.dart';
import '../../../../features/food/models/food_models.dart';
import '../../../../features/supplies/data/supplies_repository.dart';
import '../../../../features/supplies/models/supplies_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';

enum _LinkKind { none, food, supplies }

class RecipeIngredientEditDialog extends ConsumerStatefulWidget {
  const RecipeIngredientEditDialog({
    super.key,
    this.initial,
    this.onCreate,
  });

  final RecipeIngredientOut? initial;

  /// Called when the user saves in add mode. The callback performs the
  /// mutation and returns `true` only when it succeeds.
  final Future<bool> Function(RecipeIngredientCreate payload)? onCreate;

  @override
  ConsumerState<RecipeIngredientEditDialog> createState() =>
      _RecipeIngredientEditDialogState();
}

class _RecipeIngredientEditDialogState
    extends ConsumerState<RecipeIngredientEditDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FocusNode _nameFocus = FocusNode();
  final FocusNode _quantityFocus = FocusNode();

  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;
  PantryUnit? _selectedUnit;
  late bool _optional;
  late _LinkKind _linkKind;
  String? _linkedId;
  String? _linkedName;
  bool _submitting = false;
  bool _mutationFailed = false;

  bool get _isEdit => widget.initial != null;
  bool get _canAddMore => !_isEdit && widget.onCreate != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameController = TextEditingController(text: initial?.name ?? '');
    _quantityController = TextEditingController(
      text: initial != null && initial.quantity >= 0
          ? initial.quantity.toString()
          : '1',
    );
    _selectedUnit = _parseUnit(initial?.unit);
    _optional = initial?.optional ?? false;

    if (initial?.foodItem != null) {
      _linkKind = _LinkKind.food;
      _linkedId = initial!.foodItem!.id;
      _linkedName = initial.foodItem!.name;
    } else if (initial?.suppliesItem != null) {
      _linkKind = _LinkKind.supplies;
      _linkedId = initial!.suppliesItem!.id;
      _linkedName = initial.suppliesItem!.name;
    } else {
      _linkKind = _LinkKind.none;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _nameFocus.dispose();
    _quantityFocus.dispose();
    super.dispose();
  }

  String? get _foodItemId => _linkKind == _LinkKind.food ? _linkedId : null;
  String? get _suppliesItemId =>
      _linkKind == _LinkKind.supplies ? _linkedId : null;

  PantryUnit? _parseUnit(String? raw) {
    final value = raw?.trim();
    if (value == null || value.isEmpty) return null;
    for (final unit in PantryUnit.values) {
      if (unit.toJson() == value || unit.name == value) return unit;
    }
    return null;
  }


  num? _parseQuantity() {
    return _tryParseLocalizedNumber(
      _quantityController.text,
      Localizations.localeOf(context),
    );
  }

  RecipeIngredientCreate _buildCreate() {
    return RecipeIngredientCreate(
      name: _nameController.text.trim(),
      quantity: _parseQuantity()!,
      unit: _selectedUnit?.toJson() ?? '',
      optional: _optional,
      foodItemId: _foodItemId,
      suppliesItemId: _suppliesItemId,
    );
  }

  RecipeIngredientUpdate _buildUpdate() {
    return RecipeIngredientUpdate(
      name: _nameController.text.trim(),
      quantity: _parseQuantity()!,
      unit: _selectedUnit?.toJson() ?? '',
      optional: _optional,
      foodItemId: _foodItemId,
      suppliesItemId: _suppliesItemId,
    );
  }

  void _resetForNext() {
    _nameController.clear();
    _quantityController.text = '1';
    setState(() {
      _selectedUnit = null;
      _optional = false;
      _linkKind = _LinkKind.none;
      _linkedId = null;
      _linkedName = null;
      _mutationFailed = false;
    });
    _nameFocus.requestFocus();
  }

  Future<void> _pickLink(_LinkKind kind) async {
    final result = await showModalBottomSheet<_LinkPickResult>(
      context: context,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 640),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _LinkSearchSheet(
        kind: kind,
        initialQuery: _nameController.text.trim(),
      ),
    );
    if (result == null || !mounted) return;
    setState(() {
      _linkKind = kind;
      _linkedId = result.id;
      _linkedName = result.name;
    });
  }

  bool _validate() => _formKey.currentState?.validate() ?? false;

  Future<void> _save() async {
    if (_submitting || !_validate()) return;

    if (_isEdit) {
      Navigator.pop(context, _buildUpdate());
      return;
    }

    final onCreate = widget.onCreate;
    if (onCreate == null) {
      Navigator.pop(context, _buildCreate());
      return;
    }

    setState(() {
      _submitting = true;
      _mutationFailed = false;
    });
    try {
      final succeeded = await onCreate(_buildCreate());
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = !succeeded;
      });
      if (succeeded) Navigator.pop(context, true);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = true;
      });
    }
  }

  Future<void> _saveAndAddMore() async {
    final onCreate = widget.onCreate;
    if (onCreate == null || _submitting || !_validate()) return;

    setState(() {
      _submitting = true;
      _mutationFailed = false;
    });
    try {
      final succeeded = await onCreate(_buildCreate());
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = !succeeded;
      });
      if (succeeded) _resetForNext();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _submitting = false;
        _mutationFailed = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.9;
    // AlertDialog measures its content intrinsically before laying it out.
    // LayoutBuilder cannot participate in that measurement, so base this
    // responsive choice on the available view width instead.
    final stackQuantityAndUnitFields = MediaQuery.sizeOf(context).width < 480;

    return AlertDialog(
      title: Text(
        _isEdit
            ? l10n.recipeIngredientEditTitle
            : l10n.recipeIngredientAddTitle,
        style: textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      contentPadding: const EdgeInsetsDirectional.fromSTEB(
        HoomiSpacing.lg,
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.sm,
      ),
      content: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 620, maxHeight: maxHeight),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _nameController,
                  focusNode: _nameFocus,
                  autofocus: true,
                  enabled: !_submitting,
                  textInputAction: TextInputAction.next,
                  decoration: InputDecoration(
                    labelText: l10n.recipeIngredientNameLabel,
                  ),
                  validator: (value) => value?.trim().isEmpty ?? true
                      ? l10n.recipeIngredientNameRequired
                      : null,
                  onFieldSubmitted: (_) => _quantityFocus.requestFocus(),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Builder(
                  builder: (context) {
                    final quantityField = TextFormField(
                      controller: _quantityController,
                      focusNode: _quantityFocus,
                      enabled: !_submitting,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.done,
                      decoration: InputDecoration(
                        labelText: l10n.recipeIngredientQuantityLabel,
                      ),
                      validator: (value) {
                        final parsed = _tryParseLocalizedNumber(
                          value ?? '',
                          Localizations.localeOf(context),
                        );
                        if (parsed == null || parsed < 0) {
                          return l10n.recipeIngredientQuantityInvalid;
                        }
                        return null;
                      },
                      onFieldSubmitted: (_) => _save(),
                    );
                    final unitField = PantryUnitDropdown(
                      value: _selectedUnit,
                      onChanged: _submitting
                          ? (_) {}
                          : (value) => setState(() => _selectedUnit = value),
                      decoration: InputDecoration(
                        labelText: l10n.recipeIngredientUnitLabel,
                      ),
                    );

                    if (stackQuantityAndUnitFields) {
                      return Column(
                        children: [
                          quantityField,
                          const SizedBox(height: HoomiSpacing.md),
                          unitField,
                        ],
                      );
                    }

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: quantityField),
                        const SizedBox(width: HoomiSpacing.sm),
                        Expanded(child: unitField),
                      ],
                    );
                  },
                ),
                const SizedBox(height: HoomiSpacing.xs),
                CheckboxListTile(
                  value: _optional,
                  enabled: !_submitting,
                  onChanged: (value) {
                    setState(() => _optional = value ?? false);
                  },
                  title: Text(l10n.recipeIngredientEditOptional),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const Divider(),
                const SizedBox(height: HoomiSpacing.sm),
                Text(
                  l10n.recipeIngredientLinkTitle,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.sm),
                Wrap(
                  spacing: HoomiSpacing.sm,
                  runSpacing: HoomiSpacing.sm,
                  children: [
                    _LinkKindChip(
                      kind: _LinkKind.none,
                      selected: _linkKind == _LinkKind.none,
                      label: l10n.recipeIngredientEditNone,
                      icon: Icons.link_off_rounded,
                      enabled: !_submitting,
                      onSelected: _selectLinkKind,
                    ),
                    _LinkKindChip(
                      kind: _LinkKind.food,
                      selected: _linkKind == _LinkKind.food,
                      label: l10n.recipeIngredientEditFood,
                      icon: Icons.restaurant_outlined,
                      enabled: !_submitting,
                      onSelected: _selectLinkKind,
                    ),
                    _LinkKindChip(
                      kind: _LinkKind.supplies,
                      selected: _linkKind == _LinkKind.supplies,
                      label: l10n.recipeIngredientEditSupplies,
                      icon: Icons.inventory_2_outlined,
                      enabled: !_submitting,
                      onSelected: _selectLinkKind,
                    ),
                  ],
                ),
                const SizedBox(height: HoomiSpacing.md),
                if (_linkKind == _LinkKind.none)
                  _InfoMessage(
                    icon: Icons.info_outline_rounded,
                    message: l10n.recipeIngredientUnlinkedHelp,
                    color: colors.inkMuted,
                  )
                else
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.surfaceAlt,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusMd,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        HoomiSpacing.md,
                        HoomiSpacing.sm,
                        HoomiSpacing.xs,
                        HoomiSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _linkedName ??
                                  l10n.recipeIngredientNoLinkedItem,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: _submitting
                                ? null
                                : () => _pickLink(_linkKind),
                            icon: const Icon(Icons.swap_horiz_rounded),
                            label: Text(
                              _linkedId == null
                                  ? l10n.recipeIngredientPickLink
                                  : l10n.recipeIngredientChangeLink,
                            ),
                          ),
                          if (_linkedId != null)
                            IconButton(
                              tooltip: l10n.recipeIngredientEditUnlink,
                              onPressed: _submitting
                                  ? null
                                  : () {
                                setState(() {
                                  _linkedId = null;
                                  _linkedName = null;
                                });
                              },
                              icon: const Icon(Icons.close_rounded),
                            ),
                        ],
                      ),
                    ),
                  ),
                if (_mutationFailed) ...[
                  const SizedBox(height: HoomiSpacing.md),
                  _InfoMessage(
                    icon: Icons.error_outline_rounded,
                    message: l10n.recipeIngredientSaveFailed,
                    color: colors.danger,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.pop(context),
          child: Text(l10n.recipeIngredientEditCancel),
        ),
        if (_canAddMore)
          TextButton(
            onPressed: _submitting ? null : _saveAndAddMore,
            child: Text(l10n.recipeIngredientEditSaveAndAddAnother),
          ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: _submitting
              ? const SizedBox.square(
            dimension: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
              : Text(
            _isEdit
                ? l10n.recipeIngredientSave
                : l10n.recipeIngredientAdd,
          ),
        ),
      ],
    );
  }

  void _selectLinkKind(_LinkKind kind) {
    setState(() {
      if (_linkKind != kind) {
        _linkedId = null;
        _linkedName = null;
      }
      _linkKind = kind;
    });
  }
}

class _LinkKindChip extends StatelessWidget {
  const _LinkKindChip({
    required this.kind,
    required this.selected,
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onSelected,
  });

  final _LinkKind kind;
  final bool selected;
  final String label;
  final IconData icon;
  final bool enabled;
  final ValueChanged<_LinkKind> onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      selected: selected,
      onSelected: enabled
          ? (value) {
        if (value) onSelected(kind);
      }
          : null,
    );
  }
}

class _LinkPickResult {
  const _LinkPickResult(this.id, this.name);

  final String id;
  final String name;
}

class _LinkSearchSheet extends ConsumerStatefulWidget {
  const _LinkSearchSheet({required this.kind, this.initialQuery});

  final _LinkKind kind;
  final String? initialQuery;

  @override
  ConsumerState<_LinkSearchSheet> createState() => _LinkSearchSheetState();
}

class _LinkSearchSheetState extends ConsumerState<_LinkSearchSheet> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;
  bool _loading = false;
  bool _hasSearched = false;
  String? _errorMessage;
  String _lastQuery = '';
  List<_LinkPickResult> _results = const [];
  int _requestGeneration = 0;

  @override
  void initState() {
    super.initState();
    final seed = widget.initialQuery?.trim() ?? '';
    if (seed.isNotEmpty) {
      _searchController
        ..text = seed
        ..selection = TextSelection.collapsed(offset: seed.length);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _run(seed);
      });
    }
  }

  @override
  void dispose() {
    _requestGeneration++;
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    final query = value.trim();
    _debounce = Timer(
      const Duration(milliseconds: 300),
          () => _run(query),
    );
  }

  Future<void> _run(String query) async {
    final generation = ++_requestGeneration;
    _lastQuery = query;

    if (query.isEmpty) {
      if (!mounted) return;
      setState(() {
        _results = const [];
        _hasSearched = false;
        _loading = false;
        _errorMessage = null;
      });
      return;
    }

    setState(() {
      _loading = true;
      _hasSearched = true;
      _errorMessage = null;
    });

    try {
      final List<_LinkPickResult> items;
      if (widget.kind == _LinkKind.food) {
        final response = await ref.read(foodRepositoryProvider).fetchFoodItems(
          FoodItemQuery(q: query, limit: 25),
        );
        items = response.items
            .map((item) => _LinkPickResult(item.id, item.name))
            .toList(growable: false);
      } else {
        final response = await ref
            .read(suppliesRepositoryProvider)
            .fetchSupplyItems(
          SupplyItemQuery(search: query, pageSize: 25),
        );
        items = response.items
            .map((item) => _LinkPickResult(item.id, item.name))
            .toList(growable: false);
      }

      if (!mounted || generation != _requestGeneration) return;
      setState(() {
        _results = items;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || generation != _requestGeneration) return;
      setState(() {
        _results = const [];
        _loading = false;
        _errorMessage = AppLocalizations.of(
          context,
        )!.recipeIngredientLinkSearchFailed;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final l10n = AppLocalizations.of(context)!;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    final sheetHeight = math
        .min(MediaQuery.sizeOf(context).height * 0.86, 720.0)
        .toDouble();
    final title = widget.kind == _LinkKind.food
        ? l10n.recipeIngredientLinkFoodTitle
        : l10n.recipeIngredientLinkSuppliesTitle;
    final hint = widget.kind == _LinkKind.food
        ? l10n.recipeIngredientSearchFoodHint
        : l10n.recipeIngredientSearchSuppliesHint;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(bottom: bottomInset),
        child: SizedBox(
          height: sheetHeight,
          child: Padding(
            padding: const EdgeInsets.all(HoomiSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.hairlineSoft,
                      borderRadius: BorderRadius.circular(
                        HoomiSpacing.radiusFull,
                      ),
                    ),
                    child: const SizedBox(width: 36, height: 4),
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: HoomiSpacing.md),
                TextField(
                  controller: _searchController,
                  autofocus: true,
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: hint,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                      tooltip: l10n.recipeLinksClearSearch,
                      onPressed: () {
                        _searchController.clear();
                        _run('');
                        setState(() {});
                      },
                      icon: const Icon(Icons.clear_rounded),
                    ),
                  ),
                  onChanged: (value) {
                    _onSearchChanged(value);
                    setState(() {});
                  },
                  onSubmitted: (value) {
                    _debounce?.cancel();
                    _run(value.trim());
                  },
                ),
                if (_errorMessage != null) ...[
                  const SizedBox(height: HoomiSpacing.sm),
                  _InfoMessage(
                    icon: Icons.error_outline_rounded,
                    message: _errorMessage!,
                    color: colors.danger,
                    action: _lastQuery.isEmpty
                        ? null
                        : TextButton(
                      onPressed: () => _run(_lastQuery),
                      child: Text(l10n.recipeDetailRetry),
                    ),
                  ),
                ],
                const SizedBox(height: HoomiSpacing.md),
                Expanded(child: _buildResults(context, l10n)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildResults(BuildContext context, AppLocalizations l10n) {
    if (_loading) {
      return Center(
        child: Semantics(
          label: l10n.recipeIngredientLinkSearching,
          child: const CircularProgressIndicator(),
        ),
      );
    }

    if (!_hasSearched) {
      return Center(
        child: Text(
          l10n.recipeIngredientLinkSearchPrompt,
          textAlign: TextAlign.center,
        ),
      );
    }

    if (_results.isEmpty) {
      return Center(
        child: Text(
          l10n.recipeIngredientLinkNoMatches,
          textAlign: TextAlign.center,
        ),
      );
    }

    final colors = Theme.of(context).extension<HoomiColors>()!;
    return ListView.separated(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: _results.length,
      separatorBuilder: (_, _) => const SizedBox(height: HoomiSpacing.xs),
      itemBuilder: (context, index) {
        final result = _results[index];
        return ListTile(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            side: BorderSide(color: colors.hairlineSoft),
          ),
          title: Text(result.name),
          trailing: const Icon(Icons.add_link_rounded),
          onTap: () => Navigator.pop(context, result),
        );
      },
    );
  }
}

class _InfoMessage extends StatelessWidget {
  const _InfoMessage({
    required this.icon,
    required this.message,
    required this.color,
    this.action,
  });

  final IconData icon;
  final String message;
  final Color color;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
      ),
      child: Padding(
        padding: const EdgeInsets.all(HoomiSpacing.sm),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const SizedBox(width: HoomiSpacing.sm),
            Expanded(child: Text(message)),
            if (action != null) action!,
          ],
        ),
      ),
    );
  }
}

Future<Object?> showRecipeIngredientEditDialog(
    BuildContext context, {
      RecipeIngredientOut? initial,
      Future<bool> Function(RecipeIngredientCreate payload)? onCreate,
    }) {
  return showDialog<Object?>(
    context: context,
    builder: (_) => RecipeIngredientEditDialog(
      initial: initial,
      onCreate: onCreate,
    ),
  );
}


num? _tryParseLocalizedNumber(String raw, Locale locale) {
  final value = raw.trim();
  if (value.isEmpty) return null;
  try {
    return NumberFormat.decimalPattern(locale.toLanguageTag()).parse(value);
  } on FormatException {
    return num.tryParse(value);
  }
}
