import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/pantry/widgets/pantry_unit_dropdown.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../core/widgets/empty_state_view.dart';
import '../../../../core/widgets/loading_view.dart';
import '../../../../features/food/data/food_repository.dart';
import '../../../../features/food/models/food_models.dart';
import '../../../../features/supplies/data/supplies_repository.dart';
import '../../../../features/supplies/models/supplies_models.dart';
import '../../../../l10n/app_localizations.dart';
import '../../models/recipe_models.dart';
import 'recipe_form_kit.dart';

enum _LinkKind { none, food, supplies }

/// Add/edit form for a single recipe ingredient.
///
/// * Add mode with [onCreate]: performs the mutation itself, keeps the modal
///   open with an inline error on failure, and offers "Save & add another".
/// * Edit mode with [onUpdate]: same, for updates.
/// * Without a callback the modal pops with a [RecipeIngredientCreate] or
///   [RecipeIngredientUpdate] for the caller to persist.
class RecipeIngredientEditDialog extends ConsumerStatefulWidget {
  const RecipeIngredientEditDialog({
    super.key,
    this.initial,
    this.onCreate,
    this.onUpdate,
  });

  final RecipeIngredientOut? initial;

  /// Called when the user saves in add mode. The callback performs the
  /// mutation and returns `true` only when it succeeds.
  final Future<bool> Function(RecipeIngredientCreate payload)? onCreate;

  /// Called when the user saves in edit mode. Returns `true` on success.
  final Future<bool> Function(RecipeIngredientUpdate payload)? onUpdate;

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
  late PantryUnit _selectedUnit;
  late bool _optional;
  late _LinkKind _linkKind;
  String? _linkedId;
  String? _linkedName;
  bool _submitting = false;
  bool _mutationFailed = false;
  bool _quantityInitialized = false;

  /// Bumped on "Save & add another" so the unit dropdown (which only reads
  /// its initial value once) is rebuilt with the reset value.
  int _resetGeneration = 0;

  late String _initialName;
  String _initialQuantityText = '';
  late PantryUnit _initialUnit;
  late bool _initialOptional;
  String? _initialLinkedId;

  bool get _isEdit => widget.initial != null;
  bool get _canAddMore => !_isEdit && widget.onCreate != null;

