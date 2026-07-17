import 'dart:async';

import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/pantry/pantry_enums.dart';
import '../../../../core/pantry/widgets/pantry_unit_dropdown.dart';
import '../../../../core/theme/hoomi_colors.dart';
import '../../../../core/theme/hoomi_spacing.dart';
import '../../../../features/food/data/food_repository.dart';
import '../../../../features/food/models/food_models.dart';
import '../../../../features/supplies/data/supplies_repository.dart';
import '../../../../features/supplies/models/supplies_models.dart';
import '../../models/recipe_models.dart';

enum _LinkKind { none, food, supplies }

class RecipeIngredientEditDialog extends ConsumerStatefulWidget {
  const RecipeIngredientEditDialog({
    super.key,
    this.initial,
    this.onCreate,
  });

  final RecipeIngredientOut? initial;

  /// Called when the user taps "Save & add another" or "Save" (in add mode).
  /// Must perform the network mutation and return `true` on success so the
  /// dialog can reset (add-more) or close (single save). Ignored in edit mode.
  final Future<bool> Function(RecipeIngredientCreate payload)? onCreate;

  @override
  ConsumerState<RecipeIngredientEditDialog> createState() =>
      _RecipeIngredientEditDialogState();
}

class _RecipeIngredientEditDialogState
    extends ConsumerState<RecipeIngredientEditDialog> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _qtyCtrl;
  PantryUnit? _selectedUnit;
  late bool _optional;
  late _LinkKind _linkKind;
  String? _linkedId;
  String? _linkedName;
  bool _submitting = false;
  final FocusNode _nameFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    final init = widget.initial;
    _nameCtrl = TextEditingController(text: init?.name ?? '');
    _qtyCtrl = TextEditingController(
      text: init != null && init.quantity > 0 ? init.quantity.toString() : '',
    );
    _selectedUnit = _parseUnit(init?.unit);
    _optional = init?.optional ?? false;
    if (init?.foodItem != null) {
      _linkKind = _LinkKind.food;
      _linkedId = init!.foodItem!.id;
      _linkedName = init.foodItem!.name;
    } else if (init?.suppliesItem != null) {
      _linkKind = _LinkKind.supplies;
      _linkedId = init!.suppliesItem!.id;
      _linkedName = init.suppliesItem!.name;
    } else {
      _linkKind = _LinkKind.none;
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _qtyCtrl.dispose();
    _nameFocus.dispose();
    super.dispose();
  }

  bool _validate() => _nameCtrl.text.trim().isNotEmpty;

  String? get _foodItemId => _linkKind == _LinkKind.food ? _linkedId : null;
  String? get _suppliesItemId =>
      _linkKind == _LinkKind.supplies ? _linkedId : null;

  PantryUnit? _parseUnit(String? raw) {
    final value = raw?.trim();
    if (value == null || value.isEmpty) return null;
    for (final u in PantryUnit.values) {
      if (u.toJson() == value || u.name == value) return u;
    }
    return null;
  }

  RecipeIngredientCreate _buildCreate() {
    final name = _nameCtrl.text.trim();
    final qty = num.tryParse(_qtyCtrl.text.trim());
    return RecipeIngredientCreate(
      name: name,
      quantity: qty ?? 1,
      unit: _selectedUnit?.toJson() ?? '',
      optional: _optional,
      foodItemId: _foodItemId,
      suppliesItemId: _suppliesItemId,
    );
  }

  RecipeIngredientUpdate _buildUpdate() {
    final name = _nameCtrl.text.trim();
    final qty = num.tryParse(_qtyCtrl.text.trim());
    return RecipeIngredientUpdate(
      name: name,
      quantity: qty ?? widget.initial!.quantity,
      unit: _selectedUnit?.toJson() ?? '',
      optional: _optional,
      foodItemId: _foodItemId,
      suppliesItemId: _suppliesItemId,
    );
  }

  void _resetForNext() {
    _nameCtrl.clear();
    _qtyCtrl.clear();
    _selectedUnit = null;
    setState(() {
      _optional = false;
      _linkKind = _LinkKind.none;
      _linkedId = null;
      _linkedName = null;
    });
    _nameFocus.requestFocus();
  }

  Future<void> _pickLink(_LinkKind kind) async {
    final result = await showModalBottomSheet<_LinkPickResult>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HoomiSpacing.radiusXl),
        ),
      ),
      builder: (_) => _LinkSearchSheet(
        kind: kind,
        initialQuery: _nameCtrl.text.trim(),
      ),
    );
    if (result == null) return;
    setState(() {
      _linkKind = kind;
      _linkedId = result.id;
      _linkedName = result.name;
    });
  }

  Future<void> _save() async {
    if (!_validate() || _submitting) return;
    if (widget.initial != null) {
      Navigator.pop(context, _buildUpdate());
      return;
    }
    final onCreate = widget.onCreate;
    if (onCreate == null) {
      Navigator.pop(context, _buildCreate());
      return;
    }
    setState(() => _submitting = true);
    final ok = await onCreate(_buildCreate());
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) Navigator.pop(context, true);
  }

  Future<void> _saveAndAddMore() async {
    final onCreate = widget.onCreate;
    if (onCreate == null) return;
    if (!_validate() || _submitting) return;
    setState(() => _submitting = true);
    final ok = await onCreate(_buildCreate());
    if (!mounted) return;
    setState(() => _submitting = false);
    if (ok) _resetForNext();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final textTheme = Theme.of(context).textTheme;
    final isEdit = widget.initial != null;
    final canAddMore = !isEdit && widget.onCreate != null;
    return AlertDialog(
      title: Text(isEdit ? 'Edit Ingredient' : 'Add Ingredient'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameCtrl,
              focusNode: _nameFocus,
              autofocus: true,
              onSubmitted: (_) => _save(),
              decoration: const InputDecoration(labelText: 'Name *'),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _qtyCtrl,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: const InputDecoration(labelText: 'Quantity'),
                  ),
                ),
                const SizedBox(width: HoomiSpacing.sm),
                Expanded(
                  child: PantryUnitDropdown(
                    value: _selectedUnit,
                    onChanged: (v) => setState(() => _selectedUnit = v),
                    decoration: const InputDecoration(
                      labelText: 'Unit',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: HoomiSpacing.xs),
            CheckboxListTile(
              value: _optional,
              onChanged: (v) => setState(() => _optional = v ?? false),
              title: Text(AppLocalizations.of(context)!.recipeIngredientEditOptional),
              contentPadding: EdgeInsets.zero,
            ),
            const Divider(),
            const SizedBox(height: HoomiSpacing.xs),
            Text(
              'Link to pantry',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: HoomiSpacing.xs),
            SegmentedButton<_LinkKind>(
              segments: const [
                ButtonSegment(
                  value: _LinkKind.none,
                  label: Text('None'),
                  icon: Icon(Icons.link_off),
                ),
                ButtonSegment(
                  value: _LinkKind.food,
                  label: Text('Food'),
                  icon: Icon(Icons.restaurant_outlined),
                ),
                ButtonSegment(
                  value: _LinkKind.supplies,
                  label: Text('Supplies'),
                  icon: Icon(Icons.inventory_2_outlined),
                ),
              ],
              selected: {_linkKind},
              onSelectionChanged: (s) => setState(() {
                _linkKind = s.first;
                if (_linkKind == _LinkKind.none) {
                  _linkedId = null;
                  _linkedName = null;
                }
              }),
            ),
            const SizedBox(height: HoomiSpacing.sm),
            if (_linkKind == _LinkKind.none)
              Text(
                'Unlinked — recipe readiness will show "Needs linking".',
                style: textTheme.bodySmall?.copyWith(color: colors.inkMuted),
              )
            else
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _linkedName ?? 'No item selected',
                      style: textTheme.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  TextButton.icon(
                    icon: const Icon(Icons.swap_horiz, size: 18),
                    label: Text(_linkedId == null ? 'Pick' : 'Change'),
                    onPressed: () => _pickLink(_linkKind),
                  ),
                  if (_linkedId != null)
                    IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      tooltip: 'Unlink',
                      onPressed: () => setState(() {
                        _linkedId = null;
                        _linkedName = null;
                      }),
                    ),
                ],
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.pop(context),
          child: Text(AppLocalizations.of(context)!.recipeIngredientEditCancel),
        ),
        if (canAddMore)
          TextButton(
            onPressed: _submitting ? null : _saveAndAddMore,
            child: Text(AppLocalizations.of(context)!.recipeIngredientEditSaveAndAddAnother),
          ),
        FilledButton(
          onPressed: _submitting ? null : _save,
          child: Text(isEdit ? 'Save' : (_submitting ? 'Adding…' : 'Add')),
        ),
      ],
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
  final _searchCtrl = TextEditingController();
  Timer? _debounce;
  bool _loading = false;
  List<_LinkPickResult> _results = const [];
  bool _hasSearched = false;

  @override
  void initState() {
    super.initState();
    final seed = widget.initialQuery?.trim() ?? '';
    if (seed.isNotEmpty) {
      _searchCtrl.text = seed;
      _searchCtrl.selection =
          TextSelection.collapsed(offset: seed.length);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _run(seed);
      });
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchCtrl.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _run(value.trim()));
  }

  Future<void> _run(String query) async {
    if (query.isEmpty) {
      setState(() {
        _results = const [];
        _hasSearched = false;
        _loading = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _hasSearched = true;
    });
    try {
      final List<_LinkPickResult> items;
      if (widget.kind == _LinkKind.food) {
        final res = await ref.read(foodRepositoryProvider).fetchFoodItems(
              FoodItemQuery(q: query, limit: 25),
            );
        items = res.items
            .map((FoodItemOut f) => _LinkPickResult(f.id, f.name))
            .toList(growable: false);
      } else {
        final res = await ref
            .read(suppliesRepositoryProvider)
            .fetchSupplyItems(SupplyItemQuery(search: query, pageSize: 25));
        items = res.items
            .map((SupplyItemOut s) => _LinkPickResult(s.id, s.name))
            .toList(growable: false);
      }
      if (!mounted) return;
      setState(() {
        _results = items;
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _results = const [];
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).extension<HoomiColors>()!;
    final title = widget.kind == _LinkKind.food ? 'Link food item' : 'Link supply item';
    final hint = widget.kind == _LinkKind.food
        ? 'Search food items…'
        : 'Search supplies…';
    return Padding(
      padding: EdgeInsets.fromLTRB(
        HoomiSpacing.md,
        HoomiSpacing.lg,
        HoomiSpacing.md,
        MediaQuery.viewInsetsOf(context).bottom + HoomiSpacing.lg,
      ),
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.6,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 32,
                height: 4,
                margin: const EdgeInsets.only(bottom: HoomiSpacing.md),
                decoration: BoxDecoration(
                  color: colors.surfaceAlt,
                  borderRadius: BorderRadius.circular(HoomiSpacing.radiusFull),
                ),
              ),
            ),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: HoomiSpacing.md),
            TextField(
              controller: _searchCtrl,
              decoration: InputDecoration(
                hintText: hint,
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: _onSearchChanged,
              autofocus: true,
            ),
            const SizedBox(height: HoomiSpacing.md),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _results.isEmpty
                  ? Center(
                      child: Text(
                        _hasSearched ? 'No matches.' : '',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    )
                  : ListView.separated(
                      itemCount: _results.length,
                      separatorBuilder: (_, _) =>
                          const SizedBox(height: HoomiSpacing.xs),
                      itemBuilder: (_, i) {
                        final r = _results[i];
                        return ListTile(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              HoomiSpacing.radiusMd,
                            ),
                            side: BorderSide(color: colors.hairlineSoft),
                          ),
                          title: Text(r.name),
                          onTap: () => Navigator.pop(context, r),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Shows the ingredient add/edit dialog.
///
/// - **Add mode with [onCreate]:** the dialog performs the mutation itself;
///   returns `true` if the user finished a single save, `false` on cancel.
///   "Save & add another" stays open and resets for the next entry.
/// - **Add mode without [onCreate]:** returns the payload (or null) — legacy
///   behavior so callers without controller access still work.
/// - **Edit mode:** returns the [RecipeIngredientUpdate] (or null).
Future<Object?> showRecipeIngredientEditDialog(
  BuildContext context, {
  RecipeIngredientOut? initial,
  Future<bool> Function(RecipeIngredientCreate payload)? onCreate,
}) {
  return showDialog<Object?>(
    context: context,
    builder: (_) =>
        RecipeIngredientEditDialog(initial: initial, onCreate: onCreate),
  );
}