  @override
  void initState() {
    super.initState();
    final initial = widget.initial;
    _nameController = TextEditingController(text: initial?.name ?? '')
      ..addListener(_onFieldChanged);
    _quantityController = TextEditingController()..addListener(_onFieldChanged);
    _selectedUnit = initial == null
        ? PantryUnit.piece
        : PantryUnit.fromJson(initial.unit);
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

    _initialName = _nameController.text;
    _initialUnit = _selectedUnit;
    _initialOptional = _optional;
    _initialLinkedId = _linkedId;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_quantityInitialized) return;
    _quantityInitialized = true;
    // Format with the locale's decimal separator: a German user editing
    // "0.5" would otherwise see "0.5" and the dot could be misread.
    final initial = widget.initial;
    _quantityController.text = initial == null
        ? '1'
        : formatRecipeNumber(
            initial.quantity < 0 ? 0 : initial.quantity,
            Localizations.localeOf(context),
          );
    _initialQuantityText = _quantityController.text;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    _nameFocus.dispose();
    _quantityFocus.dispose();
    super.dispose();
  }

  bool get _isDirty =>
      _nameController.text != _initialName ||
      _quantityController.text != _initialQuantityText ||
      _selectedUnit != _initialUnit ||
      _optional != _initialOptional ||
      _linkedId != _initialLinkedId;

  bool _lastDirty = false;

  void _onFieldChanged() {
    if (!_quantityInitialized) return;
    final dirty = _isDirty;
    if (dirty != _lastDirty && mounted) {
      setState(() => _lastDirty = dirty);
    }
  }

  String? get _foodItemId => _linkKind == _LinkKind.food ? _linkedId : null;
  String? get _suppliesItemId =>
      _linkKind == _LinkKind.supplies ? _linkedId : null;

  num _parseQuantity() =>
      parseRecipeNumber(
        _quantityController.text,
        Localizations.localeOf(context),
      ) ??
      0;

  RecipeIngredientCreate _buildCreate() {
    return RecipeIngredientCreate(
      name: _nameController.text.trim(),
      quantity: _parseQuantity(),
      unit: _selectedUnit.toJson(),
      optional: _optional,
      foodItemId: _foodItemId,
      suppliesItemId: _suppliesItemId,
    );
  }

  RecipeIngredientUpdate _buildUpdate() {
    return RecipeIngredientUpdate(
      name: _nameController.text.trim(),
      quantity: _parseQuantity(),
      unit: _selectedUnit.toJson(),
      optional: _optional,
      foodItemId: _foodItemId,
      suppliesItemId: _suppliesItemId,
    );
  }

  void _resetForNext() {
    _nameController.clear();
    _quantityController.text = '1';
    setState(() {
      _selectedUnit = PantryUnit.piece;
      _optional = false;
      _linkKind = _LinkKind.none;
      _linkedId = null;
      _linkedName = null;
      _mutationFailed = false;
      _resetGeneration++;
      _initialName = '';
      _initialQuantityText = '1';
      _initialUnit = PantryUnit.piece;
      _initialOptional = false;
      _initialLinkedId = null;
      _lastDirty = false;
    });
    _nameFocus.requestFocus();
  }

  Future<void> _pickLink(_LinkKind kind) async {
    final result = await showModalBottomSheet<_LinkPickResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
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
    _onFieldChanged();
  }

  bool _validate() => _formKey.currentState?.validate() ?? false;

  Future<void> _save({bool addAnother = false}) async {
    if (_submitting || !_validate()) return;

    final Future<bool> Function()? mutation;
    if (_isEdit) {
      final onUpdate = widget.onUpdate;
      if (onUpdate == null) {
        Navigator.pop(context, _buildUpdate());
        return;
      }
      final payload = _buildUpdate();
      mutation = () => onUpdate(payload);
    } else {
      final onCreate = widget.onCreate;
      if (onCreate == null) {
        Navigator.pop(context, _buildCreate());
        return;
      }
      final payload = _buildCreate();
      mutation = () => onCreate(payload);
    }

    setState(() {
      _submitting = true;
      _mutationFailed = false;
    });
    var succeeded = false;
    try {
      succeeded = await mutation();
    } catch (_) {
      succeeded = false;
    }
    if (!mounted) return;
    setState(() {
      _submitting = false;
      _mutationFailed = !succeeded;
    });
    if (!succeeded) return;
    if (addAnother) {
      _resetForNext();
    } else {
      Navigator.pop(context, true);
    }
  }

  Future<void> _onPopInvoked(bool didPop, Object? result) async {
    if (didPop || _submitting) return;
    final navigator = Navigator.of(context);
    if (await confirmRecipeDiscard(context) && mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;
    final textScale = MediaQuery.textScalerOf(context).scale(1);
    // Modal content is measured intrinsically, so decide on the view width
    // rather than with a LayoutBuilder.
    final stackQuantityAndUnit =
        MediaQuery.sizeOf(context).width < 400 || textScale > 1.3;

    final quantityField = TextFormField(
      controller: _quantityController,
      focusNode: _quantityFocus,
      enabled: !_submitting,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: recipeQuantityFormatters(),
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        labelText: l10n.recipeIngredientQuantityLabel,
        hintText: l10n.recipeFormQuantityHint,
      ),
      validator: (value) {
        final parsed = parseRecipeNumber(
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
      key: ValueKey('recipe-ingredient-unit-$_resetGeneration'),
      value: _selectedUnit,
      onChanged: (value) {
        if (_submitting || value == null) return;
        setState(() => _selectedUnit = value);
        _onFieldChanged();
      },
      decoration: InputDecoration(labelText: l10n.recipeIngredientUnitLabel),
    );

    final content = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: HoomiSpacing.xs),
        TextFormField(
          controller: _nameController,
          focusNode: _nameFocus,
          autofocus: !_isEdit,
          enabled: !_submitting,
          textCapitalization: TextCapitalization.sentences,
          textInputAction: TextInputAction.next,
          inputFormatters: [
            LengthLimitingTextInputFormatter(recipeNameMaxLength),
          ],
          decoration: InputDecoration(
            labelText: l10n.recipeIngredientNameLabel,
            hintText: l10n.recipeFormIngredientNameHint,
          ),
          validator: (value) => value?.trim().isEmpty ?? true
              ? l10n.recipeIngredientNameRequired
              : null,
          onFieldSubmitted: (_) => _quantityFocus.requestFocus(),
        ),
        const SizedBox(height: HoomiSpacing.md),
        if (stackQuantityAndUnit) ...[
          quantityField,
          const SizedBox(height: HoomiSpacing.md),
          unitField,
        ] else
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: quantityField),
              const SizedBox(width: HoomiSpacing.sm),
              Expanded(child: unitField),
            ],
          ),
        const SizedBox(height: HoomiSpacing.xs),
        CheckboxListTile(
          value: _optional,
          enabled: !_submitting,
          onChanged: (value) {
            setState(() => _optional = value ?? false);
            _onFieldChanged();
          },
          title: Text(l10n.recipeIngredientEditOptional),
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
        ),
        Divider(color: colors.hairlineSoft),
        const SizedBox(height: HoomiSpacing.sm),
        Text(
          l10n.recipeIngredientLinkTitle,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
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
          RecipeFormMessage(
            icon: Icons.info_outline_rounded,
            message: l10n.recipeIngredientUnlinkedHelp,
            color: colors.inkMuted,
          )
        else
          DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceAlt,
              borderRadius: BorderRadius.circular(HoomiSpacing.radiusMd),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                HoomiSpacing.md,
                HoomiSpacing.xs,
                HoomiSpacing.xs,
                HoomiSpacing.xs,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      _linkedName ?? l10n.recipeIngredientNoLinkedItem,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton.icon(
                    onPressed: _submitting ? null : () => _pickLink(_linkKind),
                    icon: const Icon(Icons.search_rounded),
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
                              _onFieldChanged();
                            },
                      icon: const Icon(Icons.close_rounded),
                    ),
                ],
              ),
            ),
          ),
        if (_mutationFailed) ...[
          const SizedBox(height: HoomiSpacing.md),
          RecipeFormMessage(
            icon: Icons.error_outline_rounded,
            message: l10n.recipeIngredientSaveFailed,
            color: colors.danger,
          ),
        ],
        const SizedBox(height: HoomiSpacing.sm),
      ],
    );

    return PopScope(
      canPop: !_submitting && !_lastDirty,
      onPopInvokedWithResult: _onPopInvoked,
      child: Form(
        key: _formKey,
        child: RecipeFormModalFrame(
          title: _isEdit
              ? l10n.recipeIngredientEditTitle
              : l10n.recipeIngredientAddTitle,
          content: content,
          actions: [
            TextButton(
              onPressed: _submitting ? null : () => Navigator.maybePop(context),
              child: Text(l10n.recipeIngredientEditCancel),
            ),
            if (_canAddMore)
              TextButton(
                onPressed: _submitting ? null : () => _save(addAnother: true),
                child: Text(l10n.recipeIngredientEditSaveAndAddAnother),
              ),
            FilledButton(
              onPressed: _submitting ? null : _save,
              child: _submitting
                  ? SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        semanticsLabel: l10n.recipeCreateSaving,
                      ),
                    )
                  : Text(
                      _isEdit
                          ? l10n.recipeIngredientSave
                          : l10n.recipeIngredientAdd,
                    ),
            ),
          ],
        ),
      ),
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
    _onFieldChanged();
    if (kind != _LinkKind.none && _linkedId == null) {
      // Choosing a pantry type is only useful with an item: open the
      // search right away instead of making the user find the button.
      _pickLink(kind);
    }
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
      materialTapTargetSize: MaterialTapTargetSize.padded,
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
    _debounce = Timer(const Duration(milliseconds: 300), () => _run(query));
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
        final response = await ref
            .read(foodRepositoryProvider)
            .fetchFoodItems(FoodItemQuery(q: query, limit: 25));
        items = response.items
            .map((item) => _LinkPickResult(item.id, item.name))
            .toList(growable: false);
      } else {
        final response = await ref
            .read(suppliesRepositoryProvider)
            .fetchSupplyItems(SupplyItemQuery(search: query, pageSize: 25));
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
    final sheetHeight = (MediaQuery.sizeOf(context).height * 0.86)
        .clamp(0.0, 720.0)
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
                  RecipeFormMessage(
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
      return LoadingView(semanticsLabel: l10n.recipeIngredientLinkSearching);
    }

    if (!_hasSearched) {
      return EmptyStateView(
        icon: Icons.search_rounded,
        title: l10n.recipeIngredientLinkSearchPrompt,
      );
    }

    if (_results.isEmpty) {
      return EmptyStateView(
        icon: Icons.search_off_rounded,
        title: l10n.recipeIngredientLinkNoMatches,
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

/// Opens the ingredient form as a bottom sheet on phones or a dialog on
/// wider screens. See [RecipeIngredientEditDialog] for the result contract.
Future<Object?> showRecipeIngredientEditDialog(
  BuildContext context, {
  RecipeIngredientOut? initial,
  Future<bool> Function(RecipeIngredientCreate payload)? onCreate,
  Future<bool> Function(RecipeIngredientUpdate payload)? onUpdate,
}) {
  return showRecipeFormModal<Object?>(
    context: context,
    builder: (_) => RecipeIngredientEditDialog(
      initial: initial,
      onCreate: onCreate,
      onUpdate: onUpdate,
    ),
  );
}
